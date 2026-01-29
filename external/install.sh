#!/bin/bash

set -e

THIS_FILE=$(readlink -f "${BASH_SOURCE[0]}")
THIS_DIR=$(dirname "${THIS_FILE}")

if [[ ! -d "${THIS_DIR}"/openssl-cmake ]]; then
    git clone https://github.com/viaduck/openssl-cmake "${THIS_DIR}"/openssl-cmake
else
    (cd "${THIS_DIR}"/openssl-cmake; git pull)
fi

# shellcheck disable=SC2016
(cd "${THIS_DIR}"/openssl-cmake;
sed -i 's/set(CONFIGURE_OPENSSL_PARAMS --libdir=lib)/set(CONFIGURE_OPENSSL_PARAMS "\${CONFIGURE_OPENSSL_PARAMS} --libdir=lib")/g' "${THIS_DIR}"/openssl-cmake/cmake/BuildOpenSSL.cmake;
rm -fr build/CMakeCache.txt;
cmake -S. -Bbuild;
cmake --build build --target openssl;
rm -fr build/CMakeCache.txt;
cmake -S. -Bbuild)
