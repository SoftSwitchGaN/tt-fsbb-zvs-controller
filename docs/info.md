## How it works

This tile is the analog controller of a four-switch buck-boost converter built with two GaN half-bridges. It drives the four gate commands BHS, BLS, OHS and OLS (uo[3:0]) with a four-phase sequence designed for zero-voltage switching. The phase durations are set from the input and output voltages, sensed as currents on IVIN (ua[4]) and IVBUS (ua[5]), and from the output of an internal error amplifier. The end of the third phase is detected on the buck low-side switch node (SNS, ua[0], with SNSK, ua[1], as Kelvin reference). An internal clock of about 465 kHz sets the period.

The error amplifier regulates the output voltage: its inverting input is FB (ua[2]) and its output is COMP (ua[3]), with an external compensation network. The setpoint is a 5-bit code on ui[5:1].

The four gate commands are intended to stay low while EN (ui[6]) = 0, ena = 0, rst_n = 0 or the internal bias is not established. Dead times are generated on chip.

### Configuration register

A 21-bit shift register holds the trims. It is written while EN = 0 and after the bias is established (uio[4] = 1): data on ui[7] (SDI), shifted on the rising edge of clk. The first bit shifted in reaches q0 after 21 clocks. q0 is read back on uio[0] (SDO). rst_n = 0 loads the default values.

| Bits (MSB..LSB) | Function | Default |
|---|---|---|
| q2..q0 | end-of-T3 threshold | 110 |
| q5..q3 | end-of-T3 timing trim | 111 |
| q8..q6 | T2 trim | 001 |
| q11..q9 | COMP clamp trim | 011 |
| q13..q12 | clock frequency trim | 10 |
| q15..q14 | blanking time | 01 |
| q16 | test: end-of-T3 detector bypassed | 0 |
| q17 | test: pulse skipping off | 0 |
| q18 | test: buck leg off | 0 |
| q19 | test: boost leg off | 0 |
| q20 | T2 mode | 0 |

q16 to q19 act only while TM (ui[0]) = 1.

## How to test

1. Power VDPWR (1.8 V) and VAPWR (3.3 V), select the project, keep rst_n = 0 and EN = 0. uo[3:0] must stay low.
2. Release rst_n. ENOK (uo[5]) must go high only when EN = 1.
3. With EN = 0, wait for uio[4] = 1, then write the configuration register and read it back on uio[0].
4. With the power stage connected and the shoot-through interlock in place, raise EN and check the four-phase sequence on uo[3:0] and the regulation of the output voltage.

## External hardware

- Two GaN half-bridges with their gate drivers, a shoot-through interlock per leg, and pull-downs on the driver inputs. uo[3:0] are driven by another project until this one is selected, so the board must keep the bridges off by default.
- A limitation of the input current, or a precharge of the output capacitor to the input voltage before EN is raised: the tile has no current limitation.
- A 100 V GaN FET in series with SNS (gate at 3.3 V), followed by a 1 kohm resistor and a Schottky clamp.
- 1.81 Mohm resistors from the input and output rails to IVIN and IVBUS.
- A 155 kohm / 5 kohm divider from the output to FB, and the compensation network on COMP.
