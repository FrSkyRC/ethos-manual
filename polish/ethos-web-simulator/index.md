# Symulator ETHOS w przeglądarce {: #ethos-web-simulator }

![Symulator ETHOS otwarty w przeglądarce](../assets/Pictures/websim_main_browser.png)

Przeglądarkowa wersja symulatora ETHOS korzysta z WebAssembly (Wasm). Działa w przeglądarce bez instalowania programu na komputerze. Zalecaną przeglądarką jest Chrome.

Symulator pozwala poznać działanie aparatury, sprawdzić jej funkcje i przetestować zmiany w modelu. Możesz też wypróbować nowe wydania ETHOS przed aktualizacją aparatury.

[Uruchom symulator ETHOS](https://ethos-simulator.frsky-rc.com/).

W przykładzie wybrano ETHOS 26.1.0, aparaturę X20 Pro i wariant EU. Język paneli zależy od języka przeglądarki. Przy pierwszym uruchomieniu wybierz też język interfejsu aparatury.

![Pierwsze uruchomienie symulatora bez danych modelu](../assets/Pictures/websim_setup_empty.png)

Podczas pierwszego uruchomienia symulator nie znajdzie prawidłowych danych modelu i otworzy kreator nowego modelu.

![Kreator nowego modelu w symulatorze](../assets/Pictures/websim_setup_wizard.png)

Ukończ pracę z kreatorem, aby utworzyć prosty model testowy.

Jeśli potrzebujesz innej konfiguracji, wybierz wersję ETHOS, typ aparatury i wariant RF.

![Panele](../assets/Pictures/websim_panels_menu.png) Kliknij ikonę paneli na górnym pasku i wybierz **Konsola debugowania**.

![Konsola otwarta obok panelu ekranu](../assets/Pictures/websim_panels_console_side.png)

Karta **Konsola** pojawi się obok karty **Wyświetlacz**.

![Konsola przeniesiona do dolnej lewej części okna](../assets/Pictures/websim_panels_console_bottom.png)

Chwyć pasek tytułowy konsoli i przeciągnij go w dół. Przesuwaj kursor, aż konsola zajmie lewą dolną ćwiartkę okna.

Konsola pozwala prześledzić uruchamianie symulatora, zdarzenia i błędy.

![Rozmieszczenie paneli z telemetrią w prawym dolnym rogu](../assets/Pictures/websim_panels_telemetry_docked.png)

Ponownie otwórz menu paneli. Dodaj panel **Telemetria** i przesuń go w prawą dolną ćwiartkę okna.

![Dodawanie czujników w panelu telemetrii](../assets/Pictures/websim_telemetry_add_sensor.png)

W panelu **Telemetria** wybieraj **Dodaj nowy czujnik**, aby dodać kolejno wszystkie czujniki potrzebne podczas symulacji.

![Zapisywanie ustawień telemetrii](../assets/Pictures/websim_telemetry_save.png) Aby zachować konfigurację czujników na później, kliknij ikonę pobierania i wybierz **Zapisz ustawienia telemetrii**. Symulator zapisze plik telemetry.json w folderze pobranych plików. Przenieś go w dogodne miejsce. W kolejnej sesji kliknij ikonę przesyłania, wybierz **Wyślij plik telemetrii JSON** i wskaż zapisany plik telemetry.json.

Możesz teraz korzystać z symulatora. Przeglądarka zapamięta rozmieszczenie paneli.

### Zalecana konfiguracja {: #recommended-setup }

Warto odtworzyć konfigurację aparatury w symulatorze. Dzięki temu łatwiej sprawdzisz zmiany w modelach przed wprowadzeniem ich w aparaturze, której używasz do latania.

1. Wykonaj kopię zapasową aparatury przy użyciu funkcji [Kopie zapasowe i przywracanie](../frsky-suite/operation.md#backup-recovery) w Suite.
2. Z menu przesyłania wybierz **Wyślij kopię zapasową aparatury** i wskaż zapisany plik kopii.

![Przesyłanie kopii zapasowej aparatury do symulatora](../assets/Pictures/websim_setup_upload_backup.png)

3. Symulator powinien uruchomić się z modelem aktywnym w chwili wykonania kopii. W przykładzie jest to szybowiec Ng2.

Możesz teraz utworzyć i sprawdzić model na podstawie szablonu albo skopiować istniejący model i zmodyfikować kopię. W ten sposób wykorzystasz gotowe ustawienia. Po zakończeniu wybierz polecenie pobrania pliku modelu, aby zapisać plik .bin w folderze pobranych plików. Następnie skopiuj go do aparatury.

### Pasek narzędzi symulatora {: #simulator-task-bar }

Na pasku symulatora dostępne są następujące elementy.

![Pasek narzędzi symulatora w przeglądarce](../assets/Pictures/websim_toolbar_main.png)

- ![Zrzut ekranu](../assets/Pictures/websim_toolbar_screenshot.png) Zapisuje zrzut ekranu w folderze pobranych plików.
- ![Nagrywanie](../assets/Pictures/websim_toolbar_record.png) Rozpoczyna nagrywanie makra. Nagrywanie wykracza poza zakres tego opisu.
- ![Panele](../assets/Pictures/websim_toolbar_panels.png) Pokazuje listę paneli, które nie są jeszcze otwarte.
- ![Prześlij](../assets/Pictures/websim_toolbar_upload.png) Otwiera menu przesyłania plików.
- ![Pobierz](../assets/Pictures/websim_toolbar_download.png) Otwiera menu zapisywania plików.
- ![Włącz lub wyłącz dźwięk](../assets/Pictures/websim_toolbar_sound.png) Włącza albo wyłącza dźwięk.
- ![Uruchom ponownie](../assets/Pictures/websim_toolbar_restart.png) Uruchamia ponownie symulator.
- ![Dokumentacja](../assets/Pictures/websim_toolbar_docs.png) Otwiera dokumentację z odnośnikiem do najnowszej instrukcji.
- ![Jasny lub ciemny motyw](../assets/Pictures/websim_toolbar_theme.png) Przełącza jasny i ciemny motyw.

##### Menu przesyłania {: #upload-menu }

- ![Prześlij model](../assets/Pictures/websim_upload_model.png) Prześlij plik modelu (.bin).
- ![Prześlij kopię zapasową](../assets/Pictures/websim_upload_backup.png) Prześlij kopię zapasową aparatury (.zip).
- ![Prześlij pakiet audio](../assets/Pictures/websim_upload_audio.png) Prześlij pakiet audio (.zip).
- ![Prześlij wtyczkę Lua](../assets/Pictures/websim_upload_lua.png) Prześlij wtyczkę Lua (.zip).
- ![Prześlij tłumaczenie](../assets/Pictures/websim_upload_translation.png) Prześlij plik tłumaczenia (.csv).
- ![Prześlij ustawienia telemetrii](../assets/Pictures/websim_upload_telemetry.png) Prześlij plik telemetrii (.json).
- ![Uruchom makro](../assets/Pictures/websim_upload_macro.png) Uruchom makro (.zip).

##### Menu pobierania {: #download-menu }

- ![Zapisz model](../assets/Pictures/websim_download_model.png) Zapisz plik bieżącego modelu (.bin).
- ![Edytuj model](../assets/Pictures/websim_download_edit_model.png) Edytuj bieżący model.
- ![Edytuj plik modelu](../assets/Pictures/websim_download_edit_model.png) Edytuj plik modelu (JSON).
- ![Zapisz zrzuty](../assets/Pictures/websim_download_screenshots.png) Zapisz wszystkie zrzuty ekranu (.png) do wskazanego folderu.
- ![Zapisz kopię zapasową](../assets/Pictures/websim_download_backup.png) Zapisz kopię zapasową aparatury (.zip).
- ![Zapisz telemetrię](../assets/Pictures/websim_download_telemetry.png) Zapisz ustawienia telemetrii (.json).

##### Panel sterowania {: #controls-panel }

![Elementy sterujące wybranego modelu aparatury](../assets/Pictures/websim_controls_panel.png)

Panel **Sterowanie** odtwarza fizyczne elementy sterujące wybranej aparatury.

###### Drążki {: #gimbals }

Drążki możesz przeciągać myszą. Podczas testów może się przydać ograniczenie ich ruchu.

- ![Centrowanie](../assets/icon-sim-center.png) Automatycznie centruje drążek w jednej lub obu osiach.
- ![Ruch w pionie](../assets/icon-sim-vertical.png) Ogranicza ruch drążka do osi pionowej.
- ![Ruch w poziomie](../assets/icon-sim-horizontal.png) Ogranicza ruch drążka do osi poziomej.

###### Przełączniki chwilowe i przyciski {: #momentary-switches-and-buttons }

![Podtrzymanie położenia](../assets/icon-sim-locked.png) Pozwala pozostawić przełącznik chwilowy lub przycisk w wybranym stanie po puszczeniu. Przydaje się podczas testowania.
