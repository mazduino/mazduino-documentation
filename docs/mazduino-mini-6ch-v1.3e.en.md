# Mazduino Mini 6CH (v1.3E)

## Overview

Mazduino Mini 6CH v1.3E is the **current production version** of the Mini 6CH line. The connector pinout and MCU pin mapping are the same as v1.3D; what changed are the analog input and temperature sensor settings, and the stepper driver socket. This compact board uses a 32-bit **ARM Cortex-M4 180 MHz** processor and suits 6-cylinder engines, or 4-cylinder engines with additional high-current outputs.

**v1.3E changes from v1.3D:**

- **Analog Divider Ratio 1.56**: The **Analog divider ratio** for v1.3E is **1.56** (v1.3D: 1.516) and **must** be set in the firmware — see [v1.3E Firmware Settings](#v13e-firmware-settings)

- **IAT and CLT Sensors**: The **Pullup resistor** value in the CLT and IAT sensor settings is 2700 Ω

- **Stepper Socket for A4988 or DRV8825**: The new solder jumper **JP13** selects the stepper driver type

- **JP8 Removed**: Knock filter bypass is now a single jumper, JP7

- **PC2 and PC3 Test Points**: Solder points for direct access to MCU pins PC2 and PC3

!!! info "Pinout unchanged"
    The 48-pin connector pinout and the MCU pin mapping are **identical to v1.3D**. v1.3D tunes can be used, with one required change: set **Analog divider ratio** to **1.56**.

**Already present since v1.3D:**

- **More Stable Analog Sensor Readings**: All analog inputs read steadily and consistently, with no extra setting needed

- **Onboard CAN Termination**: A **fixed 120 Ω** resistor between CANH and CANL (pins 4 and 21). See the [note on termination](#onboard-can-termination) before connecting to a bus that already has terminators

- **JP9 Moves With Solder**: The Knock/PC13 jumper ships with the **Knock** side connected; switching to PC13 only means moving the solder

![Mazduino Mini 6ch](img/mazduino-mini-6ch-v1.3B.jpeg)

## Key Features
- Primary trigger input for VR, hall or optical CKP sensors
- Secondary trigger input for VR, hall or optical CMP sensors
- 8 analog inputs: 6 inputs (0-5V) for MAP, TPS, O2 and 3 spares, and 2 temperature sensor inputs for IAT and CLT. The spares include a dedicated analog input for TPS2/ETB that can be used for a fuel pressure sensor or other sensors
- 5V sensor power supply with internal fuse protection
- 3 pullup digital inputs for AC Switch, VSS and Clutch; a launch control button uses Spare Input 3 (pin 40) with the launch pullup
- 8x 3A high-current low-side drivers for high-impedance injectors, idle PWM (ISC), Boost, VVT and more
- 5x low-current low-side drivers for main relay, fuel pump, AC compressor, fan, and tachometer control
- **6x ignition outputs** with separate Vdrive for channels 1-4 and channels 5-6 (each configurable for 5V or 12V)
- **Knock Input**: One knock sensor input (PA3)
- **ETB Support** (depends on the variant chosen when ordering): Electronic Throttle Body control with TPS1 and TPS2
- Support for an add-on VR Conditioner Module
- Support for an add-on Idle Stepper Module (A4988 or DRV8825 driver)
- **180 MHz ARM Cortex-M4 processor**
- Data communication via CANbus
- Data communication via USB Type-C
- Serial RX/TX communication
- 48-pin automotive connector
- SD card for data logging

![Mazduino Mini 6ch](img/mazduino-mini6ch-new-case.jpeg)

## 6CH Channel Configuration

### Ignition Channel (6x)

| Channel | Default Use | Alternative Use |
|---------|-------------------|----------------------|
| Ignition 1-4 | Ignition channels for cylinders 1-4 | — |
| Ignition 5-6 | Ignition channels for cylinders 5-6 | 5V or 12V switching control (on/off or PWM) |

On 4-cylinder engines, **ignition channels 5 and 6 (pins 25 and 24) can be used as switching control outputs** (5V or 12V), depending on the Vdrive 5-6 jumper setting on the bottom of the PCB, for example for solenoids, relays, or other loads.

### Injection Channel (6x)

| Channel | Default Use | Alternative Use |
|---------|-------------------|----------------------|
| Injector 1-4 | Injector channels for cylinders 1-4 | — |
| Injector 5-6 | Injector channels for cylinders 5-6 | Spare high-current low-side output |

On 4-cylinder engines, **injector channels 5 and 6 (pins 15 and 16) can be used as 3A low-side outputs** for on/off solenoids, boost control, VVT, water/methanol injection, or other PWM control.

## Jumper Configuration

Solder jumpers on the back of the PCB set the function of several inputs and outputs without changing the firmware.

![Mazduino Mini 6ch](img/mini6ch/IMG_6232.jpeg)

### Top Configuration Zone (Right)

#### JP11 - Tach Pullup
- **Function**: Sets the pull-up voltage of the tachometer output signal. The PCB is marked **JP11** and **Tach Pullup**

- **Options**: 12V or 5V

- **Factory default**: 12V. Move it to 5V only if your vehicle's dashboard needs a 5V signal

#### Ignition Vdrive 1-2-3-4
- **Function**: Sets the ignition signal voltage for channels **Ignition 1, 2, 3, 4**. The PCB is marked **Ignition Vdrive** and **1-2-3-4**, with the options **5V** and **12V**

- **Factory default**: 5V, for smart coils (coils with a built-in driver)

- **Dumb coil through a Mazduino IGBT module** ([IGBT 4CH](igbt-4ch.md) or [IGBT 8CH](igbt-8ch.md)), one output to one input: stay at **5V**, which is usually enough. If it does not trigger, check the wiring, ground and signal
- **Dumb coil through another maker's igniter**: follow the data of that igniter

#### Ignition Vdrive 5-6
- **Function**: Sets the signal voltage for channels **Ignition 5 and 6**, separately from channels 1-4. The PCB is marked **5-6**

- **Factory default**: 5V, the same as Vdrive 1-2-3-4

- **6-cylinder engines**: Set both Vdrive jumpers for your coils; the same rule applies to both (5V for smart coils and Mazduino IGBT modules; for other igniters follow their data)

- **Alternative Use**: When channels 5-6 are used as switching control, match the voltage (5V or 12V) to the load

- **Location**: Vdrive 1-2-3-4 and Vdrive 5-6 are two **different** jumpers, both on the bottom of the PCB (see jumper photo). Set them before final installation

#### Knock/PC13 Input Selection (JP9)
- **Knock Mode**: Knock sensor input for engine knock detection (factory default)

- **PC13 Mode**: Direct access to the MCU pin for custom functions

- **Factory default**: The **Knock** side is bridged when the board ships. The PCB is marked **JP9**, **Knock** and **PC13**. To use PC13, remove the solder from the Knock side and bridge the PC13 side

![Mazduino Mini 6ch](img/mini6ch/mazduino-mini-6ch-v1.3B-jumper.jpeg)

### Middle Configuration Zone

#### JP5 & JP4 - Sensor Pullup Configuration
- **JP5**: 5V pullup for the CKP (Crankshaft Position) signal

- **JP4**: 5V pullup for the CMP (Camshaft Position) signal

#### JP2 & JP3 - Sensor Type Selection
- **JP2**: CKP signal mode (VR or Hall sensor)

- **JP3**: CMP signal mode (VR or Hall sensor)

![Mazduino Mini 6ch](img/mini6ch/IMG_6230.jpeg)

### Left Configuration Zone

#### JP6 - Stepper Motor Enable
- **Function**: Controls enabling of the stepper motor driver (Idle Stepper bypass)

- **Application**: Idle Air Control (IAC)

#### JP13 - Stepper Driver Selection (New in v1.3E)
- **Closed (bridged)**: For an **A4988** driver

- **Open**: For a **DRV8825** driver

- **Silkscreen**: "A4988:CLOSE / DRV:OPEN"

#### JP7 - Knock Sensor Filter Bypass
- **Function**: Bypasses the internal filter for the knock input on the ECU connector (pin 8)

- **Changed in v1.3E**: JP8 no longer exists

![Mazduino Mini 6ch](img/mini6ch/mazduino-mini-6ch-v1.3B-jumper2.jpeg)

### Launch Pullup
Pullup on the spare input 3 pin (pin 40), used when that pin serves a launch control activation button or another input that needs a pullup. It is marked **PULLUP LNCH** on the board. Bridge this jumper if the launch button switches to ground.

### Jumper Configuration Tips

- **VR Sensors**: Select VR mode (signal goes through the VR Conditioner module) and **remove** the pullup — a pullup loads the VR sensor coil

- **Hall / Optical Sensors**: Select Hall mode and **fit** the pullup (JP5 for CKP, JP4 for CMP). Hall sensors are usually open-collector and cannot drive a HIGH level on their own; without a pullup the trigger pin floats and picks up noise, which causes trigger errors while the engine is running. Remove the pullup only for sensors with a 5V push-pull output

## Wiring and Installation

### Connector Pin Mapping

Mazduino Mini 6CH v1.3E uses a 48-pin Yamaha ECU connector with the following pin assignment:

![Mazduino Mini 48-pin Connector](img/mazduino-48p-connector.jpeg)

#### Connector Layout
```
 1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16
17  18  19  20  21  22  23  24  25  26  27  28  29  30  31  32
33  34  35  36  37  38  39  40  41  42  43  44  45  46  47  48
```

#### Pin Assignment (v1.3E)

| Pin | Function | Description |
|-----|----------|-------------|
| 1 | 12V ECU | Main ECU power supply |
| 2 | IDLE1 | Idle control output 1 |
| 3 | IDLE2 | Idle control output 2 |
| 4 | CANH | CAN bus high |
| 5 | 5V | 5V reference output |
| 6 | AC-OUT / AC COMPRESOR | AC compressor control |
| 7 | FUEL PUMP | Fuel pump relay control |
| 8 | **Knock/PC13** | Knock sensor input or direct MCU pin access — selected with JP9 (factory default: Knock) |
| 9 | VR1- | VR conditioner input 1 negative |
| 10 | VR2- | VR conditioner input 2 negative |
| 11 | Stepper B2 | Stepper motor phase B2 |
| 12 | Stepper B1 | Stepper motor phase B1 |
| 13 | Stepper A1 | Stepper motor phase A1 |
| 14 | Stepper A2 | Stepper motor phase A2 |
| 15 | Injector 5 | Injector 5 or spare high-current low-side output |
| 16 | Injector 6 | Injector 6 or spare high-current low-side output |
| 17 | Main Relay | Main relay control (low current low side) |
| 18 | **Spare Analog Input 1 / PPS1** | Spare analog input 1 or Pedal Position Sensor 1 for ETB |
| 19 | VSS | Vehicle Speed Sensor |
| 20 | **AC-IN / AC Switch** | AC switch input (accepts **GROUND** only as the ON signal) |
| 21 | CANL | CAN bus low |
| 22 | **GND** | ECU ground |
| 23 | FAN | Fan relay control |
| 24 | **Ignition 6** | Ignition channel 6 or switching control (5V/12V per Vdrive 5-6) |
| 25 | **Ignition 5** | Ignition channel 5 or switching control (5V/12V per Vdrive 5-6) |
| 26 | Ignition 1 | Ignition channel 1 |
| 27 | Ignition 2 | Ignition channel 2 |
| 28 | Ignition 3 | Ignition channel 3 |
| 29 | Ignition 4 | Ignition channel 4 |
| 30 | TPS | Throttle position sensor |
| 31 | MAP | Manifold absolute pressure |
| 32 | Injector 4 | Injector channel 4 |
| 33 | **ETB-** | Electronic Throttle Body negative |
| 34 | **ETB+** | Electronic Throttle Body positive |
| 35 | **Spare Analog Input 2 / PPS2** | Spare analog input 2 or Pedal Position Sensor 2 for ETB |
| 36 | Clutch | Clutch position input |
| 37 | **GND Sensor** | Sensor ground |
| 38 | **GND Sensor** | Sensor ground |
| 39 | **RPM / Tacho** | Tachometer output |
| 40 | **Spare Input 3 / TPS2** | Spare input 3 or TPS2 for ETB |
| 41 | VR1+ | VR sensor 1 positive |
| 42 | VR2+ | VR sensor 2 positive |
| 43 | **O2** | Oxygen sensor (5V analog, from a wideband controller 1-5V analog output) |
| 44 | IAT | Intake air temperature |
| 45 | CLT | Coolant temperature |
| 46 | Injector 2 | Injector channel 2 |
| 47 | Injector 1 | Injector channel 1 |
| 48 | Injector 3 | Injector channel 3 |

### Relay Output Current Limits

The main relay, fuel pump, fan, and AC outputs are low-side outputs (they switch to ground) meant to drive a **relay coil**, not to drive a large load directly.

| Output | Pin | Maximum current |
|--------|-----|-----------------|
| Main Relay | 17 | 1 A |
| Fuel Pump | 7 | 1 A |
| Fan | 23 | 1 A |
| AC Compressor | 6 | 1 A |
| Tacho | 39 | 0.1 A (signal only) |

- A standard automotive relay coil draws only about 0.1-0.25 A, so it is safe on every relay output above.
- Small resistive loads such as an LED, an indicator lamp, or a shift light (up to about 5 W) can be connected directly, as long as the current stays at or below 1 A.
- Small inductive loads such as a small solenoid are limited to 1 A.
- **Never** connect a fuel pump, fan motor, or AC compressor clutch directly to the ECU. Always use a relay.
- The tacho output is only a signal for a tachometer or dashboard. Do not use it for a relay or an inductive load.

> **Important**: Feed the + side of every relay coil the ECU controls from the same switched 12V (on with the ignition key) as pin 1, not directly from the battery. If the coil + is on the battery, current can flow back from the coil into the ECU through the output's internal protection when the key is OFF. The ECU then stays powered, and the main relay may not turn off.

### MCU Pin Mapping (v1.3E)

**STM32F427VGT6** pin assignment for v1.3E. **Not a single pin moved from v1.3D and v1.3C.** The last column records the changes made on v1.3C relative to v1.3B, for users coming from older boards, and the pins newly used on v1.3E.

| Function | MCU Pin | Change |
|----------|---------|----------------------|
| Ignition Output 1 | PE15 | — |
| Ignition Output 2 | PE14 | — |
| Ignition Output 3 | PD13 | — |
| Ignition Output 4 | PE5 | — |
| Ignition Output 5 | PE2 | — |
| Ignition Output 6 | PE3 | — |
| Injection Output 1 | PD8 | — |
| Injection Output 2 | PB15 | — |
| Injection Output 3 | PB14 | — |
| Injection Output 4 | PB13 | — |
| Injection Output 5 | PD9 | — |
| Injection Output 6 | PE8 | — |
| MAP Sensor | PA0 | — |
| **TPS** | **PA6** | **Moved from PA3** |
| IAT Sensor | PA5 | — |
| CLT Sensor | PA4 | — |
| O2 Sensor | PA1 | — |
| Battery/Voltage Reff | PA7 | — |
| Analog Spare Input 1 | PB0 | — |
| Analog Spare Input 2 | PB1 | — |
| Analog Spare Input 3 | PA2 | — |
| AC Input | PB5 | — |
| Clutch Input | PE12 | — |
| VSS | PD7 | — |
| CKP | PD3 | — |
| CMP | PD4 | — |
| Tacho | PC9 | — |
| Fuelpump Relay | PC8 | — |
| FAN Relay | PA15 | — |
| AC Compresor Relay | PC7 | — |
| Main Relay | PC5 | — |
| Idle 1 | PD10 | — |
| Idle 2 | PE9 | — |
| Stepper DIR | PD12 | — |
| Stepper ENBL | PD14 | — |
| Stepper STEP | PD15 | — |
| **Knock** | **PA3** | **Moved from PC0** |
| ETB-DIR | PB8 | — |
| ETB-DIS | PB9 | — |
| ETB-PWM | PA8 | — |
| TXD1 | PA9 | — |
| RXD1 | PA10 | — |
| TXD3 | PB10 | — |
| RXD3 | PB11 | — |
| TXCAN | PD1 | — |
| RXCAN | PD0 | — |
| SD CS | PD2 | — |
| SPI3 CLK | PC10 | — |
| SPI3 MISO | PC11 | — |
| SPI3 MOSI | PC12 | — |
| Test point | PC2 | New in v1.3E |
| Test point | PC3 | New in v1.3E |
| Board revision ID | PC4 | New in v1.3E |

### Wiring Notes
- **CAN Termination**: A 120 Ω termination resistor is permanently fitted on the board. Make sure the whole CAN bus still has exactly two terminators — see [Onboard CAN Termination](#onboard-can-termination)
- **AC Switch Logic**: Pin 20 accepts GROUND only as the ON signal — do not connect 12V directly. Also make sure the AC switch configuration in the firmware uses GROUND logic for ON
- **ETB**: Connect the ETB to pins 33 (ETB-) and 34 (ETB+), TPS2 to pin 40, and the Pedal Position Sensors PPS1/PPS2 to pins 18/35
- **Reference**: More sensor wiring information on the [Speeduino Wiki][speeduino-wiring]

[speeduino-wiring]: https://wiki.speeduino.com/en/wiring/system

## Hardware Information

### VR-Conditioner Module
By default, Mazduino Mini 6CH v1.3E only supports digital CKP and CMP signals, such as hall and optical sensors. Vehicles that still use VR sensors need the VR conditioner module (DIP 8) added, or the sensor can be converted to hall. VR sensors connect to VR1+/VR2+ (pins 41, 42) and VR1-/VR2- (pins 9, 10).

![VR Module](img/mini6ch/vr-conditioner-module.jpeg)

### Idle Control
Mazduino Mini 6CH v1.3E supports Idle PWM through 2 low-side outputs (IDLE1 and IDLE2, pins 2 and 3).

Idle Control with a stepper motor requires an add-on module, the Idle Stepper Motor Module, with an **A4988** or **DRV8825** driver. Set JP13 to match the fitted driver: **closed for A4988, open for DRV8825**. The A1/A2 and B1/B2 phase outputs are on pins 11-14.

![Stepper Module](img/mini6ch/drv8825-stepper.jpeg)

### Onboard CAN Termination
- **120 Ω termination resistor**: **Permanently** fitted between CANH (pin 4) and CANL (pin 21). There is no jumper to disconnect it

- **When this is correct**: The ECU is at an **end** of the CAN bus. A healthy CAN bus has exactly **two** 120 Ω terminators, one at each end

- **CAUTION**: If the ECU is installed in the **middle** of a bus whose two ends are already terminated, the total resistance drops to 40 Ω and the bus may fail to communicate. In that case **remove one of the other terminators**, or remove the termination resistor (R13) from the board

- **Other Mazduino devices**: Racedash and the WBO CAN Controller may also carry their own terminators — count the terminators across the whole network, not per device

## Software Tuning

### Download Software
Download TunerStudio (version 3.3.01 or newer): [TunerStudio Downloads][tunerstudio-dl]

![TunerStudio](img/manual/ts-download-page-overview.png)

[tunerstudio-dl]: https://www.tunerstudio.com/index.php/downloads

### v1.3E Firmware Settings
- **[Mazduino-FW](https://github.com/mazduino/mazduino-fw)**: Mazduino's firmware based on rusEFI, compatible with the official rusEFI firmware. Use the `mazduino-mini6ch` build, the same as v1.3C and v1.3D
- **Analog divider ratio** (Analog Input Settings): set to **1.56**. Tunes from v1.3D or older boards use 1.516; with that value every analog sensor reads about 3% low
- **Pullup resistor** (CLT sensor and IAT sensor): **2700** Ω
- **Status LEDs**: The firmware drives the three LEDs on the board: PB7 as **Community Comms LED**, PB6 as **Trigger error LED** and PB4 as **Critical error LED**. All of them are in the **Status LEDs** menu. A new tune already uses these pins. On an older tune, pick **LED 2 v1.3C+ / VVT v1.4 (PB6)** in **Trigger error LED**. Available in firmware Nightly 2026-12-09 or newer
- **Trigger Oscilloscope**: v1.3E routes the crank signal from the VR1 input to the MCU, so its waveform can be viewed in the **Trigger Oscilloscope** logger (Diagnostics & High Speed Loggers tab in TunerStudio). Knock sensing and the trigger scope share one ADC, so first turn off **Knock sensing** in **Knock Control**, Burn, then restart the ECU. Turn it back on when you are done. Available in firmware Nightly 2026-12-09 or newer
- **Download**: Firmware and configuration files are on the [downloads page](downloads.md)

## Wiring Diagram

### Sensor Wiring
![Sensor Wiring](img/sensor-wiring.png)

### Injector Wiring
![Injector Wiring](img/injector-wiring.png)

### Ignition Wiring
![Ignition Wiring](img/ignition-wiring.png)

## v1.3E Important Notes

### Ignition System Requirements
- **Smart coils**: can be connected directly; Vdrive 1-2-3-4 and Vdrive 5-6 at 5V (factory default)

- **Dumb coils**: need an external IGBT/igniter, such as the [IGBT 4CH](igbt-4ch.md); keep Vdrive at 5V for a Mazduino IGBT module with one output per input, which is usually enough (if it does not trigger, check the wiring, ground and signal); for another maker's igniter follow its data. Vdrive 1-2-3-4 and 5-6 are set separately

### Migrating from v1.3D
- **Analog divider ratio**: Change to **1.56** (from 1.516) — required

- **CLT and IAT Pullup resistor**: Make sure it is **2700** Ω

- **Stepper Driver**: If you use an A4988, close JP13. For a DRV8825 leave it open

- **Pinout and Wiring**: Nothing changed — a v1.3D harness can be used directly

### Migrating from v1.3C or v1.3B
Also follow the [migration steps on the v1.3D page](mazduino-mini-6ch-v1.3d.md), then the v1.3D migration steps above.

## Wiring Harness

Per-pin wire size recommendations for Mazduino Mini 6CH v1.3E, with a count of wires for each size, are in [Harness Wire Size Recommendations](rekomendasi-ukuran-kabel.md).
