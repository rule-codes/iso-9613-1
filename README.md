# iso-9613-1

Use this package when you need how much the air itself takes from a sound on its way, by the method of ISO 9613-1:1993. Start from `` ISO.`9613`.`1`.Atmosphere ``, air at a temperature in kelvins, a relative humidity in percent and a pressure in kilopascals (one standard atmosphere, 101.325, unless given), and ask for its `attenuation(at:)` a frequency in hertz: decibels lost per metre by a pure tone.

## Laws

- `attenuation(at:)` is equation (5) of the standard with its constants as printed: classical absorption and the relaxation of oxygen and nitrogen, against the reference temperature 293.15 K and pressure 101.325 kPa. It is zero at a frequency of zero.
- `oxygen` and `nitrogen` are the relaxation frequencies in hertz, equations (3) and (4).
- `vapour` is the molar concentration of water vapour in percent: the relative humidity times the saturation pressure over the air's pressure, the saturation pressure over the reference being 10 to the power of −6.8346 (273.16 / temperature)^1.261 + 4.6151. This is the form of the standard's annex B as two open sources give it; the annex itself was not read.
- At exact midband frequencies, 1000 × 10^(k/10) hertz, the results agree with twenty values of the standard's table 1 from −20 °C to 10 °C to its printed digits, and with all 48 values of table 2 of ISO 9613-2:1996 to within 0.055 dB/km. A nominal band frequency is not the exact one: "4000" is 3981.07 Hz.
- The equations and table 1 were read from the publicly previewed pages of the standard, table 2 from a public filing that reproduces it. The standard states its own range of validity; this package checks none of it.
