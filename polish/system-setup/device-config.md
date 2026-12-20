# Konf. osprzętu

![Kafelek Konf. osprzętu w menu System](../assets/system-icon-devices.png)

Menu **Konf. osprzętu** zawiera narzędzia do konfiguracji m.in. czujników, odbiorników, zestawu Gas Suite, serw i nadajników wideo.

![Kategorie urządzeń w menu Konf. osprzętu](../assets/system-devices.png)

Dostępne są następujące kategorie urządzeń.

- Czujniki
- Bezpieczeństwo
- Serwa
- Odbiorniki
- VTX
- ESC
- Czujniki DIY. Kategoria pojawia się po wykryciu takiego czujnika.

Szczegóły konfiguracji znajdziesz w instrukcji danego urządzenia.

W menu **Konf. osprzętu** możesz zmienić **ID fizyczne** i **ID aplikacji** czujników S.Port. Jeśli używasz kilku urządzeń o tej samej funkcji, podłączaj je pojedynczo. W menu **Telemetria** wybierz **Wykryj podłączone czujniki**, a następnie zmień oba identyfikatory w menu **Konf. osprzętu**. Wróć do menu **Telemetria** i ponownie uruchom wykrywanie, tym razem z nowymi identyfikatorami. Zobacz [Telemetria SmartPort](../model-setup/telemetry.md).

FrSky i użytkownicy mogą dodawać własne ekrany konfiguracji za pomocą skryptów Lua.

## Przykład konfiguracji odbiorników {: #receivers-example }

![Kategoria odbiorników z narzędziami konfiguracji stabilizacji](../assets/Pictures/system_device_rx_category.png)

