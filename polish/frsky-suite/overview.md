# Przegląd {: #overview }

FrSky Suite działa na komputerach z systemem Windows lub macOS. Łączy się przez USB z aparaturą FrSky działającą pod kontrolą ETHOS lub ECOS oraz ze sterownikami lotu Aegis. Po nawiązaniu połączenia dostępne są poniższe funkcje.

## ETHOS {: #ethos }

- Rozpoznawanie typu i ID aparatury oraz wersji firmware, bootloadera, wewnętrznego modułu RF, plików w pamięci Flash i plików na karcie SD lub w pamięci eMMC.
- Przełączanie aparatury z trybu bootloadera do trybu ETHOS i z powrotem.
- Sprawdzanie stanu komponentów i dobieranie aktualizacji właściwych dla aparatury. FrSky Suite automatycznie pobiera i instaluje pliki. Możesz zaktualizować tylko przestarzałe komponenty, wszystkie komponenty lub wybrane pojedynczo.
- Zapisywanie kopii modeli na dysku i przywracanie ich przez menedżer modeli. Starsze firmware mogą nie odczytać modeli zapisanych przez nowszą wersję. Po powrocie do starszego firmware przywróć odpowiednio starsze pliki modeli z komputera.
- Pobieranie firmware ze strony produktów FrSky i wgrywanie go do modułu, czujnika, serwa lub odbiornika za pośrednictwem aparatury.
- Konwersja obrazów do formatu ETHOS.
- Konwersja plików dźwiękowych do formatu ETHOS.
- Przeglądanie dokumentacji Lua dla ETHOS, dostęp do skryptów demonstracyjnych i używanie terminala do debugowania.
- Naprawa pamięci wewnętrznej aparatur X18/S, TW Lite, XE i X20 Pro/R/RS. Jeśli aparatura nie odczytuje pamięci NAND lub nie zapisuje ustawień, narzędzie naprawcze może ponownie sformatować pamięć wewnętrzną.
- Wysuwanie dysków podłączonych przez USB.

Przy uruchomieniu FrSky Suite informuje o dostępnej aktualizacji programu. Instalacja odbywa się po zamknięciu programu.

Oprócz narzędzi FrSky Suite udostępnia trzy tryby pracy z aparaturą.

- **Aparatura w trybie bootloadera.** Na karcie **Radio** możesz sprawdzić i zaktualizować firmware oraz pliki w pamięci Flash, na karcie SD lub w pamięci eMMC. Na karcie menedżera modeli możesz wykonać kopię zapasową albo ją przywrócić.
- **Aparatura w trybie ETHOS.** FrSky Suite może użyć aparatury do aktualizacji modułu wewnętrznego, czujnika, serwa lub odbiornika. Do tych operacji służy karta **FRSK Flasher**.
- **Aparatura w trybie DFU.** Aparaturę podłącza się, gdy jest wyłączona, a bootloader wgrywa przy użyciu karty **Narzędzie DFU**. Jest to potrzebne np. wtedy, gdy firmware aparatury jest uszkodzony i nie można jej uruchomić.
