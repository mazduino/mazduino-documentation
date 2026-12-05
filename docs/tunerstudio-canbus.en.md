# CAN-bus Menu

The **CAN-bus** menu sets up the ECU's CAN communication: bus bitrate and pins, the data broadcast for dashes and loggers, sensors that arrive over CAN (wideband, EGT, speed), and the extra CAN features of the Mazduino firmware for reading and sending your own frames.

The menu is the **CAN-bus** button at the top of the TunerStudio window.

!!! note "Values in the screenshots"
    The screenshots on this page come from a sample Mazduino LITE project. The numbers are that project's values, not recommendations.

Menu items:

| Menu | Purpose |
|---|---|
| [**CAN Bus Settings**](#can-bus-settings) | Bitrate, pins, CAN read/write, and the rusEFI broadcast |
| [**CAN Vehicle speed sensor**](#can-vehicle-speed-sensor) | Vehicle speed from the car's CAN bus |
| [**CAN O2 sensors**](#can-o2-sensors) | Wideband over CAN |
| [**CAN EGT sensors**](#can-egt-sensors) | EGT over CAN |
| [**CAN MS IO-Box Settings**](#can-ms-io-box-settings) | An IO-Box module on the CAN bus |
| [**CAN Analog inputs**](#can-analog-inputs) | Values from CAN frames as virtual analog inputs |
| [**CAN Sensor inputs**](#can-sensor-inputs) | Values from CAN frames straight into ECU sensors |
| [**CAN Switch inputs**](#can-switch-inputs) | Bits from CAN frames as switches |
| [**CAN Outputs → CAN Output 1–8**](#can-outputs) | Send frames with ECU data periodically |
| [**Triggered CAN Outputs → Triggered CAN Output 1–8**](#triggered-can-outputs) | Send a frame when an input changes |

The last five menus are Mazduino firmware additions. Their dialogs show a link to each feature's wiki page.

## CAN Bus Settings

**CAN-bus → CAN Bus Settings**

![CAN Bus Communication](img/tunerstudio/canbus-settings.jpg)

### CAN Bus

| Field | Description |
|---|---|
| **CAN dash type** | Emulates the cluster/dash protocol of certain cars. For Racedash and most installations: **None**. |
| **Inertia Measurement Unit** | External motion sensor (IMU). Without one: **None**. |
| **CAN read enabled** | The ECU reads frames from the bus. Required for CAN wideband, CAN VSS, CAN EGT and all CAN inputs. |
| **CAN write enabled** | The ECU sends frames on the bus. Required for the broadcast, CAN Output and the wideband tools. |
| **Enable rusEFI CAN broadcast** | Sends engine data in the rusEFI broadcast format. This is what Racedash reads. |
| **Board state broadcast** | Sends board statistics. |
| **rusEFI CAN data bus** | The bus the broadcast goes out on: first or second. |
| **rusEFI CAN data base address** | ID of the first broadcast frame. Default **512** (`0x200`). |
| **rusEFI CAN data address type** | **11 bit** (standard) or **29 bit** (extended). |
| **rusEFI CAN data period** | Time between broadcasts in ms. |
| **Send cams frame** / **Send EGT frame** / **Send knock frame** / **Send pit limiter frame** | Optional broadcast frames, see below. |

The broadcast fields (data bus through Send pit limiter frame) are enabled once **Enable rusEFI CAN broadcast** is on.

### Optional rusEFI CAN Broadcast Frames

The broadcast frames below are rarely used, so they are **off** by default. The options appear once **Enable rusEFI CAN Broadcast** is on. Turn them on only if the receiving device (dash, logger, PDM) actually reads that data:

- **Send cams frame** - Frame base + 8 (`0x208` at base `0x200`): actual and target VVT position.
- **Send EGT frame** - Frame base + 9 (`0x209`): exhaust gas temperature (EGT).
- **Send knock frame** - Frame base + 10 (`0x20A`): knock level per cylinder.
- **Send pit limiter frame** - Frame base + 12 (`0x20C`): [pit limiter](#frame-base-12-pit-limiter) state. From firmware Nightly 5 December 2026.

The other frames are sent as usual, and their IDs do not shift when the optional frames are off. Turning off frames you do not use lightens the CAN bus load.

!!! note "Firmware Nightly 21 November 2026 or newer"
    These options exist from firmware Nightly 21 November 2026. On this firmware all three frames are off, including on an older tune that is loaded again. If your dash or logger shows VVT, EGT or per-cylinder knock from the rusEFI broadcast, turn the options back on and burn.

### Frame Base + 11: Launch and Boost Target

Frame base + 11 (`0x20B` at base `0x200`) is now 8 bytes long and carries the launch control state and the boost target:

- **Byte 0**: bit 0 brake pedal (unchanged), bit 1 launch control limiting now, bit 2 launch switch on, bit 3 closed-loop boost control running.
- **Bytes 2–3**: closed-loop boost target, little-endian, 0.0333 kPa per bit (absolute, same scale as MAP in base + 3). It reads 0 when bit 3 is off.
- Byte 1 and bytes 4–7 are reserved and read 0.

The frame used to be sent with only 1 byte, so dashes that accept only 8-byte frames never saw the brake pedal state. Existing fields did not move. This change is in firmware from Nightly 12 November 2026.

### Frame Base + 12: Pit Limiter

Frame base + 12 (`0x20C` at base `0x200`) carries the [Pit Limiter](firmware/pit-limiter.md) state for a light or display on the dash. It is sent only when **Send pit limiter frame** = yes. 8 bytes, 11-bit ID:

| Byte | Content |
|---|---|
| 0 | bit 0 pit limiter requested (button or Lua ON), bit 1 limiting now, bit 2 no speed signal, bit 3 holding RPM because the speed is lost, bit 4 ramping out after release |
| 1 | Target speed, km/h (0 when the pit limiter is not requested) |
| 2 | Spark cut, % |
| 3 | Timing retard, 0.5° per bit |
| 4–5 | RPM target, little-endian (0 when unknown or not limiting) |
| 6 | Throttle cap, % (100 = no cap) |
| 7 | Reserved, reads 0 |

Frames base + 0 through base + 11 do not move. Racedash Pro reads this frame and shows a yellow PIT LIMITER bar with the target km/h, or NO SPEED when the speed signal is lost. Racedash Basic does not read it yet.

The rusEFI wideband (`0x190`–`0x19F`) and AEM wideband (`0x180`–`0x18F`) do not clash with this frame. Only avoid a CAN Output, CAN input or Lua script that you set to ID `0x20C` yourself on the same bus.

### Broadcast Slows Down During ISO-TP

While the ECU receives ISO-TP frames on the CAN bus (for example TunerStudio over CAN, or a diagnostic tool), the rusEFI broadcast goes out 5 times less often than **rusEFI CAN data period**. From firmware Nightly 26 November 2026, the broadcast returns to full rate 2 seconds after the last ISO-TP frame. On older firmware, it stayed slow until the ECU restarted. If the dash feels slow after using a CAN diagnostic tool, update the firmware or restart the ECU.

### Primary CAN and Secondary CAN

| Field | Description |
|---|---|
| **Verbose Can** / **Verbose Can2** | **Print all** shows every incoming and outgoing frame in the rusEFI console. For diagnosis only; leave it at **Do not print**. |
| **Bitrate** | Bus speed. Every device on one bus must match. Racedash and the WBO CAN Controller use **500kbps**. |
| **RX pin** / **TX pin** | The board's CAN pins, preset for each board. Do not change them. A secondary CAN the board does not have: **NONE**. |
| **Allow OpenBLT** | Allows firmware updates through the OpenBLT bootloader on this bus. Leave it at **no** unless you use OpenBLT. |

### Settings for Racedash

Racedash reads the rusEFI broadcast. What must be right:

1. **CAN read enabled** and **CAN write enabled**: enable.
2. **Enable rusEFI CAN broadcast**: yes.
3. **rusEFI CAN data base address**: 512 (`0x200`), **address type** 11 bit.
4. **Bitrate** of the bus the dash is on: 500kbps.
5. **Send cams frame**, **Send EGT frame**, **Send knock frame**, **Send pit limiter frame**: yes only if the dash shows that data.

Details per dash, including checking the CAN termination, are in [ECU Configuration for Racedash](setting-ecu-racedash.md).

## CAN Vehicle Speed Sensor

**CAN-bus → CAN Vehicle speed sensor**

Reads vehicle speed from the car's CAN bus (for example from the ABS module) without a VSS wire.

- **Enable CAN VSS**: enabled only when **CAN read enabled** is on.
- **CAN VSS type**: the protocol of the car sending the data. Pick the one for your car.
- **CAN VSS scaling**: a multiplier. Example: 1.1 with CAN sending 50 km/h makes the ECU read 55 km/h.

With CAN VSS on, the physical VSS input in [Sensors → Vehicle speed sensor](tunerstudio-sensors.md#vehicle-speed-sensor) is hidden. Gear detection is still set there.

### M-Link GPS as the Speed Source

**CAN VSS type** = **M-Link GPS** reads the speed from an M-Link GPS module on the CAN bus (frame `0x681`).

- The module must send fixes at **5 Hz** or faster (the M-Link C6 module sends 10 Hz). A 1 Hz GPS reads as no speed, because its data can be up to 1 second late, too slow for the pit limiter. Available from firmware Nightly 5 December 2026.
- A frame without a GPS fix makes the speed invalid at once, and the speed drops 300 ms after the last frame.
- If the speed is lost while the [Pit Limiter](firmware/pit-limiter.md) is on, the ECU holds the RPM until the signal returns.

## CAN O2 Sensors

**CAN-bus → CAN O2 sensors**

The same dialog as **Sensors → CAN O2 sensors**: turn on the CAN wideband, pick the bus, the controller type and the ID. The full description is in the [Sensors Menu](tunerstudio-sensors.md#can-o2-sensors), and module wiring is in [WBO CAN Controller](wbo-can-controller.md).

## CAN EGT Sensors

**CAN-bus → CAN EGT sensors**

**CAN EGT (AEM X series of RusEFI)** reads EGT1 to EGT6 from an AEM X-series EGT kit or the EGT sensor of a rusEFI wideband controller. Enabled only when **CAN read enabled** is on.

To send EGT to a dash through the broadcast, turn on **Send EGT frame** in [CAN Bus Settings](#can-bus-settings).

## CAN MS IO-Box Settings

**CAN-bus → CAN MS IO-Box Settings**

For an I/O expansion module using the MS IO-Box protocol (base ID `0x200`, `0x220` or `0x240`).

- **Base CAN identifier**: **Off** or ID1–ID3.
- **VSS settings**: which speed inputs of the module are used (VR, Hall, or all).

ID1 (`0x200`) is the same as the default rusEFI broadcast base address. If the broadcast and the IO-Box are on the same bus, pick ID2 or ID3.

To read frames from other CAN devices, including the Mazduino [CAN IO Extender](can-io-extender.md), use CAN Analog inputs, CAN Sensor inputs or CAN Switch inputs below.

## CAN Analog Inputs

**CAN-bus → CAN Analog inputs**

Eight slots that turn a value from a CAN frame into a virtual analog input, **CAN Analog 1–8**. These inputs appear in the sensor input dropdowns (for example the oil pressure sensor input) and are calibrated like a normal sensor.

A raw value of 0 reads as 0 V and 255 as 5 V (for 16-bit, 65535 = 5 V). Use the multiplier, divider and offset as needed.

Description and example: [CAN Analog Input](firmware/can-analog-input.md).

## CAN Sensor Inputs

**CAN-bus → CAN Sensor inputs**

![CAN Sensor inputs](img/tunerstudio/canbus-sensor-inputs.jpg)

Eight slots that write a value from a CAN frame straight into an ECU sensor (MAP, TPS, CLT, IAT, RPM and others). Each slot takes the target **Sensor**, **CAN ID** (decimal or hex with `0x`), **Byte**, **Multiplier**, **Divider**, **Offset**, 8-bit or 16-bit size, byte order, and **Timeout**.

**Timeout**: if no frame arrives within this time, the value reverts to its default.

Description and example: [CAN Sensor Input](firmware/can-sensor-input.md).

## CAN Switch Inputs

**CAN-bus → CAN Switch inputs**

Eight slots that read one bit of a CAN frame as switch **CAN Switch 1–8**. These switches appear in the input pin dropdowns, so features that use a switch pin can use them, for example a launch button. Write the CAN ID in decimal (`256`) or in hex with a `0x` prefix (`0x100`); without `0x` the number is read as decimal. Each slot takes the CAN ID, byte, bit, **Timeout** and **Default value**. If no frame arrives within the Timeout, the switch reads its Default value; Timeout 0 keeps the last state. Timeout and Default value work from firmware newer than Nightly 2026-11-29. The **Mode** column (firmware newer than Nightly 2026-12-05) picks **Momentary** (ON while the bit is 1) or **Latch** (each press turns the switch on or off, for CAN keypads).

![CAN Switch inputs](img/tunerstudio/canbus-switch-inputs.jpg)

Description and example: [CAN Virtual Input](firmware/can-virtual-input.md).

## CAN Monitor and CAN Test Sender

**CAN-bus → CAN Monitor** shows the last CAN frame the ECU received, with an ID and bus filter. **CAN-bus → CAN Test Sender** sends a test frame once or repeated. All numbers are decimal, and the settings are not burned. Available in firmware newer than Nightly 2026-12-05.

Details and examples: [CAN Monitor and CAN Test Sender](firmware/can-tools.md).

## CAN Outputs

**CAN-bus → CAN Outputs → CAN Output 1–8**

![CAN Output 1](img/tunerstudio/canbus-output.jpg)

Eight frames the ECU sends continuously, with the content of each byte set by you. Suited to a dash, logger or module that does not read the rusEFI broadcast.

- **Enable mode**: **Enabled** to send. **Enabled via Logic output** sends only while the chosen logic output is on ([Logic Outputs](firmware/logic-outputs.md), firmware newer than Nightly 2026-12-05).
- **CAN ID**, **CAN Bus**, **Byte order**, **DLC** (1–8 bytes), **Data rate** (1–200 Hz).
- Per byte: **Type** (Fixed or Variable, 8-bit or 16-bit), **Variable** (ECU channel), **Fixed value**, **Multiplier**, **Divider**, **Offset**.

Unused bytes are greyed out according to the DLC.

!!! warning "Firmware before Nightly 20 November 2026"
    Older firmware could send a different channel from the one picked in **Variable**. Update to Nightly 20 November 2026 or newer. The picks in the tune do not need to change.

Full description, example and checklist: [CAN Output](firmware/can-output.md).

## Triggered CAN Outputs

**CAN-bus → Triggered CAN Outputs → Triggered CAN Output 1–8**

Eight frames sent once each time a trigger input changes, for example a cabin button that switches an output on another CAN module. Settings: CAN ID, CAN Bus, byte order, DLC, byte contents, then the trigger input, pin mode and edge (rising, falling or both). The **Send frame** button sends the frame once for testing.

Full description: [Triggered CAN Output](firmware/can-output.md#triggered-can-output).

## CAN Not Working? Check This

1. **Bitrate** matches on every device on that bus.
2. **CAN read enabled** and **CAN write enabled** are on as needed, then burned.
3. **The right bus**: the wideband, broadcast and each CAN Output have their own bus choice. Make sure it matches the bus the device is on.
4. **Termination**: the bus needs a 120 Ω resistor at each end. Between CAN-H and CAN-L, with every device off, you should measure about 60 Ω, see [Checking CAN termination with a multimeter](setting-ecu-racedash.md#checking-can-termination-with-a-multimeter).
5. **Wiring**: CAN-H to CAN-H, CAN-L to CAN-L, twisted wires, and a shared ground.
6. **ID clash**: two devices must not send the same ID. The rusEFI broadcast uses several consecutive IDs starting at the base address (`0x200` by default). Avoid those IDs when setting up CAN Output or the IO-Box on the same bus.
7. **Watch the traffic**: set **Verbose Can** to **Print all** and open the rusEFI console to see incoming and outgoing frames. Set it back to **Do not print** when done.
