# Flybarless and Flight Controllers

Here, the flight controller reads the ESC and sends the values to the FrSky receiver. No ESC adapter is needed.

## Flybarless

| System | Port | Reads these ESCs | Also required | Source |
| --- | --- | --- | --- | --- |
| **BEASTX Microbeast Plus** | S.Port | Hobbywing Platinum V4 / V5, Kontronik Jive / Jive Pro / Kosmik, YGE, OMP 65A, Scorpion Tribunus II, Spektrum Avian | ProEdition or telemetry add-on function | [Source](https://wiki.beastx.com/index.php?title=Manuals%3ABXFbl%3AReceiver_M%2Fen) |
| **BEASTX Microbeast Ultra** | S.Port, F.Port | Same as Microbeast Plus | ProEdition or telemetry add-on function | [Source](https://wiki.beastx.com/index.php?title=Manuals%3ABXFbl%3AReceiver_M%2Fen) |
| **FrSky VANTAC RF007 (Rotorflight)** | Built-in receiver | Same as Rotorflight | | [Source](https://github.com/rotorflight/rotorflight-docs/blob/HEAD/docs/hardware/frsky-007.md) |
| **MSH Brain2, iKon2** | S.Port, F.Port, FBUS | Castle, Hobbywing Platinum V3 / V4 / V5 and FlyFun V5, Align RCE, Kontronik Jive / Kosmik / Jive Pro / Kolibri, Scorpion Tribunus, YGE, OMP, ZTW, XDFly, Spektrum Avian | On S.Port: cable MSH51645 | [Source](https://updatebrain.mshbrain.com/software/README_for_ESC_datas_log_and_telemetry.pdf) |
| **Rotorflight, e.g. RadioMaster Nexus, FlyDragon F722, FlyWing HELI405, GooSky F4 Mini, Matek G474** | S.Port, F.Port, FBUS | Hobbywing V4 / V4.1 / V5 / FlyFun V5, Scorpion, Kontronik Kosmik / Kolibri, YGE, Castle Live Link, APD HV Pro, BLHeli_32, KISS, OMPHobby, ZTW Skyhawk, XDFly, FlyRotor, Graupner, FrSky, Spektrum | | [Source](https://doc.rotorflight.org/stable/setup/esc-telemetry/) |
| **Spirit** | S.Port, F.Port, FBUS | Castle Phoenix / Talon, Hobbywing Platinum V4 / V5, Scorpion Tribunus, Kontronik Jive, Kosmik, Jive Pro and Kolibri, YGE LVT / HVT / Aureus, Graupner, OMP, ZTW, Spektrum Avian, XDFly, FlyRotor | | [Source](https://manual.spirit-system.com/index.php/ESC_telemetry) |

## Flight controllers

| Firmware | Port | Values on the radio | Source |
| --- | --- | --- | --- |
| **FrSky AEGIS Lite** | FBUS | External voltage; other values are not itemised by the manufacturer | [Source](https://www.frsky-rc.com/product/aegis-lite/) |
| **ArduPilot** | S.Port, F.Port, F.Port 2.0 | Voltage, current, capacity, altitude, vario, GPS, RPM, flight mode, messages | [Source](https://ardupilot.org/plane/docs/common-FPort-receivers.html) |
| **Betaflight** | S.Port, F.Port | Voltage, current, consumption, ESC RPM, ESC temperature, altitude, GPS, attitude | [Source](https://github.com/betaflight/betaflight/blob/master/src/main/rx/rx.h) |
| **INAV** | S.Port, F.Port, F.Port 2.0, FBUS | Voltage, current, consumption, altitude, vario, GPS, heading, airspeed, attitude, distance to home, flight mode | [Source](https://github.com/iNavFlight/inav/blob/master/docs/Rx.md) |
| **PX4 (Pixhawk FMUv5 and later)** | S.Port | Voltage, current, battery in %, altitude, vario, GPS | [Source](https://docs.px4.io/main/en/peripherals/frsky_telemetry.html) |
| **PX4 (Pixhawk up to FMUv4)** | S.Port with UART-to-S.Port converter cable | Voltage, current, altitude, vario, GPS | [Source](https://docs.px4.io/main/en/peripherals/frsky_telemetry.html) |

## No FrSky telemetry

FrSky sensors connected directly to the receiver also work with these systems.

| System | Reason | Source |
| --- | --- | --- |
| **Bavarian Demon Cortex, Cortex pro, Axon** | FrSky not supported according to the manual | [Source](https://bavariandemon.com/downloads/manuals/bavarianDEMON-CORTEXpro-Manual-V1.6.pdf) |
| **BEASTX Nanobeast** | No FrSky telemetry | [Source](https://wiki.beastx.com/index.php?title=Manuals%3ABXFbl%3AReceiver_M%2Fen) |
| **FlyWing H1 (original firmware)** | No telemetry in the manual | [Source](https://cdn.shopify.com/s/files/1/3002/8962/files/H1-Flight-controller-manual.pdf) |
| **Mikado VBar NEO, VBar EVO** | FrSky not supported by the manufacturer | [Source](https://www.mikado-heli.de/downloads/anleitungen/vbar_neo/QSG-Broschuere_A6%20NEO%20VBasic%20EN.pdf) |
| **PowerBox iGyro 1e, 3e, 3xtra, SRS, SAT II** | No telemetry on the product page | [Source](https://www.powerbox-systems.com/de/igyro-systeme) |
