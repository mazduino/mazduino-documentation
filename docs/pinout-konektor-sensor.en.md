# Sensor Connector Pinouts

The photos show the **harness connector, seen from the front**. Pins are counted
from the left. Match the latch position first.

!!! warning "Measure before you connect"
    Pin order and wire colours can differ between cars. Measure 12V, 5V and GND
    with a multimeter before connecting to the ECU. Never put 12V on the TPS or MAP,
    they run on 5V.

<a id="coil-honda-k20-k24"></a>

## Honda K20 / K24 Coil

![Honda K20/K24 coil connector](img/pinout/coil-honda-k20-k24.jpg)

Latch on the **right**.

| Pin | Function | Connect to |
|---|---|---|
| Left (round side) | 12V | 12V from a fused ignition relay |
| Middle | GND | Engine ground |
| Right (latch side) | SIG | ECU ignition output, 5V signal (not the LITE IGBT variant) |

Pin numbers differ between sources, so follow the latch position in the photo.

This is a **smart coil**, so no IGBT module is needed. The
ignition output of a Mazduino ECU is **5V** by default, so it is safe unless
[the jumper](faq-pengapian.md#jumper-tegangan-ignition) was changed.

<a id="coil-suzuki-swift-ertiga"></a>

## Suzuki Swift / Ertiga Coil

![Suzuki Swift/Ertiga coil connector](img/pinout/coil-suzuki-swift-ertiga.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| Left | 12V | 12V from a fused ignition relay |
| Middle | GND | Engine ground |
| Right | SIG | ECU ignition output, 5V signal (not the LITE IGBT variant) |

This is a **smart coil**, so no IGBT module is needed. The
ignition output of a Mazduino ECU is **5V** by default, so it is safe unless
[the jumper](faq-pengapian.md#jumper-tegangan-ignition) was changed.

<a id="tps-great-corolla"></a>

## Great Corolla TPS (4-pin)

![Great Corolla TPS connector](img/pinout/tps-great-corolla.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | GND | Sensor ground on the ECU |
| 2 | TPS | TPS input on the ECU |
| 3 | Not used | - |
| 4 (right) | 5V | 5V reference from the ECU |

For the Toyota 4A-FE and 5A-FE.

Some sensors have the signal on pin 3. Once connected, press the throttle
slowly: TPS must rise smoothly. If it jumps from 0 to 100% or does not move, move the signal
wire to pin 3.

Once connected, calibrate the TPS in **Sensors → TPS**.

<a id="tps-toyota-3-pin"></a>

## Toyota TPS (3-pin)

![Toyota 3-pin TPS connector](img/pinout/tps-toyota-3pin.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | 5V | 5V reference from the ECU |
| 2 (middle) | GND | Sensor ground on the ECU |
| 3 (right) | SIG | TPS input on the ECU |

The pin numbers are printed on the back of the connector.

Fits the Corolla 1NZ-FE, 2NZ-FE, 1ZZ-FE and 3ZZ-FE. Other Toyota engines can
differ, for example 2ZZ-GE and 3RZ-FE, so measure first.

## Toyota MAP

![Toyota MAP connector](img/pinout/map-toyota.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | GND | Sensor ground on the ECU |
| 2 (middle) | MAP | MAP input on the ECU |
| 3 (right) | 5V | 5V reference from the ECU |

Other Toyotas are usually the same, but measure first.

## Great Corolla Idle

![Great Corolla idle connector](img/pinout/idle-great-corolla.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | IDLE2 | ECU IDLE2 output |
| 2 (middle) | 12V | 12V from a fused relay |
| 3 (right) | IDLE1 | ECU IDLE1 output |

!!! warning "Soluna"
    On the Soluna, the IDLE2 pin goes to **ground**, not to the IDLE2 output.

## Honda Jazz CMP

![Honda Jazz CMP connector](img/pinout/cmp-honda-jazz.jpg)

Latch on **top**.

| Pin | Function | Connect to |
|---|---|---|
| 1 (left) | 12V | 12V |
| 2 (middle) | GND | Sensor ground on the ECU |
| 3 (right) | SIG | CMP input on the ECU |

See the hardware page of your board for the ECU pins.
