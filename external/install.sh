#!/bin/bash

set -e

THIS_FILE=$(readlink -f "${BASH_SOURCE[0]}")
THIS_DIR=$(dirname "${THIS_FILE}")
ROOT_DIR=$(dirname "${THIS_DIR}")

function _install_openssl() {
    if [[ ! -d "${THIS_DIR}"/openssl ]]; then
        git clone https://github.com/viaduck/openssl-cmake "${THIS_DIR}"/openssl
    else
        (cd "${THIS_DIR}"/openssl; git pull)
    fi

    pushd "${THIS_DIR}"/openssl
    # shellcheck disable=SC2016
    sed -i 's/set(CONFIGURE_OPENSSL_PARAMS --libdir=lib)/set(CONFIGURE_OPENSSL_PARAMS "\${CONFIGURE_OPENSSL_PARAMS} --libdir=lib")/g' "${THIS_DIR}"/openssl/cmake/BuildOpenSSL.cmake
    popd

    cmake -S. -Bbuild
    rm -fr build/CMakeCache.txt
    cmake -S. -Bbuild
    cmake --build build --target openssl
    rm -fr build/CMakeCache.txt
    cmake -S. -Bbuild
}

function _install_all() {
    grep -e '^function _install_[[:alnum:]]*' "${THIS_FILE}" | sed "s/() {//g" | sed "s/function _//g" | grep -v "install_all" | sort | while IFS= read -r install_func; do
        "_${install_func}"
    done
}

function _print_list() {
    grep -e "^function _install_" "${THIS_FILE}" | sed -e 's/function _install_//g' -e 's/() {//g' | sort
}

function _print_help() {
    cat <<EOF
$(basename "${BASH_SOURCE[0]}") OPTIONS
    -h, show the help
    -v, verbose mode
    -c, clean before install
    -l, list all modules
EOF
}

CLEAN=0
while getopts :hvcl OPTION; do
    case ${OPTION} in
    h)
        _print_help
        exit 0
        ;;
    v)
        set -x
        export PS4='+(${BASH_SOURCE[0]}:${LINENO}): ${FUNCNAME[0]:+${FUNCNAME[0]}(): }'
        ;;
    c)
        CLEAN=1
        ;;
    l)
        _print_list
        exit 0
        ;;
    *)
        _print_help
        exit 1
        ;;
    esac
done
shift "$((OPTIND - 1))"

pushd "${ROOT_DIR}" > /dev/null || exit 1
rm -fr build
while (($#)); do
    name=${1//-/_}
    if [[ ${CLEAN} -eq 1 ]]; then
        rm -rf "${THIS_DIR:?}/${name}"
    fi
    if grep -s -q -e "^function _install_${name}()" "${THIS_FILE}"; then
        "_install_${name}"
    else
        echo "Can't find '_install_${name}' in '${THIS_FILE}'"
    fi
    shift
done
