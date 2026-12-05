# CAN Virtual Input (Digital)

CAN Virtual Input makes one bit of a CAN frame read as a **digital switch** in
the ECU, like a physical switch wired to the ECU connector.

Use it to take ON/OFF signals from CAN devices, for example steering wheel
buttons, the Racedash Pro Switch Panel, or an external module.

---

## How It Works

- There are 8 slots, **CAN Switch 1** to **CAN Switch 8**.
- Each slot reads one bit of one byte on one CAN ID. That bit becomes the
  switch state (1 = ON).
- Each frame with that CAN ID updates the state and restarts the **Timeout**
  count.
- If no frame arrives for **Timeout**, the switch reads its **Default value**.
  From ECU power-up until the first frame arrives, the switch also reads its
  Default value.
- **Timeout** 0: the ECU keeps the last state until the next frame arrives or
  the ECU is turned off.

CAN Switch 1–8 appear in the input pin list, so you can pick them in any
feature's switch pin field: launch, [pit limiter](pit-limiter.md), anti-lag, DFCO, STFT, rotational idle, the
start button and others.

!!! note "Firmware version"
    **Timeout** and **Default value** work from Mazduino FW firmware newer than
    Nightly 2026-11-29. Older firmware ignores both and always keeps the last
    state.

---

## Setting It Up in TunerStudio

Open **CAN-bus → CAN Switch inputs**. One row per slot:

![CAN Switch inputs](../img/tunerstudio/canbus-switch-inputs.jpg)

| Column | Description |
| :--- | :--- |
| **CAN ID** | ID of the frame from the sending device, decimal (`256`) or hex with a `0x` prefix (`0x100`) |
| **Byte** | Byte position in the frame data (0–7) |
| **Bit** | Bit position in that byte (0–7) |
| **Timeout (sec)** | Time without frames before the switch goes back to its Default value (0–10 seconds, 0 = keep the last state). A new tune starts at 1.0 |
| **Default value** | Switch state on timeout or before the first frame: 0 = OFF, 1 = ON |
| **Mode** | **Momentary**: the switch is ON while the bit is 1. **Latch**: each press (the bit going from 0 to 1) turns the switch on or off. See [Latch mode](#latch-mode) |

!!! warning "Writing the CAN ID in TunerStudio"
    The **CAN ID** column takes hex **with a `0x` prefix** (`0x100`, upper or
    lower case) or decimal (`256`). The entry is stored as typed: `0x100`
    still shows `0x100` after Burn and a read back from the ECU.

    - Hex without `0x` is read as decimal and stops at the first letter: `7E0`
      reads as 7, `100` reads as 100 (`0x64`).
    - An `h` suffix is not understood: `100h` reads as 100.
    - An entry with no digits, or `0`, turns the slot off. There is no error
      message, so a mistyped CAN ID leaves the switch silent.

    The same rules apply to CAN Sensor inputs, CAN Analog inputs and CAN
    Outputs.

Then in the feature's dialog, pick **CAN Switch N** in its pin field and set
the pin mode to **DEFAULT**. The CAN Switch slot has no active-low option; to
flip the state, use an INVERTED pin mode in the feature's dialog.

### Choosing the Timeout

- Use more than twice the sending device's send interval, so one late frame
  does not make the switch blink. For the Racedash Pro (resends every 400 ms)
  use 1.0 second.
- If the device sends only when a button is pressed, the Timeout turns that
  press into a pulse as long as the Timeout.
- Use 0 only if the device sends its own OFF frame and the state must hold
  even when the frames stop.

### Choosing the Default value

Use the state that is safe when the sending device is off or the CAN wire
comes loose. For launch, anti-lag or the start button: 0. For features that
normally stay allowed, such as DFCO and STFT: 1.

---

## Latch Mode

**Latch** mode is for CAN keypads whose buttons send 1 only while pressed. One
press turns the switch on and the next press turns it off, like an on/off
switch.

- After the ECU starts, the switch starts OFF. The first frame only sets the
  reference: a button already held when the first frame arrives does not
  count as a press.
- If frames stop for longer than **Timeout**, the switch reads its **Default
  value** and the latch state is forgotten. When frames come back, the switch
  starts OFF again.
- Timeout still needs to be more than twice the keypad's send interval. If
  the keypad only sends a frame when a button changes, set Timeout to 0 so the
  latch state is not lost between presses.
- Going back to Momentary forgets the latch state.

!!! note "Firmware version"
    The **Mode** column is in Mazduino FW firmware newer than Nightly
    2026-12-05. Older tunes read as Mode Momentary, the same as before.

For more involved conditions, for example a button that only works below a
certain speed, combine a CAN Switch with [Logic Outputs](logic-outputs.md).

---

## Example: Launch Control Button over CAN

A launch button on the steering wheel sends its state on CAN ID `0x101`,
byte 0, bit 3, repeated every 100 ms:

| Column | Value |
| :--- | :--- |
| **CAN ID** | `0x101` |
| **Byte** | 0 |
| **Bit** | 3 |
| **Timeout (sec)** | 0.5 |
| **Default value** | 0 |

In **Advanced → Launch Control**, set **Activation Mode** to **Launch Button**
and pick **CAN Switch 1** in **Launch Button**. If the steering wheel module
shuts down, launch turns off by itself after 0.5 seconds.

Full example with the Racedash Pro:
[Racedash Pro Switch Panel for ECU Features](../racedash-switch-panel-ecu.md).
