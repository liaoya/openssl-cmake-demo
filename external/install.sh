#!/bin/bash

set -e

THIS_FILE=$(readlink -f "${BASH_SOURCE[0]}")
THIS_DIR=$(dirname "${THIS_FILE}")

if [[ ! -d "${THIS_DIR}"/openssl ]]; then
    git clone https://github.com/viaduck/openssl-cmake "${THIS_DIR}"/openssl
else
    (cd "${THIS_DIR}"/openssl; git pull)
fi

pushd "${THIS_DIR}"/openssl
# shellcheck disable=SC2016
sed -i 's/set(CONFIGURE_OPENSSL_PARAMS --libdir=lib)/set(CONFIGURE_OPENSSL_PARAMS "\${CONFIGURE_OPENSSL_PARAMS} --libdir=lib")/g' "${THIS_DIR}"/openssl/cmake/BuildOpenSSL.cmake
cmake -S. -Bbuild
cmake --build build --target openssl
rm -fr build/CMakeCache.txt
cmake -S. -Bbuild
