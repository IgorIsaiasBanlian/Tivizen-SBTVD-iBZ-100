<h1 align="center">Tivizen SBTVD iBZ-100</h1>

<p align="center">
  Hardware teardown, protocol documentation and an iPhone app rebuild for a Brazilian<br>
  digital TV dongle whose official app no longer exists.
</p>

<p align="center">
  <img src="docs/device.jpg" width="440" alt="Front and back of the Tivizen SBTVD iBZ-100, a small white dongle with a 30-pin Apple connector and a loop antenna">
</p>

The **iBZ-100** is a pocket TV receiver made in Korea by **iCube** and sold in Brazil from 2011. It plugs into the 30-pin
connector of an iPhone, iPod touch or iPad and receives free-to-air **1seg** television (ISDB-Tb, known in Brazil as SBTVD)
with no internet connection.

It was made for a single iOS app, *tivizen SBTVD Dongle*, published on the App Store by **Aprotech Co., Ltd.** That app was
removed and no copy is known to survive, which leaves the hardware unusable. This repository exists to change that.

**Contents:**
[Status](#status) ·
[How it works](#how-it-works) ·
[Hardware](#hardware) ·
[Protocols](#protocols) ·
[The lost app](#the-lost-iphone-app) ·
[The rebuild](#the-iphone-app-rebuild) ·
[Android apps](#android-apps) ·
[How to help](#how-to-help) ·
[Files](#repository-layout) ·
[License](#license)

## Status

| | Milestone |
|---|---|
| ✅ | Main chips identified, with photos and datasheets |
| ✅ | Two control protocols recovered from the Android app, byte by byte |
| ✅ | Tuner firmware recovered from the Android app |
| ✅ | iPhone app rebuilt for iOS 6 (armv7) and tested against a **simulated** dongle |
| ⏳ | First test of the rebuilt app on a real iPhone and a real iBZ-100 |
| ❓ | The MFi protocol string that the dongle announces to iOS |
| ❓ | Which of the recovered protocols is used over the 30-pin connector |
| ❌ | The original iPhone app (`.ipa`), still lost |

## How it works

```mermaid
flowchart LR
    A([Loop antenna]) -->|UHF signal| B["Siano SMS2130<br>1seg tuner and demodulator"]
    B -->|MPEG-TS| C["TI LM3S3634<br>microcontroller"]
    D["Apple authentication<br>coprocessor"] <--> C
    C <-->|30-pin connector| E["iPhone app<br>decodes and shows the video"]
```

- The **tuner** receives the UHF signal and demodulates it into an MPEG transport stream (MPEG-TS).
- The tuner has **no USB interface**, so the **microcontroller** has to sit between it and the iPhone. It takes commands
  from the app, controls the tuner and forwards the stream.
- The **authentication coprocessor** is what makes iOS accept the dongle as an MFi ("Made for iPhone") accessory.
- The stream reaches the phone demodulated but **still compressed**. The app has to decode H.264 video and AAC audio.

The links between the chips are inferred from the datasheets and the board. They have not been probed yet.

## Hardware

<p align="center">
  <img src="docs/board.jpg" width="820" alt="Front and back of the circuit board with eleven numbered components">
</p>

| # | Part | Marking | Role | Identification |
|:-:|---|---|---|---|
| 1 | **TI Stellaris LM3S3634** | `LM3S3634`<br>`IQR50A0SD`<br>`$9-0AP052H` | Main microcontroller | Confirmed |
| 2 | **Siano SMS2130** | `SMS2130` `A0`<br>`E4E217` `1220` | 1seg tuner and demodulator | Confirmed |
| 3 | **Apple authentication coprocessor 2.0B** | `2162` `AA067` `28M` | MFi authentication | Very likely: matches part 341S2162, also a 20-pin QFN |
| 4 | Texas Instruments, part unknown | `PAP` `TI18` `ZC6W` | Probably battery charging or power | Open |
| 5 | Crystal | `12.000` | Tuner clock, 12 MHz | Confirmed: the tune command carries the same value |
| 6 | Two-colour LED | `G` `R` on the board | Status light | Confirmed |
| 7 | Apple 30-pin connector | | Link to the iPhone | Confirmed |
| 8 | Micro-USB | | Charging. Data use unknown | Open |
| 9 | Battery connector | Cell: `JY 502030` | 3.7 V, 250 mAh, 0.925 Wh | Confirmed |
| 10 | Two rows of gold pads | | Probably factory test and programming | Open |
| 11 | 8-pin chip | Unreadable in the photos | | Open |

Board: `JBL-S-Rev.A1`. Date codes on the board (`1145`), the tuner (`1220`) and the battery (`120712`) suggest that this unit
was built in the second half of 2012.

<details>
<summary><b>LM3S3634 details</b></summary>

<br>

| Property | Value |
|---|---|
| Core | ARM Cortex-M3, 50 MHz |
| Memory | 128 KB flash, 32 KB SRAM |
| USB | 2.0 full speed (12 Mbps), device or host |
| Package | 64-pin LQFP |

How to read `IQR50A0SD`:

| Code | Meaning |
|---|---|
| `I` | Industrial temperature range, -40 °C to +85 °C |
| `QR` | 64-pin LQFP |
| `50` | 50 MHz |
| `A0` | Silicon revision A0 |
| `S` | Fully qualified and released to production |
| `D` | Internal tracking |

This chip most likely holds the dongle's own firmware, and with it the MFi protocol string this project is looking for. It has
a JTAG/SWD debug port. Whether the flash is read-protected is unknown.

[Full datasheet (PDF)](Stellaris%20LM3S3634%20Microcontroller%20Data%20Sheet.pdf)

</details>

<details>
<summary><b>SMS2130 details</b></summary>

<br>

| Property | Value |
|---|---|
| Standard | ISDB-T 1seg (Japan and South America) |
| Band | UHF, 470 to 862 MHz |
| Output | Demodulated MPEG-2 transport stream |
| Interfaces | SPI, SDIO, parallel bus, TS, I²C-like control. **No USB** |
| Package | 77-ball BGA, 5 × 5 × 0.92 mm |

The Android app loads its firmware (`isdbt_rio.inp`) into the tuner at start-up.

[Product overview (PDF)](Siano%20SMS2130%20-%20Product%20Overview.pdf) ·
[Specifications in Chinese (PDF)](Siano%20SMS2130%20-%20Chinese%20Specs.pdf)

</details>

<details>
<summary><b>Full-size photos</b></summary>

<br>

- Device: [front](Tivizen%20SBTVD%20iBZ-100%20-%20front.jpg) · [back](Tivizen%20SBTVD%20iBZ-100%20-%20back.jpg)
- Board: [front](Tivizen%20SBTVD%20iBZ-100%20-%20front%20board.jpg) · [back](Tivizen%20SBTVD%20iBZ-100%20-%20back%20board.jpg)
- Chips: [LM3S3634](LM3S3634%20-%20ARM%20Cortex-M3.jpg) · [SMS2130](SMS2130%20-%20ISDB-T%20Tuner.jpg) ·
  [authentication coprocessor](2162%20AA067%2028M.jpg) · [unknown TI part](PAP%20TI18%20ZC6W.jpg)
- [Battery](JY%20502030%20250mAh%203.7V%20-%20battery.jpg)

</details>

## Protocols

The Android app (`kr.co.icube.tivizen.OnesegPhoneUsb`) contains two complete protocols for talking to Tivizen receivers.
Everything below comes from its decompiled code.

| | **TVNB** | **Siano host protocol** |
|---|---|---|
| Talks to | The dongle's microcontroller | The tuner itself |
| Byte order | Big-endian | Little-endian |
| Android source | `com.valups.protocol.udp` | `com.valups.protocol.siano` |
| Reference here | [`tvnb.h`](TivizenIOS/Core/tvnb.h) | [`sms.h`](TivizenIOS/Core/sms.h) |

TVNB is the better candidate for the iBZ-100, because its microcontroller sits between the iPhone and the tuner.

**Channel frequency**, from the native library `libbrengine.so`:

```
frequency (Hz) = 473143000 + 6000000 × (channel − 14)
```

<details>
<summary><b>TVNB: frames and start-up sequence</b></summary>

<br>

Every packet travels inside a UDP-like frame:

```
u16 source port | u16 destination port | u16 length, including these 8 bytes | u16 zero | packet
```

Requests and responses share one layout. The last byte makes the sum of the whole packet zero (mod 256).

```
u8 type | u8 version | u16 command | u16 parameter or result | u16 payload size | payload | u8 checksum
```

| Step | Command | Notes |
|---|---|---|
| 1 | `0x1E` open session | Parameter 1 |
| 2 | `0x28` get device info | Name, serial number, firmware and hardware versions |
| 3 | `0xC9` download microcode | 240-byte blocks, numbered from 1 |
| 4 | `0x64` scan 1seg channel | Payload: frequency in Hz |
| 5 | `0x6E` select 1seg channel | Payload: frequency in Hz |
| 6 | `0x6F` stop streaming | Before changing channel |
| 7 | `0x1F` close session | |

Packet types: `0x1F` request, `0x3F` response, `0x4F` announcement, `0x5F` heartbeat, `0xAF` TV data, `0xBF` TV data with
signal quality and battery level.

Example, open session: `24 4C 24 4C 00 11 00 00 1F 11 00 1E 00 01 00 00 B1`

</details>

<details>
<summary><b>Siano: messages and start-up sequence</b></summary>

<br>

```
u16 message type | u8 source | u8 destination | u16 length, including this header | u16 flags | payload
```

| Step | Message | Notes |
|---|---|---|
| 1 | `0x29C` get version | If the answer starts with `Rio`, the tuner has no firmware yet |
| 2 | `0x242` init device | |
| 3 | `0x294` download data | 240-byte blocks |
| 4 | `0x296` check data | |
| 5 | `0x298` start firmware | |
| 6 | `0x242` init device | Again, now with the firmware running |
| 7 | `0x308` tune ISDB-T | Frequency, bandwidth code 2, crystal 12000000 |
| 8 | `0x33B` signal found or `0x33C` no signal | Sent by the tuner |
| 9 | `0x2BB` data | MPEG-TS packets |

Firmware file `isdbt_rio.inp`: `u32 signature | u32 size | u32 load address`, then the data (89,800 bytes, loaded at
`0x40260`).

</details>

## The lost iPhone app

| Property | Value |
|---|---|
| Name | tivizen SBTVD Dongle |
| Publisher | Aprotech Co., Ltd. |
| App Store ID | `419861284` |
| Bundle ID | `com.valups.1seg-b` (as it appears in a catalogue address) |
| Versions | 2.01 (23 Feb 2011) to 3.08 (24 May 2014) |
| Needs | iOS 4.3 or later, according to its description |
| Made for | iPhone 3GS, 4 and 4S; iPod touch 3rd and 4th gen; iPad, iPad 2 and 3rd gen |

It offered channel scanning, a programme guide and, from version 3.00, recording and captions. It could also **update the
receiver's firmware**, so a copy of the app may contain the microcontroller firmware as well.

> [!IMPORTANT]
> **Did you ever install this app?** A copy may still exist in an old iTunes library (`Mobile Applications` folder, file
> `tivizen SBTVD Dongle 3.08.ipa` or similar), in your App Store purchase history, or on an old device that still has it.
> Please [open an issue](https://github.com/IgorIsaiasBanlian/Tivizen-SBTVD-iBZ-100/issues). Even the app's `Info.plist`
> alone would solve the biggest open question here.

## The iPhone app rebuild

[`TivizenIOS/`](TivizenIOS) is a new app written from scratch in C and Objective-C, based on the protocols above.

> [!WARNING]
> Version 0.2 has only been tested against a simulated dongle. It has not been confirmed on a real iPhone or a real iBZ-100.

**Requirements:** an armv7 device such as the iPhone 4S, iOS 6.0 or later, and a jailbreak.

1. Copy [`Tivizen.deb`](Tivizen.deb) to the device and install it with iFile, or install it over SSH.
   [`Tivizen.ipa`](Tivizen.ipa) is the same app for AppSync users.
2. **Without the dongle**, open *Mais > Modo demonstração*, scan and pick a channel. You should see colour bars and hear
   beeps. This checks the app, video and sound on your device.
3. Leave demo mode, plug in the dongle and tap *Buscar canais*.

The app tries both protocols, plus a variant of TVNB without frames, and tries to read the missing MFi string from iOS itself.
If something fails, *Mais > Diagnóstico* and *Mais > Log* show what happened.

Build instructions, tests and tools are in the [app's README](TivizenIOS/README.md) (in Portuguese).

## Android apps

| | Brazilian 1seg app | EyeTV Tivizen |
|---|---|---|
| File | `kr.co.icube.tivizen.OnesegPhoneUsb_…apk` | `tivizen SBTVD Dongle.apk` |
| Package | `kr.co.icube.tivizen.OnesegPhoneUsb` | `com.elgato.eyetv.tivizen` |
| Version | 1.0.6073 (2015) | 1.0.1 (2012) |
| Signed by | icube Corp., Seoul | Elgato Systems, Germany |
| For | Brazilian 1seg receivers over USB | Elgato's European Wi-Fi Tivizen |

> [!NOTE]
> Despite its file name, `tivizen SBTVD Dongle.apk` is **not** the Brazilian app. The useful one for the iBZ-100 is
> `kr.co.icube.tivizen.OnesegPhoneUsb`, the source of the protocols, the firmware and the channel formula.

Each APK comes with a folder of the same name, decompiled with apktool 3.0.2.

<details>
<summary><b>SHA-256 checksums</b></summary>

```
0627d38f0293dac310a4d59bda54c85d451d43376d5154923cb7e64505638aa9  kr.co.icube.tivizen.OnesegPhoneUsb_1.0.6073_apkgk.com.apk
6c5b85a215c216e8993b5979a27e368071fb01373e1dba8a4775e70bc89efb2f  tivizen SBTVD Dongle.apk
```

</details>

## How to help

Portuguese and English are both welcome in the [issues](https://github.com/IgorIsaiasBanlian/Tivizen-SBTVD-iBZ-100/issues).

- **You have the original `.ipa`**, or a device with the app installed. This is the most valuable thing you could share.
- **You have an iBZ-100 and a jailbroken device.** Try the rebuild and post the text from *Mais > Diagnóstico*, plus `log.txt`
  and `captura.bin` from `/var/mobile/Documents/Tivizen`.
- **You have an iBZ-100 and a computer.** Connect the micro-USB port and report whether a USB device appears (`lsusb` on
  Linux, System Information on a Mac). The vendor and product IDs would be new information.
- **You know hardware.** Trace the gold pads (10), or identify chips 4 and 11.

## Repository layout

| Path | Contents |
|---|---|
| [`TivizenIOS/`](TivizenIOS) | iPhone app: source, tests, tools and built packages |
| `Tivizen.deb`, `Tivizen.ipa` | The same packages, for direct download |
| `kr.co.icube.tivizen…apk` and folder | Brazilian Android app, original and decompiled |
| `tivizen SBTVD Dongle.apk` and folder | Elgato EyeTV Tivizen app, original and decompiled |
| `*.jpg` | Full-size photos of the device, board, chips and battery |
| `*.pdf` | Datasheets for the LM3S3634 and SMS2130 |
| `docs/` | Images used on this page |

## License

The original work in this repository (photos, notes and the rebuilt app's own code) is dedicated to the public domain under
[CC0 1.0](LICENSE).

That does not cover third-party material, which belongs to its respective owners and is kept here for preservation,
interoperability and repair: the Android apps and their decompiled code, the datasheets, the tuner firmware, and the logo and
icon reused in the rebuilt app.

This is an independent project, not affiliated with iCube, Valups, Aprotech, Elgato, Geniatech, Siano, Texas Instruments or
Apple.

## References

- [tivizen SBTVD Dongle on AppPure](https://iphone.apkpure.com/app/tivizen-sbtvd-dongle/com.valups.1seg-b): version history and
  requirements
- [tivizen SBTVD Dongle on AppAdvice](https://appadvice.com/app/tivizen-sbtvd-dongle/419861284): publisher and App Store ID
- [Mac Minds review, May 2011](https://macminds.com.br/?p=4886) (in Portuguese): how the dongle and the original app behaved
- [Tivizen SBTVD quick guide](https://manualslib.mx/manual/550583/Tivizen-Sbtvd.html): the official manual
- [Apple Authentication Coprocessor versions](https://wiki.blueovallabs.com/wiki/Apple_Authentication_Coprocessor): part 341S2162
