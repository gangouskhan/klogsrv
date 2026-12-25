# klogsrv — PS5 firmware 14.42 build

[Download the PS5 ELF](https://github.com/gangouskhan/klogsrv/releases/latest/download/klogsrv-ps5-fw1442.elf) · [Releases](https://github.com/gangouskhan/klogsrv/releases)

Kernel log server for a jailbroken PS5, rebuilt from **John Törnblom’s upstream klogsrv v0.9 source** with a PS5 Payload SDK revision that supports firmware **14.42**.

This build was tested on a PS5 running **14.42 with El Niño**. The older upstream release exited after launch on that console. Rebuilding against the updated SDK allowed the server to start and stream kernel logs on TCP **3232**. The installed Payload Manager entry was tested with three separate connections, each receiving log data.

## Use with Payload Manager

1. Download **klogsrv-ps5-fw1442.elf** from [Releases](https://github.com/gangouskhan/klogsrv/releases/latest).
2. Open Payload Manager at `http://<PS5-IP>:8084` from a computer or phone on the same local network.
3. Upload the ELF, then launch it. If replacing an older copy, remove the old entry or use Payload Manager’s Replace option. To replace an existing `klogsrv-ps5.elf` entry directly, rename the downloaded file to `klogsrv-ps5.elf` before uploading.
4. Connect a log viewer, or run:

```sh
nc <PS5-IP> 3232
```

The PS5 must already be jailbroken and have a working Payload Manager or ELF loader. No PSN or internet connection is needed to stream logs on your local network. Treat the log port as a trusted-LAN service: it has no authentication. Capture logs before reproducing a problem; the log stream may not contain an earlier crash.

## What changed

The klogsrv application source is unchanged. This is a compatibility rebuild with:

- klogsrv source: [`c1b64bd3d3b069a09b1a173a82858cba97a5656f`](https://github.com/ps5-payload-dev/klogsrv/commit/c1b64bd3d3b069a09b1a173a82858cba97a5656f)
- PS5 Payload SDK: [`dfcd88c5b30c6afd60a8ee771e46fef23e6a6aa0`](https://github.com/ps5-payload-dev/sdk/commit/dfcd88c5b30c6afd60a8ee771e46fef23e6a6aa0), the December 23, 2026 revision adding 14.42 support
- Banner version: `v0.9-fw14.42`

The release is an independently distributed rebuild. Only firmware 14.42 was tested for this release. No claim is made that other older payloads will work merely by recompiling them.

## Build

On Linux, install the SDK’s prerequisites: Bash, make, Clang/LLVM, LLD, and git. Run:

```sh
bash build.sh
```

The script fetches the pinned SDK revision, builds it in a temporary location and compiles the payload using `Makefile.ps5`. The result is `dist/klogsrv-ps5-fw1442.elf`. For an offline build, extract the release’s **source archive**, which also includes the SDK source under `vendor/sdk`, then run the same script.

`BUILDINFO.json` records source revisions and the tested binary’s SHA-256. Compiler versions and build paths can affect binary hashes; `SHA256SUMS` in the release verifies the exact published assets.

## Credits and licence

**klogsrv and the PS5 Payload SDK:** John Törnblom and the [ps5-payload-dev](https://github.com/ps5-payload-dev) contributors. Original source: [ps5-payload-dev/klogsrv](https://github.com/ps5-payload-dev/klogsrv).

**14.42 rebuild, console testing and packaging:** gangouskhan.

klogsrv is **GPL-3.0-or-later**; see [LICENSE](LICENSE) and the retained source notices. The release source archive includes the corresponding SDK source and its licence notices. SDK components retain their own licences, including BSD notices in the FreeBSD headers. `README.md`, `build.sh`, `.gitignore`, and `BUILDINFO.json` were added for this distribution on December 25, 2026; `main.c` and the upstream makefiles are unchanged.
