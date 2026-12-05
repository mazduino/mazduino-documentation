# CAN Monitor and CAN Test Sender

Two TunerStudio tools to check the CAN bus without extra equipment:

- **CAN Monitor** shows the last CAN frame the ECU received: ID, length and all 8 bytes.
- **CAN Test Sender** sends one CAN frame you make up, once or repeated.

Useful when fitting a dash, CAN buttons or another module: check that the device's frames reach the ECU, find the byte and bit that change when a button is pressed, then use them in [CAN Virtual Input](can-virtual-input.md), [CAN Analog Input](can-analog-input.md) or [CAN Sensor Input](can-sensor-input.md).

Menu location in TunerStudio: **CAN-bus → CAN Monitor** and **CAN-bus → CAN Test Sender**.

!!! note "Firmware version"
    CAN Monitor and CAN Test Sender are in Mazduino FW firmware newer than Nightly 2026-12-05.

!!! info "Decimal numbers"
    Every field and value in both dialogs is **decimal**. Convert hexadecimal IDs and bytes to decimal first, for example with a calculator in Programmer mode.

    | Hexadecimal | Decimal |
    |---|---|
    | `0x100` | 256 |
    | `0x20C` | 524 |
    | `0x7E8` | 2024 |
    | `0xAA` | 170 |
    | `0xFF` | 255 |

The settings of both dialogs live in RAM only. They are not burned, not saved in the tune, and read 0 after the ECU resets.

---

## CAN Monitor

### Filter

| Field | Content |
|---|---|
| **CAN ID** | Only frames with this ID are captured. **0** = every frame. |
| **Bus** | **0** = any bus, **1** = first bus, **2** = second bus. |

### Last frame

| Value | Content |
|---|---|
| **CAN ID** | ID of the last frame that passed the filter |
| **29 bit ID** | 1 when the frame uses an extended (29 bit) ID |
| **Bus** | Bus the frame came from: 1 or 2 |
| **Length** | Number of data bytes (0–8) |
| **Byte 0 – Byte 7** | Data. Bytes past Length read 0. |
| **Frames captured** | Frames that passed the filter since power-up or since **Clear** |

The **Clear** button empties the display and restarts the Frames captured count.

### Finding a Button's Byte

1. Enter the device's ID in **CAN ID**. If you do not know the ID yet, leave it at 0 and watch which IDs show up. On a busy bus the display keeps changing; enter an ID so it stays on one frame.
2. Watch Byte 0–7 while pressing and releasing the button. The byte that changes is the button's byte.
3. Convert the byte value to binary to see which bit changes. Example: 0 becoming 4 means bit 2.
4. Enter that CAN ID, byte and bit in [CAN Virtual Input](can-virtual-input.md).

The monitor keeps only the **last frame**, so very fast frames can be missed on screen. To see all bus traffic, use a CAN sniffer on a computer.

---

## CAN Test Sender

### Test frame

| Field | Content |
|---|---|
| **Bus** | **0** = first bus, **1** = second bus |
| **CAN ID** | Frame ID. IDs above 2047 (`0x7FF`) go out as 29 bit extended IDs. |
| **Length** | Number of data bytes, 0–8 |
| **Byte 0 – Byte 7** | Data. Bytes past Length are not sent. |
| **Repeat period** | Time between frames after **Start sending**, in ms. Below 10 ms reads as 10 ms. |

### Send

| Button / value | Function |
|---|---|
| **Send once** | Sends one frame |
| **Start sending** | Sends one frame, then repeats every Repeat period |
| **Stop sending** | Stops the repeated sending |
| **Sending** | 1 while repeated sending runs |
| **Frames sent** | Frames the CAN controller took for sending, since power-up |

A CAN frame needs at least one other device on the bus to answer it (ACK). Without one, Frames sent stops rising (3 frames at most) and sending slows down. Check the wiring, the 120 Ω termination and the bitrate.

Repeated sending is always off after the ECU resets. If the chosen bus is not active on the board, no frame goes out and repeated sending stops by itself.

!!! warning "Careful in the car"
    Frames you send can be read by other modules on the same bus. Use an ID no other device uses, or test on the bench. Do not send repeatedly onto a car bus until you know what that ID does.

### Example: Testing the Pit Limiter Display on a Dash

Racedash Pro reads the [pit limiter frame](../tunerstudio-canbus.md#frame-base-12-pit-limiter) at base + 12. Its display can be checked without turning the pit limiter on. With the default base address 512, send:

| Bus | CAN ID | Length | Byte 0 | Byte 1 | Byte 6 |
|---|---|---|---|---|---|
| 0 | 524 | 8 | 3 | 60 | 100 |

Byte 0 = 3 means the pit limiter is requested and limiting, Byte 1 = 60 km/h target, Byte 6 = throttle not capped. Use **Start sending** with a Repeat period of 100 ms so the dash keeps getting the frame, then **Stop sending** when done. During the test, set **Send pit limiter frame** = no so the real frame does not overwrite the test frame.

Note: the ECU does not read back the frames it sends itself. The test sender is for testing other devices, not CAN inputs on the same ECU.

---

## Live Data

The monitor and sender values are also live data channels, for gauges or datalogs:

| Channel | Content |
|---|---|
| `canMonitorLastId` | ID of the last frame |
| `canMonitorLastBus`, `canMonitorLastDlc` | Bus and length of the last frame |
| `canMonitorByte0` – `canMonitorByte7` | Content of the last frame |
| `canMonitorFrameCount` | Frames captured |
| `canTestSending`, `canTestSentCount` | Test sending state and count |
