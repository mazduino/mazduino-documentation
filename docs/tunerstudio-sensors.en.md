# Sensors Menu

The **Sensors** menu holds the inputs, calibration and filters for every sensor the ECU reads: temperatures, TPS, pedal, MAP, baro, MAF, O2, and the oil, fuel, turbo and auxiliary sensors. When a sensor reading in the TunerStudio dashboard is wrong, the fix is almost always in this menu.

The menu is the **Sensors** button at the top of the TunerStudio window.

Input pins come preset for each board, for example **CLT (PA4)** or **MAP (PA0)** on the Mazduino Lite. The dropdown name shows the function and the STM32 pin. Where the pin sits on the connector is on each board's page. Older board revisions may need a few pins changed, see [pins to change](downloads.md#pin-yang-perlu-diubah-pada-revisi-lama).

!!! note "Values in the screenshots"
    The screenshots on this page come from a sample Mazduino LITE project. The numbers are that project's values, not recommendations. Fill in the values for the sensors you use.

Many dialogs in this menu have a **Raw ...** gauge on the right. It shows the raw sensor voltage. Use it to check the wiring before changing the calibration: if the raw voltage is already wrong, the problem is the wire or the sensor, not the setting.

## Menu Contents

- [Chassis Sensors](#chassis-sensors)
- [Analog Input Settings](#analog-input-settings)
- [CLT Sensor](#clt-sensor)
- [IAT Sensor](#iat-sensor)
- [TPS](#tps)
- [Accelerator Pedal](#accelerator-pedal)
- [MAP Sensor](#map-sensor)
- [MAP Sampling](#map-sampling)
- [Baro Sensor](#baro-sensor)
- [MAF Sensor](#maf-sensor)
- [CAN O2 Sensors](#can-o2-sensors)
- [Analog O2 Sensor](#analog-o2-sensor)
- [rusEFI Wideband Tools](#rusefi-wideband-tools)
- [ETB-style Idle Valve Position Sensor](#etb-style-idle-valve-position-sensor)
- [SENT Inputs](#sent-inputs)
- [Oil Sensors](#oil-sensors)
- [Fuel Sensors](#fuel-sensors)
- [Turbo Sensors](#turbo-sensors)
- [Aux Sensors](#aux-sensors)
- [Wrong Sensor Reading? Check This](#wrong-sensor-reading-check-this)

---

## Chassis Sensors

**Sensors → Chassis sensors** holds four dialogs:

- **Misc sensors**: switch inputs and extra pressure sensors (see below).
- **Vehicle speed sensor**: VSS input and gear detection.
- **Ambient temp sensor**: outside air temperature thermistor. Fit it before any turbo/supercharger, near the air filter.
- **A/C Pressure**: linear A/C refrigerant pressure sensor, set with two voltage and value points (**Low voltage/Low value**, **High voltage/High value**).

### Misc Sensors

| Field | Description |
|---|---|
| **Clutch Down** / **Clutch Down mode** | Clutch switch with the pedal fully pressed. Can trigger launch control and flat shift. |
| **Clutch Up** / **Clutch Up mode** | Clutch switch with the pedal fully released. |
| **Brake Pedal** / **Brake Pedal Mode** | Brake switch. |
| **Turbo Speed Sensor** / **Turbo Speed Multiplier** | Turbo shaft speed input. The multiplier is enabled once the pin is set. |
| **Throttle inlet pressure sensor** | Pressure sensor before the throttle, after the turbo and intercooler. Uses the same calibration as the MAP sensor. |
| **Compressor discharge pressure sensor** | Pressure sensor after the turbo, before the intercooler. Uses the same calibration as the MAP sensor. |

The pin **mode** sets the internal pull-up/pull-down and whether the signal is inverted. For a switch that connects the pin to ground, pick **INVERTED PULLUP**: the internal pull-up is on, and a pin pulled to ground reads ON.

The flex fuel sensor is not here but under **Fuel sensors → Flex**.

### Vehicle Speed Sensor

This dialog sets vehicle speed and gear detection. VSS is needed by, among others, [fuel consumption](firmware/fuel-consumption.md) and the DFCO speed limits.

**Speed sensor:**

- **Input**: the VSS signal pin. Many boards have a default pin, for example **VSS (PD7)** on the Mazduino Lite.
- **Filter parameter**: set it so speed responds quickly without jitter. A larger value is smoother but slower.
- **Wheel revolutions per kilometer**: wheel turns per kilometer. Work it out from the tyre size.
- **Speed sensor gear ratio**: sensor turns per wheel turn. Sensor on the transmission output: enter the differential ratio. Sensor on the wheel hub: enter 1.0.
- **Speed sensor tooth count**: pulses per turn of the shaft the sensor reads.

When **Enable CAN VSS** is on (in the [CAN-bus menu](tunerstudio-canbus.md#can-vehicle-speed-sensor)), the physical input part is hidden.

**Gear Detection:** enter **Wheel revolutions per kilometer**, **Final drive ratio**, **Forward gear count**, then each gear ratio. The ECU works out the current gear from RPM and speed.

Check the result on the speed gauge: drive at a steady speed and compare with the speedometer or a GPS. If the error is constant, fix revs/km first.

## Analog Input Settings

**Sensors → Analog input settings**

| Field | Description |
|---|---|
| **ADC vRef voltage** | ADC reference voltage. |
| **Grab baro value from MAP** | Reads the MAP sensor when the ECU starts and uses it as baro pressure. |
| **Analog divider ratio** | Ratio of the board's analog input voltage dividers. |

**ADC vRef** and **Analog divider ratio** come preset for the board. Do not change them unless the board page says so. Changes in this dialog apply only after an ECU restart.

## CLT Sensor

**Sensors → CLT sensor**

![CLT Sensor](img/tunerstudio/sensors-clt.jpg)

Coolant temperature sensor (NTC thermistor). CLT drives cold enrichment, cranking, idle, fans and many protections, so its calibration must be right.

- **Input channel**: the board's CLT pin, for example **CLT (PA4)**.
- **Pullup resistor**: the board's pull-up value. Keep the board default.
- **Common CLT Sensors**: pick a preset (GM CLT, Miata NA, Miata NB, Bosch Various). The preset fills the three temperature and resistance pairs below it.
- **Lowest/Middle/Highest temperature** and **Resistance @ LT/MT/HT**: three calibration points. If your sensor is not in the presets, measure its resistance at three temperatures (for example ice water, room temperature, boiling water) and enter them here. Use points far apart.
- **Linear characteristic**: for a sensor with linear output rather than a thermistor. Normal thermistor: **no**.

Check the result: on an engine that has sat overnight, CLT should be close to the outside air temperature. Once hot, compare with an IR thermometer on the thermostat housing.

## IAT Sensor

**Sensors → IAT sensor**

Same as CLT: **Input channel**, **Pullup resistor**, the **Common IAT Sensors** preset (GM IAT, Miata NA/NB, Miata MSM IAT2, Bosch Various), then three temperature and resistance points. The preset and calibration fields are enabled once **Input channel** is set.

!!! warning "IAT with no input"
    If the IAT **Input channel** is left at **NONE**, the firmware assumes 0 °C intake air when it works out the charge temperature. Fuel is then calculated for denser air than is really there, so the mixture runs richer and shifts as the engine temperature changes.

    Set **Input channel** to the board's IAT pin (for example **IAT (PA5)** on the Mazduino Lite) and fit the sensor. If intake air temperature comes from another device on the CAN bus, use [CAN Sensor Input](firmware/can-sensor-input.md) with IAT as the target.

How IAT affects fuel is set in the Fuel menu (charge temperature), see [Fuel Menu](tunerstudio-fuel-system.md).

## TPS

**Sensors → TPS**

![TPS](img/tunerstudio/sensors-tps.jpg)

TPS drives acceleration enrichment, idle detection, DFCO, and the load on Alpha-N engines.

**Throttle Body #1 Sensor(s):**

- **Primary sensor input**: the board's TPS pin, for example **TPS (PA3)**.
- **Primary closed** / **Primary open**: TPS voltage with the throttle closed and fully open. The firmware works in volts, not ADC counts.
- **Secondary sensor input**: second sensor, only for an electronic throttle body (ETB) with two sensors. Cable throttle: **NONE**.

**Calibrating a cable throttle:**

1. Ignition ON, engine off.
2. Release the pedal, press **Grab Closed Throttle voltage**.
3. Press the pedal fully (or turn the throttle to its stop), press **Grab Fully Opened Throttle voltage**.
4. Burn. Check the TPS gauge: 0% released, 100% fully open.

Do not use the TPS calibration built into TunerStudio. The Grab buttons in this dialog are the right ones.

With an ETB, the Grab buttons are replaced by **Auto Calibrate ETB 1** (and **Auto Calibrate ETB 2** for a second throttle body). They are enabled with ignition voltage present and the ETB turned on.

**TPS/PPS Limits:**

- **TPS/PPS minimum valid value** / **maximum valid value**: a percentage outside this range means a failed sensor. Also applies to the pedal.
- **TPS/PPS Error Detection Threshold**: the largest allowed difference between the primary and secondary sensor before it counts as an error (for dual sensors).

When TPS reads as failed, features that need TPS (such as DFCO) turn off too. Check the wiring and calibration before changing these limits.

**ETB Position Sensors special cases** is enabled only when an ETB is used. **Ford/Toyota redundant TPS mode** is for sensors whose second channel has a special scale. Other throttle bodies: **no**.

## Accelerator Pedal

**Sensors → Accelerator pedal**

Only for drive-by-wire (ETB). A cable throttle does not use this dialog.

- **Accelerator position primary sensor** and **secondary sensor**: the two pedal sensor inputs.
- **Up (idle) voltage** / **Down (WOT) voltage**: calibration for each sensor. Release the pedal and press **Grab Idle/Up**, press it fully and press **Grab WOT/Down**. The buttons are enabled with the ignition ON.
- **Accelerator Exp Average**: pedal signal filter. 100% = no filtering.
- **TPS/PPS Limits** and **Pedal Position Sensors special cases** work as in the TPS dialog.

A wrong or unfinished TPS and pedal calibration makes the ECU log an error and the electronic throttle will not move. Finish both before starting the engine.

## MAP Sensor

**Sensors → MAP sensor**

![MAP sensor](img/tunerstudio/sensors-map.jpg)

**MAP common settings:**

- **Low value threshold** / **High value threshold**: pressure below or above these values is not believable, and the MAP sensor counts as failed. The indicator below shows **Good MAP Input** or **BAD Map Input**.
- **Measure Map Only In One Cylinder**: for individual intakes per cylinder (individual throttle bodies).
- **Cylinder count to sample MAP**: how many MAP samples are taken; the lowest one is used. Single throttle body: **1**. Individual throttle bodies: the number of cylinders.
- **MAP sensor ExpAverage dampening**: filter. **1** = no filtering, 0.98 = some filtering.

**MAP sensor:**

- **MAP input**: the board's MAP pin, for example **MAP (PA0)**.
- **MAP type**: pick the sensor from the list. Pick **Custom** if the sensor is not listed, then fill in **MAP value low point**, **MAP voltage low point**, **MAP value high point** and **MAP voltage high value** from the sensor datasheet. These four fields are greyed out unless the type is Custom.

The screenshot above shows **BAD Map Input** because it was taken offline without an ECU. With the ECU connected, ignition ON and engine off, MAP should show the outside air pressure (about 100 kPa near sea level).

## MAP Sampling

**Sensors → MAP sampling**

Sets when MAP is read within an engine cycle.

- **Window averaging**: when on, MAP is averaged over a crank angle window instead of read at one instant.
- The **MAP Sampling Start Angle** and **MAP Sampling Duration** curves: start angle and width of the reading window, per RPM.
- **mapExpAverageAlpha**: the same filter as in the MAP sensor dialog.

Usually no change is needed. If MAP at idle keeps moving up and down, try the filter or window averaging, and check the sensor's vacuum hose too.

## Baro Sensor

**Sensors → Baro sensor**

Outside air pressure for altitude correction.

- **Analog Sensor**: an analog baro sensor. Fill in **Baro input**, **Low Value**, **High Value** and **Type**.
- **Digital Sensor**: an LPS2x sensor over I2C, set with **LPS2x Baro SCL** and **LPS2x Baro SDA**. This part is enabled when the analog **Baro input** is empty.

The Mazduino Lite has an onboard baro sensor on PB10 (SCL) and PB11 (SDA). On a tune made before the firmware set these pins (September 2026), both fields may still be empty, so baro correction uses a fixed value. Set PB10 and PB11, burn, then restart the ECU.

Without a baro sensor, turn on **Grab baro value from MAP** in [Analog input settings](#analog-input-settings) so the ECU reads baro from MAP when it starts.

## MAF Sensor

**Sensors → MAF sensor** and **Sensors → MAF transfer function**

Only for engines that use a MAF sensor.

- **MAF ADC input** / **MAF 2 ADC input**: the sensor inputs.
- **MAF filter parameter**: a larger value for a larger intake manifold volume.

**MAF transfer function** (the voltage to airflow curve) is enabled once **MAF ADC input** is set. Fill the curve from the data for your sensor.

## CAN O2 Sensors

**Sensors → CAN O2 sensors**

For a wideband that sends its data over CAN, for example the [WBO CAN Controller](wbo-can-controller.md). The same dialog is also in the CAN-bus menu.

- **Enable CAN Wideband**: enabled only when **CAN read enabled** in [CAN Bus Settings](tunerstudio-canbus.md#can-bus-settings) is on.
- **Wideband CAN bus**: CAN1 or CAN2, the bus the wideband is on.
- **Smoothing Factor**: AFR reading filter. **1** = no filtering.
- **Force O2 sensor heating**: heats the sensor before the engine starts. Only for workshop testing. Do not leave it on: condensation in the exhaust on a cold engine can crack the sensor element.
- The **Restart all WBO** and **Update 2023 Firmware from file** buttons.

Once **Enable CAN Wideband** is on, the **CAN UEGO 1** and **CAN UEGO 2** panels appear:

- **UEGO type**: **RusEFI** (including the Mazduino WBO CAN Controller), **AEM X-series**, or **Disabled/Analog**.
- **RusEFI WBO ID** / **AEM ID**: the controller ID. Two controllers on one bus need different IDs.
- The **AFR: Valid** and **Communication ok** indicators must be green. **Timeout reading** means no data from the controller: check the bitrate, the CAN wiring and the termination.

## Analog O2 Sensor

**Sensors → Analog O2 sensor**

![Analog O2 sensor](img/tunerstudio/sensors-analog-o2.jpg)

For an O2 sensor read through an analog input: a wideband controller with a 0–5 V output, or a narrowband sensor. This dialog can be changed only while the CAN wideband is off (the line "Disable CAN O2 sensor(s) to enable this settings").

- **O2 Type**: a preset that fills the voltages and AFR values below. The choices are BPSX, Innovate, 14Point7, PLX, Narrow Band and AEM.
- **Type**: the sensor type stored in the tune.
- **low voltage** / **low value** / **high voltage** / **high value**: the voltage to AFR scale. If your wideband controller is not in the presets, take these from its manual. A wrong scale gives a wrong AFR reading, and the tune ends up wrong too.
- **Correction**: offset correction of the O2 value.
- **O2 Sensor 1 I/O → Input channel**: the board's AFR pin, for example **AFR (PA1)**.
- **Narrowband Heater output**: on/off output for a narrowband sensor heater. On while the engine runs, off when stopped or cranking. A wideband with its own controller: **NONE**.
- **O2 Sensor 2 I/O**: a second sensor, for example for a second bank.
- **Smoothing Factor**: reading filter. **1** = no filtering.

To check the scale, compare the AFR in TunerStudio with the wideband controller's display at idle. The numbers must match.

## rusEFI Wideband Tools

**Sensors → rusEFI Wideband Tools**

Tools for rusEFI wideband controllers on the CAN bus. This menu is enabled only when **CAN read enabled** and **CAN write enabled** are both on.

- **2025/2026 firmware**: pick **Wideband CAN bus** and **Target device HW ID**, then **Ping/Get FW version**, **Set Index** (changes the CAN ID), **Set sensor type**, update the firmware, or **Restart all WBO**. The controller's firmware version and build date show below.
- **Legacy 2023 (stock) firmware**: updates a controller still on the 2023 firmware. Connect exactly one controller when pressing this button, and do not use it if the controller already runs 2025 or newer firmware.
- **rusEFI Wideband 1/2 auto remap**: the ECU sets the controller ID again at start-up.

For the Mazduino WBO CAN Controller, also follow [ECU settings](wbo-can-controller.md#ecu-settings).

## ETB-style Idle Valve Position Sensor

**Sensors → ETB-style Idle valve position sensor**

Enabled only when one of the ETB H-bridges drives an idle valve. Fill in **Input**, then **Min (valve closed, low idle)** and **Max (valve open, high idle)** from the valve position sensor voltage.

## SENT Inputs

**Sensors → SENT inputs**

Inputs for digital sensors using the SENT protocol. For now only the first ETB supports a SENT TPS. Most Mazduino installations do not use this.

## Oil Sensors

**Sensors → Oil sensors → Oil pressure** and **Oil temp sensor**

- **Oil pressure**: linear oil pressure sensor. Fill in **Oil Pressure input**, then **low voltage / low pressure** and **high voltage / high pressure** from the sensor datasheet. Also used by the oil pressure protection (Setup menu).
- **Oil temp sensor**: a thermistor, set up like CLT (input, pull-up, three temperature and resistance points).

## Fuel Sensors

**Sensors → Fuel sensors**

- **Flex**: ethanol content sensor input (50–150 Hz type) and a normal or inverted signal choice.
- **Fuel pressure**: see below.
- **Fuel temp sensor**: fuel temperature thermistor, set up like CLT.
- **Fuel level sensor**: tank sender input. Fill in **Input channel**, **Low threshold** and **High threshold** (voltage outside this range counts as an error), **Filter Alpha**, **Update period**, then the voltage to tank percent curve.

### Fuel Pressure Sensor

In Mazduino Tuner, this dialog is in the sensor input group, not the Fuel menu.

**Fuel Low Pressure Sensor** (normal port injection):

- **Analog input**: the sensor input. No sensor: **NONE**.
- **sensor type**: **Absolute** (includes atmospheric pressure), **Gauge** (pressure above atmospheric) or **Differential**. Match the sensor; the wrong choice shifts the reading.
- **low voltage / low pressure** and **high voltage / high pressure**: the sensor scale from its datasheet.

**Fuel High Pressure Sensor** is only for direct injection (GDI). Port injection engines: leave it at **NONE**.

The gauges on the right show the low pressure sensor's pressure and raw voltage.

## Turbo Sensors

**Sensors → Turbo sensors**

- **EGT**: exhaust gas temperature sensors. EGT over CAN (rusEFI or AEM X-series wideband controller) is turned on in the CAN panel, EGT through an SPI chip (MAX31855) in the SPI panel. If both are used, keep the first two EGTs for CAN.
- **Electronic Wastegate position sensor**: enabled only when an ETB H-bridge drives an electronic wastegate. Fill in **Input**, **Min (fully closed, most boost)** and **Max (fully open, least boost)**.
- **Compressor discharge temp**: thermistor after the turbo, before the intercooler.

## Aux Sensors

**Sensors → Aux sensors**

- **AuxTemp1 sensor** / **AuxTemp2 sensor**: two extra thermistors for monitoring, set up like CLT.
- **Aux Sensors**: two extra linear sensors (**Input**, **Low voltage/Low value**, **High voltage/High value**), two extra speed inputs (**Aux Speed Input 1/2**), and the **Use Aux Speed Sensors for slip ratio** and **Use VSS As Second Wheel Speed** options for traction control.

Extra sensor values can be sent to a dash with [CAN Output](firmware/can-output.md).

## Wrong Sensor Reading? Check This

1. **Raw gauge**: look at the raw voltage on the Raw gauge. A steady 0 V or 5 V means a broken wire, a short to ground, or a short to 5 V.
2. **Input channel**: make sure the selected pin is the pin the sensor is wired to. Older board revisions may use different pins.
3. **Calibration**: the preset or scale must match the sensor fitted, not a sensor from another car.
4. **Burn**: a change does not apply until it is burned. **Analog input settings** changes need an ECU restart.
5. **Error limits**: for TPS and MAP, check the error indicators in the TunerStudio status bar. A sensor counted as failed turns off the features that depend on it.
6. **Sensor from CAN**: if the sensor is filled by [CAN Sensor Input](firmware/can-sensor-input.md), the value shown comes from a CAN frame, not the physical input. Check the CAN Sensor Input slots before looking for a wiring fault.
