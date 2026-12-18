# OrangeFox Recovery R12.0 for the Samsung Galaxy A52 5G (a52xq)

OrangeFox device tree and build script for the **Samsung Galaxy A52 5G**
(`SM-A526B`, codename `a52xq`, Snapdragon 750G / `lito`).

## Download

Ready-made images are in [`images/`](images):

| File | Use |
|---|---|
| `OrangeFox-R12.0-a52xq-fix.img` | recovery image |
| `OrangeFox-R12.0-a52xq-fix.zip` | flashable zip (install from a custom recovery or `adb sideload`) |
| `SHA256SUMS.txt` | checksums |

## Tested

Tested on an SM-A526B running Overgrowth (LineageOS 24.0), bootloader `A526BXXSCGYC1`:

- boots, display and touch (`sec_touchscreen`) work
- `/data` decrypts (FBE + metadata encryption, f2fs with casefold)
- internal storage and MicroSD over MTP
- `adb` and `adb sideload`
- CPU and battery temperature

Other ROMs or kernels may number the thermal zones differently. Then only the
temperature in the status bar can be wrong.

## Changes from the original device tree

- **Kernel:** `prebuilt/Image.gz` and `prebuilt/dtbo.img` come from the
  Overgrowth ROM (Linux `4.19.325-cip128-st12-Overgrowth+`). The old stock
  Samsung kernel (`4.19.152`) has no `CONFIG_UNICODE`, so it could not mount
  `/data` formatted with casefold:
  `F2FS-fs: Filesystem with casefold feature cannot be mounted without CONFIG_UNICODE`.
  Kernel source: [Sbase25/android_kernel_samsung_sm7225](https://github.com/Sbase25/android_kernel_samsung_sm7225) (branch `lineage-24.0`).
- **CPU temperature:** `TW_CUSTOM_CPU_TEMP_PATH` now points to
  `thermal_zone35` (`cpuss-0-usr`). With the new kernel `thermal_zone17` is a
  modem sensor that cannot be read.
- **ADB sideload:** `init.recovery.usb.rc` now stops `adbd` in sideload mode.
  Before, `adbd` kept the USB endpoint and `minadbd` failed with
  `failed to write USB descriptors: No such process`.

## Device facts

| | |
|---|---|
| Model | SM-A526B |
| Codename | a52xq |
| Partition scheme | non-A/B, dedicated `recovery` partition |
| Recovery partition size | 81,788,928 bytes |
| Kernel | prebuilt (`prebuilt/Image.gz`, `dtb.img`, `dtbo.img`) |

## Install

From a custom recovery that already works (OrangeFox or TWRP):

- **Install** the zip, or flash the `.img` to the **Recovery** partition, or
- start **ADB Sideload** and run `adb sideload OrangeFox-R12.0-a52xq-fix.zip`.

Then reboot to recovery.

## Build

Needs Linux, about 60 GB free disk space and the usual AOSP build packages
(OpenJDK 11, `repo`, `lz4`, `rsync`, ...).

```bash
./build.sh            # source goes to ~/fox_12.1
./build.sh /path/fox  # or another folder
```

Output in `out/target/product/a52xq/`:

- `OrangeFox-R12.0-Unofficial-a52xq.img` – recovery image
- `OrangeFox-R12.0-Unofficial-a52xq.zip` – flashable update zip
- `OrangeFox-R12.0-Unofficial-a52xq-Odin.tar` – Odin package (AP slot, not tested)

## Credits

- Device tree: [itsaschoolbus-stuff/fox_device_samsung_a52xq](https://github.com/itsaschoolbus-stuff/fox_device_samsung_a52xq) (history kept in this repository)
- [OrangeFox Recovery](https://gitlab.com/OrangeFox) and [TeamWin Recovery Project](https://github.com/TeamWin)
