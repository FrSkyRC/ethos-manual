# Funkcje specjalne

![Kafelek funkcji specjalnych w menu Model](../assets/model-icon-sf.png)

Funkcje specjalne mogą m.in. odczytywać wartości i odtwarzać dźwięki. ETHOS obsługuje maksymalnie 100 funkcji specjalnych.

![Przycisk dodawania pierwszej funkcji specjalnej](../assets/model-sf-add.png)

Po utworzeniu modelu lista funkcji specjalnych jest pusta. Aby dodać funkcję, naciśnij **+**.

![Menu funkcji specjalnej](../assets/model-sf-menu.png)

Po naciśnięciu istniejącej funkcji otwiera się menu, z którego możesz ją edytować, przenieść, skopiować i wkleić, sklonować lub usunąć.

![Strzałki do zmiany miejsca funkcji na liście](../assets/model-sf-move.png)

Polecenie **Przenieś** udostępnia strzałki pozwalające przesunąć funkcję w górę lub w dół listy.

## Dostępne funkcje {: #special-functions }

- Reset
- Zrzut ekranu
- Ustaw Failsafe
- Odtwórz ścieżkę
- Wibracje
- Zapisuj logi
- Odczytaj tekst (tylko X20 Pro)
- Przejdź do ekranu
- Zablokuj dotyk
- Wczytaj model
- Dźwięki wario

### Parametry wspólne {: #sf-common-parameters }

Poniższe parametry są wspólne dla wszystkich funkcji specjalnych.

#### Stan {: #state }

Włącza lub wyłącza funkcję.

#### Warunek aktyw. {: #active-condition }

Możesz ustawić **Zawsze włączony** albo uzależnić wyzwolenie od pozycji przełącznika, stanu przełącznika funkcyjnego lub logicznego, pozycji trymera czy aktywnej fazy lotu.

Aby odwrócić warunek, np. dla **SG↑**, przytrzymaj [ENTER] na nazwie przełącznika i zaznacz **Odwrócenie**. ETHOS pokaże **!SG↑**. Funkcja specjalna będzie wtedy aktywna, gdy SG jest w dowolnej pozycji poza górną.

#### Globalnie {: #global }

Po włączeniu opcji **Globalnie** ETHOS dodaje tę funkcję do wszystkich istniejących modeli i każdego modelu utworzonego w przyszłości. Jeśli w modelu już jest taka funkcja lokalna, globalna pojawi się jako osobna pozycja. Wyłączenie opcji w dowolnym modelu usuwa funkcję z pozostałych modeli i zachowuje ją w bieżącym.

Funkcje globalne ETHOS zapisuje w pliku `radio.bin`, a lokalne w pliku modelu. Po usunięciu modelu funkcja globalna pozostaje dostępna. Żaden model nie przechowuje jej jako funkcji źródłowej.

### Reset {: #action-reset }

![Ustawienia funkcji specjalnej Reset](../assets/model-sf-reset.png)

