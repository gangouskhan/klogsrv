#!/usr/bin/env bash
# Copyright (C) 2026 gangouskhan
# SPDX-License-Identifier: GPL-3.0-or-later
set -euo pipefail
project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
sdk_revision=dfcd88c5b30c6afd60a8ee771e46fef23e6a6aa0
build_tmp="$(mktemp -d /tmp/klogsrv-1442.XXXXXXXX)"
trap 'rm -rf -- "$build_tmp"' EXIT
if [[ -d "$project_dir/vendor/sdk" ]]; then
  sdk_source="$project_dir/vendor/sdk"
else
  git init -q "$build_tmp/sdk-source"
  git -C "$build_tmp/sdk-source" remote add origin https://github.com/ps5-payload-dev/sdk.git
  git -C "$build_tmp/sdk-source" fetch --depth 1 origin "$sdk_revision"
  git -C "$build_tmp/sdk-source" checkout -q --detach FETCH_HEAD
  test "$(git -C "$build_tmp/sdk-source" rev-parse HEAD)" = "$sdk_revision"
  sdk_source="$build_tmp/sdk-source"
fi
make -C "$sdk_source" DESTDIR="$build_tmp/sdk" install
mkdir -p "$build_tmp/app" "$project_dir/dist"
cp "$project_dir/main.c" "$project_dir/Makefile.ps5" "$build_tmp/app/"
make -C "$build_tmp/app" -f Makefile.ps5 \
  PS5_PAYLOAD_SDK="$build_tmp/sdk" VERSION_TAG=v0.9-fw14.42
cp "$build_tmp/app/klogsrv-ps5.elf" "$project_dir/dist/klogsrv-ps5-fw1442.elf"
sha256sum "$project_dir/dist/klogsrv-ps5-fw1442.elf"
