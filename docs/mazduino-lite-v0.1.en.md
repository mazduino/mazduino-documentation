# Mazduino LITE v0.1

## Introduction

Mazduino LITE v0.1 is the first variant of the Mazduino LITE ECU family, designed for 4-cylinder engines with 4 injector channels and 2 ignition channels. This version is ideal for a **Coil On Plug** setup or for applications with an **External IGBT**.

> **Firmware**: LITE runs rusEFI, and it can also run **Speeduino**
> firmware, using the build made for Mazduino Compact rather than a separate
> build. Both have been tested running. See the
> [Downloads page](downloads.md#firmware-speeduino).


![Mazduino LITE ECU](img/lite/mazduino-lite-with-case.jpeg)

**Important Notes for v0.1**: 

- The IGBT footprint is uncommon - use an external IGBT or Coil On Plug

## Key Features

### Input System
- **Trigger Input**: CKP and CMP for Hall/Optical sensors

- **VR Support**: Variable Reluctance sensors with a conditioner module (the VR module is optional and not fitted unless chosen at purchase; hall and optical sensors do not need it)

- **Analog Inputs**: 6x (0-5V) for MAP, TPS, IAT, CLT, O2, and a spare

- **Digital Inputs**: 5x pullup for AC Switch, VSS, Clutch, and launch control

- **Sensor Power**: Regulated 5V with internal fuse protection

### Output System
- **Injection**: 4x high-current drivers for sequential or batch mode

- **Ignition**: 2x outputs with Smart Coil (5V/12V) support
  - **v0.1**: The IGBT footprint is uncommon - **use an external IGBT or COP**. For an external IGBT you can use the [IGBT 4CH](igbt-4ch.md)

- **Control**: 5x relay outputs for fuel pump, fan, AC, main relay, tachometer

- **Idle Control**: 2x PWM outputs for the ISC valve

### Coils and Ignition Channels

Lite v0.1 has **2 ignition channels**, and its internal IGBTs cannot be used,
so the outputs are for **smart coils** only. For dumb coils use an external
IGBT, such as the [IGBT 4CH](igbt-4ch.md). One IGBT channel can drive only one coil.

| Coils | What you need |
| :--- | :--- |
| Smart coils | Coils wired directly |
| 2 wasted spark dumb coils | External IGBT, 2 channels used |
| 4 dumb coils, one per cylinder | 4-channel external IGBT |

**4 dumb coils on 2 ignition channels** still works. The ECU fires the coils
in wasted spark: each ignition channel fires the two coils of a cylinder pair.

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

- **Serial**: RX/TX pins for additional communication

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

#### Pin Assignment v0.1

| Pin | Function | Description |
|-----|----------|-------------|
| 1 | Idle 1 | Idle control output 1 |
| 2 | Idle 2 | Idle control output 2 |
| 3 | CKP/Digital1 | Crankshaft position |
| 4 | VR1- | VR sensor negative |
| 5 | Ignition 1 | Ignition channel 1 |
| 6 | Main Relay | Main relay control |
| 7 | **Ignition 2** | **Ignition channel 2** |
| 8 | Tacho/RPM | Tachometer output |
| 9 | **Ground Coil** | **Not used on v0.1** (the IGBT cannot be used) |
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

**Important**: On v0.1, pins 7 and 9 are **Ignition 2** and **Ground Coil**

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
| Analog Spare Input 1 | PB1 |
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
| TXCAN | PD1 |
| RXCAN | PD0 |
| SD CS | PD2 |
| SPI3 CLK | PC10 |
| SPI3 MISO | PC11 |
| SPI3 MOSI | PC12 |

## Hardware Configuration

### Critical Jumper Settings

**IMPORTANT**: The jumper configuration must be correct before power-up!

#### Top Side Board
- **Coil Voltage**: 12V/5V selection. Check the jumper before you connect a coil.

- **CAN Terminator**: Enable/disable the terminator resistor

- **VR Conditioner**: 8-pin connector for the VR module (optional, fitted only when chosen at purchase)

#### Bottom Side Board
- **Tacho Signal**: 5V/12V output selection (default 12V)

- **IGN1/IGN2 Mode**: Smart Coil / IGBT bypass solder jumpers (**JP10** for IGN1, **JP3** for IGN2)
  - **v0.1**: The internal IGBT cannot be used on v0.1, so both jumpers must be joined: the output is a signal, for smart coils or an external IGBT module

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

### Safety Warnings

**WARNING**:

- **Do not connect 12V signals directly to an ECU input**
- **Verify the coil voltage jumper before connecting**
- **Keep sensor ground separate from power ground**
- **Check all jumper settings before first power-up**
---
