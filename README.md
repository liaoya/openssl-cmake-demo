# README

This is an demo for how to use [openssl-cmake](https://github.com/viaduck/openssl-cmake)

```sh
bash external/install.sh
rm -fr build; cmake -S. -Bbuild
cmake --build build --target openssl

rm -fr build/CMakeCache.txt
cmake -S. -Bbuild; cmake --build build
```
