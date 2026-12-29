# Sensors

## FrSky

| Value | S.Port and FBUS | S.Port only (older series) |
| --- | --- | --- |
| **Current and voltage** | FAS7 ADV and ADV Lite (7 A, 32 V), FAS40 ADV (40 A, 6S), FAS100 ADV (100 A, 14S), FAS150 ADV (150 A, 60 V), FAS300 ADV (300 A, 60 V) | FAS40S, FAS100S, FAS150S |
| **Individual cells** | FLVS ADV, with or without display (2S–8S) | FLVSS, MLVSS (2S–6S) |
| **Altitude and vario** | VARI ADV | Vari-H, Vari-N |
| **GPS** | GPS ADV, GPS ADV Plus | GPS |
| **Airspeed** | ASS70 ADV and PAS70 ADV (270 km/h), ASS100 ADV and PAS100 ADV (360 km/h) | ASS-70, ASS-100 |
| **RPM** | Hall RPM ADV, Opto RPM ADV | RPM (also 2 temperatures) |
| **Temperature** | FAS150 ADV, FAS300 ADV, Advanced Engine Suite, Advanced Engine Suite II | FAS100S, RPM |
| **Air pressure (pneumatics)** | PS30 ADV (30 bar, 15 bar at most with the supplied T-piece) | |
| **Gas engine** | Advanced Engine Suite, Advanced Engine Suite II | Gas Suite |
| **Landing gear** | Pilot Gear Controller (PGC) | |
| **Remote ID** | FrID | |

## Other manufacturers, direct

