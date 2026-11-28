#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154

pkgname="unypkgx"
pkggit="https://github.com/unypkgx/unypkgx.git refs/tags/*"
tag_filter="v[0-9.]+$"
UNY_BDEPS=("glibc" "gcc")

pkg_build() {
    ./configure --prefix=/uny/pkg/"$pkgname"/"$pkgver"
    make -j"$(nproc)"
    if [[ "${UNY_RUN_TESTS:-no}" == "yes" ]]; then
        LD_LIBRARY_PATH="$build_deps/lib" make -j"$(nproc)" check
    fi
    make -j"$(nproc)" install
}
