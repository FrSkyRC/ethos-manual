# FPV ESCs with BLHeli_32

With BLHeli_32, the model determines whether the telemetry output supports S.Port. The names are the firmware names from the BLHeli_32 manual (as of November 2023). The same ESCs running AM32 or BLHeli_S do not support S.Port.

ESCs not listed: if BLHeliSuite32 shows the item "S.PORT Physical ID", the ESC supports S.Port directly. This also applies to the Furling32 without a suffix, which exists in both versions.

Values on the radio: voltage, current, RPM, consumption, temperature.

| Brand | Directly on S.Port | Only with an adapter (RC Light Systems ETC, MSRC or oXs) |
| --- | --- | --- |
| **Aikon** | AK32 35A, AK32 4IN1 35A 6S V1.0, AK32 4IN1 35A 6S V3.0, AK32 4IN1 45A 6S V1.0, AK32 4IN1 55A 6S V1.0, AK32 4IN1 55A 6S V3.0, AK32 4S V1.0, AK32PRO 50A 4IN1 MINI 6S, RD 32 45A 4IN1 6S V1.0, AK32PIN 4IN1 6S 25A, AK32PIN 4IN1 6S 25A V2, AK32PIN 4IN1 6S 35A, AK32PIN 4IN1 6S 35A V2 | |
| **Airbot** | Wraith32 Metal Rev1 ST, Wraith32 Metal ST, Wraith32 Mini ST, Wraith32 Plus ST, Wraith32 ST | |
| **Aocoda** | Aocoda, 32Bit 35A, 32Bit 60A | |
| **BETAFPV** | 12A BLHeli_32, 35A BLHeli_32, 16A-32bit-V1.1, 16A-32bit-V2.0, 16A-BLHeli_32 | |
| **DALRC** | ENGINE 40A, ENGINE PRO ESC, Rocket ESC | |
| **DYS** | Aria 32 | |
| **Eachine** | ESC | |
| **Emax** | 6S STSPIN32F0 V21, Formula 65A | Formula 45A |
| **Flycolor** | X-Cross HV | X Cross BL 32, X Cross BL 32 35A |
| **FLYWOO** | GOKU32 PRO, GOKU406S PRO, INI32 PRO | |
| **FVT (LittleBee, CloudPhoenix)** | CloudPhoenix 12AX4, CloudPhoenix 35A, CloudPhoenix 50A, Littlebee Summer 25A, Littlebee Summer 30A, MachineDog 20A | Littlebee Summer 35A |
| **GEPRC** | BL32 4IN1, BL32 PRO | |
| **HAKRC** | 30A, 35A, 603, E45A, E50A | |
| **HGLRC** | DinoShot 40A ST, DinoShot 60A ST, Forward ESC, T-REX 32bit ESC, T-REX 35A ST, T-REX 60A ST, Zeus ESC | |
| **Hobbywing** | XRotor BLHeli_32 | |
| **Holybro** | TEKKO32, TEKKO32 F3, TEKKO32 F3 4in1, TEKKO32 F3 4in1 B, TEKKO32 F3 B, Tekko32 F3 C, TEKKO32 F3 Metal, TEKKO32 F3 Metal B, TEKKO32 F3 Mini | TEKKO32 4in1 |
| **iFlight** | 8S BLHeli_32, BL32 4IN1, BL32 PRO, X-CLASS 12S, 35A-BLHeli_32 | Force32 (exception: Rev. 32.1) |
| **KS** | 40A 4IN1 4S, BLHeli_32 30A, BLHeli_32 35A V1, BLHeli_32 40A, BLHeli_32 50A V1 | |
| **LANRC** | BLHeli_32 | |
| **Lumenier** | Razor 4in1, Razor Pro F3, Razor32, Razor4in1 B | |
| **Makerfire, Crazepony, Dake** | Crazepony 30A BLHeli_32, Crazepony 35A BLHeli_32, Crazepony 45A BLHeli_32, Dake 30A BLHeli_32, Dake 35A BLHeli_32, Dake 45A BLHeli_32, Makerfire 30A BLHeli_32, Makerfire 35A BLHeli_32, Makerfire 45A BLHeli_32 | |
| **Mamba** | 25A, 306, 506, F40 MINI PRO, F50 PRO, F50PRO, F60 PRO, F60PRO, F75 ARRAY PRO | |
| **MARS32** | 100A, 25A, 35A, 40A | |
| **Pro-Tronik** | BF32 18A, BF32 23A | |
| **Racerstar** | TaiChi ESC | |
| **RCTimer** | Ares 60A | |
| **ReadyToSky** | 32 | |
| **RUSH FPV** | BLADE SPEED, BLADE SPORT, BLADE SUPER, BLADE-SPORT, MATRIX 30A | |
| **Siskin** | GD 32 Plus, Lite, ST 32 Plus | ST |
| **SkyStars** | KRAMAM32 35A 6s, KRAMAM32 40A 6s, KRAMAM32 45A 6s, KRAMAM32 55A 6s, KRAMAM32 60A 6s, 40A-Slim-F3 | |
| **Skyzone** | BL32 40A | |
| **Spedix** | GS20A 4IN1 4S V1.1, GS30A V1.1, GS35A 4IN1 4S V1.1, GS35A 4IN1 6S V1.1, GS35A V1.1, GS40A 4IN1 V1.1, GS45A 4IN1 V1.1, GS55A 4IN1 V1.1, LS40A Slim V1.1, Mini GS 40F 4IN1, Mini GS40 4IN1 | |
| **T-Motor** | F 4IN1 F3, F30A 4IN1, F30A BLHeli_32 V1.1, F35A BLHeli_32 V1.1, F35A BLHeli_32 V1.1 S, F45A 4IN1 Mini, F45A 4IN1 V2, F55A 4IN1 PRO, F55A 4IN1 PRO V2, F55A 4IN1 PRO V2 F3, F0 01, L4 01, XCLASS ESC HV | 32Bit |
| **Others** | AGF BLHeli_32, ALIENTEK BLHeli_32, Betaflight ESC BL32 35A, CLRACING STSPINA, CLRACING STSPINA V2, DARWIN F0 40, DRL 4FL ST, Eagle32, Exuav FishDrone, FL1, FL1 Afterburner, FL1 F3, FL1 Megabolt, FL1 Megabolt C, FL1 Megabolt D, FL1 Megabolt E, Forward F3 ESC, Forward L4 ESC, FrESC 35A 32, FrESC 80A, Furling32 4in1, Furling32 4in1 B, Furling32 4in1 C, Furling32 4in1 E, Furling32 4in1 F0, Furling32 A, Furling32 Mini, Furling32 V2 C, Gemfan Maverick, HellCat32-1.0, HIFIONRC BLHeli_32, HSKRC 35A BLHeli_32, HTIRC Hummingbird 32, Infinity 40A, JHE Aria 32, LAL5 BLHeli_32, LBEES 43, LBEES 43C, NOX ESC, Ori32, PYRO-32F3, RDQ 32, RobotDOG ST, SMOOV 30A, ST F0 03, ST L4 02, Sunrise G071 ST, TTTRC BL32, TYPHEERX, WINGTRA, WUDI, X Racer 25A, X Racer 35A, XILO ESC, XILO ESC B, YGRC 32, ZeeZ60A | Atom32 35A, Bardwell32, BLARM HK 6530, CRATER ESC, GetFPV, Helsel EKUAT, Mantis ST, R FlyFort, TRANSTECN 50A, Typhoon32, VIVAFPV 45A BL32 |

[BLHeli_32 manual](https://github.com/bitdump/BLHeli/tree/master/BLHeli_32%20ARM)

## Other FPV ESCs

| ESCs | FrSky | Solution | Source |
| --- | --- | --- | --- |
| **All ESCs with AM32** | With an adapter | MSRC (DIY) | [Source](https://github.com/am32-firmware/AM32/pull/372) |
| **KISS ESC 25A, 32A** | Directly on S.Port | Two leads: SBUS and S.Port | [Source](https://flyduino.gitbook.io/kiss-documentation/english-kiss-docu/kiss-esc-common-info/kiss-esc-serial-receiver) |
| **KISS ESC 24A, 25A 4in1** | No S.Port | Telemetry via the flight controller | [Source](https://flyduino.gitbook.io/kiss-documentation/english-kiss-docu/kiss-esc-common-info/kiss-esc-serial-receiver) |
| **BLHeli_S, Bluejay, VESC** | No | Current sensor, e.g. FrSky FAS ADV | [Source](https://github.com/bird-sanctuary/bluejay) |
