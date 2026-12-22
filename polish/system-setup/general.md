# Ogólne {: #general }

![Menu System z zaznaczoną pozycją Ogólne](../assets/system-icon-general.png)

W tej sekcji można skonfigurować:

- właściwości ekranu LCD,
- ustawienia dźwięku,
- ustawienia wariometru,
- ustawienia wibracji,
- górną belkę ekranu.

## Właściwości ekranu {: #display-attributes }

Poniżej opisano ustawienia ekranu LCD.

![Ustawienia ekranu LCD](../assets/system-general.png)

### Język {: #language }

Menu można wyświetlać w następujących językach:

English

中文

Česky

Deutsch

Español

Français

עִברִית

Italiano

Nederlands

Norsk

Português Brasileiro

Polish

Português

### Klawiatura {: #keyboard }

Można wybrać układ klawiatury ekranowej QWERTY, QWERTZ lub AZERTY.

### Jasność {: #brightness }

Suwak reguluje jasność ekranu. Przesunięcie go w prawo rozjaśnia ekran. Przytrzymaj \[ENT\], aby użyć źródła lub ustawić jasność na minimum albo maksimum.

Jeśli ustawienia **Jasność** i **Jasność po wygaszeniu** mają tę samą wartość, ekran dotykowy pozostaje aktywny.

#### Regulacja potencjometrem lub suwakiem {: #potslider-option }

![Menu edycji jasności z opcją użycia źródła](../assets/system-general-brightness-menu.png)

Wybierz **Użyj źródła**, a następnie wskaż potencjometr lub suwak, którym chcesz regulować jasność.

![Regulacja jasności prawym suwakiem](../assets/system-general-brightness-slider.png)

W przykładzie jasność jest regulowana prawym suwakiem.

### Wybudzanie {: #wake-up }

![Opcje wybudzania podświetlenia](../assets/system-general-sleep.png)

Podświetlenie ekranu może się włączać po jednej lub kilku z poniższych czynności.

#### Zawsze włączony {: #always-on }

Podświetlenie działa przez cały czas.

#### Drążki {: #sticks }

Podświetlenie włącza się po poruszeniu drążkiem lub naciśnięciu przycisku.

#### Przełączniki {: #switches }

Podświetlenie włącza się po przestawieniu przełącznika lub naciśnięciu przycisku.

#### Żyroskop {: #gyro }

Podświetlenie włącza się po przechyleniu aparatury lub naciśnięciu przycisku.

Możesz włączyć kilka opcji jednocześnie.

### Wygaszanie {: #sleep }

Czas bezczynności, po którym podświetlenie się wyłącza. Gdy w ustawieniu **Wybudzanie** wybierzesz **Zawsze włączony**, pole **Wygaszanie** jest niedostępne.

### Jasność po wygaszeniu {: #sleep-mode-brightness }

![Regulacja jasności po wygaszeniu](../assets/system-general-sleep-brightness.png)

Jasność ekranu po wygaszeniu reguluje się suwakiem. Przesunięcie go w prawo rozjaśnia ekran.

Jeśli ustawienia **Jasność** i **Jasność po wygaszeniu** mają tę samą wartość, ekran dotykowy pozostaje aktywny.

### Motyw {: #theme }

Można wybrać motyw ekranu. Domyślny jest motyw ciemny. Dostępny jest również jasny, a dodatkowe motywy można zainstalować jako skrypty Lua. Więcej informacji w sekcji [Alternatywne motywy ekranu Lua](../lua-scripts/alternative-lua-display-themes.md).

### Kolor akcentu {: #highlight-color }

