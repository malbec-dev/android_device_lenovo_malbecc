# Lenovo Xiaoxin AI Pad Pro 13 (`malbecc` / `TB376FC`) — crDroid 13

Device tree for **Lenovo Xiaoxin AI Pad Pro 13 (`TB376FC`)**, the mainland China (PRC) SKU of **Lenovo Idea Tab Pro Gen 2 (`malbec` / `TB390FU`)**, powered by Qualcomm SM8735P (`TunaP` / `sun`).

## Why `malbecc` is a separate codename

Stock Qualcomm MBN-signed `abl` (`LinuxLoader.efi`, which cannot be modified on retail devices) validates the region of the DTB embedded in `vendor_boot` against the device region latched in TrustZone RPMB (`device_info` via `VBRWDeviceState`) after SoC/board selection:

- `TB390FU` (`ROW`) units require `region,country = "ROW"` on the selected DTB.
- `TB376FC` (`PRC`) units require `region,country = "PRC"` on the selected DTB.
- If missing or mismatched, `abl` shows a region-mismatch warning screen, waits 10 seconds, and powers off.

Because crDroid delivers one self-contained OTA zip per `ro.crdroid.device` codename, `malbecc` follows the same dual-codename pattern as other CN/Global pairs in crDroid (`aston`/`astonc`, `giulia`/`giuliac`) while inheriting all shared hardware, HAL, sepolicy, Wi-Fi, kernel, and vendor configuration from `device/lenovo/malbec`.

## Repository inheritance & vanilla build

`malbecc` adds no duplicate board/vendor rules and requires no edits to `device/lenovo/malbec`:

- Inherits hardware configuration via `include device/lenovo/malbec/BoardConfig.mk` and `device/lenovo/malbec/device.mk`.
- Shares `device/lenovo/malbec-kernel` (GKI kernel, `dtbo.img`, and `.ko` modules) and `vendor/lenovo/malbec`.
- Builds **vanilla** (without bundling MindTheGapps in the ROM image); flash a compatible Android 17 GApps package (such as crDroid's NikGapps) from recovery if Google apps are needed.
- Keeps `TB390FU_EEA`'s Google-certified `BuildFingerprint` (`TB376FC_PRC` is not on Google's certified device list) while setting `PRODUCT_MODEL := TB376FC` and `DeviceName=TB376FC`.

## Kernel (Prebuilt Google GKI 2.0)

`malbecc` shares the unmodified Google GKI 2.0 kernel (`6.6.87-android15-8-gc2569c3b141c-ab13768703-4k`, `android15-6.6`, KMI gen 8, 4 KB pages, `ci.android.com` build `ab13768703`), stock `dtbo`, and stock loadable kernel modules from [`android_device_lenovo_malbec-kernel`](https://github.com/malbec-dev/android_device_lenovo_malbec-kernel). Nothing is built from custom kernel source; all hardware support arrives as loadable modules (see `android_device_lenovo_malbec-kernel/README.md` for module provenance).

## `dtbs/` provenance

The 19 DTBs under `dtbs/` (`8,235,675` bytes total) are extracted verbatim from the stock `TB376FC` `vendor_boot_a.img` (`TB376FC_CN_OPEN_USER_Q00012.1_A16_ZUXOS_2.0.10.288_ST_260521`):

- `01`–`16`: Kera / KeraP / Sun / SunP SoC DTBs (unchanged Qualcomm SKU entries)
- `17`–`19`: `Tuna`, `Tuna 7`, and `TunaP` (`qcom,msm-id = <694 0x10000>`) DTBs carrying `region,country = "PRC"`

Unlike `malbec-kernel/images/dtbs/19_*TunaP*.dtb`, these stock DTBs do not add the `ramoops` `console-size`/`record-size` DT patch.

## Strict ROW / PRC separation

`BoardConfig.mk` sets:

```makefile
TARGET_OTA_ASSERT_DEVICE := malbecc,TB376FC
```

Combined with `DeviceName=TB376FC` (`ro.product.device=TB376FC`), recovery refuses cross-region OTAs between `malbec` (`TB390FU`) and `malbecc` (`TB376FC`). If migrating an existing `TB376FC` device from an earlier patched `malbec` build (`ro.product.device=TB390FU`), flash `malbecc`'s `recovery.img` and `vendor_boot.img` once in fastboot before sideloading `malbecc` OTAs.

## Important first-install note for `TB376FC`

Factory `TB376FC` units commonly ship with critical firmware partitions only populated on slot `_a` (leaving slot `_b` zeroed). Before switching to or relying on A/B OTA updates on slot `_b`, ensure the inactive slot's firmware partitions are populated from the active slot (e.g. via a LineageOS/crDroid `copy-partitions` package or verified slot copy).

## Building

`malbecc.xml` pins all four `malbec-dev` repositories to the `17.0` branch for local-manifest builds. For official crDroid builds, `crdroid.dependencies` references `crdroidandroid/android_device_lenovo_malbec` (`target_path: device/lenovo/malbec`), which pulls the shared kernel and vendor repositories recursively via `roomservice.py`.

Copy the local manifest into your crDroid 13 (`17.0`) tree and sync:

```bash
cp device/lenovo/malbecc/malbecc.xml .repo/local_manifests/
repo sync -c --no-tags --no-clone-bundle
```

Then configure and build:

```bash
source build/envsetup.sh
lunch lineage_malbecc-cp2a-user
m bacon
```
