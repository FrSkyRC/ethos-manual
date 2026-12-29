# Power Supply

## Direct, no adapter

| Manufacturer | Device | Port | Values on the radio | Source |
| --- | --- | --- | --- | --- |
| **FrSky** | RB-25 | S.Port, FBUS | Voltage of both batteries, total current | [Source](https://www.frsky-rc.com/product/rb-25/) |
| **FrSky** | RB-25S | S.Port, FBUS | Voltage of both batteries, total current, altitude, climb rate | [Source](https://www.frsky-rc.com/product/rb-25s/) |
| **FrSky** | RB-35 | S.Port, FBUS | Voltage and current of both batteries, BEC voltage, servo current channels 1–9 | [Source](https://www.frsky-rc.com/product/rb-35/) |
| **FrSky** | RB-35S | S.Port, FBUS | Same as RB-35, plus altitude, climb rate, acceleration, attitude | [Source](https://www.frsky-rc.com/product/rb-35s/) |
| **FrSky** | RB-30, RB-30+, RB-40 | S.Port | Voltage, current, consumption, altitude, climb rate, servo current channels 1–8 | [Source](https://www.frsky-rc.com/product/rb-30/) |
| **FrSky** | RB-20, Redundancy Bus | S.Port | Voltage, current, capacity, overload | [Source](https://www.frsky-rc.com/product/rb-20/) |
| **FrSky** | RB-10 | S.Port | Voltage, overload | [Source](https://www.frsky-rc.com/product/redundancy-bus-10/) |
| **FrSky** | Neuron 8A SBEC | S.Port | BEC voltage, BEC current | [Source](https://www.frsky-rc.com/product/neuron-8a-sbec/) |
| **FrSky** | Neuron 14A SBEC, Neuron Ultra 32A SBEC | S.Port, FBUS | Not itemised by the manufacturer | [Source](https://www.frsky-rc.com/product/neuron-14a-sbec/) |
| **FrSky** | Power Switch | S.Port, FBUS | Not itemised by the manufacturer | [Source](https://www.frsky-rc.com/product/power-switch/) |
| **KAVAN** | Smart PRO T70-JR (KAV16.21527), T70-C (KAV16.21528), T75 (KAV16.21529) | F.Port | Voltage, current and capacity of both batteries | [Source](https://wiki.kavanrc.com/docs/telemetry-and-power-management/smart-pro-t70) |
| **KAVAN** | Smart PRO TW30 (KAV16.21526) | F.Port | Voltage, current, capacity, temperature | [Source](https://wiki.kavanrc.com/docs/telemetry-and-power-management/smart-pro-tw30) |

The KAVAN devices need a receiver with F.Port.

!!! warning
    KAVAN TW30 with BEC: cut and insulate the middle (red) wire of the telemetry lead to the receiver.

## No FrSky telemetry

Current and voltage can be measured with a FrSky FAS ADV in the battery lead.

| Manufacturer | Device | Reason | Source |
| --- | --- | --- | --- |
| **Emcotec** | DPSI Micro RCS, DPSI Micro V2.1, DPSI TWIN Mini | No telemetry in the manual | [Source](https://www.hacker-motor.com/daten/anleitungen/emcotec/Anleitung_DPSI_Micro_RCS_DE.pdf) |
| **PowerBox** | Competition SHV, Competition SR2, Mercury SR2, Royal SR2, Pioneer, EVO, Source | No FrSky protocol | [Source](https://www.powerbox-systems.com/de/1517/powerbox-competition-sr2) |
| **PowerBox** | Gemini II, Evolution, Competition, Competition SRS, Mercury SRS, Royal SRS, SparkSwitch RS | No FrSky telemetry on the product page | [Source](https://www.powerbox-systems.com/de/872/powerbox-gemini-ii) |
| **Zepsus** | Magnetic Switch, Double Magnetic Switch, Dual Battery Magnetic Switch, Magnetic BEC | No telemetry on the product page | [Source](https://www.zepsus.com/products/) |
