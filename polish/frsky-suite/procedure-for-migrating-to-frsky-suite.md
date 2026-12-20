# Przejście na FrSky Suite {: #procedure-for-migrating-to-frsky-suite }

1. Sprawdź, czy aparatura ma ETHOS w wersji co najmniej 1.1.4. Od tej wersji menedżer plików w aparaturze potrafi wgrać bootloader zgodny z FrSky Suite, zapisany w formacie FRSK. Jeśli masz starszą wersję, najpierw zaktualizuj ją ręcznie do 1.1.4. Późniejsze aktualizacje będzie można wykonywać przez FrSky Suite.
2. Zrób kopię karty SD lub pamięci eMMC. Najlepiej skopiuj całą jej zawartość do folderu na komputerze.
3. Pobierz archiwum ZIP z najnowszym bootloaderem dla Twojej aparatury i rozpakuj je. Numery wersji bootloadera są w pliku components.json, publikowanym z każdym wydaniem firmware. Plik możesz otworzyć w zwykłym edytorze tekstu. [Wydania ETHOS](https://github.com/FrSkyRC/ETHOS-Feedback-Community/releases)
4. Odszukaj swoją aparaturę w polu targets. Poniżej znajdziesz numer wersji bootloadera. Plik z tym numerem jest wśród plików odpowiedniego wydania ETHOS.
5. Przytrzymaj [ENT] i włącz aparaturę, aby uruchomić ją w trybie bootloadera. Połącz ją z komputerem przewodem USB obsługującym transmisję danych.
6. Skopiuj bootloader do folderu na karcie SD lub w pamięci eMMC. Zwykle używa się folderu Firmware. Następnie wysuń dyski i odłącz aparaturę od komputera.
7. Uruchom aparaturę. Przejdź do menu **System** → **Menedżer plików**, dotknij skopiowanego pliku bootloader.frsk i wybierz polecenie wgrania bootloadera.
8. Pobierz i zainstaluj FrSky Suite. W dalszej części instrukcji opisano aktualizację firmware i plików w pamięci Flash, na karcie SD lub w pamięci eMMC oraz pozostałe funkcje programu.
9. Jeśli FrSky Suite nie zmieni automatycznie nazwy folderu bitmaps/user na bitmaps/models, zrób to na karcie SD lub w pamięci eMMC. W tym folderze są przechowywane obrazy użytkownika.
