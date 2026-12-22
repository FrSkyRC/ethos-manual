# Obsługa {: #operation }

Nazwy poleceń odpowiadają polskiemu interfejsowi FrSky Suite 2.0.2. Ilustracje z wcześniejszego wydania pokazują angielskie etykiety.

## Urządzenia {: #devices-section }

FrSky Suite obsługuje trzy rodzaje urządzeń FrSky: aparatury ETHOS i ECOS oraz sterowniki lotu Aegis. Szczegóły znajdują się w odpowiednich sekcjach poniżej.

### ETHOS {: #ethos }

![FrSky Suite bez podłączonej aparatury ETHOS](../assets/Pictures/suite_ethos_disconnected.png)

FrSky Suite otwiera domyślnie sekcję urządzeń ETHOS. Jeśli podczas uruchamiania nie wykryje aparatury, wyświetli widok taki jak na ilustracji.

![FrSky Suite po wykryciu aparatury X20 Pro](../assets/Pictures/suite_ethos_x20pro_connected.png)

Aparaturę możesz podłączyć w trybie bootloadera lub po uruchomieniu ETHOS, wybierając na aparaturze tryb **FrSky Suite**. Więcej informacji znajdziesz w rozdziale [Tryby połączenia USB z komputerem](../usb-connection-to-pc-modes/index.md).

Po wykryciu aparatury FrSky Suite pokaże jej dane. W przykładzie komunikat o braku połączenia zmienił się na **Połączono z X20 Pro**, co potwierdza wykrycie X20 Pro.

#### Informacje o aparaturze {: #radio-information }

##### Połączenie {: #connected }

Na ekranie są bieżące wersje firmware i bootloadera. Czerwona etykieta **Nieaktualna** oznacza, że dostępna jest nowsza wersja, a zielona **Aktualna**, że komponent jest aktualny.

Komunikat poniżej informuje o zgodności firmware i bootloadera. Po aktualizacji samego firmware program może np. zgłosić, że potrzebna jest nowsza wersja bootloadera.