Zobacz też [parametry wspólne](#sf-common-parameters).

#### Reset {: #reset }

Możesz zresetować następujące dane.

- **Dane lotu** – telemetria i liczniki.
- **Wszystkie liczniki** – wszystkie osiem liczników.
- **Cała telemetria** – wszystkie wartości telemetrii.
- **Licznik** – wybrany licznik.
- **Telemetria** – wybrany czujnik.

Reset danych lotu, całej telemetrii lub pojedynczego czujnika usuwa również czerwone kropki wskazujące [utratę lub konflikt czujnika](telemetry.md#sensor-lost-conflict-alerts).

### Zrzut ekranu {: #action-screenshot }

![Ustawienia funkcji specjalnej Zrzut ekranu](../assets/model-sf-screenshot.png)

Funkcja zapisuje zrzut ekranu. Po wybraniu formatu PNG zapisuje plik `.png` w folderze `screenshots` na karcie SD albo na dysku `RADIO`.

Zobacz też [parametry wspólne](#sf-common-parameters).

### Ustaw Failsafe {: #action-set-failsafe }

![Ustawienia funkcji specjalnej Ustaw Failsafe](../assets/model-sf-set-failsafe.png)

Zobacz też [parametry wspólne](#sf-common-parameters).

#### Warunek aktyw. {: #set-failsafe-active-condition }

Po wyzwoleniu funkcji ETHOS kopiuje bieżące wartości z menu **Kanały** do ustawień Failsafe i wysyła je do odbiornika. Ustawienia są następnie wysyłane ponownie mniej więcej co 10 s.

Zobacz [ustawienia Failsafe](rf-system.md#failsafe).

#### Moduł {: #module }

Wybierz wewnętrzny lub zewnętrzny moduł RF, przez który mają zostać przekazane ustawienia Failsafe.

### Odtwórz ścieżkę {: #action-play-audio }

![Ustawienia odtwarzania i wyboru głosu na ekranie źródłowym](../assets/model-sf-play-audio.png)

Ta funkcja odtwarza pliki audio lub odczytuje wartości wybranych źródeł. Możesz skonfigurować do 100 poleceń **Odtwórz plik** lub **Odczytaj wartość**, które ETHOS wykona w ustalonej kolejności.

Zobacz też [parametry wspólne](#sf-common-parameters).

#### Głos {: #voice }

W ETHOS można skonfigurować do trzech głosów. Wybierz głos używany przez tę funkcję.

Zobacz [wybór pakietów głosowych](../system-setup/general.md#choice-of-voices), aby skonfigurować głosy systemowe i własne.

#### Priorytet {: #priority }

System odtwarza ostrzeżenia systemowe natychmiast. Funkcja **Odtwórz ścieżkę** ma domyślnie priorytet 1, a ostrzeżenia systemowe mają priorytet 0. Ostrzeżenie przerywa komunikaty o niższym priorytecie, wyrażonym większą liczbą.

#### Powtórz {: #repeat }

Dźwięk może zostać odtworzony raz lub powtarzany po ustawionym czasie, maksymalnie co 10 minut.

#### Pomiń przy starcie {: #skip-on-startup }

Po włączeniu opcji ETHOS pomija ten komunikat przy uruchomieniu.

#### Reset {: #play-audio-reset }

Gdy reset jest aktywny, ETHOS resetuje sekwencję znajdującą się w stanie **Czas oczekiwania** lub **Warunek oczekiwania**. Jeśli sekwencja dopiero dojdzie do takiego kroku, ETHOS zresetuje ją w tym momencie. Jeśli **Warunek aktyw.** jest nadal spełniony, odtwarzanie rozpocznie się od początku.

#### Sekwencja {: #sequence }

![Dodawanie wiersza sekwencji na ekranie źródłowym z wyborem głosu](../assets/model-sf-play-audio-add-line.png)

Zobacz też [parametry wspólne](#sf-common-parameters).

Możesz skonfigurować do 100 poleceń **Odtwórz plik** lub **Odczytaj wartość** wykonywanych po kolei.

![Typy działań w sekwencji](../assets/model-sf-play-audio-add-line-type.png)

##### Odtwórz plik {: #play-file }

![Pole wyboru pliku dźwiękowego na ekranie źródłowym](../assets/model-sf-play-audio-add-play-file.png)

Odtwarza wybrany plik dźwiękowy. Informacje o położeniu plików i sposobie ich dodawania znajdziesz w sekcji [Pliki dźwiękowe użytkownika](../system-setup/general.md#user-sound-files).

##### Odczytaj wartość {: #play-value }

![Ustawienia odczytu wartości źródła](../assets/model-sf-play-audio-add-play-value.png)

Odczytuje wartość wybranego źródła. Możesz użyć następujących źródeł.

- Wejścia analogowe, czyli drążki, potencjometry lub suwaki
- Przełączniki
- Przełączniki logiczne
- Trymery
- Kanały
- Żyroskop
- Zegar systemowy (czas)
- Trener
- Liczniki
- Telemetria

##### Czas oczekiwania {: #wait-duration }

Wstrzymuje sekwencję na ustawiony czas, maksymalnie na 10 minut.

##### Warunek oczekiwania {: #wait-condition }

Wstrzymuje sekwencję do spełnienia warunku.

#### Przykłady {: #examples }

![Sekwencja ostrzegająca o niskim VFR na ekranie źródłowym](../assets/model-sf-play-audio-add-play-value-add-line.png)

W tym przykładzie **Warunek aktyw.** to przełącznik logiczny **VFRlow**. Gdy przełącznik się włączy, polecenie **Odtwórz plik** odtworzy ostrzeżenie zapisane w pliku `vfrlow.wav`. Następnie polecenie **Odczytaj wartość** odczyta najmniejszą zarejestrowaną wartość VFR z telemetrii.

![Sekwencja łącząca warunek oczekiwania i pliki dźwiękowe](../assets/model-sf-play-audio-add-sequence.png)

Ten przykład pokazuje użycie **Warunku oczekiwania**, aby wstrzymać sekwencję do przestawienia SH w dolną pozycję.

#### Zarządzanie sekwencją {: #sequence-management }

![Menu wiersza sekwencji zawierającej pliki dźwiękowe](../assets/model-sf-play-audio-add-sequence-management.png)

Naciśnij wiersz sekwencji, aby go edytować, dodać nowy wiersz, przesunąć wybrany wiersz w górę lub w dół albo go usunąć.

### Wibracje {: #action-haptic }

![Ustawienia funkcji specjalnej Wibracje](../assets/model-sf-haptic.png)

Ta funkcja wyzwala sygnał wibracyjny. Zobacz też [parametry wspólne](#sf-common-parameters).

#### Wzorzec {: #pattern }

![Wybór wzorca wibracji](../assets/model-sf-haptic-pattern.png)

Wybierz wzorzec wibracji: pojedynczy, podwójny, potrójny, pięciokrotny lub bardzo krótki.

#### Siła {: #strength }

Ustaw siłę wibracji w skali od 1 do 10. Domyślna wartość wynosi 5.

#### Powtórz {: #haptic-repeat }

Wibrację można wyzwolić raz lub powtarzać w ustawionych odstępach.

#### Wybór silników wibracji {: #select-haptic-motors }

![Wybór silników wibracji w aparaturze X20 Pro AW](../assets/model-sf-haptic-x20proaw.png)

Aparatury X20 Pro AW i X20RS mają opcje wibracji drążków.

W X20 Pro i X20R można zamontować zespoły drążków MC20R z silnikami wibracyjnymi. Zobacz [włączanie wibracji drążków](../system-setup/hardware.md#enabling-haptic-gimbal-upgrades-x20-pro-and-x20r).

Możesz wybrać domyślny silnik wibracji w obudowie, wszystkie silniki, silnik lewego drążka lub silnik prawego drążka.

### Zapisuj logi {: #action-write-logs }

![Ustawienia zapisu logów](../assets/model-sf-write-logs.png)

Ta funkcja okresowo zapisuje w pliku `.csv` pozycje drążków, potencjometrów, suwaków i przełączników, stany przełączników logicznych oraz wartości kanałów.

ETHOS zapisuje pliki `.csv` w folderze `Logs` na karcie SD albo w pamięci eMMC. Zapisane z danymi data i godzina zegara RTC pozwalają rozróżnić poszczególne sesje.

Zobacz też [parametry wspólne](#sf-common-parameters).

#### Interwał zapisu {: #write-interval }

Interwał zapisu można ustawić w zakresie od 100 do 500 ms.

#### Drążki / Pot. / Suwaki {: #sticks-potssliders }

Włącza zapisywanie położeń drążków, potencjometrów i suwaków.

#### Przełączniki {: #switches }

Włącza zapisywanie położeń przełączników.

#### Przełączniki logiczne {: #logic-switches }

Włącza zapisywanie stanów przełączników logicznych.

#### Kanały {: #channels }

Włącza zapisywanie wartości kanałów wysyłanych do modułu RF.

#### Przeglądarka logów {: #log-viewer }

![Pliki CSV w folderze logów](../assets/Pictures/modelset_sf_log_files.png)

Aby obejrzeć logi, otwórz w menu **Pliki** folder `/Logs` w pamięci eMMC albo na karcie SD. Naciśnij nazwę wybranego pliku i wybierz polecenie otwarcia.

1. ETHOS wczyta log do pamięci. Podczas wczytywania możesz anulować operację.

![Wykres logu z kanałami gazu i steru wysokości](../assets/Pictures/modelset_sf_log_graph.png)

2. W prawej kolumnie wybierz kanały, które chcesz obejrzeć. W przykładzie wybrano gaz i ster wysokości. ETHOS domyślnie pokazuje RSSI.

Klawisz [DISP] przenosi zaznaczenie do pierwszego przycisku w prawej kolumnie.

![Ten sam log po przesunięciu wykresu](../assets/Pictures/modelset_sf_log_pan.png)

3. Aby przesunąć wykres, obróć rolkę lub przeciągnij palcem w lewo albo w prawo. Na powyższej ilustracji wykres przesunięto w lewo względem poprzedniego widoku.

![Powiększony fragment wykresu logu](../assets/Pictures/modelset_sf_log_zoom.png)

4. Aby powiększyć lub pomniejszyć wykres, przytrzymaj klawisz [PAGE] i obróć rolkę.

### Odczytaj tekst (tylko X20 Pro) {: #action-play-text-x20-pro-only }

![Ustawienia funkcji Odczytaj tekst](../assets/model-sf-x20pro-play-text.png)

Funkcja zamienia wpisany tekst na mowę za pomocą wbudowanego procesora syntezy mowy (TTS). Do odczytu nie potrzebuje wcześniej przygotowanych plików WAV.

Zobacz też [parametry wspólne](#sf-common-parameters).

#### Tekst {: #text }

Wpisz tekst do odczytania. Wyraz zapisany wielkimi literami zostanie przeliterowany. Na przykład **OFF** syntezator odczyta jako O–F–F, a **off** jako całe słowo.

#### Powtórz {: #play-text-repeat }

Tekst może zostać odczytany raz lub powtarzany w ustawionych odstępach.

#### Pomiń przy starcie {: #play-text-skip-on-startup }

Po włączeniu opcji ETHOS pomija odczyt tekstu przy uruchomieniu.

### Przejdź do ekranu {: #action-go-to-screen }

![Ustawienia funkcji Przejdź do ekranu](../assets/model-sf-go-to-screen.png)

Ta funkcja przełącza aparaturę na wybrany ekran. Zobacz też [parametry wspólne](#sf-common-parameters).

#### Ekran {: #screen }

Wybierz ekran aparatury, który ma się wyświetlić.

![Lista kategorii ekranów](../assets/model-sf-go-to-screen-options.png)

Możesz przejść do dowolnej strony w **Model**, **System** lub **Konfiguruj ekrany**, do ekranu **Start** albo do **Rejestru lotu** wybranego odbiornika.

### Zablokuj dotyk {: #action-lock-touchscreen }

![Ustawienia funkcji Zablokuj dotyk](../assets/model-sf-lock-touchscreen.png)

Funkcja blokuje ekran dotykowy, aby zapobiec przypadkowej obsłudze.

Dotyk możesz też zablokować na ekranie głównym. Przytrzymaj jednocześnie [ENT] i [PAGE] przez 1 s.

Zobacz też [parametry wspólne](#sf-common-parameters).

### Wczytaj model {: #action-load-model }

![Ustawienia funkcji Wczytaj model](../assets/model-sf-load-model.png)

Funkcja wczytuje wskazany model po spełnieniu ustawienia **Warunek aktyw.**. Zobacz też [parametry wspólne](#sf-common-parameters).

#### Model {: #model }

Wybierz model do wczytania.

#### Potwierdzenie {: #confirmation }

Wybierz, czy wczytanie modelu wymaga potwierdzenia.

### Dźwięki wario {: #action-play-vario }

![Ustawienia funkcji Dźwięki wario](../assets/model-sf-play-vario.png)

Wybierz źródło danych wariometru.

![Lista czujników, które można wykorzystać jako źródło](../assets/model-sf-play-vario-options.png)

Domyślnie używa się czujnika VSpeed z wariometrów FrSky. Możesz wybrać dowolny czujnik o jednostce m/s.

![Zakres i środek dla czujnika VSpeed](../assets/model-sf-play-vario-vspeed.png)

Po wybraniu źródła pojawią się parametry **Zakres** i **Środek**.

#### Zakres {: #range }

Domyślnie zakres szybkości wznoszenia lub opadania to ±10 m/s. Możesz go zwiększyć do ±100 m/s.

Gdy prędkość wznoszenia przekracza górną wartość ustawienia **Środek**, wysokość dźwięku wariometru rośnie liniowo aż do górnej granicy zakresu. Wysokość dźwięku odpowiadającą maksymalnej prędkości wznoszenia możesz ustawić w [ustawieniach dźwięków wariometru](../system-setup/general.md#vario).

Przy opadaniu wariometr wydaje dźwięk ciągły. Wysokość dźwięku maleje liniowo aż do dolnej granicy zakresu.

#### Środek {: #center }

Domyślnie prędkości w przedziale ±0,3 m/s są traktowane jako lot bez wznoszenia i opadania. Przedział można rozszerzyć do ±2 m/s.

W tym przedziale wysokość dźwięku wariometru pozostaje stała. Możesz ją ustawić w [ustawieniach dźwięków wariometru](../system-setup/general.md#vario).

Aby wyciszyć dźwięki w tym zakresie, przełącz **Sygnał** na **Cichy**.

