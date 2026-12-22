# android_kernel_xiaomi_sm4450

Linux **6.12** kernel for Qualcomm **SM4450** (Redmi 12 5G — `sky` / `ravelin`).

CLO `kernel.lnx.6.12.r70-rel` @ `46f1342` + the ravelin platform commits:

| commit | what |
|---|---|
| `Import CLO kernel.lnx.6.12.r70-rel @ 46f1342` | verbatim vendor kernel, nothing authored |
| `ravelin: add SM4450 platform support + port MSM_TMECOM_QMP` | 17 files |
| `ravelin: adopt proven config set (...)` | 316-line fragment, 234-module list, LEDS/FFA symbols |
| `ravelin: register tmecom in the DDK module registry, add 6.12-only config symbols` | 7 config symbols, `tmecom/modules.bzl` |

After those: `//soc-repo:ravelin_perf_all_modules` is green (696 `.ko`,
`tmecom-intf.ko` included) and `//soc-repo:ravelin_perf_dtb_build/Image` builds
(`6.12.122-android16-7-maybe-dirty-4k`, 2360 dts → ravelin dtb + overlays).

## Build it

The repo local manifests and the workspace-root `device.bazelrc` live in
[`android_kernel_xiaomi_sm4450-workspace`](https://github.com/sm4450-river-tibet-project/android_kernel_xiaomi_sm4450-workspace):

```
repo init -u https://android.googlesource.com/kernel/manifest -b common-android16-6.12-lts --depth=1 --no-clone-bundle
git clone https://github.com/sm4450-river-tibet-project/android_kernel_xiaomi_sm4450-workspace /tmp/sm4450-ws
/tmp/sm4450-ws/setup.sh
repo sync -c --no-clone-bundle --no-tags -j$(env -u OMP_NUM_THREADS nproc --all)
```

Then the bazel commands are in the workspace repo's README.

## Provenance

`PROVENANCE.md` — full ledger: what is CLO verbatim (L0), tool-emitted (L1),
firmware-derived (L2), authored glue (L3), plus the known gaps and the
workspace-level wiring that lives outside this repo.
