# Mazduino LITE v0.3

## Introduction

Mazduino LITE v0.3 is the latest version of the Mazduino LITE ECU family. It is designed for 4-cylinder engines with 4 injector channels and 2 ignition channels. Compared with v0.2, the board is practically the same; what has been added is an I2C header for add-on devices.

![Mazduino LITE ECU](img/lite/mazduino-lite-with-case.jpeg)

> **Firmware**: LITE runs **[Mazduino-FW](https://github.com/mazduino/mazduino-fw)**,
> Mazduino's firmware based on rusEFI and compatible with the official rusEFI
> firmware. See the [Downloads page](downloads.md#firmware-ecu).


**Changes in v0.3 from v0.2:**

- **I2C Header (J10)**: The two pins SDA and SCL are brought out to a header, in line with the existing RX/TX serial header. It is the same bus used by the internal barometric sensor

!!! info "Pinout unchanged"
    The 33-pin main connector and the MCU pin mapping are **identical to v0.2** (verified pin by pin from the design files). A v0.2 wiring harness and firmware configuration can be used directly without changes.

**Carried over from v0.2:**

- IGBT footprint D2Pak to 263 (common & easy to find)
- Internal barometric sensor (optional)
- Improved PCB traces

## Key Features

### Input System
- **Trigger Input**: CKP and CMP for Hall/Optical sensors

- **VR Support**: Variable Reluctance sensors with a conditioner module (the VR module is optional and not fitted unless chosen at purchase; hall and optical sensors do not need it)

- **Analog Inputs**: 5x: 3 inputs (0-5V) for MAP, TPS and O2, and 2 temperature sensor inputs for IAT and CLT

- **Digital Inputs**: 3x pullup for AC Switch, VSS and Clutch

- **Sensor Power**: Regulated 5V with internal fuse protection

- **Internal Barometer**: **Optional, not fitted by default unless requested** (since v0.2)

### Output System
- **Injection**: 4x high-current drivers for sequential or batch mode

- **Ignition**: 2x outputs with Smart Coil (5V/12V) and IGBT support
  - Common, easy-to-find **D2Pak to 263** IGBT footprint (since v0.2)
  - The internal IGBTs are optional and depend on the variant chosen at purchase: **COP only** (no IGBTs, for smart coils / Coil On Plug) or **IGBT** (IGBTs fitted, for dumb coils)

- **Control**: 5x relay outputs for fuel pump, fan, AC, main relay, tachometer

- **Idle Control**: 2x PWM outputs for the ISC valve

### Coils and Ignition Channels

Lite has **2 ignition channels**, and the **IGBT** variant has only **2
internal IGBTs**. One IGBT can drive only one dumb coil, so the internal IGBTs
are for **wasted spark with 2 coils**: double-ended coils that fire two
cylinders at once.

On the **IGBT** variant, set the **Coil Voltage** jumper to **5V**: here each
output drives only one IGBT, and 5V is usually enough.

| Coils | What you need |
| :--- | :--- |
| 2 wasted spark dumb coils | **IGBT** variant (internal IGBTs) |
| 4 dumb coils, one per cylinder | **COP only** variant + a 4-channel external IGBT, such as the [IGBT 4CH](igbt-4ch.md) |
| Smart coils | **COP only** variant, coils wired directly |

**4 dumb coils on 2 ignition channels** still works. The ECU fires the coils
in wasted spark: each ignition channel fires the two coils of a cylinder pair.
Because one IGBT drives only one coil, all four coils need an external IGBT:

- Use the **COP only** variant, so the Lite ignition outputs carry a signal,
  not a coil dump. Fit the **JP10** and **JP3** jumpers.
- Do not fit those jumpers on a LITE that has its internal IGBTs, and never wire
  the coil output of an internal IGBT to an IGBT module. If your LITE is the
  IGBT variant, ask us first.
- Wire **Ignition 1** to the inputs of two external IGBT channels for the first
  cylinder pair, and **Ignition 2** to the inputs of two channels for the second
  pair. On a 4-cylinder engine with firing order 1-3-4-2 the pairs are
  cylinders 1 & 4 and cylinders 2 & 3. With the [IGBT 4CH](igbt-4ch.md): Ignition 1 to IN1 and
  IN4, Ignition 2 to IN2 and IN3.
- Set the **Coil Voltage** jumper to **12V** to be safe, because one output
  drives two IGBT inputs at once. You may try **5V** first; if a coil does not
  fire, change it to 12V. Switch the ECU off before you change the jumper.
- **Mind smart coils:** use 12V only when no smart coil is connected to a Lite
  ignition output. A 5V smart coil is damaged by a 12V signal.
- In TunerStudio, set **Ignition Mode** to `Wasted Spark`, and set the dwell
  from the coil's data.

### Communication
- **USB Type-C**: Modern connector for tuning and programming

- **CAN Bus**: 4-pin connector with power selection (5V/12V)

- **Serial**: RX/TX header for additional communication

- **I2C (New in v0.3)**: SDA/SCL header for add-on I2C devices

### Storage and Timing
- **SD Card**: Micro SD for onboard data logging (max 32GB)

- **RTC**: Battery-backed real-time clock

- **Processor**: ARM Cortex-M4

## Connector System

### 33-Pin Main Connector

![Connector Layout](img/lite/mazduino-lite-connector-layout.jpeg)

#### Connector Layout
```
11  10   9   8   7   6   5   4   3   2   1
22  21  20  19  18  17  16  15  14  13  12
33  32  31  30  29  28  27  26  25  24  23
```

#### Pin Assignment v0.3

| Pin | Function | Description |
|-----|----------|-------------|
| 1 | Idle 1 | Idle control output 1 |
| 2 | Idle 2 | Idle control output 2 |
| 3 | CKP/Digital1 | Crankshaft position |
| 4 | VR1- | VR sensor negative |
| 5 | Ignition 1 | Ignition channel 1 |
| 6 | Main Relay | Main relay control |
| 7 | **Ground Coil** | **Ground for the coil** |
| 8 | Tacho/RPM | Tachometer output |
| 9 | **Ignition 2** | **Ignition channel 2** |
| 10 | +5V | 5V reference output |
| 11 | +12V | Main power supply |
| 12 | Injector 3 | Injector channel 3 |
| 13 | Injector 4 | Injector channel 4 |
| 14 | CMP/Digital2 | Camshaft position |
| 15 | VR2- | VR sensor negative 2 |
| 16 | VR2+ | VR sensor positive 2 |
| 17 | AC Relay | AC relay control |
| 18 | Fuel Pump Relay | Fuel pump control |
| 19 | Fan Relay | Fan relay control |
| 20 | IAT | Intake air temperature |
| 21 | TPS | Throttle position sensor |
| 22 | Ground ECU | ECU ground |
| 23 | Injector 2 | Injector channel 2 |
| 24 | Injector 1 | Injector channel 1 |
| 25 | Ground Sensor | Sensor ground |
| 26 | Ground Sensor | Sensor ground |
| 27 | VR1+ | VR sensor positive 1 |
| 28 | MAP | Manifold absolute pressure |
| 29 | Clutch/Digital3 | Clutch position input |
| 30 | CLT | Coolant temperature |
| 31 | AC Switch Input | AC switch input (Active Ground) |
| 32 | VSS/Digital4 | Vehicle speed sensor |
| 33 | O2 Sensor | Oxygen sensor |

**Important Difference from v0.1**: Pins 7 and 9 have been **swapped** since v0.2 - Pin 7 is **Ground Coil**, Pin 9 is **Ignition 2**. The v0.3 pinout is exactly the same as v0.2

!!! warning "Ground Coil (pin 7) is required on the IGBT variant"
    On the **IGBT** variant, pin 7 **Ground Coil** must be connected. Without the coil ground the coil (dump) signal does not come out and there is no spark.

    The coil ground is a **dirty ground** (high coil current). **Do not** join it with the ECU ground:

    - **Ground Coil (pin 7)**: straight to the engine block.
    - **Ground ECU (pin 22)**: straight to the battery negative.

### CAN Bus Connector (4-Pin)

| Pin | Function |
|-----|----------|
| 1 | Power (12V/5V selectable) |
| 2 | CAN Low |
| 3 | CAN High |
| 4 | Ground |

### Relay Output Current Limits

The main relay, fuel pump, fan, and AC outputs are low-side outputs (they switch to ground) meant to drive a **relay coil**, not to drive a large load directly.

| Output | Pin | Maximum current |
|--------|-----|-----------------|
| Main Relay | 6 | 1 A |
| Fuel Pump | 18 | 1 A |
| Fan | 19 | 1 A |
| AC Relay | 17 | 1 A |
| Tacho | 8 | 0.1 A (signal only) |

- A standard automotive relay coil draws only about 0.1-0.25 A, so it is safe on every relay output above.
- Small resistive loads such as an LED, an indicator lamp, or a shift light (up to about 5 W) can be connected directly, as long as the current stays at or below 1 A.
- Small inductive loads such as a small solenoid are limited to 1 A.
- **Never** connect a fuel pump, fan motor, or AC compressor clutch directly to the ECU. Always use a relay.
- The tacho output is only a signal for a tachometer or dashboard. Do not use it for a relay or an inductive load.

> **Important**: Feed the + side of every relay coil the ECU controls from the same switched 12V (on with the ignition key) as pin 11, not directly from the battery. If the coil + is on the battery, current can flow back from the coil into the ECU through the output's internal protection when the key is OFF. The ECU then stays powered, and the main relay may not turn off.

## MCU Pin Mapping

For advanced users and firmware development:

| Function | MCU Pin |
|----------|---------|
| Ignition Output 1 | PE15 |
| Ignition Output 2 | PE14 |
| Injection Output 1 | PD8 |
| Injection Output 2 | PB15 |
| Injection Output 3 | PB14 |
| Injection Output 4 | PB13 |
| MAP Sensor | PA0 |
| TPS | PA3 |
| IAT Sensor | PA5 |
| CLT Sensor | PA4 |
| O2 Sensor | PA1 |
| Battery/Voltage Reff | PA2 |
| AC Input | PB0 |
| Clutch Input | PE13 |
| VSS | PD7 |
| CKP | PC6 |
| CMP | PE11 |
| VR1 | PD3 |
| VR2 | PD4 |
| Tacho | PC9 |
| Fuelpump Relay | PC8 |
| FAN Relay | PA15 |
| AC Compresor Relay | PC7 |
| Main Relay | PE8 |
| Idle 1 | PD9 |
| Idle 2 | PD10 |
| TXD1 | PA9 |
| RXD1 | PA10 |
| TXD3 | PB10 |
| RXD3 | PB11 |
| **BARO SCL** | **PB10** |
| **BARO SDA** | **PB11** |
| TXCAN | PD1 |
| RXCAN | PD0 |
| SD CS | PD2 |
| SPI3 CLK | PC10 |
| SPI3 MISO | PC11 |
| SPI3 MOSI | PC12 |

**Barometric Pressure Sensor** (since v0.2)

- **BARO SCL**: PB10 (shared with TXD3)

- **BARO SDA**: PB11 (shared with RXD3)

The barometer is optional and only fitted when chosen at purchase. When it is fitted, PB10/PB11 carry its I2C bus, so TXD3/RXD3 cannot be used as a serial port at the same time.

## Hardware Configuration

### Critical Jumper Settings

**IMPORTANT**: The jumper configuration must be correct before power-up!

#### Top Side Board
- **Coil Voltage**: 12V/5V selection. Check the jumper before you connect a coil. The board is marked **Ignition Vdrive**.

- **IGN1/IGN2 Mode**: 2-pin Smart Coil / IGBT bypass header (**JP10** for IGN1, **JP3** for IGN2)
  - **Jumper fitted**: passes the ignition signal to the connector on a board without IGBTs (**COP only** variant), for smart coils or an external IGBT module
  - **Jumper removed**: the coil is driven by the internal IGBT (**IGBT** variant, D2Pak / TO-263 footprint). Do not fit this jumper on the IGBT variant

- **CAN Terminator**: Enable/disable the terminator resistor

- **VR Conditioner**: 8-pin connector for the VR module (optional, fitted only when chosen at purchase)

#### Bottom Side Board
- **Tacho Signal**: 5V/12V output selection (default 12V)

- **VR1/Hall, VR2/Hall**: Input type selection

- **Digital Pullup**: Enable internal pullup resistors

- **CAN Power**: 12V/5V on the CAN connector

### Solder Jumpers on the Bottom of the Board

#### VR/HALL and PULLUP Jumpers (trigger inputs 1 and 2)

![VR/HALL and PULLUP solder jumpers](img/lite/mazduino-lite-jumper-vr-hall-pullup.jpg)

Each trigger input (VR1 and VR2) has two solder jumpers:

- **VR/HALL** (3 pads): the middle pad is joined to the **HALL** side or the **VR** side. The side marked with a triangle on the silkscreen is the **VR** side.
- **PULLUP** (2 pads): joined to enable the pullup to 5V.

| Sensor type | VR/HALL jumper | PULLUP jumper |
|---|---|---|
| Hall / optical | Middle joined to **HALL** | **Joined** |
| VR (needs the VR conditioner module) | Middle joined to **VR** | **Open** (not joined): the VR module has its own pullup |

The photo above shows both inputs set for a **Hall** sensor with **PULLUP** joined. The VR variant ships with PULLUP open. Do not join it when using a VR sensor, and never join the middle pad to both VR and HALL.

#### Tach Signal 12V/5V Jumper

![Tach Signal 12V/5V solder jumper](img/lite/mazduino-lite-jumper-tach-signal.jpg)

The **Tach Signal** jumper sets the high level of the tachometer output (pin 8, Tacho/RPM):

- **12V** (default, as in the photo): for a stock tachometer or instrument cluster.
- **5V**: for a tachometer or dash that only accepts a 5V signal.

The side marked with a triangle on the silkscreen is the **12V** side. Join the middle pad to one side only, 12V or 5V.

### Improvements Carried Over from v0.2

**Main Improvements:**

- **PCB Traces**: Improved routing and corrected traces for easier jumper setup

- **IGBT Compatibility**: A more common, easier-to-find footprint

- **Barometer Support**: Mounting for an internal barometric sensor (optional)

- **Pin Assignment**: Optimized pin assignment for the 33-pin connector

### I2C Header (New in v0.3)

The two I2C bus pins are brought out to header **J10**, in line with the RX/TX serial header that already existed on v0.2.

| J10 Pin | Signal | MCU Pin |
|---------|--------|---------|
| 1 | SDA | PB11 |
| 2 | SCL | PB10 |

**Things to watch:**

- **3.3V level**: This bus runs at 3.3V; both lines are already pulled up to 3.3V on the board. **Do not connect an I2C module whose lines run at 5V** without a level shifter, because that voltage goes straight into the MCU pins

- **Pull-ups already fitted**: Add-on modules do not need their own pull-ups

- **Only two lines**: This header carries only SDA and SCL. There is no power or ground on it, so an add-on module has to take power and ground from somewhere else

- **Shared bus**: This is the same bus as the internal barometric sensor. An add-on module must use an I2C address different from the barometer

- **Firmware support**: This header only provides the lines; the connected device must still be supported by the firmware you use

### Internal Barometric Sensor (Optional)

An internal barometric sensor has been available as an option since v0.2

**Specifications:**

- **Sensor Type**: Barometric Pressure Sensor

- **Interface**: I2C

- **MCU Pins**: BARO SCL (PB10), BARO SDA (PB11)

- **Availability**: Optional - not fitted by default, can be requested at purchase

- **Function**: Altitude correction and atmospheric pressure reference

**How to Order:**
Contact the Mazduino team and mention that you need the "internal barometer" when buying a LITE v0.3

### Recommended Use for v0.3

**Ideal for:**

- **All** engine management **applications**
- Setups with an **Internal IGBT**
- Applications that need an **internal barometer**
- **New users** and easy installation
- Projects using easy-to-find components

**Advantages:**

- Common IGBT footprint (D2Pak to 263)
- Improved PCB traces
- Optional internal barometer
- Better reliability

### Safety Warnings

**WARNING**:

- **Do not connect 12V signals directly to an ECU input**
- **Verify the coil voltage jumper before connecting**
- **Keep sensor ground separate from power ground**
- **Check all jumper settings before first power-up**

**v0.3 PINOUT NOTE**:

- **Pin 7**: Ground Coil (different from v0.1)

- **Pin 9**: Ignition 2 (different from v0.1)

- **Recheck the connections when upgrading from v0.1**

## Version Comparison

| Aspect | v0.1 | v0.2 | v0.3 |
|-------|------|------|------|
| **IGBT Footprint** | Uncommon (issue) | D2Pak to 263 (common) | D2Pak to 263 (common) |
| **Pin 7** | Ignition 2 | Ground Coil | Ground Coil |
| **Pin 9** | Ground Coil | Ignition 2 | Ignition 2 |
| **Internal Barometer** | Not available | Optional | Optional |
| **PCB Traces** | Standard | Improved | Improved |
| **I2C Header** | None | None | Yes (J10) |
| **Recommendation** | COP/External IGBT ([IGBT 4CH](igbt-4ch.md)) | All applications | All applications |

Upgrading from v0.2 to v0.3 requires no changes to the harness or the firmware configuration.

---

## Wiring Harness

Recommended wire sizes per pin for Mazduino LITE v0.3, with a count of wires for each size, are in [Harness Wire Size Recommendations](rekomendasi-ukuran-kabel.md).
