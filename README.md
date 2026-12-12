# The Wind Waker for Linux ARM handhelds (experimental)

An unofficial PortMaster port of The Legend of Zelda: The Wind Waker (USA, GZLE01 rev 0), built on
[gc-recomp](https://github.com/Producdevity/gc-recomp) and Starlet by Producdevity. The game's code is
translated on the device from your own disc image at first launch. This repository contains no game code
or assets, and it is not affiliated with or endorsed by Nintendo.

## Status

Tested on an RG34XX-SP (H700, 1 GB) with muOS: it boots and plays at roughly 25-27 fps with the shader
cache warm. There is no audio yet: the Wind Waker DSP microcode is recognised, but no sound is heard on the device; under investigation. Only the USA disc is supported.

## Building

Cross-compile with clang and a Debian bullseye arm64 sysroot, as in the
[lm-linux-arm-port](https://github.com/Producdevity/lm-linux-arm-port) README this project started from:

    cmake -B out -G Ninja -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_TOOLCHAIN_FILE=third_party/gc-recomp/cmake/aarch64-linux.cmake \
      -DGC_SYSROOT=<sysroot> -DGC_CLANG=<clang> -DGC_CLANGXX=<clang++> -DGC_LLD=<ld.lld> \
      -DSTARLET_GLES_INCLUDE_DIR=<sysroot>/usr/include \
      -DSTARLET_GLES_LIBRARY=<sysroot>/usr/lib/aarch64-linux-gnu/libGLESv2.so
    cmake --build out --target ww
    tools/package-portmaster.sh out dist

`patches/` holds optional edits to the gc-recomp submodule (apply with `git -C third_party/gc-recomp apply`).

## Install

Put your own USA disc image (.iso, .gcm or .rvz) in `windwaker/gamefiles`.

## Credits

- Producdevity: gc-recomp, Starlet, sbc-port-overlay and the Luigi's Mansion port this was copied from.
- zeldaret/tww: the function list in `config/GZLE01.symbols.txt` (CC0).

Licensed under GPL-3.0, like the code it derives from.
