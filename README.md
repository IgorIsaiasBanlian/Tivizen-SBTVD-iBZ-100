# Tivizen SBTVD iBZ-100 (APROTECH / Geniatech)

Reverse engineering of the Tivizen SBTVD iBZ-100 dongle applications.

---

## 1. LM3S3634 - IQR50A0SD (ARM Cortex-M3 – Texas Instruments)

- I = -40°C to +85°C
- QR = 64-pin LQFP package
- 50 = 50 MHz
- A0 = revision A0
- S = fully qualified and released to production
- D = internal tracking number

### Functionality

- Controls the TV tuner
- Manages the protocol with the iPhone (30-pin / MFi EA)
- Processes app commands
- Streams digital TV data
- Coordinates power and tuner state

### Notes

This chip is powerful enough to run an entire communication/protocol stack on its own.

---

## 2. Siano SMS2130 (ISDB-T Tuner)

- Receives ISDB-T signals (Brazilian digital TV standard)
- RF demodulation
- Outputs a ready-to-use MPEG-TS stream

### Notes

The video stream is already fully decoded at this stage — the iPhone does NOT decode the RF signal.