| Manufacturer | Device | Port | Values on the radio | Also required | Source |
| --- | --- | --- | --- | --- | --- |
| **KAVAN** | Smart PRO AMS (KAV16.21523) | F.Port | Altitude, climb rate, pressure, temperature | Receiver with F.Port | [Source](https://wiki.kavanrc.com/docs/telemetry-and-power-management/smart-pro-ams/) |
| **KAVAN** | Smart PRO GPS2 Logger (KAV16.21524) | F.Port | GPS, altitude, distance, speed, temperature | Receiver with F.Port | [Source](https://wiki.kavanrc.com/docs/telemetry-and-power-management/smart-pro-gps2/) |
| **KAVAN** | Smart PRO Temp125C (KAV16.21525) | F.Port | Temperature | Receiver with F.Port | [Source](https://wiki.kavanrc.com/docs/telemetry-and-power-management/smart-pro-temp125/) |
| **MAV Sense** | GPS Logger | F.Port, FBUS | GPS | | [Source](https://download.leomotion.com/MAV%20Sense/FrSky/GPS-Log_ReleaseNotes_EN.pdf) |
| **RC Light Systems** | Air Speed Sensor 180 / 280 / 600 MPH | S.Port | Airspeed | Pitot tube, if not included in the set | [Source](https://files.rclightsystems.com/manuals/RCLSAirspeedManual.pdf) |
| **RC Light Systems** | e-Vario (EVARIO_01) | S.Port | Altitude, climb rate, voltage | | [Source](https://files.rclightsystems.com/manuals/RCLSVarioManual.pdf) |
| **RC Light Systems** | RPM Telemetry Sensor (RPM_01) | S.Port | RPM | Ignition with RPM output | [Source](https://files.rclightsystems.com/manuals/RCLSRPMSensorManual.pdf) |
| **RC Light Systems** | Smart iBEC (IBEC_002) | S.Port, FBUS | RPM, current, capacity | Ignition with RPM output; two leads on S.Port (switch channel and S.Port) | [Source](https://files.rclightsystems.com/manuals/RCLSIBECManual.pdf) |
| **RC Light Systems** | Air Pressure Sensor 150 psi | FrSky | Pressure | | [Source](https://www.rclightsystems.com/product-page/air-pressure-sensor) |
| **SM-Modellbau** | UniSens-E 140 A (3100–3106), 280 A (3114, 3115) | S.Port | Current, voltage, capacity, RPM, altitude, climb rate | UniDisplay+ (2400) or USB interface (2550) | [Source](https://www.sm-modellbau.de/pdf/SM%20Anleitung%20UniSens-E%20v1.24.pdf) |
| **SM-Modellbau** | UniSens-E 55 A (3107, 3108) | S.Port | Current, voltage, capacity, altitude, climb rate (no RPM) | UniDisplay+ (2400) or USB interface (2550) | [Source](https://www.sm-modellbau.de/pdf/SM%20Anleitung%20UniSens-E%20v1.24.pdf) |
| **SM-Modellbau** | UniLog 2 (3000) | S.Port | Current, voltage, individual cells, RPM, altitude, temperature | UniDisplay+ (2400) or USB interface (2550); probes depending on the value measured | [Source](https://www.sm-modellbau.de/pdf/SM%20Anleitung%20UniLog%202%20v1.17.pdf) |
| **SM-Modellbau** | GPS-Logger 3 (2750) | S.Port | GPS, altitude, climb rate, distance | UniDisplay+ (2400) or USB interface (2550) | [Source](https://www.sm-modellbau.de/pdf/SM%20Anleitung%20GPS-Logger%203%20v1.33.pdf) |
| **SM-Modellbau** | MicroVario (3200) | S.Port | Altitude, climb rate, acceleration; also airspeed with a total energy (TE) probe | UniDisplay+ (2400) or USB interface (2550) | [Source](https://www.sm-modellbau.de/pdf/SM%20Anleitung%20MicroVario%20v1.07.pdf) |
| **VSpeak** | FLOW-meter 1.0 (up to 180 N), 1.6 (up to 300 N), 3.0 (over 300 N) | S.Port | Fuel consumption, tank level | | [Source](https://www.vspeak-modell.de/de/flowmeter) |
| **Zavionix** | Air Pressure Sensor FrSky (Engel 2200.010 J) | FrSky | Pressure up to 6.9 bar | | [Source](https://www.engelmt.de/mtfrsky-transmitters-und-accessories/telemetry-sensors-zavionix/air-pressure-sensor-frsky) |

SM devices are set to HoTT at the factory. The UniDisplay+ or the USB interface is needed once to switch them to FrSky.

## With an adapter

| Manufacturer | Device | Adapter | Values on the radio | Source |
| --- | --- | --- | --- | --- |
| **AerobTec** | Altis V4, V4+, Micro | AerobTec Telemetry Converter FF | Altitude, climb rate | [Source](https://www.flashrc.com/en/altimeter/18945-telemetry-converter-futaba-frsky-aerobtec-8800223368114.html) |
| **AerobTec** | Altis GPS | AerobTec Telemetry Converter FF | Altitude, climb rate, GPS, time | [Source](https://www.flashrc.com/en/altimeter/18945-telemetry-converter-futaba-frsky-aerobtec-8800223368114.html) |

## No FrSky telemetry

| Manufacturer | Device | Use instead | Source |
| --- | --- | --- | --- |
| **FrSky (old D system)** | Sensor Hub FSH-01, FBVS-01, TEMS-01 | ADV series sensors | [Source](https://www.frsky-rc.com/product/fsh-01/) |
| **KAVAN** | MicroVario (KAV16.21522) | KAVAN Smart PRO AMS; not to be confused with the SM MicroVario | [Source](https://wiki.kavanrc.com/docs/telemetry-and-power-management/microvario/) |
| **PowerBox** | PBS-V60, PBS-T250, PBS-P16, PBS-Vario, PBS-TAV, GPS-V | FrSky ADV or SM-Modellbau | [Source](https://www.powerbox-systems.com/data/dokumente/00000979/DE/Downloads/Bedienungsanleitung/Bedienungsanleitung%20Sensoren.pdf) |
| **RC Electronics** | Raven, Swift, Sparrow, Snipe, Finch RF, T3000, RC Multi 2, RC Multi 3 | SM MicroVario or GPS-Logger 3 | [Source](https://www.rc-electronics.eu/wp-content/uploads/2019/11/Raven_v12.pdf) |
| **RC Light Systems** | TM5, Spektrum RPM Sensor Adaptor, GPS Black Box, Turbine Sensor | Other devices from the table above | [Source](https://www.rclightsystems.com/product-page/tm5-5-channel-xbus-temperature-sensor) |
| **SM-Modellbau** | UniLog (first version), JLog2, LinkVario Pro, LiPoWatch, InfoSwitch | UniLog 2, UniSens-E, MicroVario | [Source](https://www.sm-modellbau.de/pdf/SM%20Anleitung%20UniLog%20v1.18.pdf) |
| **VSpeak** | VSpeak-Vario, pro-Vario | FrSky VARI ADV or SM MicroVario; its FrSky mode is only for old D receivers | [Source](https://www.vspeak-modell.de/de/variometer/vspeak-vario) |
| **WSTECH** | LinkVario, LinkVario Duo | SM MicroVario | [Source](http://wstech.de/haupt.htm) |
