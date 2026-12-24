<div align="center">

![UV-5RH Pro CHIRP driver: unofficial CHIRP driver for the Baofeng UV-5RH Pro, shown with a summary of the radio tests on firmware v1_0_10](docs/assets/banner.png)

**An unofficial [CHIRP](https://chirpmyradio.com) driver module for the Baofeng UV-5RH Pro and UV-5RH Pro GPS, for Windows 11 and Fedora Linux. It builds on the community driver in CHIRP issue #11669, checks its memory map against the vendor's own programming software, and treats the radio as read-only until each step has been proven.**

[![Driver](https://img.shields.io/badge/driver-4.0.1--nt.3-1F5FBF)](#-project-status)
[![Status](https://img.shields.io/badge/status-core%20tests%20passed-yellowgreen)](#-project-status)
[![Download](https://img.shields.io/badge/download-verified-brightgreen)](#-validated-configuration)
[![Upload](https://img.shields.io/badge/upload-add%20%26%20delete%20verified%20(Zones%201--3)-brightgreen)](#-validated-configuration)
[![Settings upload](https://img.shields.io/badge/settings%20upload-one%20setting%20verified-brightgreen)](#%EF%B8%8F-roadmap)
[![CHIRP](https://img.shields.io/badge/CHIRP--next-load%20module-00897B)](#-installation)
[![Windows 11](https://img.shields.io/badge/Windows%2011-tested-brightgreen?logo=windows&logoColor=white)](#-windows-11)
[![Fedora](https://img.shields.io/badge/Fedora-planned-lightgrey?logo=fedora&logoColor=white)](#-fedora-linux)
[![Radio](https://img.shields.io/badge/radio-UV--5RH%20Pro-F5813A)](#-validated-configuration)
[![Licence](https://img.shields.io/badge/licence-GPL%20v2%2B-blue)](#-licence)

Maintained by **[NeumannTechTips](https://github.com/NeumannTechTips)** &middot; Started: 19 December 2026 &middot; Firmware under test: v1_0_10

`#Baofeng` `#UV5RHPro` `#CHIRP` `#HamRadio` `#AmateurRadio` `#UHFCB` `#Windows11` `#Fedora` `#Linux` `#CH340` `#NeumannTechTips`

</div>

---

> ⚠️ **This is an unofficial, community-built driver.** It is not affiliated with, endorsed by, or supported by Baofeng or by the CHIRP project.

---

## 📖 Table of contents

- [Project status](#-project-status)
- [At a glance](#-at-a-glance)
- [Why this driver exists](#-why-this-driver-exists)
- [Validated configuration](#-validated-configuration)
- [Before you start](#-before-you-start)
- [Installation](#-installation)
- [Using the driver](#-using-the-driver)
- [How the driver works](#%EF%B8%8F-how-the-driver-works)
- [Memory map](#%EF%B8%8F-memory-map)
- [Safety](#%EF%B8%8F-safety)
- [Troubleshooting](#-troubleshooting)
- [Roadmap](#%EF%B8%8F-roadmap)
- [Reference architecture](#-reference-architecture)
- [Repository map](#%EF%B8%8F-repository-map)
- [Credits](#-credits)
- [Sources](#-sources)
- [Disclaimer](#-disclaimer)
- [Licence](#-licence)

---

## 🚦 Project status

**Driver 4.0.1-nt.3: every planned test on firmware v1_0_10 has passed (19 December 2026).** Reading the radio works and matches the vendor software byte for byte. Adding a channel and deleting it again (in Zones 1, 2 and 3), renaming a channel and changing one radio setting from CHIRP all work, including three changes sent in one upload. Each was confirmed by reading the radio back with the vendor software, and the channel tests were also checked on the radio itself. Zones 4 to 10 and larger edits have not yet been tried.

| Area | State |
|---|---|
| 📥 Download from the radio | ✅ Verified |
| ➕ Add a channel and upload | ✅ Verified |
| ➖ Delete a channel and upload | ✅ Verified |
| ✈️ Airband channels shown as AM | ✅ Verified on the radio |
| ⚙️ Change a setting and upload | ✅ Verified (backlight time) |
| 🗂️ Add and delete a channel in Zones 2 and 3 | ✅ Verified |
| 🔀 Several changes in one upload | ✅ Verified (three changes) |
| 🗂️ Edit channels in Zones 4 to 10 | 🧪 Not yet tested |
| 🐧 Fedora Linux | ⏸️ Deferred |

> 💡 **What "core tests passed" means here.** Each result in this README comes from a recorded test on one radio, one or a few changes at a time. It is not a release: Zones 4 to 10, larger edits, Fedora and other firmware versions are untested, and a different firmware version can behave differently, as the first upload test on v1_0_10 showed.

---

## 📋 At a glance

| | |
|---|---|
| 📻 **Radio** | Baofeng UV-5RH Pro and UV-5RH Pro GPS. The radio identifies itself as `BF-5RH` |
| 🏷️ **CHIRP model** | Vendor `Baofeng`, model `BF-5RH-Pro` |
| 💻 **Host platforms** | Windows 11 and Fedora Linux, with CHIRP-next |
| 🔌 **Cable** | USB programming cable with a WCH CH340 USB-serial chip and a Kenwood-style two-pin plug |
| 🧬 **Driver lineage** | Community driver v4.0.1 from CHIRP issue #11669, with three fixes from this repository (version string 4.0.1-nt.3) |
| 🚫 **Support status** | Not part of CHIRP, and not supported by Baofeng or the CHIRP project |

---

## 🎯 Why this driver exists

The official CHIRP builds do not list the UV-5RH Pro. The model alias map in CHIRP-next 20261211 names the UV-5RH Pro Max and the BF-5RH, but not this radio, so CHIRP cannot program it. Baofeng's own programming software (CPS) runs on Windows only.

Several people have written a driver for this radio in CHIRP issue #11669. Version 4.0.1 was hardware-tested on firmware v2_0_09 and hardware v1_0_4. A later adaptation of it, 5.1.0 (attachment 16133, November 2026), is aimed at the UV-5RM Plus GPS and refuses any radio not on firmware v2_0_09, so it does not apply to the v1_0_10 radio tested here. This repository takes that driver, tests it on firmware v1_0_10 one step at a time, and records what it finds so that the result can go back to the CHIRP project.

> 💡 **The working rule is read before write.** Saved images are opened first, then the radio is read. Nothing is uploaded to a radio until downloads match the CPS byte for byte, and every upload is checked by reading the radio back with the CPS.

---

## ✅ Validated configuration

| Component | State | Detail |
|---|---|---|
| 📟 Radio firmware | ℹ️ v1_0_10 | Hardware v1_0_0 |
| 🖥️ Vendor software | ℹ️ Baofeng CPS 1.12 | The reference for every check |
| 🗺️ Memory map | ✅ Checked | Channel records, zone table and settings offsets agree with a CPS 1.12 codeplug from this radio |
| 📂 Offline image in CHIRP | ✅ Passed | Windows 11, CHIRP-next 20261218: all channels in Zones 1 and 2 match the CPS, and the Settings tab reports firmware v1_0_10 |
| 📥 Download from radio | ✅ Passed | Windows 11, COM8: the 45,056-byte download matches a CPS 1.12 read of the same radio in every byte except the last-programmed time stamp |
| ❌ Upload, first attempt (4.0.1) | ❌ Failed | The transfer completed, but the radio dropped five channels from Zone 1 because the driver packed the zone list. The radio was restored with the CPS and checked by read-back |
| ➕ Upload, add one channel (4.0.1-nt.2) | ✅ Passed | One new channel in Zone 1. A CPS read-back matches the uploaded image in every byte except the last-programmed time stamp |
| ➖ Upload, delete that channel (4.0.1-nt.2) | ✅ Passed | Zone 1 returned to its original channel layout. Two bytes differed from the pre-test state: the zone's count byte (5 from the CPS, 11 from the driver; the radio shows all channels either way) and a leftover scan-skip bit on the empty slot, which led to the 4.0.1-nt.3 fix |
| ⚙️ Upload, one setting (4.0.1-nt.3) | ✅ Passed | Backlight time changed from 30 to 29 seconds: one byte at 0x7988. A CPS read-back matches the uploaded image in every byte except the last-programmed time stamp |
| 🗂️ Upload, add and delete in Zone 2 (4.0.1-nt.3) | ✅ Passed | One channel added at the end of Zone 2, then deleted. Each CPS read-back matches the uploaded image except the last-programmed time stamp. Only Zone 2's list changed; Zones 1 and 3 were untouched. After the delete the radio matched its pre-test state, scan-skip bit included |
| 🔀 Upload, three changes at once (4.0.1-nt.3) | ✅ Passed | One upload added a channel at the end of Zone 3, renamed a Zone 1 channel and changed backlight time from 29 to 30 seconds. The CPS read-back matched the uploaded image except the last-programmed time stamp, and only those records, their bitmap bits and Zone 3's list changed. A second upload deleted the channel and restored the name; the radio then matched its pre-test state apart from the intended backlight time |
| ✈️ Airband channels | ✅ Passed | Shown as AM from 4.0.1-nt.1. The radio switches to AM by itself from 108 to 136 MHz and stores no AM flag; confirmed on the radio with a real airband channel |
| 🐧 Fedora Linux | ⏸️ Deferred | Planned for a later session |

| Firmware | Hardware | Download | Upload | Tested by |
|---|---|---|---|---|
| v2_0_09 | v1_0_4 | ✅ Yes | ✅ Yes | 👥 Community, per issue #11669 |
| v1_0_10 | v1_0_0 | ✅ Yes | ✅ Add, delete and rename in Zones 1 to 3, one setting, and three changes in one upload, with 4.0.1-nt.2 or later. ❌ Failed with 4.0.1 | 🔬 This repository |

> ⚠️ **Upload on firmware v1_0_10 needs version 4.0.1-nt.2 or later.** The original v4.0.1 zone rebuild removed channels from a zone on this firmware. Zones 4 to 10 and larger edits are not yet tested. Keep a CPS backup before every upload. These tables change only after a test has been run and recorded.

---

## 🧰 Before you start

You need the radio, a CH340 programming cable, a computer with Windows 11 or Fedora Linux, and CHIRP-next. On Windows, keep the Baofeng CPS installed: it is the reference every CHIRP result is checked against, and your recovery route if anything goes wrong.

> ⚠️ **Only one program can hold the serial port.** Close the Baofeng CPS before a CHIRP download, and close CHIRP before you use the CPS.

> 💾 **Back up first.** Save a full backup with the CPS before you use this driver: **Read from radio**, then **File, Save**. Keep the `.xlc` file somewhere private.

---

## 🔧 Installation

### 🪟 Windows 11

1. Install CHIRP-next from the [official download page](https://chirpmyradio.com/projects/chirp/wiki/Download).
2. Plug in the cable. If Windows does not install a driver for it, install the WCH CH340 driver. The cable then appears in Device Manager under **Ports (COM & LPT)**, for example as `COM8`.
3. Download `src/baofeng_bf5rhpro.py` from this repository.
4. In CHIRP, choose **Help, Developer Mode**, then restart CHIRP.
5. Choose **File, Load Module** and select `baofeng_bf5rhpro.py`.

> 💡 **CHIRP does not keep a loaded module.** Repeat step 5 each time you start CHIRP.

### 🐧 Fedora Linux

1. Install CHIRP-next from the [official download page](https://chirpmyradio.com/projects/chirp/wiki/Download), either as the Python wheel with `pipx` or as the AppImage.
2. Plug in the cable. The kernel's `ch341` driver handles it, and it appears as `/dev/ttyUSB0`:

   ```bash
   ls -l /dev/ttyUSB*
   ```

3. Give your account access to serial ports, then log out and back in:

   ```bash
   sudo usermod -aG dialout "$USER"
   ```

4. Load the module as in steps 4 and 5 for Windows.

> ⏸️ **Not yet tested on Fedora.** These steps follow the standard CHIRP and kernel documentation; this repository has not yet run them.

---

## 📡 Using the driver

### 📂 Open a saved image (no radio needed)

**File, Open**, then choose a CHIRP `.img` file. This is the safest first test, because nothing talks to the radio.

### 📥 Download from the radio

1. Close the Baofeng CPS.
2. Turn the radio off, push the cable plug fully home, then turn the radio on.
3. Choose **Radio, Download from radio**, then vendor `Baofeng`, model `BF-5RH-Pro`, and your port.
4. Save the result straight away with **File, Save As**.

### 📤 Upload to the radio

1. Save a CPS backup first.
2. Make one change at a time in CHIRP.
3. Choose **Radio, Upload to radio**.
4. Read the radio back with the CPS and check the change.

> ⚠️ **A power-on password locks out the computer after an upload.** The radio restarts at the end of an upload. If a power-on password is set, it waits at the password prompt and does not answer the CPS or CHIRP until the password is entered.

### 🗂️ Rows and zones

The radio stores 640 channel slots in ten zones of 64. CHIRP rows map onto zones in fixed blocks:

| CHIRP rows | Radio zone |
|---|---|
| 1 to 64 | 1️⃣ Zone 1 |
| 65 to 128 | 2️⃣ Zone 2 |
| 129 to 192 | 3️⃣ Zone 3 |
| ... | ... |
| 577 to 640 | 🔟 Zone 10 |

Within a zone, CHIRP row 22 is channel position 22 on the radio. Empty rows stay as gaps, as they do in the CPS.

### 🖼️ Boot picture (vendor software only)

The driver does not change the power-on picture. Use the CPS instead. This was confirmed on the radio on firmware v1_0_10 (19 December 2026):

1. Save the picture as a 24-bit BMP of 160 x 128 pixels. The CPS accepts BMP files only.
2. In the CPS, choose **Tools, Boot Picture** and write it to the radio.
3. Set **Power On Face** to **Picture**, then write the settings to the radio. If it is left on **Voltage** or **Character**, the radio stores the picture but does not show it.

> 💡 Power On Face is the byte at `0x79A5` in the settings block (Picture 0, Voltage 2). The driver lists it in the Settings tab as **Power-on Display**, but changing it from CHIRP has not been tested on firmware v1_0_10, and CHIRP cannot send the picture itself.

---

## ⚙️ How the driver works

The driver wakes the radio, enters programming mode, checks the model ID, then transfers the memory in eleven 4 KiB blocks.

| Step | What happens |
|---|---|
| 1️⃣ Wake-up | Sends the `T_Info` wake-up at 19,200 baud, and retries at 115,200 baud |
| 2️⃣ Programming mode | Sends `PROGRAM` with a random XOR seed. Every later block is XOR-coded with that seed |
| 3️⃣ Identification | Sends the password and `INFORMATION`, then checks the model ID. Only `BF-5RH` and `BF-K6` are accepted |
| 4️⃣ Transfer | Reads, or writes, eleven blocks of 4,096 bytes: 45,056 bytes in total |
| 5️⃣ End | Sends `END`, and the radio restarts into normal operation |

A CHIRP image is the radio's 45,056 bytes followed by a short block of CHIRP metadata. A CPS `.xlc` file holds the same 45,056 bytes at its start, padded to 128 KiB. That shared layout is what makes a byte-for-byte comparison between the two possible.

---

## 🗺️ Memory map

Offsets are from the start of the radio image, as defined in the driver. The channel, zone and settings regions were checked against a CPS 1.12 codeplug from a radio on firmware v1_0_10.

| Offset | Contents |
|---|---|
| 🏷️ `0x0050` | Firmware and hardware version strings, and the last-programmed stamp |
| 📻 `0x0080` | 640 channel records of 48 bytes: receive and transmit frequency, tones, power, bandwidth, flags and a 16-character name |
| ⚙️ `0x7980` | Radio settings. `0x79A5` holds the power-on display: picture, character or voltage |
| 🔘 `0x79B0` | PF1 and PF2 side-key functions, short and long press |
| 🔑 `0x79C0` | Power-on password, programming password and power-on message |
| 🧮 `0x7A20` | Bitmap of empty channel slots |
| 🔢 `0x7A80` | Zone count |
| 🗂️ `0x7A90` | Ten zone records of 152 bytes: a positional slot list and a 16-character zone name |
| 📶 `0x8102` | Scan frequency range |
| 🔍 `0x8180` | Scan menu settings |
| ⏭️ `0x81A0` | Scan-skip bitmap |
| ☎️ `0x8200` | DTMF settings, including the radio's own DTMF ID |
| 🛰️ `0x9E00` | APRS callsigns and SSIDs |
| 👥 `0xA010` | 80 contacts |

---

## 🛡️ Safety

> 🚫 **Never share a radio image.** An image contains your power-on password, your DTMF ID, your APRS callsign and your contacts. Never attach an image or an `.xlc` file to a public issue, and never commit one to a repository. This repository's [`.gitignore`](.gitignore) blocks `*.img`, `*.xlc` and `*.dat` for that reason.

| Rule | Why |
|---|---|
| 💾 **Back up first** | Save an image before every upload, and keep your CPS backup |
| 🔒 **Check the transmit lock** | Keep **Launch Banned** on for every channel you must not transmit on. In Australia that includes UHF CB channels 22 and 23, which are for telemetry only, channels 61 to 63, which are reserved, and every airband channel |
| 🔍 **Verify every upload** | Read the radio back with the CPS and compare it with what you sent |
| 🛟 **Recover with the CPS** | If the radio misbehaves after an upload, write your CPS backup back with the CPS |

---

## 🩺 Troubleshooting

### ❗ `Radio Mismatch: expected BF-5RH or BF-K6`

The radio answered with a model ID the driver does not accept. Note the ID in the message and open an issue in this repository, without attaching any image. Do not edit the check to force a match: a different ID can mean a different memory layout.

### 🔐 `Access is denied` on the COM port (Windows)

Another program holds the port. Close the Baofeng CPS and any other serial tool, then try again.

### 🐧 `Permission denied: '/dev/ttyUSB0'` (Fedora)

Your account is not yet in the `dialout` group, or you have not logged out since joining it:

```bash
id -nG | tr ' ' '\n' | grep -x dialout || echo "not in the dialout group"
```

### 🔁 The radio wakes up but does not enter programming mode

Seen with a CH343 cable (USB `1a86:55d3`) on firmware v2_0_09 / hardware v1_0_4: the radio answered the wake-up but not the next message at 115200 baud, and the vendor CPS failed too. The driver now retries at slightly lower rates by itself (113600 baud worked). In that mode it reads the radio twice and verifies every upload, so both take longer. If it reports that the radio could not be read reliably, use another cable.

### 📵 The radio does not answer

Turn the radio off and on, push the plug fully home, and check that the port selected in CHIRP is the cable's port. A two-pin plug that is not fully seated is a common cause. Straight after an upload, check that the radio is not waiting at a power-on password prompt.

### 🔎 `BF-5RH-Pro` is not in the model list

The module is not loaded, or CHIRP has restarted since. Load it again with **File, Load Module**.

---

## 🛣️ Roadmap

| Stage | Scope | State |
|---|---|---|
| 1 | Import community driver v4.0.1, with credits | ✅ Done |
| 2 | Check the memory map offline against a CPS 1.12 codeplug | ✅ Done |
| 3 | Open an offline image in CHIRP on Windows 11 and compare every channel with the CPS | ✅ Done |
| 4 | Download from a radio on firmware v1_0_10 and compare the bytes with a CPS read | ✅ Done |
| 5 | Show airband channels as AM | ✅ Done |
| 6 | Upload one channel change at a time, with a CPS backup and read-back each time | ✅ Done: zone-list fault found and fixed; adding and deleting one channel passed in Zones 1 and 2 |
| 7 | Upload a settings change and an edit in another zone | ✅ Done: one settings change, a Zone 2 add and delete, and a three-change upload with a Zone 3 add passed |
| 8 | Repeat stages 3 and 4 on Fedora Linux | ⏸️ Deferred |
| 9 | Offer the results back to CHIRP issue #11669 | 📋 Planned |

---

## 📐 Reference architecture

[![Reference architecture for the Baofeng UV-5RH Pro CHIRP driver, showing five layers: host platforms, link and radio, the radio memory image, validation against the vendor software, and source and distribution](baofeng-5rh-pro-chirp-architecture.png)](baofeng-5rh-pro-chirp-architecture.png)

*Seventeen numbered objects in five layers. Source: [`baofeng-5rh-pro-chirp-architecture.drawio`](baofeng-5rh-pro-chirp-architecture.drawio).*

The top row is the runtime path, read left to right: CHIRP loads the driver, the driver talks to the serial port, and the cable carries the clone protocol to the radio. The middle band is the radio's memory image, split into the regions in the [memory map](#%EF%B8%8F-memory-map). The bottom row is design time: the CPS is the reference that every driver result is checked against, and the community issue is where the driver came from.

Every object carries a numbered badge, and the badge and border colour show its class. Data stores are drawn as cylinders. A dashed outline marks something outside this project's control, such as the CHIRP issue, or something that must stay private, such as your backups. A solid line is runtime data flow. A dashed line is design-time governance: validation and publishing.

| File | Use |
|---|---|
| 🖼️ `baofeng-5rh-pro-chirp-architecture.png` | Viewing, and the version embedded above |
| 📏 `baofeng-5rh-pro-chirp-architecture.svg` | Printing and scaling without quality loss |
| ✏️ `baofeng-5rh-pro-chirp-architecture.drawio` | Editing in [diagrams.net](https://app.diagrams.net), the draw.io desktop app or the VS Code extension |

---

## 🗂️ Repository map

| Path | Contents | State |
|---|---|---|
| `src/baofeng_bf5rhpro.py` | The CHIRP driver module, 4.0.1-nt.3 | ✅ Core tests passed |
| `CHANGELOG.md` | Every change to the driver and every recorded test | ✅ Current |
| `README.md` | This guide | ✅ Current |
| `LICENSE` | GNU GPL, version 2 | ✅ Final |
| `.gitignore` | Keeps radio images out of the repository | ✅ Final |
| `docs/assets/` | Banner image, its SVG and the script that generates it | ✅ Built |
| `baofeng-5rh-pro-chirp-architecture.*` | Reference architecture: draw.io source, PNG and SVG | ✅ Built |
| `tests/` | Automated tests in the CHIRP test format | 📋 Planned |

> 🚫 **Never committed:** radio images, CPS `.xlc` files, passwords, DTMF IDs, contacts or any other data read from a real radio.

---

## 🙏 Credits

This driver is the work of several people in [CHIRP issue #11669](https://www.chirpmyradio.com/issues/11669), as recorded in the driver's file header:

| Contributor | Contribution |
|---|---|
| 👤 Mike Iacovacci | The original driver: memory map, settings and channel logic |
| 👤 Jonathan Deeds | An earlier version, issue attachment 13931 |
| 👤 "unit m" | The patch for firmware v2_0_09 and hardware v1_0_4, whose handshake code v4.0.1 builds on |
| 👤 Devin Howe (KB7YZA) | Version 4.0.1: zone table, settings tab and settings fixes, hardware-tested. The header records that its code was written by Claude, an AI assistant made by Anthropic, under his direction |

**What this repository takes from issue #11669.** Only the driver file. `src/baofeng_bf5rhpro.py` starts from the v4.0.1 file attached to the issue, and nearly all of its code comes from there. This repository has made three small fixes, each dated in the file header and listed in the [changelog](CHANGELOG.md): airband channels shown as AM, zone lists written in the CPS positional layout, and the scan-skip bit set when a channel is deleted. It is licensed under the GNU GPL, version 2 or later, and its header carries the authors' copyright and credit notices, which the licence requires us to keep. No other file from the issue, such as its test images or helper scripts, is included in this repository or was used in the tests recorded here.

---

## 📚 Sources

| Source | What it supports |
|---|---|
| 🔗 [CHIRP issue #11669](https://www.chirpmyradio.com/issues/11669), CHIRP project | The community driver, its version history and the firmware it was tested on |
| 🔗 [CHIRP download page](https://chirpmyradio.com/projects/chirp/wiki/Download), CHIRP project | CHIRP-next builds for Windows and Linux |
| 📄 `model_alias_map.yaml` in CHIRP-next 20261211 | The absence of the UV-5RH Pro from the official model list |
| 🖥️ Baofeng CPS 1.12 and a codeplug from a radio on firmware v1_0_10 | The memory map check and every read-back comparison |

Observations attributed to this repository come from work done on 19 December 2026 and are recorded in [Validated configuration](#-validated-configuration).

---

## 📜 Disclaimer

This is an unofficial driver. It is not endorsed by Baofeng or by the CHIRP project, and it carries no warranty. Programming a radio with the wrong data can leave it unusable until it is reprogrammed, and transmitting on a frequency you are not licensed for can be an offence. You are responsible for what your radio transmits.

This is general information, not professional advice, and the views here are the author's own and not those of any employer or client.

Full version: [DISCLAIMER.md](https://github.com/NeumannTechTips/neumanntechtips-resources/blob/main/DISCLAIMER.md)

---

## 📄 Licence

The driver in `src/` is released under the GNU General Public License, version 2 or, at your option, any later version, as its file header states. The rest of this repository is released under the same licence; see [LICENSE](LICENSE). Baofeng and CHIRP are the names of their respective owners.

---

<div align="center">

**Unofficial community radio driver &middot; [NeumannTechTips](https://github.com/NeumannTechTips)**

</div>