Stan modułu RF widać obok panelu informacji o aparaturze. Szczegóły znajdziesz w sekcji [Moduł RF](#rf-module).

##### Kopia zapasowa i przywracanie {: #backup-and-recovery }

Przed aktualizacją użyj funkcji [Kopia zapasowa i przywracanie](#backup-recovery), aby zapisać bieżący stan aparatury.

##### Wysuwanie dysków {: #eject-drives }

Po sprawdzeniu stanu aparatury kliknij **Wysuń dyski**, aby odłączyć jej dyski.

##### Zarządzanie ETHOS {: #manage-ethos }

![Ekran zarządzania ETHOS po podłączeniu X20 Pro w trybie bootloadera](../assets/Pictures/suite_ethos_bootloader.png)

Kliknij **Zarządzaj ETHOS**, aby otworzyć stronę aktualizacji.

Na ilustracji X20 Pro jest podłączona w trybie bootloadera. W razie potrzeby kliknij **Przełącz do ETHOS**, np. przed aktualizacją odbiornika lub modułu. FrSky Suite zwykle automatycznie przełącza tryb, gdy jest to potrzebne.

Widać tu wersje firmware, bootloadera oraz plików dźwiękowych na karcie SD lub w pamięci wewnętrznej aparatury. W przykładzie firmware wymaga aktualizacji, a bootloader i pliki dźwiękowe są aktualne.

Pliki systemowe w pamięci Flash aktualizują się razem z firmware.

##### Aktualizacja {: #performing-updates }

##### Wersje przedpremierowe {: #pre-release-update-options }

Aby instalować przedpremierowe wersje firmware, zmień źródło aktualizacji z **Serwer FrSky** na **GitHub** w ustawieniach Suite. Zobacz sekcję [Źródło aktualizacji](#server-location).

##### Wybór zakresu aktualizacji {: #selecting-the-update-options }

Jeśli aparatura wymaga aktualizacji, wykonaj poniższe czynności.

1. Wybierz gałąź wydania, np. **Stabilna**, **Wczesny dostęp** lub **Wersja testowa**. Następnie wybierz wersję oraz język interfejsu i komunikatów głosowych.
2. Aby wgrać wszystkie komponenty, kliknij **Wgraj wszystkie komponenty**.
3. Możesz również kliknąć strzałkę po prawej. Z menu wybierzesz wgranie nieaktualnych komponentów, samego firmware z wymaganymi plikami systemowymi, samego bootloadera lub samych plików dźwiękowych. ![Przycisk rozwijania opcji aktualizacji](../assets/Pictures/suite_update_options_button.png)

![Lista zakresów aktualizacji, w tym aktualizacja plików dźwiękowych](../assets/Pictures/suite_update_options_list.png)

##### Wykonanie aktualizacji {: #performing-the-updates }

![Wybrana aktualizacja firmware i plików systemowych](../assets/Pictures/suite_update_selected.png)

Wybierz zakres aktualizacji i kliknij odpowiednie polecenie. W przykładzie wybrano **Wgraj firmware i pliki systemowe**.

![Komunikat zalecający wykonanie kopii przed aktualizacją](../assets/Pictures/suite_update_backup_warning.png)

Po kliknięciu **Wgraj firmware i pliki systemowe** program zaproponuje przejście do ekranu kopii zapasowej, aby przed aktualizacją wykonać pełną kopię. Zobacz sekcję [Kopia zapasowa i przywracanie](#backup-recovery).

To ważne, ponieważ przy pierwszym wczytaniu modelu po aktualizacji jego plik zostanie przekonwertowany do nowej wersji. Proces jest jednokierunkowy. Starsze firmware nie odczyta plików przekonwertowanych przez nowszą wersję. Jeśli wrócisz do starszego firmware, przywróć modele i pozostałe dane z kopii zapasowej.

![Kontynuowanie aktualizacji po wykonaniu kopii](../assets/Pictures/suite_update_continue.png)

Po wykonaniu kopii wróć na stronę **Zarządzaj ETHOS**, kliknij **Wgraj firmware i pliki systemowe**, a potem wybierz **Kontynuuj aktualizację**.

Jeśli wewnętrzny moduł RF ma firmware starszy niż 3.0.1, przed wgraniem ETHOS 1.6.0 lub nowszego zaktualizuj moduł. Na stronie głównej wybierz **Zarządzaj wewnętrznym modułem nadawczym**. Po zakończeniu aktualizacji modułu wróć na tę stronę.

Pasek postępu pojawi się w programie i na aparaturze.

![Zakończona aktualizacja firmware ETHOS](../assets/Pictures/suite_update_complete.png)

Po zakończeniu program wyświetli komunikat **Aktualizacja zakończona**. Wersja firmware zostanie oznaczona jako aktualna.

Tak samo możesz wgrać nieaktualne komponenty, sam bootloader albo same pliki dźwiękowe.

Przed odłączeniem przewodu USB wysuń dyski aparatury przyciskiem **Wysuń dyski**.

##### Wgrywanie oprogramowania aparatury z pliku lokalnego {: #flash-radio-from-local-file }

##### Wgrywanie lokalnego pliku .frsk {: #flash-local-frsk-file }

##### Wysunięcie dysków {: #eject-drives_1 }

Kliknij **Wysuń dyski**, aby odłączyć aparaturę.

#### Moduł RF {: #rf-module }

![Informacje o module RF na ekranie podłączonej aparatury](../assets/Pictures/suite_ethos_x20pro_connected.png)

Na ekranie modułu RF możesz zaktualizować jego firmware.

##### Zarządzanie modułem wewnętrznym {: #manage-internal-module }

![Wybór firmware wewnętrznego modułu RF](../assets/Pictures/suite_rf_firmware_select.png)

Wybierz potrzebną wersję, zwykle najnowszą. Szczegóły wersji zobaczysz w panelu po prawej.

Kliknij **Wgraj**, aby wgrać firmware do modułu wewnętrznego.

Po zakończeniu pojawi się komunikat **Plik .frsk został wgrany**.

#### Kopia zapasowa i przywracanie {: #backup-recovery }

Funkcja **Kopie zapasowe i przywracanie** pozwala zapisać na dysku kopię modeli i ustawień aparatury albo przywrócić wcześniej zapisaną kopię. Jeśli wracasz do starszego firmware, przywróć z komputera starsze pliki modeli. Plików z nowszej wersji nie da się otworzyć w starszej.

##### Ostrzeżenie {: #warning }

**Przywrócenie kopii nie przywraca firmware.** Po przywróceniu modeli i ustawień użyj Suite do wgrania wersji firmware odpowiadającej kopii. Zobacz sekcję [Wykonanie aktualizacji](#performing-the-updates).

![Ekran tworzenia i przywracania kopii zapasowych](../assets/Pictures/suite_backup_restore.png)

##### Lokalizacja kopii zapasowej {: #backup-location }

Kliknij ikonę folderu i wybierz miejsce zapisu kopii. Program zapamięta ścieżkę osobno dla każdego typu aparatury.

Pod ścieżką wyświetla się data i godzina ostatniej kopii.

##### Rozpoczęcie tworzenia kopii {: #start-backup }

Wybierz modele oraz obszary **Pamięć wewnętrzna** objęte kopią. Możesz też dopisać uwagi.

![Wybór danych do kopii zapasowej](../assets/Pictures/suite_backup_select_data.png)

Kliknij **Rozpocznij tworzenie kopii**, aby zapisać wybrane modele i obszary pamięci aparatury. Program zapisze w kopii również bieżącą wersję ETHOS.

##### Przywracanie danych {: #restore-data }

Kliknij **Przywróć dane**, aby przywrócić wcześniej zapisane pliki modeli. Może to być potrzebne podczas powrotu do starszego firmware.

![Ekran wyboru danych do przywrócenia](../assets/Pictures/suite_restore_select_data.png)

##### Historia kopii {: #backup-history }

Historia zawiera wszystkie kopie znalezione w wybranym folderze. Wybierz kopię, aby zobaczyć jej dane.

Po prawej zobaczysz m.in. datę wykonania kopii, wersję ETHOS, typ aparatury, rozmiar i zapisane uwagi.

Program pokaże też listę komponentów zawartych w kopii.

##### Przywracanie kopii {: #recovery }

Dane wybrane w sekcji **Zaawansowane** zostaną przywrócone do aparatury. Istniejące pliki o tych samych nazwach zostaną nadpisane.

Kliknij **Rozpocznij przywracanie**, aby przywrócić wybrane pliki.

#### Informacje o wydaniach {: #update-news }

![Historia zmian w polskim interfejsie FrSky Suite](../assets/Pictures/suite_news_changelog.png)

Kliknij **Historia zmian**, aby wyświetlić historię aktualizacji ETHOS i informacje o wydaniach.

![Lista wydań firmware ETHOS](../assets/Pictures/suite_news_releases.png)

Włącz **Wersja testowa** u góry strony, aby wyświetlić również wydania przedpremierowe.

#### ethos.frsky-rc.com {: #ethosfrsky-rccom }

![Przycisk otwierający oficjalną witrynę ETHOS](../assets/Pictures/suite_ethos_website.png)

Kliknij **ethos.frsky-rc.com**, aby przejść do oficjalnej witryny ETHOS.

W witrynie znajdziesz:

- wprowadzenie do ETHOS,
- sekcję **Getting Started**, w tym informacje o aktualizacji ETHOS i odnośniki do pobrania FrSky Suite,
- sekcję **How to use Ethos** z poradnikami, odpowiedziami na częste pytania i systemem zgłoszeń,
- sekcję **Ethos Resource Centre** z szablonami modeli, skryptami i widżetami Lua,
- zasady współpracy i zgłoszeń dla podmiotów zewnętrznych.

### Symulator ETHOS {: #ethos-simulator }

![Wybór aparatury i wersji firmware w symulatorze ETHOS](../assets/Pictures/suite_sim_radio_select.png)

Symulator pozwala poznać działanie aparatury, sprawdzić jej funkcje i przetestować zmiany w modelu. Możesz też wypróbować nowe wydania, zanim zaktualizujesz aparaturę.

Wybierz typ aparatury, wersję ETHOS i protokół RF. Następnie kliknij **Uruchom symulator**.

Kompilacje Nightly są dostępne, gdy jako [źródło aktualizacji](#server-location) wybrano **GitHub** w ustawieniach Suite.

#### Szybka konfiguracja {: #simple-setup }

![Inicjalizacja symulatora bez danych aparatury](../assets/Pictures/suite_sim_init.png)

Jeśli symulator nie znajdzie prawidłowych danych aparatury, rozpocznie inicjalizację.

![Kreator nowego modelu w symulatorze](../assets/Pictures/suite_sim_model_wizard.png)

Do szybkiego zapoznania się z symulatorem wystarczy kreator modelu uruchamiany po kliknięciu **OK**. Możesz też w ten sposób wypróbować ETHOS przed zakupem aparatury FrSky.

![Symulator z gotowym modelem TestModel](../assets/Pictures/suite_sim_testmodel.png)

W przykładzie ukończono pracę z kreatorem i nazwano model „TestModel”.

Panel **Wyświetlacz** po lewej odtwarza ekran aparatury, a panel [Sterowanie](#controls-panel) jej fizyczne elementy sterujące.

U góry okna widoczna jest ścieżka w polu **Bieżący katalog lokalnego symulatora**.

#### Zalecana konfiguracja {: #recommended-setup }

Warto odtworzyć konfigurację aparatury w symulatorze. Dzięki temu łatwiej sprawdzisz zmiany w modelach przed wprowadzeniem ich w aparaturze, której używasz do latania.

Możesz też utworzyć i sprawdzić nowy model na podstawie szablonu albo skopiować istniejący model i zmodyfikować kopię. Oba sposoby pozwalają wykorzystać gotowe ustawienia. Gdy skończysz, możesz skopiować plik modelu .bin z katalogu /models symulatora do katalogu /models aparatury, o ile symulator nie używa nowszej wersji firmware ETHOS.

1. Wykonaj kopię zapasową aparatury w Suite przy użyciu funkcji [Kopia zapasowa i przywracanie](#backup-recovery).
2. Na początek utwórz prosty model w kreatorze. Dzięki temu łatwiej znajdziesz konfigurację, którą zastąpisz kopią aparatury. Zobacz sekcję [Szybka konfiguracja](#simple-setup).

![Okno pomocy ze strukturą katalogów symulatora](../assets/Pictures/suite_sim_folder_help.png)

3. Kliknij ikonę pomocy ![Pomoc](../assets/icon-sim-help.png), aby odszukać ścieżkę do plików symulatora. Okno pomocy wyjaśnia strukturę katalogów.

Bieżąca ścieżka jest też widoczna u góry okna w polu **Bieżący katalog lokalnego symulatora**.

![Katalogi aparatur w Eksploratorze plików](../assets/Pictures/suite_sim_radio_folders.png)

4. W Eksploratorze plików w Windows znajdź folder wybranej aparatury w strukturze katalogów symulatora.
5. **Zamknij FrSky Suite przed przejściem dalej.**

![Zawartość katalogu aparatury w symulatorze](../assets/Pictures/suite_sim_folder_contents.png)

Zastąp zawartość katalogu wybranej aparatury, czyli folder modeli i plik radio.bin, danymi z kopii zapasowej. Jeśli pozostawisz folder modeli, jego zawartość zostanie połączona z modelami z kopii. Ilustracja pokazuje strukturę plików taką jak w aparaturze.

6. Uruchom ponownie FrSky Suite i symulator.

![Symulator po wczytaniu modelu Spitfire z kopii zapasowej](../assets/Pictures/suite_sim_restored_model.png)

Symulator powinien uruchomić się z modelem aktywnym w chwili wykonania kopii. W przykładzie jest to Spitfire.

![Konsola otwarta obok panelu ekranu](../assets/Pictures/suite_sim_console_side.png)

7. Kliknij ikonę ![Otwórz konsolę](../assets/icon-sim-console.png), aby otworzyć konsolę obok panelu **Wyświetlacz**.

![Konsola przeniesiona pod panel ekranu i panel sterowania](../assets/Pictures/suite_sim_console_bottom.png)

8. Przeciągnij kartę **Konsola** w dół okna Suite, aż na samym dole pojawi się cienki zacieniony pasek rozciągnięty pod oboma panelami. Po upuszczeniu konsola zajmie dolną połowę okna. Ułatwi to czytanie dłuższych wierszy dziennika, a panele **Wyświetlacz** i **Sterowanie** pozostaną widoczne. Konsola pozwala prześledzić uruchamianie symulatora, zdarzenia i błędy.

#### Pasek narzędzi symulatora {: #simulator-task-bar }

Na pasku symulatora dostępne są następujące elementy.

![Pasek narzędzi symulatora ETHOS](../assets/icon-sim-taskbar.png)

##### Ogólne {: #general }

![Pomoc](../assets/icon-sim-help.png) Otwiera pomoc.

![Wyciszenie](../assets/icon-sim-mute.png) Włącza lub wyłącza wyciszenie głośnika.

![Ponowne uruchomienie](../assets/icon-sim-reload-sim.png) Uruchamia ponownie symulator.

##### Panele {: #panel-controls }

![Ekran](../assets/icon-sim-display.png) Otwiera panel ekranu aparatury.

![Sterowanie](../assets/icon-sim-controls.png) Otwiera panel z elementami sterującymi aparatury.

![Konsola](../assets/icon-sim-console.png) Otwiera konsolę z tekstowym dziennikiem działania symulatora.

![Czyszczenie konsoli](../assets/icon-sim-clear-console.png) Czyści zawartość konsoli.

##### Sterowanie makrami {: #macro-controls }

![Wybór makra](../assets/icon-sim-run-macro.png) Pyta o ścieżkę do makr, wyświetla znalezione pliki i pozwala uruchomić jedno lub kilka makr.

![Start makra](../assets/icon-sim-play-macro.png) Uruchamia wczytane makro.

![Jeden krok](../assets/icon-sim-single-step.png) Wykonuje jeden wiersz makra.

![Wstrzymanie makra](../assets/icon-sim-pause-macro.png) Wstrzymuje wykonywanie makra.

![Zatrzymanie makra](../assets/icon-sim-stop-macro.png) Zatrzymuje wykonywanie makra.

##### Zamykanie symulatora {: #exit }

![Zamknij](../assets/icon-sim-stop.png) Zamyka symulator.

#### Panel sterowania {: #controls-panel }

![Elementy sterujące wybranej aparatury w symulatorze](../assets/Pictures/suite_sim_controls.png)

Panel **Sterowanie** odtwarza fizyczne elementy sterujące wybranej aparatury.

##### Drążki {: #gimbals }

Drążki możesz przeciągać myszą. Podczas testów może się przydać ograniczenie ich ruchu.

![Centrowanie drążka](../assets/icon-sim-center.png) Automatycznie centruje drążek w jednej lub obu osiach.

![Blokada ruchu w poziomie](../assets/icon-sim-vertical.png) Ogranicza ruch drążka do osi pionowej.

![Blokada ruchu w pionie](../assets/icon-sim-horizontal.png) Ogranicza ruch drążka do osi poziomej.

##### Przełączniki chwilowe i przyciski {: #momentary-switches-and-buttons }

![Podtrzymanie położenia](../assets/icon-sim-locked.png) Pozwala pozostawić przełącznik chwilowy lub przycisk w wybranym stanie po puszczeniu. Przydaje się podczas testowania.

### Biblioteka Lua {: #lua-library }

![Biblioteka skryptów Lua w FrSky Suite](../assets/Pictures/suite_lua_library.png)

Biblioteka udostępnia odnośniki do pobierania i opcje instalacji narzędzi oraz skryptów Lua.

Możesz też zainstalować skrypty w aparaturze z lokalnego pliku ZIP.

![Zainstalowane skrypty i zdalna biblioteka Lua](../assets/Pictures/suite_lua_installed.png)

Po instalacji skryptów biblioteka pokazuje skrypty aparatury w lewym panelu, a bibliotekę zdalną w prawym.

### Narzędzia programistyczne Lua {: #lua-development-tools }

Ta sekcja pozwala przejrzeć dokumentację Lua dla ETHOS, otworzyć skrypty demonstracyjne i przygotować pakiet Lua. Zawiera też terminal do debugowania.

![Narzędzia programistyczne Lua w FrSky Suite](../assets/Pictures/suite_lua_devtools.png)

#### Dokumentacja Lua {: #lua-docs }

Otwiera dokumentację Lua dla ETHOS.

Dodatkowe informacje, skrypty i widżety użytkowników znajdziesz na RCGroups. [FrSky – ETHOS Lua Script Programming](https://www.rcgroups.com/forums/showthread.php?4018791-FrSky-ETHOS-Lua-Script-Programming)

#### Skrypty demonstracyjne Lua {: #lua-demo-scripts }

Przycisk otwiera stronę ETHOS Feedback Community na GitHubie z odnośnikami do przykładowych skryptów Lua.

#### Pakiet Lua dla ETHOS (manifest ZIP) {: #ethos-lua-package-zip-manifest }

Przycisk otwiera opis przygotowania pakietu ZIP ze skryptem Lua, który rozpozna i zainstaluje biblioteka Lua.

#### Debugowanie {: #debug }

Funkcja wyświetla dziennik debugowania Lua przesyłany przez port szeregowy USB, gdy aparatura pracuje w trybie szeregowym.

![Dziennik debugowania Lua z błędem skryptu](../assets/Pictures/suite_lua_debug_error.png)

1. Podłącz aparaturę do Suite w zwykły sposób.
2. Przełącz aparaturę do trybu ETHOS. Możesz teraz edytować skrypty bezpośrednio w aparaturze. Otwórz jej dysk w Eksploratorze plików w Windows lub Finderze w macOS i użyj edytora kodu.
3. Otwórz kartę **Narzędzia programistyczne Lua**.
4. Kliknij **Rozpocznij debugowanie**, aby włączyć tryb szeregowy.
5. Aparatura uruchomi się ponownie i wczyta skrypty Lua. Wyjście poleceń print() aktywnych skryptów modelu będzie przesyłane do terminala w Suite przez port szeregowy.
6. Jeśli wykryjesz błąd lub inne nieprawidłowe działanie, kliknij **Zatrzymaj debugowanie**, aby wrócić do trybu ETHOS.
7. Możesz ponownie edytować skrypt.

![Dziennik debugowania po poprawieniu błędu](../assets/Pictures/suite_lua_debug_fixed.png)

8. W przykładzie poprawiono błąd pokazany wcześniej. Dziennik pozwala sprawdzić, czy skrypt działa prawidłowo.

### Menedżer obrazów {: #image-manager }

Menedżer obrazów pozwala przyciąć obraz i zmienić jego wymiary przed konwersją do formatu ETHOS.

| Parametr | Wartość |
| --- | --- |
| Wymiary | Ustawiane przez użytkownika, z możliwością zachowania proporcji |
| Format | 32-bitowy BMP |
| Przestrzeń barw | RGB |
| Kanał alfa | Po zaznaczeniu opcji dodawany tylko w razie potrzeby |

Pełnoekranowe obrazy dla X20 mają wymiary 800 × 480 pikseli, a dla X18 480 × 320 pikseli.

Zasady nazywania plików opisano w sekcji [bitmapy](../system-setup/file-manager.md#bitmaps).

![Menedżer obrazów przed dodaniem plików](../assets/Pictures/suite_image_manager.png)

#### Lista plików do konwersji {: #list-to-be-transcoded }

W lewym panelu utwórz listę obrazów do konwersji.

Przycisk **Wyczyść wszystko** czyści listę.

![Lista obrazów i ustawienia konwersji](../assets/Pictures/suite_image_conversion.png)

#### Rozdzielczość {: #resolution-settings }

Wpisz lub wybierz wymiary obrazu. ETHOS zwykle sam dopasowuje jego rozmiar.

#### Zachowanie proporcji {: #keep-aspect-ratio }

Możesz zablokować proporcje obrazu.

#### Przezroczystość {: #transparent }

Jeśli obraz nie ma kanału alfa, opcja doda go na potrzeby przezroczystości.

#### Ścieżka zapisu {: #output-path }

Wpisz ścieżkę do folderu wyjściowego albo wybierz go w oknie przeglądania.

#### Otwarcie folderu po konwersji {: #open-folder-after-transcoding }

Możesz ustawić automatyczne otwieranie folderu po konwersji.

#### Konwersja {: #transcode }

Menedżer obrazów przeliczy obrazy do wybranego rozmiaru według opcji wypełnienia, dopasowania lub rozciągnięcia. Zapisze wynik w wybranym folderze.

Ustawienia powyżej pola **Ścieżka docelowa** dotyczą bieżącego obrazu. Jeśli wybierzesz inny obraz z listy i wrócisz do poprzedniego, jego ustawienia zostaną zachowane do czasu konwersji i zapisu.

### Menedżer audio {: #audio-manager }

![Menedżer plików audio w FrSky Suite](../assets/Pictures/suite_audio_manager.png)

Menedżer audio konwertuje pliki na poniższy format.

| Parametr | Wartość |
| --- | --- |
| Format | Liniowe PCM |
| Częstotliwość próbkowania | 32 kHz |
| Kanały | 1 (mono) |
| Głębia bitowa | 16 bitów, little-endian (pcm_s16le) |

![Lista plików audio i ustawienia konwersji](../assets/Pictures/suite_audio_conversion.png)

#### Lista plików do konwersji {: #list-to-be-transcoded_1 }

W lewym panelu utwórz listę plików audio do konwersji.

Wybierz **Wyczyść wszystko**, aby wyczyścić listę.

#### Ścieżka zapisu {: #output-path_1 }

Wpisz ścieżkę do folderu wyjściowego albo wybierz go w oknie przeglądania.

#### Konwersja {: #transcode_1 }

Menedżer audio przekonwertuje pliki dźwiękowe i zapisze je w wybranym folderze.

#### Opcje {: #options }

Możesz ustawić automatyczne otwieranie folderu po konwersji.

### ECOS {: #ecos }

![Ekran aktualizacji aparatury ECOS](../assets/Pictures/suite_ecos_update.png)

ECOS to uproszczony system FrSky wprowadzony w aparaturze EX14. Wywodzi się z ETHOS, stosowanego w aparaturach z kolorowym ekranem dotykowym. ECOS opracowano z myślą o prostszych aparaturach z monochromatycznym wyświetlaczem, przeznaczonych dla początkujących i do nauki.

Instrukcję dla swojego modelu aparatury pobierzesz z sekcji pobierania na frsky-rc.com.

#### Port COM {: #com-port }

Podłącz aparaturę ECOS do komputera przewodem USB i wybierz jej port COM. W razie potrzeby sprawdź numer portu w Menedżerze urządzeń.

#### Wybór firmware {: #select-firmware }

Pobierz odpowiedni firmware ze [strony produktów FrSky](#frsky-product-page). Rozpakuj pliki i wybierz wersję przeznaczoną dla Twojej aparatury: EU, FCC lub SRRC. Wskaż plik w oknie programu albo przeciągnij go do pola wyboru.

#### Wgrywanie firmware {: #flash }

Po wybraniu portu COM i pliku kliknij **Wgraj**, aby wgrać firmware do aparatury.

### Aegis {: #aegis }

![Ekran aktualizacji sterownika lotu Aegis](../assets/Pictures/suite_aegis_update.png)

Aegis to sterownik lotu FrSky.

Aby go zaktualizować, postępuj zgodnie z instrukcjami na stronie **Aegis** w programie.

## Narzędzia {: #tools }

### Przeglądarka logów {: #log-viewer }

![Przeglądarka logów przed wczytaniem pliku](../assets/Pictures/suite_log_viewer.png)

Przeglądarka odczytuje logi zapisywane przez ETHOS po włączeniu funkcji zapisu logów.

#### Wybór pliku CSV {: #select-csv-file }

Wybierz plik CSV z logiem.

![Wczytany log z listą kanałów i wykresem](../assets/Pictures/suite_log_loaded.png)

Program wczyta cały log i wyświetli go na wykresie.

#### Kanały {: #channels }

W panelu po lewej wybierz kanały do wyświetlenia.

#### Obsługa wykresu {: #display }

- Obracaj kółkiem myszy, aby zmienić skalę osi X (czasu).
- Naciśnij Ctrl i obróć kółkiem, aby zmienić skalę osi Y. Możesz też zmienić przypisanie kółka opcją **Swap wheel zoom**.
- Kliknij i przeciągnij wykres, aby go przesunąć.
- Ustaw wskaźnik myszy w wybranym punkcie, aby odczytać wszystkie wartości w tej chwili. Kliknij dwukrotnie, aby zablokować wskaźnik.

#### Odświeżanie danych {: #refresh-data }

Kliknij **Odśwież dane**, aby ponownie wczytać plik. Jeśli wskaźnik był zablokowany, zostanie odblokowany.

### Strona produktów FrSky {: #frsky-product-page }

![Lista produktów i pobrań FrSky w Suite](../assets/Pictures/suite_products_list.png)

Strona produktów umożliwia pobranie firmware ze strony FrSky oraz wgranie go do modułu, czujnika, serwa lub odbiornika przez aparaturę podłączoną do Suite.

![Lista plików do pobrania dla odbiornika TW SR8](../assets/Pictures/suite_products_list.png)

Znajdź na liście urządzenie, które chcesz zaktualizować. W przykładzie wybrano odbiornik TW SR8. Centrum pobierania wyświetli dostępne pliki.

![Wybór folderu docelowego dla pobieranego pliku](../assets/Pictures/suite_products_download_folder.png)

Kliknij **Pobierz**. W otwartym oknie wybierz folder docelowy, a program pobierze plik.

![Potwierdzenie pobrania pliku](../assets/Pictures/suite_products_download_confirm.png)

Program potwierdzi zakończenie pobierania.

### Narzędzie DFU {: #dfu-flasher }

![Wgrywanie bootloadera po wykryciu urządzenia DFU](../assets/Pictures/suite_dfu_flash.png)

Otwórz kartę **Narzędzie DFU**.

Podłącz wyłączoną aparaturę do komputera przewodem USB. Powinien się pojawić zielony komunikat **Urządzenie DFU podłączone**.

Kliknij **Wybierz plik binarny** i wskaż pobrany plik bootloadera. FrSky Suite sprawdzi plik i poda jego wersję oraz informację o zgodności.

Kliknij **Rozpocznij wgrywanie**, aby wgrać bootloader. Program potwierdzi zakończenie operacji.

![Narzędzie DFU z komunikatem o braku urządzenia](../assets/Pictures/suite_dfu_no_device.png)

Jeśli pojawi się czerwony komunikat **Brak urządzenia DFU**, potrzebny jest właściwy sterownik DFU. Do sprawdzenia i instalacji sterownika służą przyciski **Odśwież stan sterownika DFU** i **Zainstaluj sterownik DFU**.

Na większości komputerów z Windows 10 lub nowszym aparatury Tandem używają domyślnego sterownika USB DFU i są gotowe do wgrania bootloadera. Aktualizacje Windows mogą jednak zastąpić sterownik wersją ogólną, która nie współpracuje z aparaturą.

![Urządzenie DFU w Menedżerze urządzeń Windows](../assets/Pictures/suite_dfu_device_manager.png)

Sprawdź w Menedżerze urządzeń, czy komputer rozpoznaje aparaturę jako urządzenie DFU i czy zgłasza jej prawidłowe działanie. Jeśli FrSky Suite nie może zainstalować sterownika, możesz sprawdzić, czy problem rozwiąże Impulse Driver Fixer. [Pobieranie narzędzia ImpulseRC](https://impulserc.com/pages/downloads) · [Ethos Suite Update](https://www.rcgroups.com/forums/showpost.php?p=48919119&postcount=15884)

W przypadku Horus X10 Windows 10 domyślnie nie instaluje potrzebnego sterownika USB STM32bootloader. Zainstaluj go za pomocą narzędzia takiego jak Impulse Driver Fixer lub Zadig.

### Narzędzie naprawcze {: #repair-tool }

Narzędzie jest przeznaczone dla aparatur X18/S, TW Lite, XE i X20 Pro/R/RS. Jeśli aparatura nie odczytuje pamięci NAND lub nie zapisuje ustawień, narzędzie ponownie sformatuje pamięć wewnętrzną.

![Wybór aparatury w narzędziu naprawczym](../assets/Pictures/suite_repair_radio_select.png)

## Pozostałe {: #others-section }

### Dokumentacja {: #documentation }

![Odnośniki do dokumentacji i repozytorium ETHOS](../assets/Pictures/suite_docs_links.png)

Sekcja zawiera odnośniki do instrukcji ETHOS i projektu ETHOS Feedback Community na GitHubie.

#### Instrukcje ETHOS {: #ethos-manuals }

Tutaj możesz pobrać aktualną instrukcję ETHOS.

#### ETHOS na GitHubie {: #ethos-github }

Przycisk otwiera stronę ETHOS Feedback Community na GitHubie. Możesz tam pobrać wydania ETHOS albo zgłosić błąd. Przed zgłoszeniem przeszukaj istniejące wątki, aby uniknąć duplikatów.

### Ustawienia Suite {: #suite-settings }

![Ustawienia języka, źródła aktualizacji i wersji Suite](../assets/Pictures/suite_settings_general.png)

##### Język {: #language }

Wśród języków interfejsu Suite są czeski, niemiecki, angielski, hiszpański, francuski, hebrajski, włoski, niderlandzki, norweski, portugalski brazylijski, słowacki, chiński i polski.

##### Źródło aktualizacji {: #server-location }

Źródłem aktualizacji może być **GitHub** lub serwer FrSky. Po wydaniu Suite 1.6.0 ustawienie to jednorazowo przestawiono na serwer FrSky. Dalsze zmiany są zapisywane.

#### Wersja Suite {: #suite-version }

##### Wersja {: #version }

Program pokazuje numer swojej bieżącej wersji.

##### Aktualizacja Suite {: #update-suite }

Jeśli program jest aktualny, pole pokazuje **Zaktualizowano**. W przeciwnym razie kliknij przycisk sprawdzania aktualizacji.

#### Dodatkowe ustawienia {: #more-settings }

##### Proxy {: #proxy }

W tej sekcji możesz zmieniać ustawienia serwera proxy.

##### Ustawienia debugowania {: #debug-options }

- Możesz włączyć lub wyłączyć okno dialogowe wyświetlane po błędzie krytycznym.
- W trybie debugowania Suite zapisuje wszystkie komunikaty diagnostyczne, także te niezwiązane z awariami.
- Otwórz folder logów, aby przejrzeć dzienniki awarii.

### O programie {: #about }

Sekcja pokazuje wersję programu i informacje o prawach autorskich.
