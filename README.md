# OrangeFox Recovery R12.0 for the Samsung Galaxy A52 5G (a52xq)

OrangeFox device tree and build script for the **Samsung Galaxy A52 5G**
(`SM-A526B`, codename `a52xq`, Snapdragon 750G / `lito`).

Built images are on the [Releases](../../releases) page.

## Device facts

| | |
|---|---|
| Model | SM-A526B |
| Codename | a52xq |
| Partition scheme | non-A/B, dedicated `recovery` partition |
| Recovery partition size | 81,788,928 bytes |
| Kernel | prebuilt (`prebuilt/Image.gz`, `dtb.img`, `dtbo.img`) |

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
- `OrangeFox-R12.0-Unofficial-a52xq-Odin.tar` – Odin package (AP slot)

## Flash with Odin

1. The bootloader must be unlocked.
2. Turn the phone off. Hold Volume Up + Volume Down and plug in USB. Press Volume Up for Download mode.
3. In Odin, put the `-Odin.tar` in **AP**. Turn **Auto Reboot** off. Press Start.
4. After PASS: hold Volume Down + Power until the screen goes off, then switch at once to Volume Up + Power to boot into OrangeFox.

Booting into Android first can make the stock firmware restore the stock recovery.

## Credits

- Device tree: [itsaschoolbus-stuff/fox_device_samsung_a52xq](https://github.com/itsaschoolbus-stuff/fox_device_samsung_a52xq) (history kept in this repository)
- [OrangeFox Recovery](https://gitlab.com/OrangeFox) and [TeamWin Recovery Project](https://github.com/TeamWin)
