<<<<<<< HEAD
# Ismallinux OS (ServerProt Edition)

A lightweight, privacy-focused custom Android GSI (ARM64) featuring custom **Ismallinux** boot graphics, built-in **ServerProt** system-level ad/tracker blocking, and emergency USB recovery tools.

## Features
- **Custom Boot Screen:** Clean white/dark splash with *Ismallinux*, *Powered by Android*, and *Secured by ServerProt*.
- **ServerProt Security Shield:** System-wide hosts-level protection against malicious domains, trackers, and intrusive ads.
- **Emergency Recovery Suite (`tools/`):**
  - `bootfs`: Forces an unresponsive or booted device into Fastboot/Bootloader mode via USB.
  - `rsfb reboot`: Performs an immediate emergency reboot from Fastboot or ADB.
  - `bootrootsoot`: Interactive CLI recovery menu to flash or restore the OS.

## Hardware Recovery (If device won't power on)
1. Hold **Power + Volume Up** simultaneously for 10 seconds.
2. When the device vibrates or shows the splash screen, release **Power** while keeping **Volume Up** held to enter Recovery / Bootloader mode.
3. Connect via USB to a PC/Linux machine and run `./tools/bootrootsoot`.

## Installation (Fastboot)
```bash
./tools/bootfs
fastboot reboot fastboot
fastboot erase system
fastboot flash system IsmallinuxOS-1.0-ServerProt.img
fastboot -w
./tools/rsfb reboot
```
=======
# new-phone-os-powered-by-android-
oh if you want you can do dualbooting with linux or windows or macos because  thers the versione of phones and the computers so  file format .img and file format .iso oh and visit please the release because ther wher is the iso and img ok.
>>>>>>> 9537aaa20f5c3ad7965eaf2d4531ed6c1e9e7f41
