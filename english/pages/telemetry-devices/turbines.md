# Turbines

All adapters listed here output S.Port; the JetCat Telemetry Adapter also outputs FBUS. Typical values: RPM, exhaust gas temperature, ECU voltage, pump voltage, fuel and ECU status.

| Turbine | ECU | Adapter | Also required | Source |
| --- | --- | --- | --- | --- |
| **AMT Netherlands** | ECU with "Telemetry" connector | VSpeak AMT or Zavionix RDT AMT | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/amt) |
| **ATJ, HAWK, HYBL, JetsMunt, KingTech G1** | Xicoy V10 | VSpeak Xicoy, Xicoy Telemetry Adapter v5 or Zavionix RDT Xicoy V6-V10 | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/xicoy) |
| **Behotec, BF, Frank, Hammer, JetItalia, ProJET** | Hornet II, Hornet III | VSpeak Hornet or Zavionix RDT Projet | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/hornet) |
| **EnJet** | EnJet | Zavionix RDT Enjet | | [Source](https://github.com/i3dm/Zavionix/tree/main/V3%20Ethos%20Widgets/RDT) |
| **evoJet, Pahl, Graupner GB3.3** | Jetronic-Vx, Jetronic-Ex | VSpeak evoJet | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/evojet) |
| **Jakadofsky** | PRO ECU | VSpeak Jakadofsky | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/jakadofsky) |
| **JetCat** | V10 | JetCat 61108-0070, VSpeak JetCat or Zavionix RDT JetCat | For the JetCat adapter: I/O Board Mini 61108-0050 | [Source](https://www.jetcat.de/jetcat/2026/FrSky/JetCat-FrSky-Telemetry-Info_with_ETHOS_Lua_App_DataID_Mapping_Examples_SensorIDs_WidgetSettings_DE.pdf) |
| **JetCat** | V5, V6 | JetCat 61108-0070, VSpeak JetCat or Zavionix RDT JetCat | For the JetCat adapter: I/O Board 61108-0000 | [Source](https://www.jetcat.de/en/productdetails/produkte/jetcat/produkte/zubehoer/Elektronik/Telemetrie%20Adapter) |
| **JetCat** | V12 | VSpeak JetCat or Zavionix RDT JetCat | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/jetcat) |
| **JetCentral** | SE (Smart Electronics) | VSpeak JetCentral or Zavionix RDT Jetcentral | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/jetcentral) |
| **KingTech** | G2, G3, G4 | VSpeak KingTech or Zavionix RDT Kingtech | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/kingtech) |
| **KingTech** | G5 | VSpeak KingTech | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/kingtech) |
| **Lambert** | Kolibri with 8-pin modular (RJ) connector | VSpeak Kolibri/FADEC/XicoyV6 | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/kolibxv6) |
| **Lambert** | Kolibri-NG (V10) | VSpeak Kolibri-NG | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/kolibri) |
| **Linton** | V1, V2, V3 | VSpeak Linton or Zavionix RDT Linton | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/linton) |
| **Orbit** | AECU, older version | VSpeak Jakadofsky, VSpeak evoJet or Zavionix RDT Orbit | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/evojet) |
| **PBS** | TJ20 | VSpeak PBS | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/pbs) |
| **Swiwin** | V3 | VSpeak Swiwin or Zavionix RDT Swiwin | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/swiwin) |
| **Wren, JetCentral (older)** | FADEC, Xicoy V6 | VSpeak Kolibri/FADEC/XicoyV6 or Zavionix RDT Xicoy V6-V10 | | [Source](https://www.vspeak-modell.de/de/ecu-konverter/kolibxv6) |
| **Xicoy** | X45 | Xicoy Telemetry Adapter v5 or Zavionix RDT Xicoy X | | [Source](https://www.xicoy.com/downloads/Telemet1_1_en.pdf) |
| **Xicoy** | Other X series | Zavionix RDT Xicoy X | | [Source](https://github.com/i3dm/Zavionix/tree/main/V3%20Ethos%20Widgets/RDT) |

The Xicoy adapter supports only one turbine per receiver. Order VSpeak converters for FrSky. With JetCat, Hornet and Kolibri/FADEC/XicoyV6, switching the protocol later requires the separate VSpeak programming adapter.

## Fuel without ECU telemetry

| Device | For | Source |
| --- | --- | --- |
| **VSpeak FLOW-meter 1.0** | Turbines up to 180 N | [Source](https://www.vspeak-modell.de/de/flowmeter) |
| **VSpeak FLOW-meter 1.6** | Turbines up to 300 N | [Source](https://www.vspeak-modell.de/de/flowmeter) |
| **VSpeak FLOW-meter 3.0** | Turbines over 300 N or with built-in pump | [Source](https://www.vspeak-modell.de/de/flowmeter) |

## Does not work

| Device | Reason | Use instead | Source |
| --- | --- | --- | --- |
| **KingTech KtTele01** | No FrSky protocol | VSpeak KingTech | [Source](https://cdn.shopify.com/s/files/1/0245/7459/1060/files/KtTele01_UserGuide_004.pdf) |
| **VSpeak Xicoy on the Xicoy X series** | X series is not supported | Xicoy Telemetry Adapter v5 (X45) or Zavionix RDT Xicoy X | [Source](https://www.vspeak-modell.de/de/ecu-konverter/xicoy) |
| **VSpeak in the "Spektrum X-Bus" version** | Does not output FrSky | VSpeak in the standard version | [Source](https://www.vspeak-modell.de/de/ecu-konverter) |
