---
hide:
  - toc
---

# ESCs

"Direct" means that no adapter is needed between the ESC and the receiver. "Standard" values are voltage, current, RPM, consumption and temperature.

## Direct, no adapter

| Brand | Models | Port | Also required | Values on the radio | Source |
| --- | --- | --- | --- | --- | --- |
| **FrSky** | Neuron II 60, Neuron II 80 | S.Port, FBUS | | Standard + BEC voltage, BEC current | [Source](https://www.frsky-rc.com/product/neuron-2-60/) |
| **FrSky** | Neuron 40, 60, 80, 40S, 60S | S.Port | | Standard + BEC voltage, BEC current | [Source](https://www.frsky-rc.com/product/neuron-40/) |
| **FrSky** | FrESC32_80A (discontinued) | S.Port | | Not itemised by the manufacturer | [Source](https://www.frsky-rc.com/product/fresc32_80a/) |
| **KAVAN** | Smart PRO SBEC: 45LV, 55HV, 65HV, 85HV, 115HV, 115HV ACRO, 145HV, 145HV Plus, 155 | F.Port | Receiver with F.Port. USB interface KAV16.21534 if the ESC was not supplied set up for FrSky | Standard + power, energy | [Source](https://wiki.kavanrc.com/docs/escs/speed-controllers/smart-pro-sbec-esc/) |
| **KAVAN** | Smart PRO Opto: 80HV, 120HV, 130HV, 160HV, 200HV, 220HV | F.Port | Same as Smart PRO SBEC | Standard + power, energy | [Source](https://wiki.kavanrc.com/docs/escs/speed-controllers/smart-pro-opto-esc/) |
| **KISS** | ESC 25A, ESC 32A | S.Port | Receiver with SBUS: one lead to SBUS, one to S.Port | Standard | [Source](https://flyduino.gitbook.io/kiss-documentation/english-kiss-docu/kiss-esc-common-info/kiss-esc-serial-receiver) |
| **Kontronik** | Kolibri 60 LV-I, 90 LV-I, 140 LV-I, 90 HV-I, 140 HV-I | S.Port | | Standard + BEC values, motor current, throttle | [Source](https://kontronik.com/wp-content/uploads/2023/03/Anleitung_KOLIBRI.pdf) |
| **Kontronik** | Kosmik 170 HV-I and HV-I+, 210 HV-I and HV-I+, Cool Kosmik 170, 210 and 250 HV-I and HV-I+, DuoCool and WaterCool Kosmik 300 HV-I and HV-I+ | S.Port | Kontronik ProgUNIT 9311; lead on the middle port | Standard + BEC values, motor current, throttle | [Source](https://kontronik.com/wp-content/uploads/2025/05/KOSMIK_HV_KOSMIK_HV-I_20250515_BW.pdf) |
| **MAV Sense** | Ibex and Falcon: 50, 55, 65, 80, 80X, 85, 115, 120, 130, 145, 155, 160, 200, 220 | S.Port, F.Port, FBUS | ESC_FRSKY firmware, installed from a PC with MAV Manager: F.Port and FBUS from V2.04 (200 and 220 from V2.05), S.Port from V2.09. Several ESCs on the same bus from V2.09, each with its own "Motor Number" | Standard + power, energy | [Source](https://www.mavsense.com/en/show-file/149/) |
| **Scorpion** | Tribunus III 06-80A, 06-110A, 08-120A, 08-160A, 14-120A MKII, 14-150A MKII, 14-220A MKII, 14-320A, HV-180A | S.Port | Male-to-male servo lead | Standard | [Source](https://scorpionsystem.com/files/FrSKY%20S.Port_Scorpion%20Tribunus%20III%20Telemetry%20User%20Guide.pdf) |
| **Various** | ESCs with BLHeli_32, depending on the model: see [FPV ESCs with BLHeli_32](escs-blheli32.md) | S.Port | | Standard | [Source](https://github.com/bitdump/BLHeli/tree/master/BLHeli_32%20ARM) |

## With an adapter

| Brand | Models | Ready-made adapter | Also required | DIY | Values on the radio | Source |
| --- | --- | --- | --- | --- | --- | --- |
| **Align** | RCE-BL130A | RC Light Systems ETC | | MSRC | Standard | [Source](https://www.rclightsystems.com/product-page/esc-telemetry-converter) |
| **APD** | HV Pro 14S, 16S, 20S, 24S | RC Light Systems ETC | Optocoupler (mandatory, also with MSRC); for the ETC: OPTO1, APD version | MSRC | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **APD** | F series | RC Light Systems ETC | | MSRC | Voltage, RPM, temperature (current is reported incorrectly) | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **APD** | UHV 20S, UHV 28S | None | Optocoupler (mandatory) | MSRC | Voltage, current, RPM, temperature | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **Castle** | Phoenix Edge, Edge Lite, Edge HV, Edge HV Lite, Phoenix Ice, Ice Lite, Ice 2 HV, Mamba Monster X, Mamba XL X | RC Light Systems ETC | Castle Link; on S.Port, a second lead from ETC connector "X" to the throttle channel | MSRC | Standard + BEC voltage | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **Castle** | Talon, Mamba Micro X, Sidewinder Micro 2 | RC Light Systems ETC | Castle Link; on S.Port, a second lead from ETC connector "X" to the throttle channel | MSRC | Voltage, RPM, temperature, BEC voltage (no current) | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **Dualsky** | Summit 30X, Summit 60X | None | | MSRC | Voltage, current, RPM, temperature | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **Dualsky** | Summit 16LITE, 22LITE, 30LITE, 45LITE, 60LITE, 85LITE, 130LITE | None | | MSRC (KISS protocol) | Standard | [Source](https://shop.dualsky.com/u_file/2604/file/09283a6fe6.pdf) |
| **Hobbywing** | Platinum 120A V4 | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed | MSRC, oXs, escsport | Standard | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Hobbywing** | Platinum 80A V4 | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed | MSRC, oXs, escsport | Standard; not always complete with the ETC | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Hobbywing** | Platinum 25A V4, 40A V4, 60A V4 | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed | MSRC, oXs, escsport | Voltage, RPM, temperature (no current) | [Source](https://oss.hobbywing.com/pdf/pdfen/TelemetryAdapteren.pdf) |
| **Hobbywing** | Platinum HV 130A V4 SBEC, HV 160A V4 | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed, opto-isolator recommended | MSRC, oXs, escsport | Standard | [Source](https://oss.hobbywing.com/pdf/pdfen/TelemetryAdapteren.pdf) |
| **Hobbywing** | Platinum HV 130A V4 OPTO | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed, OPTO1 (Hobbywing version) | MSRC, oXs, escsport | Standard | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Hobbywing** | Platinum HV 200A V4.1 SBEC and OPTO | Hobbywing Telemetry Adapter (30850503) (problems reported with the ETC) | Hobbywing LCD Program Box | MSRC, oXs, escsport | Standard | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Hobbywing** | Platinum 80A V5, 120A V5, 150A V5 | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed | MSRC, escsport | Standard | [Source](https://oss.hobbywing.com/pdf/pdfen/TelemetryAdapteren.pdf) |
| **Hobbywing** | Platinum HV 180A V5 SBEC, HV 260A V5 SBEC | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed, opto-isolator recommended | MSRC, escsport | Standard | [Source](https://oss.hobbywing.com/pdf/pdfen/TelemetryAdapteren.pdf) |
| **Hobbywing** | Platinum HV 260A V5 OPTO | Hobbywing Telemetry Adapter (30850503) or RC Light Systems ETC | For the Hobbywing adapter: Hobbywing LCD Program Box. For the ETC: female-to-female servo lead with the red wire removed, OPTO1 (Hobbywing version) | MSRC, escsport | Standard | [Source](https://oss.hobbywing.com/pdf/pdfen/TelemetryAdapteren.pdf) |
| **Hobbywing** | Platinum Pro V3 | None | | MSRC | RPM only | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **Hobbywing** | FlyFun 60A V5, 80A V5, 120A V5 | RC Light Systems ETC | | MSRC, escsport | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **Hobbywing** | FlyFun 80A OPTO V5, 120A OPTO V5, 130A HV OPTO V5, 160A HV OPTO V5 | RC Light Systems ETC | OPTO1, Hobbywing version | MSRC, escsport | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **Hobbywing Auto** | XERUN XR8 PRO G3, XR8 PLUS G2S, XR8 PRO G2, XR10 PRO G3, XR10 PRO G3X, XR10 PRO DR, XR10 PRO WP, XR10 Stock Spec G2, XR10 Justock G3S, XR14 | Hobbywing Telemetry Adapter (30850503) | Hobbywing LCD Program Box | | Voltage, current, RPM | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Hobbywing Auto** | XERUN XR10 PRO G2S, XD10 PRO | Hobbywing Telemetry Adapter (30850503) | Hobbywing LCD Program Box | | Voltage, RPM (no current) | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Hobbywing Auto** | EZRUN MAX4 HV, MAX5 HV PLUS G2, MAX5 HV G2, MAX8 G2, MAX10 G2 | Hobbywing Telemetry Adapter (30850503) | Hobbywing LCD Program Box | | Voltage, current, RPM | [Source](https://www.hobbywing.com/en/products/telemetry-adapter) |
| **Jeti** | ESCs with JetiBox output | None | | oXs | Voltage, current, RPM, temperature | [Source](https://github.com/mstrens/oXs_on_RP2040) |
| **Kontronik** | Kosmik 160 HV, 200 HV, Cool Kosmik 160 HV, 200 HV (without "-I") | None | | MSRC, oXs, escsport | Standard + BEC values | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **Kontronik** | Jive Pro 80+ HV, Jive Pro 120+ HV | None | | MSRC, oXs | Standard + BEC values | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **OMPHobby** | M4 ESC 65A (OSHM4050) | RC Light Systems ETC | | MSRC | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **Scorpion** | Tribunus (first series), Tribunus II | RC Light Systems ETC | | escsport | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **Spektrum** | Avian 15A, 30A, 45A, 60A, 80A, 100A, 120A HV, 160A HV, 200A HV | RC Light Systems ETC | On S.Port: second lead from ETC connector "X" to the throttle channel | MSRC | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **SunnySky** | PRO series | RC Light Systems ETC | | | Standard | [Source](https://files.rclightsystems.com/manuals/RCLSETCManual.pdf) |
| **XDFly** | HPro 35A, 65A, 85A, 125A, 155A SBEC; HPro HV 125A, 195A, 300A SBEC | RC Light Systems ETC | | | Standard | [Source](https://www.xdfly.com/uploads/file/20250917/59f3b6440f0d50486461358f0b285ce2.pdf) |
| **YGE** | 35LVT, 65LVT, 95LVT, 135LVT, Saphir 125 V2, Saphir 155 V2 | YGE TexY | | MSRC, escsport | Standard + throttle, PWM, BEC values | [Source](https://www.yge.de/produkte/low-voltage-lv) |
| **YGE** | 90HVT Opto, 120HVT Opto, 165HVT, 205HVT, 205HVT Navy, Aureus 105 V2, 135 V2, 185, 265, Opto 135, Opto 255, Opto 255 Navy | YGE TexY | | MSRC, escsport | Standard + throttle, PWM; Aureus also BEC values | [Source](https://www.yge.de/produkte/high-voltage-hv) |
| **ZTW** | Skyhawk 65A, 125A, 155A SBEC; Skyhawk HV 130A, 160A SBEC, 300A OPTO | RC Light Systems ETC | | MSRC | Standard | [Source](https://cdn.shopify.com/s/files/1/1052/4162/files/ZTW_Skyhawk_ESC_Manual.pdf) |
| **ZTW** | Mantis G2 65A, 85A, 105A, 125A SBEC; Mantis G2 HV 130A, 160A | RC Light Systems ETC | | MSRC, oXs | Standard | [Source](https://cdn.shopify.com/s/files/1/1052/4162/files/ZTW_Mantis_G2_ESC_Manual.pdf) |

!!! warning
    Hobbywing and Align with the ETC: do not connect the middle pin (red) on the programming port of the ESC, otherwise the electronics may be damaged.

!!! warning
    APD HV Pro and UHV: without an optocoupler in the telemetry line, the ESC can be permanently damaged.

## No FrSky telemetry

Here, current and voltage can be measured with a current sensor between the battery and the ESC, e.g. FrSky FAS ADV or SM-Modellbau UniSens-E.

| Brand | Models | Reason | Source |
| --- | --- | --- | --- |
| **Dualsky** | Summit 70XHV, 100XHV, 130XHV, 160XHV, 180XHV, 220XHV | Futaba, Jeti and Spektrum only | [Source](https://www.macgregor.co.uk/dualsky/dua124.htm) |
| **FlyRotor** | All models | Only in helicopters via Rotorflight or Spirit, see [Flybarless and Flight Controllers](flybarless-flight-controllers.md) | [Source](https://manual.spirit-system.com/index.php/FlyRotor_Telemetry) |
| **Graupner** | Brushless Control +T, Cool Control +T | Only in helicopters via Rotorflight or Spirit, see [Flybarless and Flight Controllers](flybarless-flight-controllers.md) | [Source](https://doc.rotorflight.org/stable/setup/esc-telemetry/) |
| **Jeti** | Advance 40 pro SB HS, 70 pro SB HS | No telemetry with FrSky | [Source](https://www.jetimodel.com/katalog/advance-40-pro-sb-hs.htm) |
| **KAVAN** | ESCs of the Plus, Pro and Standard series (not Smart PRO) | No telemetry | [Source](https://wiki.kavanrc.com/docs/escs/speed-controllers/) |
| **Kontronik** | Jive, Heli Jive, Power Jive | Only in helicopters via a flybarless system, see [Flybarless and Flight Controllers](flybarless-flight-controllers.md) | [Source](https://github.com/dgatf/msrc/wiki/Sensors) |
| **Kontronik** | Koby | No telemetry in the manual | [Source](https://kontronik.com/wp-content/uploads/2023/03/KOBY.pdf) |
| **Kontronik** | Kolibri-X 60 LV, Kolibri-X 90 LV | FrSky not supported according to the manual; not to be confused with Kolibri LV-I | [Source](https://kontronik.com/wp-content/uploads/2023/04/Anleitung_KONTROL-X_KOLIBRI-X.pdf) |
| **Multiplex** | ROXXY Smart Control 45, 70 and 100 MSB | Multiplex MSB only | [Source](https://www.lindinger.at/en/RC-Electronics/Drive-Set/Speed-Controllers/ROXXY-SMART-CONTROL-45-MBS-TELEMETRY-FOR-M-LINK/9737934) |
| **Multiplex** | ROXXY Smart Control 940-6 SV | Futaba S.BUS2 only | [Source](https://www.lindinger.at/en/RC-Electronics/Drive-Set/Speed-Controllers/ROXXY-SMART-CONTROL-940-6-SV-TELEMETRY-2-6S-40A-S-BUS-2-INTERFACE/9709613) |
| **PowerBox** | iESC 65.8, 125.8, 125.8 V2, 160 HV | No FrSky protocol | [Source](https://www.powerbox-systems.com/de/1758/iesc-65-8) |
| **robbe** | RO-CONTROL PRO WIFI 30A to 130A | Values via Wi-Fi only | [Source](https://www.lindinger.at/media/9f/8e/2a/1604912472/9767451_EN_Manual.pdf) |
| **T-Motor** | AT 195A HV | No FrSky output, no suitable adapter | [Source](https://store.tmotor.com/images/file/202308/081691475537892944.pdf) |
| **YGE** | 60HV, 90HV, 120HV, 160HV, 160HVK, 200HV, 90LV, 120LV, 40, 60 and 100 (V4 / V5), 155 Navy Opto V3 | Without "T": TexY does not fit | [Source](https://www.yge.de/produkte/zubehoer) |
| **ZTW** | Mantis G2 25A, 35A, 45A | No data output below 65 A | [Source](https://cdn.shopify.com/s/files/1/1052/4162/files/ZTW_Mantis_G2_ESC_Manual.pdf) |
| **Various** | ESCs with BLHeli_S, Bluejay or VESC | No FrSky output, no suitable adapter | [Source](https://github.com/bird-sanctuary/bluejay) |

## No information about FrSky found

None of the sources consulted mentions FrSky telemetry or a suitable adapter for these ESCs. A current sensor helps here too.

| Brand | Models |
| --- | --- |
| **Hobbywing** | SkyWalker, SeaKing, QuicRun |
| **Jeti / Hacker** | MEZON, SPIN, MasterSpin (the DIY project oXs reads Jeti ESCs with JetiBox output but does not name any models) |
| **Scorpion** | Commander, Legatus |
| **T-Motor** | AM, Flame, Thunder, other AT |
| **ZTW** | Beatles, Shark, Seal |
| **Others** | Freewing, FMS, MGM Compro, Plettenberg, Turnigy, YEP |
