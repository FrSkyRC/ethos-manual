# Tryb awaryjny {: #emergency-mode }

Tryb awaryjny to reakcja aparatury na nieoczekiwane zdarzenie, np. reset wywołany przez układ nadzorczy[^watchdog]. Jest to licznik czasu, który poszczególne części ETHOS stale uruchamiają od nowa. Jeśli awaria uniemożliwi ponowne uruchomienie licznika, upłynie odliczany czas i nastąpi sprzętowy reset aparatury. W trybie awaryjnym aparatura uruchamia się bardzo szybko, z pominięciem zwykłych kontroli startowych, aby można było jak najszybciej odzyskać kontrolę nad modelem. W trybie awaryjnym aparatura nie korzysta z karty SD ani pamięci eMMC.

Tryb awaryjny zapewnia jedynie podstawowe funkcje sterowania modelem. Ekran gaśnie i wyświetla napis „EMERGENCY MODE”. Towarzyszy mu sygnał trwający 300 ms, powtarzany co 3 sekundy. Komunikaty głosowe, skrypty i zapis dzienników przestają działać. Jeśli aparatura przejdzie w tryb awaryjny, wyląduj jak najszybciej.

Najczęstszą przyczyną uruchomienia trybu awaryjnego jest awaria karty SD.

[^watchdog]: Ang. *watchdog*.
