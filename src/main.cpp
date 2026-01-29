#include <iostream>
#include "openssl/opensslv.h"
#include "openssl/crypto.h"

int main() {
    std::cout << OPENSSL_VERSION_TEXT << std::endl; // This command still show the old version
    std::cout << OpenSSL_version(OPENSSL_VERSION) << std::endl;
    std::cout << OpenSSL_version(OPENSSL_BUILT_ON) << std::endl;
    std::cout << OpenSSL_version(OPENSSL_CFLAGS) << std::endl;
    std::cout << OpenSSL_version(OPENSSL_PLATFORM) << std::endl;
}
