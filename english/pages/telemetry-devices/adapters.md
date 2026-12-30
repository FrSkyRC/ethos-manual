# Adapters

## Ready-made adapters for ESCs

| Adapter | Part no. | Output | Fits | Also required | Source |
| --- | --- | --- | --- | --- | --- |
| **Hobbywing Telemetry Adapter** | 30850503 | FrSky | Hobbywing Platinum V4, V4.1, V5 and some XERUN and EZRUN (for models see [ESCs](escs.md)) | Hobbywing LCD Program Box | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **RC Light Systems ETC (ESC Telemetry Converter)** | | S.Port, FBUS | Align RCE-BL130A, APD HV Pro and F, BLHeli_32, Castle with Live Link, Hobbywing Platinum V4 / V5 and FlyFun V5, OMP M4, Scorpion Tribunus I / II, Spektrum Avian, SunnySky PRO, XDFly, ZTW | Version with servo connector (not XBus); state the ESC when ordering. Patch lead to the receiver. For further items per ESC see [ESCs](escs.md) | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **YGE TexY** | | S.Port | YGE LVT, HVT, Saphir V2, Aureus, Opto 135 and 255 | | [Source](https://www.yge.de/produkte/zubehoer) |

!!! warning
    Hobbywing and Align with the ETC: do not connect the middle pin (red) on the programming port of the ESC, otherwise the electronics may be damaged.

## Ready-made adapters for turbines

| Adapter | Part no. | Output | Fits | Also required | Source |
| --- | --- | --- | --- | --- | --- |
| **JetCat Telemetry Adapter** | 61108-0070 | S.Port, FBUS | JetCat ECU V5, V6, V10 | V10: I/O Board Mini 61108-0050. V5 and V6: I/O Board 61108-0000 | [Source](https://www.jetcat.de/en/productdetails/produkte/jetcat/produkte/zubehoer/Elektronik/Telemetrie%20Adapter) |
| **VSpeak ECU converter** | | S.Port | A separate version for each turbine, see [Turbines](turbines.md) | Order it for FrSky, not the "Spektrum X-Bus" version | [Source](https://www.vspeak-modell.de/de/ecu-konverter) |
| **Xicoy Telemetry Adapter v5 (Tele5)** | | S.Port | Xicoy V10, Xicoy X45 | Version with servo connector, not the Spektrum version. Only one turbine per receiver | [Source](https://www.xicoy.com/downloads/Telemet1_1_en.pdf) |
| **Zavionix RDT** | | S.Port | A separate version for each turbine, see [Turbines](turbines.md) | Order by e-mail from the manufacturer | [Source](https://github.com/i3dm/Zavionix/tree/main/V3%20Ethos%20Widgets/RDT) |

## Other ready-made adapters

| Adapter | Part no. | Output | Fits | Also required | Source |
| --- | --- | --- | --- | --- | --- |
| **AerobTec Telemetry Converter FF** | ABTTELCONV | S.Port | AerobTec Altis V4, V4+, GPS, Micro | | [Source](https://www.flashrc.com/en/altimeter/18945-telemetry-converter-futaba-frsky-aerobtec-8800223368114.html) |
| **FrSky S2F.PORT 2.0** | | S.Port and SBUS | Up to 8 Xact servos on a receiver without FBUS | Receiver with S.Port and SBUS | [Source](https://www.frsky-rc.com/product/s2f-port-2-0/) |
| **FrSky FP2CH4, FP2CH6, FP2CH8** | | F.Port 2.0, S.Port | Hub for several Xact servos or sensors | Receiver with F.Port 2.0 or FBUS | [Source](https://www.frsky-rc.com/product/fp2ch4/) |
| **FrSky SP2UART** | | S.Port | Two analogue voltages 0–3.3 V, serial data | | [Source](https://www.frsky-rc.com/product/sp2uartconverter/) |
| **MSH adapter cable** | MSH51645 | S.Port | MSH Brain2, iKon2 | | [Source](https://updatebrain.mshbrain.com/software/README_for_ESC_datas_log_and_telemetry.pdf) |

## DIY

| Project | Output | Fits | Hardware | Source |
| --- | --- | --- | --- | --- |
| **MSRC** | S.Port, F.Port, FBUS | Align with Hobbywing protocol, AM32, APD F / HV / UHV, BLHeli_32, Castle Live Link, Dualsky Summit X and LITE, Hobbywing V3 / V4 / V5 / FlyFun, Kontronik Kosmik / Kolibri / Jive Pro, OMP M4, Spektrum Smart, YGE, ZTW; also GPS, vario, airspeed | RP2040 Zero or Raspberry Pi Pico; 5 V regulator if the receiver runs on more than 5 V | [Source](https://github.com/dgatf/msrc) |
| **oXs (openXsensor on RP2040)** | S.Port, FBUS | BLHeli_32, Hobbywing V4, Jeti ESCs, Kontronik, ZTW Mantis; also GPS, vario, airspeed, current, voltage, temperature, RPM | RP2040 Zero, RP2040 Tiny or Raspberry Pi Pico; 5 V regulator if the receiver runs on more than 5 V | [Source](https://github.com/mstrens/oXs_on_RP2040) |
| **escsport** | S.Port | YGE, Scorpion, Hobbywing, Kontronik | Small Rotorflight flight controller, e.g. Matek G474-HLITE | [Source](https://github.com/bob01/esctelemetry) |
| **sport_ecu** | S.Port | ProJET Hornet III, IQ-Hammer, Behotec | Teensy LC / 3.x or Arduino Pro Mini | [Source](https://github.com/raphaelcoeffic/sport_ecu) |
| **openXsensor (Arduino)** | S.Port | Vario, airspeed, GPS, voltages, individual cells, current, RPM, flow | Arduino Pro Mini or Nano | [Source](https://github.com/openXsensor/openXsensor) |
| **FrSky Telemetry Box (frsky-tb)** | S.Port | Hobbywing ESCs with data output | ESP32 | [Source](https://github.com/g0rd0n2007/frsky-tb) |

!!! warning
    MSRC and oXs: the 5 V pin of the board tolerates 5 V at most. Never connect it directly to a 2S LiPo or an HV BEC.

!!! warning
    escsport: leave out the positive wire from the ESC, otherwise devices may be damaged.

!!! warning
    APD HV Pro and UHV: a DIY solution also needs an optocoupler in the telemetry line, otherwise the ESC can be permanently damaged.
