# Pliki

![Menu System z zaznaczoną pozycją Pliki](../assets/system-icon-filemanager.png)

Menu **Pliki** służy do zarządzania plikami i folderami. Z tego menu możesz też programować moduł RF, urządzenia podłączone do zewnętrznego portu S.Port i moduły zewnętrzne oraz aktualizować urządzenia bezprzewodowo (OTA, *Over the Air*).

Przy aktualizacji firmware'u aparatury może być potrzebna również aktualizacja plików na karcie SD lub w pamięci eMMC.

Od wersji ETHOS 26.1 bitmapy systemowe i czcionki są częścią firmware'u. Aparatura nie odczytuje ich już z osobnego dysku w wewnętrznej pamięci flash, dzięki czemu szybciej się uruchamia i sprawniej wyświetla interfejs.

Za pomocą Bluetooth możesz przesyłać pliki między aparaturami ETHOS. Przykład znajdziesz w sekcji [Przesyłanie plików przez Bluetooth](#sharing-files-via-bluetooth).

We wszystkich aparaturach FrSky, począwszy od pierwszej X9D, bootloader i firmware systemu są zapisane w wewnętrznej pamięci flash.

Dotknij pozycji **Pliki**, aby otworzyć przeglądarkę plików.

![Zawartość karty SD w menu Pliki](../assets/system-filemanager-sd.png)

Aparatury serii X20, X20S i X20HD wymagają karty SD o pojemności do 32 GB, sformatowanej w systemie FAT32. Przykładowa karta to SanDisk Ultra microSDHC Class 10 o pojemności 16 GB. Pliki są dostępne na stronie FrSky.

![Zawartość pamięci aparatury w menu Pliki](../assets/system-filemanager-radio.png)

Aparatury X18 i X20 Pro/R/RS domyślnie przechowują pliki w wewnętrznej pamięci eMMC. Można w nich również użyć karty SD. Dotknij karty **Radio**, aby wyświetlić zawartość eMMC. Między nośnikami możesz także przełączać się przyciskiem [PAGE].

System tworzy niektóre foldery, np. `logs`, `models` i `screenshots`, jeśli jeszcze ich nie ma. W przykładzie folder `firmware` utworzono ręcznie na pliki aktualizacji odbiorników i innych urządzeń.

Po podłączeniu aparatury do komputera zawartość karty SD znajdziesz w katalogu głównym dysku **SD Card**, a w aparaturach z pamięcią eMMC także na dysku **RADIO**. Komputer przypisuje tym dyskom litery.

## Menu operacji na plikach {: #file-manager-menu }

![Ikona menu operacji na plikach](../assets/system-filemanager-menu.png)

Dotknij ikony trzech pionowych kropek na pasku menu. Możesz również przejść do ikony, obracając enkoder wstecz.

![Opcje odbierania pliku i tworzenia folderu](../assets/system-filemanager-menu-options.png)

Z tego menu możesz odebrać model przez Bluetooth lub utworzyć podfolder w aktualnie otwartym folderze. Przesyłanie modeli opisano w sekcji [Przesyłanie plików przez Bluetooth](#sharing-files-via-bluetooth).

## Opcje sortowania {: #file-manager-sort-options }

![Opcje sortowania plików](../assets/system-filemanager-menu-sort-options.png)

Dotknij ikony sortowania obok ikony menu operacji na plikach. Możesz sortować według nazwy pliku lub według daty ostatniej modyfikacji, rosnąco albo malejąco.

Sortowanie według daty ułatwia znalezienie najnowszego pliku w folderze `logs`.

## Foldery główne {: #top-level-folders }

### audio/

W tym folderze są pliki dźwiękowe.

#### Dźwięki użytkownika {: #audioengb-english-voice }

- `audio/en/gb` – głos brytyjski
- `audio/en/us` – głos amerykański
- `audio/en/default` – głos domyślny

W tych folderach umieszcza się pliki dźwiękowe użytkownika, które można odtwarzać za pomocą funkcji specjalnej **Odtwórz plik**. Zobacz [Funkcje specjalne](../model-setup/special-functions.md) i [Wybór głosów](general.md#choice-of-voices).

Użyj częstotliwości próbkowania 16 lub 32 kHz i jednego z formatów kodowania: 16-bitowy liniowy PCM, 8-bitowy A-law (EU) albo 8-bitowy µ-law (US). Nazwa pliku WAV może mieć maksymalnie 31 znaków plus rozszerzenie.

#### Dźwięki systemowe {: #audioengbsystem }

- `audio/en/gb/system`
- `audio/en/us/system`
- `audio/en/default/system`

W tych folderach są pliki dźwiękowe systemu.

| Plik | Przeznaczenie |
| --- | --- |
| `hello.wav` | Powitanie „Welcome to Ethos”. |
| `bye.wav` | ETHOS nie dostarcza dźwięku pożegnalnego. Możesz dodać własny plik WAV. |

Dotknij folderu `audio`, aby wyświetlić jego zawartość.

![Źródłowy ekran z plikiem WAV i opcją odtwarzania](../assets/system-filemanager-audio.png)

Dotknij pliku WAV i wybierz **Odtwórz**, aby go odsłuchać.

Plik możesz również skopiować, przenieść, usunąć, zmienić jego nazwę albo przesłać go przez Bluetooth. Zobacz [Przesyłanie plików przez Bluetooth](#sharing-files-via-bluetooth).

Ethos Suite aktualizuje wszystkie trzy foldery bez względu na wybór w ustawieniach głosu.

### bitmaps/ {: #bitmaps }

W tym folderze przechowywane są bitmapy.

#### bitmaps/models/ {: #bitmapsmodels }

![Bitmapy modeli i szczegóły wybranego pliku](../assets/system-filemanager-bitmaps.png)

Tu umieszcza się obrazy modeli wybierane w menu **Model → Edytuj model** lub w kreatorach nowych modeli.

Menu **Pliki** wyświetla w prawym panelu szczegóły pliku, takie jak nazwa, rozmiar i data ostatniej modyfikacji.

#### bitmaps/user/

Tu umieszcza się pozostałe bitmapy użytkownika. Na obrazy modeli wybierane w menu **Model → Edytuj model** przeznaczony jest folder `bitmaps/models`.

Zalecany format to 32-bitowy BMP z 8 bitami na składową koloru i kanałem alfa (przezroczystością). Zalecane wymiary to 300 × 280 pikseli.

Ten format zmniejsza obciążenie mikrokontrolera aparatury. ETHOS skaluje na bieżąco pliki BMP. Pliki PNG i JPG zachowują oryginalny rozmiar.

W nazwach plików używaj tylko liter A–Z i a–z, cyfr 0–9, spacji i znaków `()!-_@#;[]+=`. Nazwa może mieć do 11 znaków oraz 4 znaki rozszerzenia. Plik o dłuższej nazwie będzie widoczny w menu **Pliki**, ale nie pojawi się na liście obrazów modelu.

#### Narzędzia do konwersji obrazów {: #image-conversion-tools }

Obrazy można konwertować w [menedżerze obrazów](../frsky-suite/operation.md#image-manager) w Ethos Suite.

### documents/

W tym folderze znajdują się dokumenty. W podfolderze `documents/user` można zapisać pliki tekstowe wyświetlane przez widżet **Tekst**.

### firmware/

Tu przechowuje się pliki aktualizacji firmware'u wewnętrznego modułu RF, modułów zewnętrznych oraz innych urządzeń, np. odbiorników. Z tego folderu możesz aktualizować urządzenia przez zewnętrzny port S.Port aparatury lub bezprzewodowo (OTA). Aby skopiować nowy plik firmware'u, uruchom aparaturę w trybie bootloadera, podłącz ją do komputera przez USB i skopiuj plik do folderu `firmware`.

![Opcja programowania wewnętrznego modułu RF](../assets/system-filemanager-flash-TD-ISRM.png)

Otwórz folder `firmware`, wybierz plik odpowiedni dla urządzenia i dotknij właściwej opcji programowania w menu podręcznym. Powyżej pokazano przygotowanie do aktualizacji wewnętrznego modułu RF.

![Opcja programowania odbiornika S8R przez S.Port](../assets/system-filemanager-flash-S8R.png)

W tym przykładzie przygotowano aktualizację odbiornika S8R przez port S.Port aparatury.

![Opcja programowania odbiornika TD-R18 bezprzewodowo](../assets/system-filemanager-flash-OTA.png)

W tym przykładzie przygotowano aktualizację OTA odbiornika TD-R18 przez połączenie radiowe ze zbindowanym odbiornikiem.

![Opcja programowania bootloadera](../assets/system-filemanager-flash-bootloader.png)

W tym przykładzie przygotowano aktualizację bootloadera.

Pliki możesz także kopiować, przenosić i usuwać.

### I18n

Folder zawiera pliki tłumaczeń interfejsu.

### logs/

W tym folderze zapisywane są logi danych.

![Sortowanie malejąco według daty ostatniej modyfikacji](../assets/system-filemanager-menu-sort-options-desc.png)

Aby najnowsze logi znalazły się na górze listy, otwórz folder `logs` i dotknij ikony sortowania. Wybierz **Ostatnio modyfikowany** i kolejność **Malejąco**.

![Lista logów i szczegóły wybranego pliku](../assets/system-filemanager-logs.png)

Przewiń listę do interesującego Cię pliku. W prawym panelu widać pełną nazwę pliku z datą i godziną, nawet jeśli na liście po lewej nazwa została skrócona.

Dotknij pliku i wybierz **Otwórz**, aby wyświetlić log. Zobacz [przeglądarkę logów](../model-setup/special-functions.md#log-viewer).

### models/

Aparatura przechowuje tu pliki modeli. Plików tych nie da się bezpośrednio edytować. Możesz je skopiować na potrzeby kopii zapasowej lub udostępnić. Dawniej aparatura nadawała im kolejne nazwy, począwszy od `model01.bin`. Od ETHOS 1.2.11 nazwa pliku pochodzi od nazwy modelu. Plik modelu Extra to np. `Extra.bin`. Jeśli istnieje już model o tej nazwie, kolejne pliki otrzymują nazwy `Extra01.bin` itd.

Zmiana nazwy modelu w menu **Edytuj model** zmienia również nazwę pliku `.bin`. W nazwie pliku używane są małe litery, a wewnątrz pliku zachowana zostaje oryginalna pisownia. Nazwa pliku może się różnić od nazwy modelu również wtedy, gdy zawiera ona znaki niedozwolone w nazwie pliku.

Każda kategoria modeli utworzona przez użytkownika ma własny podfolder.

### screenshots/

Funkcja specjalna **Zrzut ekranu** zapisuje w tym folderze pliki `.png`. Zobacz [Funkcje specjalne](../model-setup/special-functions.md).

### scripts/ {: #scripts }

W tym folderze umieszcza się skrypty Lua. Każdy skrypt może mieć własny podfolder z potrzebnymi plikami.

**Uwaga.** Skrypty Lua wydłużają uruchamianie aparatury. Przy poprawnie napisanych skryptach opóźnienie jest zwykle niezauważalne. Błędy w skrypcie mogą niemal bez końca opóźniać uruchomienie.

Skrypty Lua mogą udostępniać widżety, zadania, źródła i narzędzia. Są też używane do sterowania modułami zewnętrznymi.

#### Widżety {: #widgets }

Widżety pokazują na widokach głównych wybrane informacje, np. telemetrię lub stan aparatury. Zobacz [Konfiguracja ekranów](../configure-screens/index.md).

#### Zadania i źródła {: #tasks-and-sources }

Skrypt Lua może utworzyć własne źródło, np. czujnik, lub wykonywać zadanie, np. zapisać dane do pliku po locie. Po zainstalowaniu skryptów w folderze `scripts` w sekcji **Model** pojawi się menu **Lua**, w którym można zarządzać zadaniami i źródłami dla danego modelu. Zobacz [Lua](../model-setup/lua.md).

#### Narzędzia {: #tools }

Przykładem są narzędzia do konfiguracji odbiorników ze stabilizacją, dostępne w menu **System**.

#### Skrypty modułów zewnętrznych {: #scripts-for-external-modules }

Każdy zewnętrzny moduł innego producenta ma własny plik Lua, który należy umieścić w osobnym folderze.

- `scripts/multi`
- `scripts/elrs`
- `scripts/ghost`
- `scripts/crossfire`

Więcej informacji znajdziesz we wpisie [Third-Party External Modules](https://www.rcgroups.com/forums/showpost.php?p=49550649&postcount=18844) w wątku o X20 i ETHOS na RCGroups.

### radio.bin

Aparatura tworzy ten plik w katalogu głównym podczas inicjalizacji i zapisuje w nim ustawienia systemu. Przed aktualizacją firmware'u zrób kopię pliku `radio.bin` i folderu `models`, aby w razie potrzeby móc wrócić do wcześniejszej wersji.

Aby zaktualizować firmware aparatury, zapisz plik `firmware.bin` w katalogu głównym karty SD lub pamięci eMMC. Po odłączeniu aparatury od komputera aktualizacja rozpocznie się automatycznie. Może być również potrzebna aktualizacja zawartości karty SD lub pamięci eMMC.

### sdcard.version

Plik zawiera numer wersji zawartości karty SD. Korzysta z niego Ethos Suite, który również go aktualizuje.

## Przesyłanie plików przez Bluetooth {: #sharing-files-via-bluetooth }

ETHOS umożliwia przesyłanie plików między aparaturami przez Bluetooth.

![Opcja odbierania pliku przez Bluetooth](../assets/system-filemanager-bluetooth-receive.png)

W aparaturze odbierającej otwórz menu **Pliki** i przejdź do folderu modeli, w którym chcesz zapisać plik. Dotknij ikony menu operacji na górnym pasku lub wybierz ją enkoderem i naciśnij [ENT]. Następnie wybierz **Odbierz plik**.

![Opcja wysyłania wybranego modelu przez Bluetooth](../assets/system-filemanager-bluetooth-send.png)

W aparaturze wysyłającej znajdź plik, dotknij go i wybierz **Wyślij plik**. Postępuj według komunikatów na obu aparaturach.

Jeśli aparatura ma już połączenie Bluetooth z innym urządzeniem przez **Telemetria → Bluetooth**, **Trener → Tryb łącza → Bluetooth** lub **Ogólne → Audio → Bluetooth** (tylko X20S i X20 Pro), pojawi się pytanie o rozłączenie tego urządzenia.
