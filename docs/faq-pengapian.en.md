# Ignition FAQ

This page helps you identify the coils on your engine, then choose how to
connect them to a Mazduino ECU.

**Every coil with an igniter (IGBT) inside works with the signal outputs of a
Mazduino ECU.** So the most important step is to check whether the igniter is
built into the coil. Such coils usually have 3 or 4 wires, but
[the number of wires alone is no proof](#does-a-coil-with-3-4-or-5-pins-have-to-be-a-smart-coil).

| Your coil | Connection to the ECU |
| :--- | :--- |
| **Smart coil** (igniter inside the coil) | Straight to an ECU ignition signal output |
| **Dumb coil** (no igniter) | Through an IGBT module. For 2 wasted spark coils, a LITE with IGBTs also works |
| Not sure | [Identify it first](#smart-coil-or-dumb-coil-how-do-i-find-out), do not connect it |

!!! warning "Four things that destroy coils or the ECU, or are dangerous"
    - **A dumb coil straight on a signal output damages the ECU.** That output
      is not made for coil current, and the coil answers with a spike of
      hundreds of volts every time its current is cut.
    - **A smart coil behind an IGBT does not work.** A smart coil waits for a
      signal voltage, while an IGBT only connects the wire to ground.
    - **The wrong dwell burns coils.** Set the dwell from the coil's data before
      the first test.
    - **Never test for spark near fuel.** Make sure there is no fuel leak or
      vapour, switch the pump off and unplug the injectors.

---

## Will my coil work?

Usually yes, as long as it is connected the way its type needs and its dwell is
known. What matters is not the make of the car but whether there is an
**igniter** (a high-current switch) inside the coil.

An ECU ignition output is either a 5V or 12V **signal**, or an **IGBT** that
switches the coil current itself. This is what each board has:

| Board | Ignition outputs | Connects directly |
| :--- | :--- | :--- |
| [LITE v0.1](mazduino-lite-v0.1.md) | 2 signals | Smart coil |
| LITE [v0.2](mazduino-lite-v0.2.md) and [v0.3](mazduino-lite-v0.3.md), **COP only** | 2 signals | Smart coil |
| LITE v0.2 and v0.3, **IGBT** | 2 IGBTs | Dumb coil |
| [Compact 4CH](mazduino-compact-4ch-v2.5.md) | 4 signals | Smart coil |
| [Mini 6CH](mazduino-mini-6ch-v1.3e.md) | 6 signals | Smart coil |
| [Core](mazduino-core-rev1.md) | 6 signals | Smart coil |
| [X600](mazduino-x600.md) | 6 signals | Smart coil |
| [Mega100](mazduino-mega100.md) | Set by the Speeduino board | Set by the Speeduino board |

On signal outputs, dumb coils must go through an IGBT module. The IGBT variant
of the LITE cannot run smart coils, and each output drives only one dumb coil.

The modules are [IGBT 4CH](igbt-4ch.md) for engines with up to 4 cylinders and
[IGBT 8CH](igbt-8ch.md) for 5 to 8 cylinders.

A jumper on the board selects the signal voltage. For smart coils use **5V**,
unless the coil's data asks for 12V. Check the jumper before you connect the
coil, because the wrong level can damage it.

For the IGBTs on a LITE and the Mazduino IGBT modules, use **5V** as well when
one output drives one IGBT; that is usually enough. If it does not trigger, check the wiring, ground and
signal. For another maker's igniter, follow its data.

For 4 dumb coils on a LITE, one output drives two IGBTs: use **12V** to be
safe. You may try 5V first; if a coil does not fire, change it to 12V. Use 12V
only when no smart coil is on an ignition output, because a 12V signal damages
a 5V smart coil. Switch the ECU off before you change the jumper.

## Why do most ECUs have no IGBTs inside?

- **Heat and current.** Coil current can be a few amps up to more than ten. A
  switch for that current needs cooling.
- **Interference.** That current is switched on and off all the time. Its path
  is better kept away from the parts of the ECU that read the sensors.
- **Easy to replace.** If a coil driver fails, you replace the module or the
  coil, not the ECU.
- **Smart coils do not need them**, because the igniter is already in the coil.

The IGBT variant of the LITE is made for one common case: a 4-cylinder engine
with 2 dumb wasted spark coils.

## Which coils should I buy?

If you do need to buy coils, choose **smart COP coils** that:

- have clear data: the function of every pin, the signal voltage and the dwell;
- fit the length and mounting of your spark plug wells;
- are easy to find again, together with their connectors.

If your original coils are still good, there is no need to change them. Dumb
coils with an IGBT module work well too.

**Toyota Avanza** and **Suzuki Ertiga**: their coils work with Mazduino ECUs.
Still check the coils on your own car, because they can differ by year, and set
the dwell from the data of that coil.

According to [published technical data](#sources-and-further-reading), these are smart
coils too. The list comes from that data, not from our own tests:

- **Honda L12, L13 and L15 non-turbo**, not i-DSI (Jazz, Brio, City and others),
  and **Honda K20**. Pin 1 = signal, pin 2 = ground to the cylinder head,
  pin 3 = +12V.
- **Toyota 1NZ** (Yaris), **1ZZ and 2ZZ** (Corolla). For the pins, see the car's
  wiring diagram.

A car that is not named here may still work. Check it as described below,
because coils can differ between years and variants. A replacement coil is not
always the same as the original either.

---

## Smart coil or dumb coil: how do I find out?

Use both methods together. If the results do not agree, do not connect the coil
yet.

### 1. Read the car's wiring diagram

It is a **dumb coil** if:

- there is a separate **igniter** or **power transistor** box between the ECU
  and the coil, or
- the coil has only +12V and one wire to the ECU or igniter.

It is a **smart coil** if:

- the coil has +12V, ground and a signal wire from the ECU, with a transistor
  symbol inside the coil, or
- the coil has **IGT** and **IGF** pins (Toyota). IGT is the 5V signal from the
  ECU. IGF is a return signal for the original ECU and is not used by the
  Mazduino firmware.

### 2. Measure with a multimeter

1. Switch the ignition off and unplug the coil.
2. Select the lowest ohm range. Touch the two probes together, note the reading
   and subtract it from your measurements.
3. Measure between the **+12V** pin and the **signal** (or negative) pin of the
   coil. Swap the probes and measure again.

| Reading | Meaning |
| :--- | :--- |
| Very low, roughly 0.2 to a few ohms | Dumb coil: you are measuring the primary winding directly |
| Open circuit (OL), or far higher | Probably a smart coil: there is an igniter in between |

A dumb coil with a broken winding also reads OL, so always compare with the
wiring diagram.

!!! warning "Do not experiment with 12V"
    Do not put 12V on a pin whose function you do not know to see whether the
    coil sparks. It can destroy the coil and its igniter in an instant.

## Does a coil with 3, 4 or 5 pins have to be a smart coil?

**No.** Only 2 pins give a certain answer: a single coil with 2 pins is a dumb
coil. Anything more has to be checked.

| Example | Pins | Why it is not a smart coil |
| :--- | :---: | :--- |
| Some VW 1.8 Turbo, Nissan S13 and S14 | 3 | The igniter is separate, outside the coil |
| Some coil packs (one body, two coils) | 3 | Two dumb coils sharing +12V |
| Bosch Motorsport C90i-pro | 4 | Extra pins: ground and ion signal |

On the other hand, the Honda coils in the list above also have 3 pins, and
they are smart coils.

---

## I have dumb coils. What now?

1. Choose the driver:
    - **LITE, IGBT variant**: for 2 dumb wasted spark coils. The **Ground Coil**
      wire must be connected. See
      [Coils and Ignition Channels](mazduino-lite-v0.3.md#coils-and-ignition-channels).
    - **4 dumb coils on a LITE**: the **COP only** variant plus an IGBT module,
      using the ignition signal. See
      [Coils and Ignition Channels](mazduino-lite-v0.3.md#coils-and-ignition-channels).
    - **Other boards**: put an [IGBT 4CH](igbt-4ch.md#wiring) or
      [IGBT 8CH](igbt-8ch.md#wiring) between the ECU and the coils.
    - **The car's own igniter** can be used if its pinout, signal voltage and
      polarity are known. Some igniters work the other way round: they charge
      the coil while the signal is low.
2. Leave **Ignition Output Mode** at `default` for the Mazduino IGBT modules.
3. Never put two drivers in a row. The outputs of a LITE with IGBTs must not go
   into an IGBT module.

<a id="berapa-dwell-yang-benar"></a>

## What is the right dwell?

Follow the coil's data. The firmware starts with 4 ms at every RPM and voltage,
and that is **not necessarily safe** for your coil. Two examples from Bosch
datasheets:

| Coil | Maximum current | Dwell to reach it at 12V | At 14V |
| :--- | :---: | :---: | :---: |
| P65-T (smart coil) | 7 A | 3.94 ms | 3.07 ms |
| C90i-pro (dumb coil) | 16 A | 1.89 ms | 1.52 ms |

With the engine running the voltage is around 14V. A 4 ms dwell is over the
limit of both coils, far over for the second one. These numbers are only
examples, not settings for other coils.

- When battery voltage goes up, the dwell has to go down. Fill in the voltage
  correction curve in [Dwell](tunerstudio-ignition.md#dwell) as well.
- No data? Look for it first, or use a coil that has data. A coil that gets hot
  quickly means the dwell is too long.
- The Spark buttons in [Bench Test](tunerstudio-controller.md#bench-test) use
  **On Time** as the dwell. Set it to the coil's data before you press them,
  especially if you used it for an injector test before.

## It is connected. What next?

- Enter the coil settings: [Injectors, Coils and Fans](start-injector-coil-kipas.md).
- Test every coil with the engine off: [Output Test](start-tes-output.md).
- Coil ground and +12V: [Ignition Coil Wiring](persiapan-sensor-wiring.md#wiring-koil-pengapian-4-silinder-cop).
- No spark: [First Start Troubleshooting](start-troubleshooting.md#sinkron-tapi-tidak-ada-percikan).

---

## Sources and Further Reading

- [Ignition FAQ in the rusEFI wiki](https://wiki.rusefi.com/FAQ-Ignition/): a
  general discussion for every rusEFI-based ECU.
- Bosch Motorsport datasheets:
  [C90i-pro](https://www.bosch-motorsport.com/content/downloads/Raceparts/Resources/pdf/Data%20Sheet_68460683_Ignition_Coil_C90i-pro.pdf)
  and
  [P65-T](https://www.bosch-motorsport.com/content/downloads/Raceparts/Resources/pdf/Data%20Sheet_68257803_Ignition_Coil_P65-T.pdf).
- Coil data from Haltech:
  [finding an igniter inside a coil](https://support.haltech.com/portal/en/kb/articles/internal-igniter-or-not),
  [Honda L12 to L15](https://support.haltech.com/portal/en/kb/articles/l-engine),
  [Honda K20](https://support.haltech.com/portal/en/kb/articles/thomas-te)
  and [Toyota 1NZ/ZZ](https://support.haltech.com/portal/en/kb/articles/toyota-coil-on-plug-yaris-zz).
- [Toyota IGT and IGF signals](https://automotivetechinfo.com/wp-content/uploads/2021/07/How-to-Find-Toyota-Ignition-System-Faults-Fast.pdf) (PDF).
