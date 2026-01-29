cmake_minimum_required(VERSION 3.22)

set(project_name quickcmake)
project(${project_name} LANGUAGES CXX)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)

set(LOCAL_OPENSSL OFF CACHE BOOL "Use local OpenSLL source code, can be [ON|OFF]" FORCE)
if(EXISTS "${CMAKE_SOURCE_DIR}/external/openssl-cmake/CMakeLists.txt")
    message(STATUS "Find openssl-cmake")
    set(LOCAL_OPENSSL ON CACHE BOOL "Use local OpenSLL source code, can be [ON|OFF]" FORCE)

    set(BUILD_OPENSSL ON CACHE BOOL "Automated OpenSSL building" FORCE)
    set(OPENSSL_BUILD_VERSION "3.1.6" CACHE STRING "OpenSSL version to build" FORCE)
    # set(OPENSSL_USE_STATIC_LIBS ON CACHE STRING "OpenSSL static libs are preferred over shared libs" FORCE)

    add_subdirectory(external/openssl-cmake)
    set(OPENSSL_ROOT_DIR "${CMAKE_CURRENT_BINARY_DIR}/external/openssl-cmake/openssl-build/usr/local" CACHE STRING "" FORCE)
endif()

find_package(OpenSSL REQUIRED)
message(STATUS "OPENSSL_VERSION: ${OPENSSL_VERSION}")
message(STATUS "OPENSSL_ROOT_DIR: ${OPENSSL_ROOT_DIR}")
message(STATUS "OPENSSL_INCLUDE_DIR: ${OPENSSL_INCLUDE_DIR}")
message(STATUS "OPENSSL_LIBRARIES: ${OPENSSL_LIBRARIES}")

add_executable(${project_name}-exe
    src/main.cpp
)
target_link_libraries(${project_name}-exe ${OPENSSL_LIBRARIES})