Odbiorniki FrSky ze stabilizacją można konfigurować w menu **Konf. osprzętu** po zainstalowaniu odpowiednich skryptów Lua. Aby je zainstalować jednym kliknięciem, otwórz [bibliotekę Lua](../frsky-suite/operation.md#lua-library) w Ethos Suite i wyszukaj skrypt **StabilizerConfig**.

### Przegląd {: #overview }

Dla nowszych odbiorników wybierz **Stabilizer config**, a dla starszych **SxR**.

#### Opcja Stabilizer config {: #stabilizer-config-option }

**Stabilizer config** obsługuje nowsze odbiorniki, m.in. TD SR12, TD SR18, TD SR10, TD SR6, TW SR12, TW SR8, TW SR10, Archer+ SR10+, Archer+ SR8, Archer+ SR12+, SR6 Mini, SR6 Mini E, SR6BL15A i SR6Lite.

#### Opcja SxR {: #sxr-option }

Opcja **SxR** jest przeznaczona dla starszych odbiorników, m.in. ACCST D16 S6R i S8R, Archer SR6, Archer SR8 Pro, Archer SR10 Pro, R9 Stab, R9 Stab OTA, a także RB30S i RB40S. Zobacz [Konfiguracja przez SxR](#sxr-option_1).

### Konfiguracja przez Stabilizer config {: #stabilizer-config-option_1 }

Ta opcja służy do konfiguracji nowszych odbiorników wymienionych powyżej. Na ilustracjach skrypt FrSky w wersji 3.0.16 wyświetla część etykiet po angielsku, również przy polskim języku aparatury.

#### Aktualizacja do wersji 3.0.x {: #note-for-v30x }

Po aktualizacji firmware'u odbiornika do wersji 3.0.x wykonaj reset fabryczny, ponownie zbinduj odbiornik i skonfiguruj od nowa wszystkie funkcje, w tym stabilizację i kalibrację w sześciu osiach. Jest to konieczne, ponieważ ta wersja wprowadza zapisywanie danych **Failsafe** w odbiorniku. Po aktualizacji ustaw **Failsafe** od nowa i dokładnie sprawdź jego działanie. Opcję **Reset fabryczny** znajdziesz w opcjach odbiornika w ustawieniach RF.

Konfigurację w narzędziu **Stabilizer config** uproszczono. Jeśli korzystałeś wcześniej ze skryptów **SxR** lub **SRx**, układ będzie znajomy.

![Ekran główny narzędzia Stabilizer config](../assets/Pictures/system_device_stabilizer_main.png)

Gotową konfigurację można zapisać na komputerze lub odtworzyć z kopii zapasowej. Kopia nie obejmuje danych kalibracji.

Nowsze odbiorniki mają dwie grupy stabilizacji. Grupa 1 obejmuje kanały 1–6, a grupa 2 kanały 7–11. Jeśli nie używasz wyjść 7–11 do stabilizacji, wyłącz stabilizację grupy 2.

Narzędzie ma wbudowaną funkcję kalibracji w sześciu osiach. Wykonaj ją przy pierwszej konfiguracji nowego odbiornika oraz po aktualizacji do wersji 3.0.x, po resecie fabrycznym.

#### Kalibracja grup 1 i 2 {: #group-1-and-2-calibration }

![Opcje kalibracji grupy stabilizacji](../assets/Pictures/system_device_stabilizer_calibration.png)

W kalibracji grup 1 i 2 wcześniejszą funkcję **Self Check** zastąpiła oddzielna kalibracja położenia modelu dla trybu samopoziomowania, środków kanałów i ich punktów końcowych. Każdy kanał możesz osobno włączyć lub wyłączyć.

#### Konfiguracja grup 1 i 2 {: #group-1-and-2-configuration }

![Ustawienia grupy stabilizacji](../assets/Pictures/system_device_stabilizer_config.png)

W tej sekcji ustawia się stabilizację.

Gotową konfigurację można zapisać na komputerze lub odtworzyć z kopii zapasowej. Kopia nie obejmuje danych kalibracji.

FrSky North America przygotowało [szczegółową instrukcję konfiguracji odbiorników ze stabilizacją](https://docs.google.com/document/d/1l4pE8nvk-KvRSlBYujmPA-Qt_G_CbVQaioiFv69BMls/edit?tab=t.0#heading=h.xbt6jdtpyqla).

Cały proces pokazuje też [nagranie Juana Sancheza Garcii, pilota zespołu FrSky](https://youtu.be/0pKSzxyJrB8?si=PFuby_4TNiMnONvM).

### Konfiguracja przez SxR {: #sxr-option_1 }

Narzędzie **SxR** obsługuje starsze odbiorniki, m.in. ACCST D16 S6R i S8R, odbiorniki Archer i Archer Pro (np. Archer SR6, Archer SR8 Pro i Archer SR10 Pro), R9 Stab, R9 Stab OTA, a także RB30S i RB40S.

Odbiorniki Archer mają oznaczenie **SRx** i regulację wzmocnienia (*Gain*) przypisaną do kanału 9. Do ich konfiguracji nadal używa się opcji **SxR**.

W nowszych odbiornikach z zaawansowaną stabilizacją i regulacją wzmocnienia na kanale 13 użyj opcji [Stabilizer config](#stabilizer-config-option_1).

![Ekran konfiguracji starszego odbiornika w narzędziu SxR](../assets/Pictures/system_device_sxr_config.png)

W narzędziu **SxR** wykonasz kalibrację i skonfigurujesz starsze odbiorniki SxR.

## Konfiguracja przez złącze S.Port aparatury {: #configuration-via-sport-connector-on-the-transmitter }

Urządzenia S.Port i FBUS można konfigurować bezpośrednio z aparatury po podłączeniu do jej złącza S.Port.

### Konfiguracja urządzeń FBUS {: #configuring-fbus-devices }

Podłącz urządzenie FBUS do złącza S.Port w górnej części aparatury. Biały lub żółty przewód ma znaleźć się po stronie wycięcia.

![Czujnik prądu w menu konfiguracji osprzętu](../assets/Pictures/system_device_fbus_current_sensor.png)

Wybierz **System → Konf. osprzętu**, przewiń listę do urządzenia FBUS, np. czujnika prądu FAS40 ADV, i naciśnij [ENT].

![Pole Moduł w konfiguracji czujnika prądu](../assets/Pictures/system_device_fbus_module.png)

Po otwarciu ekranu konfiguracji dotknij pola **Moduł** i wybierz **Złącze S.Port**.

![Opcja Złącze S.Port w konfiguracji urządzenia](../assets/Pictures/system_device_fbus_sport_select.png)

Zmień potrzebne ustawienia. Zarówno **ID fizyczne**, jak i **ID aplikacji** muszą być unikalne.

Następnie przewiń ekran w dół i dotknij **Zapisz do Flash**.

Więcej przykładów znajdziesz w sekcji [Jak skonfigurować system FBUS](../programming-tutorials/how-to-section.md).

### Konfiguracja urządzeń S.Port {: #configuring-sport-devices }

Podłącz urządzenie S.Port do złącza S.Port w górnej części aparatury. Biały lub żółty przewód ma znaleźć się po stronie wycięcia.

![Wariometr w menu konfiguracji osprzętu](../assets/Pictures/system_device_sport_vario.png)

Wybierz **System → Konf. osprzętu**, przewiń listę do urządzenia S.Port, np. wariometru, i naciśnij [ENT].

![Pole Moduł w konfiguracji wariometru](../assets/Pictures/system_device_sport_module.png)

Po otwarciu ekranu konfiguracji dotknij pola **Moduł** i wybierz **Złącze S.Port**.

![Opcja Złącze S.Port w konfiguracji urządzenia](../assets/Pictures/system_device_fbus_sport_select.png)

Zmień potrzebne ustawienia. Zarówno **ID fizyczne**, jak i **ID aplikacji** muszą być unikalne.

Następnie przewiń ekran w dół i dotknij **Zapisz do Flash**.
