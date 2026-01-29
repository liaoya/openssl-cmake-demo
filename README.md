# README

```sh
bash external/install.sh
rm -fr build; cmake -S. -Bbuild
cmake --build build --target openssl

rm -fr build/CMakeCache.txt
cmake -S. -Bbuild; cmake --build build
```