Określa kolor wyróżnień na ekranie. Domyślnie jest to żółty (#F8B038).

## Ustawienia audio {: #audio-settings }

![Ustawienia audio z angielskim pakietem głosowym w przykładzie źródłowym](../assets/system-general-audio.png)

### Język komunikatów głosowych {: #audio-language }

Pole **Język** pozwala wybrać język komunikatów głosowych.

#### Wybór pakietów głosowych {: #choice-of-voices }

W ramach jednego języka można korzystać z różnych pakietów głosowych.

##### Pakiet głosowy 1 (główny) {: #voice-1-main }

Główny pakiet jest używany do wszystkich komunikatów systemowych ETHOS. Dla języka angielskiego domyślnie dostępny jest głos amerykański (us) i brytyjski (gb). Te pakiety zawierają wyłącznie komunikaty systemowe.

W przykładzie powyżej jako **Pakiet głosowy 1 (główny)** wybrano angielski głos `gb`.

Pliki znajdują się w katalogach:

`audio/en/us/system`

`audio/en/gb/system`

##### Pliki dźwiękowe użytkownika {: #user-sound-files }

Można zainstalować własne dźwięki dla funkcji specjalnej odtwarzania dźwięku (wcześniej `Play track` i `Play sequence`). Umieść je w jednym z poniższych katalogów:

`audio/en/us/` lub

`audio/en/gb/`

##### Pakiety głosowe 2 i 3 {: #voice-2-and-3 }

Dodatkowe pakiety można zainstalować jako **Pakiet głosowy 2** lub **Pakiet głosowy 3**.

Aby uzyskać właściwe komunikaty z pakietu 2 lub 3, umieść własne pliki dźwiękowe w strukturze katalogów podobnej do pokazanej dla pakietu 1. Przykładowo dla głosu Susan wygenerowanego przez syntezator mowy (TTS) struktura wyglądałaby tak:

`audio/en/Susan` – pliki dźwiękowe użytkownika

`audio/en/Susan/system` – zastępcze systemowe pliki dźwiękowe

Każdy pakiet musi mieć katalog `system` z dźwiękami potrzebnymi funkcji **Odczytaj wartość** i komunikatom liczników. Każde wydanie pakietu audio zawiera plik CSV z listą standardowych dźwięków systemowych.

Następnie możesz wybrać pakiet dla każdego licznika i każdej funkcji specjalnej odtwarzania dźwięku. Możesz także ustawić własny głos jako **Pakiet głosowy 1 (główny)**, aby zastąpić komunikaty systemowe.

##### Pakiet głosowy `default` {: #voice-default }

Aby uniknąć problemów z konwersją ustawień z wersji 1.4.X, instalowany jest również pakiet `default`. Jeśli podczas instalacji lub aktualizacji **Pakiet głosowy 1 (główny)** nie jest jeszcze ustawiony, system wybierze `default`, ponieważ ten katalog na pewno istnieje.

Pliki znajdują się w katalogu:

`audio/en/default/system`

##### Pliki dźwiękowe użytkownika {: #user-sound-files_1 }

Niektóre popularne dźwięki użytkownika są dostarczane z myślą o funkcji specjalnej odtwarzania dźwięku (wcześniej `Play track` i `Play sequence`). Znajdują się w katalogu:

`audio/en/default/`

Jeśli nadal chcesz korzystać z tego domyślnego pakietu, możesz dodawać własne pliki do tego katalogu.

### Głośność główna {: #main-volume }

Głośność reguluje się suwakiem. Przytrzymaj \[ENT\], aby przypisać do regulacji potencjometr. Przy regulacji słychać sygnały, które pomagają ocenić głośność.

### Tryb audio {: #audio-mode }

![Lista trybów audio](../assets/system-general-audio-modes.png)

#### Cichy {: #silent }

Brak dźwięku. Jeśli w menu **System → Alarmy** jest włączona kontrola **Tryb cichy**, aparatura ostrzeże o tym przy uruchomieniu.

#### Tylko alarmy {: #alarms-only }

Aparatura odtwarza tylko alarmy.

#### Domyślny {: #default }

Dźwięki są włączone.

#### Większość {: #often }

Dodatkowo rozlega się sygnał błędu przy próbie przekroczenia minimum lub maksimum w polu liczbowym.

#### Wszystko {: #always }

Oprócz dźwięków z trybu **Większość** aparatura wydaje sygnały podczas poruszania się po menu.

### Bluetooth (tylko X20S/HD/Pro/R/RS) {: #bluetooth-x20shdprorrs-only }

X20S, HD i X20 Pro/R/RS mogą przesyłać dźwięk do urządzenia Bluetooth, np. zestawu słuchawkowego.

![Ustawienia Bluetooth](../assets/system-general-audio-bluetooth.png)

Dotknij **Wyszukaj urządzenia**.

![Wyszukiwanie urządzeń Bluetooth](../assets/system-general-audio-bluetooth-searching.png)

Pojawi się komunikat **Wykrywam urządzenia...**. Włącz urządzenie Bluetooth i przełącz je w tryb parowania.

![Urządzenie Bluetooth na liście](../assets/system-general-audio-bluetooth-device-selected.png)

Gdy aparatura znajdzie urządzenie, pokaże jego nazwę. Dotknij jej, aby je wybrać.

![Nawiązywanie połączenia Bluetooth](../assets/system-general-audio-bluetooth-connecting.png)

Aparatura wyświetli komunikat **Czekam na połączenie**.

![Komunikat o połączeniu urządzenia Bluetooth](../assets/system-general-audio-bluetooth-connected.png)

Po sparowaniu pojawi się komunikat **Urządzenie Bluetooth podłączone**. Dotknij **OK**.

![Ekran Bluetooth po zatwierdzeniu połączenia](../assets/system-general-audio-bluetooth-connected-ok.png)

Ponownie pojawi się ekran Bluetooth, tym razem ze stanem połączenia. Urządzenie audio powinno już działać.

![Menu wybranego urządzenia Bluetooth z opcją rozłączenia](../assets/system-general-audio-bluetooth-disconnect-select.png)

#### Rozłączanie {: #disconnect }

Dotknij nazwy urządzenia, aby otworzyć opcję rozłączenia.

#### Wycisz głośnik {: #speaker-mute }

Głośnik aparatury można wyciszyć np. przy korzystaniu ze słuchawki Bluetooth. Wyciszenie może być stale włączone, działać tylko przy aktywnej telemetrii albo zależeć od źródła, takiego jak przełącznik lub inny warunek.

System zapamiętuje urządzenie Bluetooth. Przy normalnej obsłudze włącz najpierw aparaturę, a potem urządzenie Bluetooth. Urządzenie nawiąże połączenie, a po kilku sekundach wyciszenie głośnika znowu zacznie działać.

## Wariometr {: #vario }

![Ustawienia dźwięku wariometru](../assets/system-general-audio-vario.png)

W tej sekcji można ustawić charakterystykę tonów wariometru.

### Głośność {: #volume }

Względna głośność tonu wariometru.

### Ton zero {: #pitch-zero }

Wysokość tonu przy zerowej prędkości wznoszenia.

### Ton max {: #pitch-max }

Wysokość tonu przy maksymalnej prędkości wznoszenia.

### Powtórzenia {: #repeat }

Odstęp między sygnałami dla tonu zerowego.

Pozostałe parametry opisano przy czujniku [VSpeed](../model-setup/telemetry.md) w sekcji **Telemetria** i funkcji specjalnej [Dźwięki wario](../model-setup/special-functions.md).

## Wibracje {: #haptic }

![Ustawienia wibracji aparatury](../assets/system-general-haptic.png)

### Siła {: #strength }

Suwak reguluje siłę wibracji.

### Tryb {: #mode }

![Lista trybów wibracji](../assets/system-general-haptic-options.png)

Tryby są analogiczne do opisanych wyżej trybów audio.

## Miejsce zapisu (X18 i X20 Pro/R/RS) {: #storage-location-x18-and-x20-prorrs }

![Wybór miejsca zapisu w aparaturze z pamięcią eMMC](../assets/system-general-storage.png)

Aparatury X18 i X20 Pro/R/RS mają pamięć eMMC (*embedded MultiMediaCard*) o pojemności 8 Gb, złożoną z pamięci NAND flash i prostego kontrolera. ETHOS domyślnie korzysta z eMMC, więc karta SD jest opcjonalna. Możesz wybrać eMMC, kartę SD lub oba nośniki.

Wybór miejsca zapisu pokazano powyżej. Jeśli przenosisz system i modele na kartę SD, skopiuj odpowiednie katalogi i pliki na kartę przed zmianą ustawienia. To samo dotyczy plików audio i bitmap.

## Górna belka ekranu {: #top-toolbar }

![Ustawienia wskaźników górnej belki](../assets/system-general-topbar.png)

### Napięcie jako liczba {: #digital-voltage }

Zamiast domyślnego wskaźnika graficznego na górnej belce można wyświetlać liczbową wartość napięcia baterii aparatury.

### RSSI jako liczba {: #digital-rssi }

Podobnie można zmienić sposób wyświetlania RSSI ze wskaźnika graficznego na wartość liczbową, zarówno dla pasma 2,4 GHz, jak i dla 900 MHz.

## Wybór modelu przy starcie {: #select-model-at-power-on }

![Opcja Wybór modelu przy starcie](../assets/system-general-model-start.png)

Jeśli włączysz tę opcję, po uruchomieniu aparatury pojawi się ekran wyboru modelu. Pozwala wybrać model przed ostrzeżeniami listy kontrolnej poprzednio używanego modelu. Dzięki temu możesz zmienić model bez zamykania tych ostrzeżeń.

Domyślnie zaznaczony jest model z ostatniej sesji.

## Domyślny tryb USB {: #usb-mode-preselection }

![Ustawienie domyślnego trybu USB](../assets/system-general-usb.png)

Gdy podłączysz aparaturę przewodem USB do komputera, dostępne są poniższe ustawienia.

### Nie ustawiono {: #not-set }

Przy podłączeniu pojawi się okno wyboru trybu.

### Joystick {: #joystick }

Po podłączeniu aparatura automatycznie przejdzie w tryb **Joystick** do sterowania symulatorem RC.

### Ethos Suite {: #ethos-suite }

Po podłączeniu aparatura automatycznie przejdzie w tryb ETHOS do komunikacji z Ethos Suite. Zobacz [Tryby połączenia USB przy włączonej aparaturze](../usb-connection-to-pc-modes/power-on-mode.md#power-on-mode).

### Serial {: #serial }

Po podłączeniu aparatura automatycznie przejdzie w tryb **Serial**. Komunikaty diagnostyczne Lua trafiają wtedy do portu USB-Serial, jeśli jest dostępny. Szybkość transmisji wynosi 115 200 bit/s. Odpowiedni sterownik wirtualnego portu COM dla Windows można pobrać [ze strony STMicroelectronics](https://www.st.com/en/development-tools/stsw-stm32102.html).
