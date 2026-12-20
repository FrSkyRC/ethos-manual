# System RF

![Kafelek System RF w menu Model](../assets/Pictures/modelset_rf_icon.png)

W menu **System RF** skonfigurujesz wewnętrzny lub zewnętrzny moduł nadawczy oraz **ID rejestracyjne właściciela**.

## Wyłączanie nadawania RF {: #disabling-rf-output }

Aby uruchomić aparaturę bez nadawania, przytrzymaj [PAGE] podczas włączania zasilania. Aparatura wyświetli ostrzeżenie o wyłączeniu RF, a nadajniki wewnętrzny i zewnętrzny będą nieaktywne. W ustawieniach modułów pole **Stan** zachowa wartość **WŁ**. Po ponownym uruchomieniu aparatury moduły wrócą do zwykłego stanu.

## ID rejestracyjne właściciela {: #owner-registration-id }

![Pole ID rejestracyjne właściciela](../assets/Pictures/modelset_rf_owner_id.png)

**ID rejestracyjne właściciela** to losowo wygenerowany, unikalny kod złożony z ośmiu znaków. Możesz go zmienić. Kod jest używany jako **ID rejestracyjne** podczas rejestracji odbiornika. Jeśli chcesz korzystać z **Smart Share** na kilku aparaturach, wpisz w nich ten sam kod, zanim utworzysz model, który chcesz udostępnić.

### Zgodność z OpenTX i EdgeTX {: #note-on-compatibility-with-opentx-and-edgetx }

Identyfikator jest zgodny z EdgeTX i częściowo zgodny z OpenTX. Musi mieć osiem znaków. Może zawierać małe i wielkie litery oraz cyfry. Znaki specjalne są niedozwolone.

## Wewnętrzny moduł TD-ISRM (X18 i X20/S/HD) {: #internal-module-td-isrm-x18-and-x20shd }

Opis modułu TD-ISRM Pro znajdziesz w sekcji [Wewnętrzny moduł TD-ISRM Pro](#internal-module-td-isrm-pro-x20-prorrs).

### Przegląd {: #overview }

Wewnętrzny moduł RF aparatur X18 oraz X20/S/HD obsługuje dwa tory radiowe, w pasmach 2,4 GHz i 900 MHz. Może pracować w trybie **ACCESS**, **ACCST D16** lub **TD MODE**.

**Uwaga.** W instrukcji i menu aparatury **900M** to ogólne oznaczenie pasma. Częstotliwość pracy zależy od wariantu regionalnego. FrSky określa ją jako 915 MHz dla FCC i 868 MHz dla LBT.

![Ustawienia wewnętrznego modułu RF](../assets/Pictures/modelset_rf_internal_overview.png)

### Stan {: #state }

Wewnętrzny moduł RF można włączyć lub wyłączyć.

### Typ {: #type }

To ustawienie określa tryb transmisji wewnętrznego modułu RF. Aparatury X20 i X20S korzystają z pasma 2,4 GHz, 900 MHz lub obu pasm. ACCESS i TD (Tandem) mogą używać pasm osobno albo równocześnie. ACCST D16 działa wyłącznie w paśmie 2,4 GHz. Aby zbindować odbiornik z modelem, wybierz obsługiwany przez odbiornik tryb. Po każdej zmianie trybu sprawdź uważnie działanie modelu, zwłaszcza **Failsafe**, oraz działanie wszystkich kanałów odbiornika.

#### Tryb ACCESS {: #access-mode }

W trybie ACCESS tory 2,4 GHz i 900 MHz korzystają ze wspólnych ustawień. Możesz zarejestrować i zbindować trzy odbiorniki pracujące w paśmie 2,4 GHz, trzy odbiorniki pasma 900 MHz albo odbiorniki obu pasm, łącznie maksymalnie trzy.

Gdy używasz odbiorników w obu pasmach, telemetria obu łączy działa jednocześnie. W menu **Telemetria** czujniki są oznaczone jako **2.4G** lub **900M**. Pasmo 2,4 GHz obsługuje 24 kanały, a pasmo 900 MHz 16 kanałów.

Źródło telemetryczne **RX** podaje numer odbiornika, który aktualnie wysyła telemetrię. Możesz korzystać z niego jak z innych czujników, np. wyświetlać dane na bieżąco, używać go w przełącznikach logicznych i funkcjach specjalnych albo zapisywać w logu.

Ustawienia opisano w sekcji [Typ ACCESS](#type-access).

#### Tryb ACCST D16 {: #accst-d16-mode }

W trybie ACCST D16 moduł używa tylko jednego toru radiowego w paśmie 2,4 GHz.

Zobacz [Typ ACCST D16](#type-accst-d16).

#### Tryb TD {: #td-mode }

Tryb TD zapewnia małe opóźnienie i duży zasięg. Tory radiowe 2,4 GHz i 900 MHz pracują wspólnie z odbiornikami Tandem. Każde pasmo obsługuje 24 kanały.

Zobacz [Typ TD](#type-td-mode).

### Wariant firmware'u Flex {: #flex-firmware-options }

W UE stosuje się wersję LBT (*Listen Before Talk*), która w trybie **900M** korzysta z pasma określanego przez FrSky jako 868 MHz. Wariant FCC, przewidziany dla odpowiednich regionów, używa w tym trybie pasma 915 MHz.

Firmware Flex umożliwia przełączanie między wariantami w trybach ACCESS, ACCST D16 i TD.

![Wybór protokołu w module z firmware'em Flex](../assets/Pictures/modelset_rf_flex_protocol.png)

Przy polu **Typ** pojawiają się dwie kolumny. W pierwszej wybierasz protokół FrSky, czyli ACCESS, ACCST D16 albo TD.

![Wybór pasma w module z firmware'em Flex](../assets/Pictures/modelset_rf_flex_band.png)

W drugiej wybierasz **FLEX915M** lub **FLEX868M**.

Opcja **FLEX915M** ustawia modulację FCC w paśmie 2,4 GHz. **FLEX868M** ustawia w tym paśmie modulację LBT.

Anteny muszą odpowiadać wybranej częstotliwości.

![Ustawienie mocy nadawczej w module z firmware'em Flex](../assets/Pictures/modelset_rf_flex_power.png)

W obu wariantach można ustawić różne poziomy mocy.

**Uwaga dla użytkowników w UE.** W wariancie LBT oprogramowanie FrSky pozwala ustawić 25, 200 lub 500 mW. Przy 25 mW telemetria korzysta z toru 868 MHz, a przy 200 lub 500 mW z toru 2,4 GHz. Dostępność mocy i telemetrii zależy od wersji firmware'u TD i modułu RF. Dopuszczalna moc zależy od konkretnego podpasma i warunków pracy określonych w przepisach. [Decyzja wykonawcza Komisji (UE) 2025/105](https://eur-lex.europa.eu/eli/dec_impl/2025/105/oj)

- W trybie ACCESS można stosować odbiorniki obu pasm, łącznie maksymalnie trzy.
- Tryb ACCST D16 korzysta wyłącznie z pasma 2,4 GHz.
- Tryb TD obsługuje do trzech odbiorników TD.

### Typ ACCESS {: #type-access }

![Ekran ustawień modułu RF w trybie ACCESS](../assets/Pictures/modelset_rf_access_settings.png)

![Dalsze ustawienia modułu RF w trybie ACCESS](../assets/Pictures/modelset_rf_access_settings_more.png)

W ACCESS połączenie odbiornika z aparaturą obejmuje rejestrację, a potem bindowanie[^bind]. Każdą parę odbiornik–aparatura rejestrujesz raz. Po zarejestrowaniu odbiornik można zbindować lub ponownie zbindować bezprzewodowo z dowolną aparaturą, w której jest zarejestrowany. Nie trzeba naciskać przycisku bindowania na odbiorniku.

[^bind]: W angielskim interfejsie polecenie **Bindowanie** to **Bind**.

Po wybraniu ACCESS skonfiguruj poniższe ustawienia.

#### ID modelu {: #model-id }

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ funkcja **Smart Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Podczas bindowania aparatura przekazuje identyfikator odbiornikowi, a ten odpowiada później tylko dla tego identyfikatora. Dopasowanie odbiornika do modelu jest równie ważne jak w protokołach sprzed ACCESS.

Identyfikator można zmienić ręcznie w zakresie od 00 do 63. Wartość domyślna to 1.

Klonowanie modelu zmienia jego identyfikator.

#### Zakres kanałów {: #channel-range }

ACCESS obsługuje do 24 kanałów. Typowe zakresy do nadawania to 1–8, 1–16 oraz 1–24. Domyślne ustawienie to 1–16. Zakres odbieranych kanałów ustawiasz osobno w opcjach każdego odbiornika.

Liczba wysyłanych kanałów wpływa na częstotliwość aktualizacji. Aparatura przesyła osiem kanałów co 7 ms. Przy większej liczbie kanałów przesyła kolejne grupy na zmianę.

| Zakres kanałów | Czas między aktualizacjami | Uwagi |
| --- | --- | --- |
| 1–24 | 21 ms | Kolejno grupy 1–8, 9–16 i 17–24 |
| 1–16 | 14 ms | Naprzemiennie grupy 1–8 i 9–16 |
| 1–8 | 7 ms | Kanały 1–8 |
| Tryb wyczynowy | 4 ms | Tylko serwa cyfrowe |

#### Tryb wyczynowy {: #racing-mode }

**Tryb wyczynowy** zapewnia okres aktualizacji 4 ms, np. z odbiornikiem RS. Moduł RF i odbiornik RS muszą mieć firmware w wersji co najmniej 2.1.7.

Przy zakresie kanałów 1–8 możesz wybrać źródło, np. przełącznik, które włącza tryb wyczynowy. Po zbindowaniu odbiornika RS i włączeniu tego trybu wyłącz i ponownie włącz zasilanie odbiornika, aby ustawienie zaczęło działać.

#### 2.4G {: #24g }

Włącz lub wyłącz tor RF 2,4 GHz.

W polu **Antena** wybierz antenę wewnętrzną lub zewnętrzną (złącze ANT1). Stopień nadawczy ma wbudowane zabezpieczenie. Mimo to przed wyborem anteny zewnętrznej upewnij się, że jest podłączona. Wybór anteny zapisuje się osobno dla każdego modelu i ETHOS przywraca go po zmianie modelu.

#### 900M {: #900m }

Włącz lub wyłącz tor RF 900 MHz.

W polu **Antena** wybierz antenę wewnętrzną lub zewnętrzną (złącze ANT2). Przed wyborem anteny zewnętrznej upewnij się, że jest podłączona. Wybór anteny zapisuje się osobno dla każdego modelu i ETHOS przywraca go po zmianie modelu.

Dostępne ustawienia pola **Moc** zależą od wariantu:

- **FCC** – 10, 25, 100, 200 lub 500 mW albo tryb adaptacyjny 10 mW–1 W.
- **LBT** – 25 mW z telemetrią przez tor 868 MHz albo 200 lub 500 mW z telemetrią przez tor 2,4 GHz.

W ACCESS oba tory RF mają wspólne ustawienia rejestracji i bindowania. Możesz używać odbiorników obu pasm, łącznie maksymalnie trzech.

#### Etap pierwszy. Rejestracja {: #phase-one-registration }

#### Rejestruj {: #register }

![Przycisk Rejestruj w ustawieniach ACCESS](../assets/Pictures/modelset_rf_access_register.png)

1. Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dla zarejestrowanego odbiornika przejdź do [Bindowania](#bind).

![Oczekiwanie na odbiornik podczas rejestracji](../assets/Pictures/modelset_rf_access_register_wait.png)

Aparatura wyświetli komunikat **Czekam na odpowiedź odbiornika...** i będzie odtwarzać powtarzający się komunikat głosowy o rejestracji.

2. Przytrzymaj przycisk bindowania na odbiorniku, włącz jego zasilanie i zaczekaj, aż zaświecą się czerwona i zielona dioda.

![Połączenie z odbiornikiem podczas rejestracji](../assets/Pictures/modelset_rf_access_register_connected.png)

Pojawi się komunikat **Odbiornik połączony**, a pole **Nazwa RX** zostanie uzupełnione automatycznie.

3. Sprawdź ustawienia **ID rejestracyjne**, **Nazwa RX** i **UID**.

    - **ID rejestracyjne** identyfikuje właściciela lub aparaturę. Powinno być unikalne dla Twojej aparatury i wspólne dla pozostałych aparatur, z którymi korzystasz ze **Smart Share**. ETHOS wstawia domyślnie [ID rejestracyjne właściciela](#owner-registration-id), ale można je tutaj zmienić. Jeśli dwie aparatury mają ten sam identyfikator, odbiornik można przełączać między nimi przez zwykłe bindowanie po włączeniu zasilania odbiornika, zachowując ten sam numer odbiornika dla modelu.
    - **Nazwa RX** jest wypełniana automatycznie. Możesz ją zmienić, np. aby przy późniejszym bindowaniu rozpoznać, że RX4R1 obsługuje kanały 1–8, RX4R2 kanały 9–16, a RX4R3 kanały 17–24.
    - **UID** rozróżnia kilka odbiorników w jednym modelu. Przy jednym odbiorniku pozostaw domyślne 0. Przy kilku ustaw różne wartości, zwykle 0 dla kanałów 1–8, 1 dla kanałów 9–16 i 2 dla kanałów 17–24. UID nie można odczytać z odbiornika, więc warto oznaczyć go na obudowie.

4. Wybierz **Rejestruj**, aby zakończyć. W oknie **Rejestracja OK** dotknij **OK**.

![Potwierdzenie pomyślnej rejestracji odbiornika](../assets/Pictures/modelset_rf_access_register_ok.png)

5. Wyłącz odbiornik. Po zarejestrowaniu odbiornik jest gotowy do zbindowania z aparaturą.

#### Etap drugi. Bindowanie i opcje modułu {: #phase-two-binding-and-module-options }

#### Bindowanie {: #bind }

Bindowanie łączy odbiornik z jedną z aparatur, w których został zarejestrowany. Odbiornik będzie odpowiadał tej aparaturze, dopóki nie zbindowasz go z inną. Przed lotem wykonaj test zasięgu.

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

1. Wyłącz zasilanie odbiornika.
2. Upewnij się, że wybrano tryb ACCESS.

![Pozycja RX1 z opcją Bindowanie](../assets/Pictures/modelset_rf_access_bind_rx1.png)

3. Wybierz **RX1**, a z listy wybierz **Bindowanie**.

![Oczekiwanie na odbiornik podczas bindowania](../assets/Pictures/modelset_rf_access_bind_wait.png)

Aparatura zacznie co kilka sekund odtwarzać komunikat głosowy o bindowaniu i wyświetli **Czekam na odpowiedź odbiornika...**.

4. Włącz odbiornik bez naciskania przycisku F/S. W oknie **Wybierz urządzenie** pojawi się nazwa włączonego odbiornika.

![Wybór wykrytego odbiornika](../assets/Pictures/modelset_rf_access_bind_select.png)

5. Przewiń do nazwy odbiornika i wybierz ją.

![Komunikat o pomyślnym bindowaniu](../assets/Pictures/modelset_rf_access_bind_ok.png)

Po potwierdzeniu bindowania dotknij **OK**.

![Nazwa zbindowanego odbiornika obok RX1](../assets/Pictures/modelset_rf_access_bound.png)

Nazwa odbiornika pojawi się obok **RX1**.

6. Wyłącz aparaturę i odbiornik.
7. Włącz aparaturę, a potem odbiornik. Jeśli na odbiorniku świeci zielona dioda, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać, dopóki nie wymienisz odbiornika lub modułu nadawczego.

Odbiornik jest gotowy do pracy. Będzie odbierał polecenia z aparatury, z którą został zbindowany. W razie potrzeby powtórz procedurę dla **RX2** i **RX3**.

Zobacz również opis [RSSI i VFR](telemetry.md) w rozdziale **Telemetria**.

#### Opcje odbiornika {: #receiver-options }

![Lista odbiorników w ustawieniach ACCESS](../assets/Pictures/modelset_rf_access_bound.png)

Przy włączonym odbiorniku dotknij **RX1**, **RX2** lub **RX3**, aby otworzyć menu odbiornika.

![Menu wybranego odbiornika](../assets/Pictures/modelset_rf_access_rx_menu.png)

Wybierz **Opcje**.

![Ustawienia odbiornika ACCESS](../assets/Pictures/modelset_rf_access_rx_settings.png)

- **Telemetria** pozwala wyłączyć telemetrię wybranego odbiornika.
- **Telemetria 25mW** ogranicza moc telemetrii z typowych 100 mW do 25 mW. Może to pomóc, jeśli sygnał radiowy nadawany blisko serw zakłóca ich pracę.
- **Szybkie ramki PWM** ustawiają okres odświeżania wyjść PWM odbiornika na 7 ms zamiast standardowych 18 ms. Upewnij się, że serwa obsługują taki okres. Niezależnie od tego nadajnik aktualizuje kanały zgodnie z ustawieniem [Zakres kanałów](#channel-range).

![Wybór protokołu portu telemetrycznego](../assets/Pictures/modelset_rf_access_rx_telem_port.png)

W polu **Port telem.** wybierz protokół złącza Smart Port odbiornika. Dostępne są S.Port, F.Port i FBUS (F.Port2). F.Port powstał we współpracy z zespołem Betaflight i łączy sygnały SBUS i S.Port. FBUS (F.Port2) dodatkowo pozwala jednemu urządzeniu nadrzędnemu komunikować się z kilkoma urządzeniami podrzędnymi na tej samej linii. Szczegóły protokołów podaje dokumentacja FrSky.

![Wybór trybu SBUS](../assets/Pictures/modelset_rf_access_rx_sbus.png)

W ustawieniu **SBUS** możesz wybrać 16 lub 24 kanały. Aby użyć 24 kanałów, wszystkie podłączone urządzenia muszą obsługiwać **SBUS-24**. FrSky opracowało tę odmianę na podstawie protokołu SBUS-16 firmy Futaba.

Opcje odbiornika pozwalają również zmienić przypisanie kanałów do styków odbiornika.

![Opcja udostępniania odbiornika](../assets/Pictures/modelset_rf_access_rx_share.png)

Opcja **Udostępnij** pozwala przekazać odbiornik innej aparaturze ACCESS, która ma inne **ID rejestracyjne właściciela**. Po wybraniu opcji zielona dioda odbiornika zgaśnie.

Na aparaturze docelowej B otwórz **System RF**, wybierz pozycję odbiornika i uruchom **Bindowanie**. Aparatura B pominie rejestrację, ponieważ przejmie identyfikator właściciela z aparatury A. Wybierz wyświetloną nazwę odbiornika. Po zbindowaniu jego zielona dioda się zaświeci.

Po pojawieniu się komunikatu **Bindowanie OK** dotknij **OK**. Odbiornik pozostanie zbindowany z aparaturą B do następnej zmiany.

Aby zakończyć udostępnianie, naciśnij przycisk powrotu na aparaturze A. Odbiornik możesz ponownie zbindować z aparaturą A.

Jeżeli wszystkie aparatury mają to samo **ID rejestracyjne właściciela**, wystarczy na docelowej aparaturze uruchomić bindowanie, włączyć odbiornik i wybrać jego nazwę. W ten sam sposób możesz wrócić do innej aparatury. Przy kopiowaniu modeli zachowuj numery odbiorników.

![Opcja resetowania bindowania](../assets/Pictures/modelset_rf_access_rx_reset_bind.png)

Aby cofnąć udostępnienie i przywrócić bindowanie, wybierz **Zresetuj bindowanie**, a następnie wyłącz i włącz odbiornik.

##### Reset fabryczny {: #factory-reset }

![Polecenie Reset fabryczny w menu odbiornika](../assets/Pictures/modelset_rf_access_rx_factory_reset.png)

Wybierz **Reset fabryczny**, aby przywrócić ustawienia fabryczne odbiornika i usunąć UID. Odbiornik przestanie być zarejestrowany w X20. W odbiorniku ze stabilizacją reset usuwa także dane kalibracji w sześciu osiach.

#### Opcje odbiornika przy wyłączonym zasilaniu {: #receiver-options-with-rx-powered-off }

![Polecenie Zresetuj bindowanie w menu RX1 po zaniku telemetrii](../assets/Pictures/modelset_rf_access_rx_offline_reset.png)

Przy wyłączonym odbiorniku dotknij **RX1**, **RX2** lub **RX3**, aby otworzyć jego menu.

- Po wybraniu **Opcje** aparatura spróbuje się połączyć i będzie czekać na odbiornik.
- Opcja **Bindowanie** pozwala np. ponownie zbindować odbiornik używany wcześniej z inną aparaturą.
- Wybierz **Zresetuj bindowanie** i potwierdź, aby usunąć powiązanie odbiornika z aparaturą.

#### Dodawanie odbiornika zapasowego {: #adding-a-redundant-receiver }

Jeśli chcesz zapewnić zapasowe łącze na wypadek problemów z odbiorem, zbinduj drugi odbiornik w wolnej pozycji, np. **RX2** lub **RX3**. Odbiornik zapasowy może pracować w paśmie 2,4 GHz lub 900 MHz.

Mechanizm redundancji FrSky porównuje każdą ramkę sterowania. Jeśli obie ramki są poprawne, główny odbiornik wybiera poprawną ramkę odebraną własnym torem. W razie potrzeby może przełączyć się na tor zapasowy przy każdej ramce. Oba tory pozostają aktywne.

W przykładzie dodajemy odbiornik pracujący w paśmie 900 MHz.

1. Połącz **SBUS OUT** odbiornika zapasowego z **SBUS IN** odbiornika głównego.

![Włączanie toru 900 MHz w ustawieniach ACCESS](../assets/Pictures/modelset_rf_access_redundant_900m.png)

2. Włącz wewnętrzny tor RF 900 MHz i ustaw antenę oraz moc.

    - **Antena** – wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT2. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.
    - **Moc** – w wariancie FCC dostępne są 10, 25, 100, 200 lub 500 mW oraz tryb adaptacyjny 10 mW–1 W. W wariancie LBT dostępne są 25 mW z telemetrią przez tor 868 MHz oraz 200 lub 500 mW z telemetrią przez tor 2,4 GHz.

3. Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dla zarejestrowanego odbiornika przejdź do bindowania.

![Rejestracja odbiornika R9MINI-O](../assets/Pictures/modelset_rf_access_register_r9mini.png)

4. Zarejestruj nowy odbiornik, np. R9MINI-O z ilustracji.
5. Wyłącz odbiorniki.

![Wybór wolnej pozycji odbiornika](../assets/Pictures/modelset_rf_access_redundant_slot.png)

6. Dotknij **RX2** lub **RX3**.

![Oczekiwanie na odbiornik zapasowy podczas bindowania](../assets/Pictures/modelset_rf_access_redundant_wait.png)

Aparatura będzie co kilka sekund odtwarzać komunikat głosowy o bindowaniu i wyświetli **Czekam na odpowiedź odbiornika...**.

7. Włącz odbiorniki.

![Wybór zapasowego odbiornika R9](../assets/Pictures/modelset_rf_access_redundant_select.png)

8. Wybierz zapasowy odbiornik R9.

![Potwierdzenie bindowania odbiornika zapasowego](../assets/Pictures/modelset_rf_access_redundant_ok.png)

9. Dotknij **OK**. Sprawdź, czy zielona dioda odbiornika zapasowego świeci. Odbiornik jest zbindowany.

![Odbiornik zapasowy na liście zbindowanych odbiorników](../assets/Pictures/modelset_rf_access_redundant_bound.png)

10. Odbiornik zapasowy pojawi się na liście.

Można zbindować oba odbiorniki z tym samym UID, włączając je pojedynczo. Gdy oba pracują, opcje odbiornika będą wtedy niedostępne.

#### Failsafe {: #failsafe }

![Ustawienia Failsafe w trybie ACCESS](../assets/Pictures/modelset_rf_access_failsafe.png)

**Failsafe** określa zachowanie odbiornika po utracie sygnału nadajnika.

Nadajnik wysyła ustawienia Failsafe mniej więcej co 10 s. Odbiorniki TD, TW, AP i AP Plus zapisują te dane, dzięki czemu ustawienia są dostępne od razu po ponownym uruchomieniu odbiornika. Po aktualizacji wprowadzającej tę funkcję ustaw Failsafe od nowa i sprawdź jego działanie.

Dotknij pola **Failsafe**, aby wyświetlić opcje.

![Lista trybów Failsafe](../assets/Pictures/modelset_rf_access_failsafe_modes.png)

##### Utrzymuj {: #hold }

Odbiornik zachowuje ostatnie odebrane położenia.

##### Użytkownika {: #custom }

![Ustawianie wartości Failsafe dla poszczególnych kanałów](../assets/Pictures/modelset_rf_access_failsafe_custom.png)

Możesz ustawić położenie każdego kanału osobno. Dla kanału wybierz **Nie ustawiono**, **Utrzymuj**, **Użytkownika** lub **Brak impulsów**. Po wybraniu opcji **Użytkownika** pojawi się wartość kanału. Dotknięcie ikony ze strzałką zapisze bieżącą wartość. Możesz również dotknąć wartości i wpisać ją ręcznie.

##### Brak impulsów {: #no-pulses }

Odbiornik przestaje wysyłać impulsy sterujące. Ta opcja służy np. do współpracy z kontrolerem lotu, który po utracie sygnału uruchamia powrót z użyciem GPS.

##### Odbiornik {: #receiver }

W odbiornikach serii X i nowszych opcja **Odbiornik** pozwala skonfigurować Failsafe bezpośrednio w odbiorniku.

**Uwaga.** Sprawdź dokładnie wybrane ustawienia Failsafe, szczególnie na kanałach sterujących żyroskopem w odbiornikach ze stabilizacją.

#### Sprawdzenie zasięgu {: #range-check }

Przeprowadź próbę zasięgu na lotnisku, gdy model jest gotowy do lotu.

![Uruchamianie sprawdzenia zasięgu w trybie ACCESS](../assets/Pictures/modelset_rf_access_range_start.png)

Wybierz **Sprawdzenie zasięgu**.

![Numer odbiornika i wskazania jakości łącza podczas próby zasięgu](../assets/Pictures/modelset_rf_access_range_result.png)

Podczas próby aparatura odtwarza komunikat głosowy co kilka sekund. W oknie widać numer odbiornika oraz wartości VFR i RSSI do oceny jakości łącza. Moc nadajnika jest obniżona, aby sprawdzić zasięg z mniejszej odległości.

Według FrSky moc podczas próby to 0,1 mW (−10 dBm). W normalnym trybie producent podaje +18 dBm mocy i dodatkowe 2 dB zysku anteny, co razem odpowiada +20 dBm po uwzględnieniu anteny.

W idealnych warunkach, przy aparaturze i odbiorniku na wysokości 1 m nad ziemią, alarm krytyczny powinien pojawić się dopiero po oddaleniu ich od siebie o około 30 m.

W ACCESS podczas próby zasięgu na każdym z torów, 2,4 GHz i 900 MHz, dane pochodzą w danej chwili z jednego odbiornika. Gdy odbiorniki 2,4 GHz są zbindowane w pozycjach **RX1**, **RX2** i **RX3**, czujnik **RX** pokazuje, który z nich aktualnie wysyła VFR i RSSI. Po wyłączeniu czynnego odbiornika telemetrię przejmie następny w kolejności 0, 1, 2. Aby sprawdzić każdy z trzech odbiorników, wyłącz pozostałe.

| Wartość czujnika RX | Odbiornik |
| --- | --- |
| 0 | RX1 |
| 1 | RX2 |
| 2 | RX3 |

Zobacz też omówienie [VFR i RSSI](telemetry.md) w rozdziale **Telemetria**.

### Typ ACCST D16 {: #type-accst-d16 }

![Wybór trybu ACCST D16](../assets/Pictures/modelset_rf_d16_select.png)

![Ustawienia ACCST D16 w module wewnętrznym](../assets/Pictures/modelset_rf_d16_settings.png)

ACCST D16 to dwukierunkowy, pełnodupleksowy tryb transmisji 16 kanałów, znany również jako tryb X. Jest przeznaczony m.in. dla starszych odbiorników serii X.

#### ID modelu {: #model-id_1 }

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ funkcja **Model Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Po bindowaniu odbiornik odpowiada tylko dla przekazanego mu identyfikatora. Możesz go zmienić ręcznie.

#### Zakres kanałów {: #channel-range_1 }

To ustawienie określa, które kanały aparatura wysyła drogą radiową. W trybie D16 można przesyłać osiem kanałów z okresem 9 ms lub 16 kanałów z okresem 18 ms.

Częstotliwość aktualizacji wyjść PWM zależy od odbiornika. Sposób wyboru trybu HS (szybkich ramek PWM 9 ms) znajdziesz w instrukcji odbiornika ACCST. Upewnij się, że serwa obsługują taki okres.

#### 2.4G {: #24g_1 }

ACCST D16 pracuje w paśmie 2,4 GHz, dlatego jego tor 2,4 GHz jest domyślnie włączony.

Wybierz antenę wewnętrzną lub zewnętrzną (złącze ANT1). Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. Ustawienie anteny jest zapisywane z modelem i przywracane przy jego wyborze.

#### Bindowanie {: #bind_1 }

![Przycisk Bindowanie w trybie ACCST D16](../assets/Pictures/modelset_rf_d16_bind.png)

1. Wybierz **Bindowanie**. Aparatura potwierdzi tryb bindowania komunikatem głosowym powtarzanym co kilka sekund. W D16 otwiera się menu trybu pracy odbiornika. Cztery opcje dotyczą wyjść PWM odbiorników, które pozwalają wybierać je również za pomocą zworek. Sprawdź, czy firmware odbiornika i modułu RF obsługuje wybór z tego menu. W przeciwnym razie użyj zwykłej procedury bindowania przyciskiem F/S opisanej w instrukcji odbiornika.

![Wybór grupy kanałów oraz trybu telemetrii](../assets/Pictures/modelset_rf_d16_bind_options.png)

Cztery tryby łączą włączoną lub wyłączoną telemetrię z zakresem kanałów 1–8 lub 9–16. Przydaje się to przy odbiorniku zapasowym albo przy podłączaniu więcej niż ośmiu serw do dwóch odbiorników.

![Oczekiwanie na zbindowanie odbiornika ACCST](../assets/Pictures/modelset_rf_d16_bind_wait.png)

2. Włącz zasilanie odbiornika w trybie bindowania zgodnie z jego instrukcją. Zwykle trzeba przytrzymać przycisk Failsafe na odbiorniku podczas włączania zasilania.
3. Zaświecą się czerwona i zielona dioda. Po zakończeniu bindowania zielona zgaśnie, a czerwona zacznie migać.
4. Dotknij **OK** na aparaturze. Wyłącz i ponownie włącz odbiornik.
5. Jeśli zielona dioda na odbiorniku świeci, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać do chwili wymiany odbiornika lub modułu nadawczego. Odbiornik wykonuje polecenia z aparatury, z którą został zbindowany.

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

#### Failsafe {: #failsafe_1 }

![Ustawienia Failsafe dla ACCST D16](../assets/Pictures/modelset_rf_d16_failsafe.png)

Failsafe określa zachowanie odbiornika po utracie sygnału nadajnika. Nadajnik wysyła jego ustawienia mniej więcej co 10 s.

Dotknij pola wyboru **Failsafe**, aby wyświetlić tryby.

![Lista trybów Failsafe dla ACCST D16](../assets/Pictures/modelset_rf_d16_failsafe_modes.png)

- **Utrzymuj** – zachowuje ostatnie odebrane położenia.
- **Użytkownika** – pozwala ustawić położenie każdego kanału osobno. Dla poszczególnych kanałów dostępne są **Nie ustawiono**, **Utrzymuj**, **Użytkownika** i **Brak impulsów**. Po wybraniu ustawienia użytkownika dotknij ikony ze strzałką, aby zapisać aktualną wartość, albo dotknij pola i wpisz ją ręcznie.
- **Brak impulsów** – wyłącza impulsy sterujące, np. dla kontrolera lotu z funkcją powrotu przez GPS po utracie sygnału.
- **Odbiornik** – pozwala ustawić Failsafe w odbiorniku serii X lub nowszym.

**Uwaga.** Sprawdź dokładnie wybrane ustawienia Failsafe, szczególnie kanały sterujące żyroskopem w odbiorniku ze stabilizacją.

#### Sprawdzenie zasięgu {: #range-check_1 }

Przeprowadź próbę zasięgu na lotnisku, gdy model jest gotowy do lotu.

![Rozpoczęcie próby zasięgu w trybie ACCST D16](../assets/Pictures/modelset_rf_d16_range_start.png)

Wybierz **Sprawdzenie zasięgu**.

![Wyniki próby zasięgu w trybie ACCST D16](../assets/Pictures/modelset_rf_d16_range_result.png)

Aparatura odtwarza komunikat głosowy co kilka sekund. W oknie pokazuje numer odbiornika oraz VFR i RSSI, które pozwalają ocenić jakość łącza. Na czas próby moc nadawcza jest obniżana.

Według FrSky moc podczas próby to 0,1 mW (−10 dBm). W normalnym trybie producent podaje +18 dBm mocy i dodatkowe 2 dB zysku anteny, co razem odpowiada +20 dBm po uwzględnieniu anteny.

W idealnych warunkach, przy aparaturze i odbiorniku na wysokości 1 m nad ziemią, alarm krytyczny powinien pojawić się dopiero po oddaleniu ich od siebie o około 30 m.

Zobacz też omówienie [VFR i RSSI](telemetry.md) w rozdziale **Telemetria**.

### Typ TD {: #type-td-mode }

W trybie TD odbiornik korzysta jednocześnie z dwóch pasm. W trakcie przesyłania sterowania i telemetrii system na bieżąco porównuje jakość danych z obu pasm i wybiera lepsze pakiety.

![Wybór trybu TD](../assets/Pictures/modelset_rf_td_select.png)

![Ustawienia obu torów radiowych w trybie TD](../assets/Pictures/modelset_rf_td_settings.png)

Podobnie jak w ACCESS, konfiguracja połączenia ma dwa etapy. Najpierw rejestrujesz odbiornik w każdej aparaturze, z którą będzie używany. Każdą parę rejestrujesz raz. Potem odbiornik można zbindować i ponownie zbindować bezprzewodowo z dowolną z tych aparatur bez naciskania przycisku na odbiorniku.

Po wybraniu **TD MODE** skonfiguruj poniższe ustawienia.

#### ID modelu {: #model-id_2 }

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ **Smart Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Po bindowaniu odbiornik odpowiada tylko dla przekazanego mu identyfikatora. Tak jak przed wprowadzeniem ACCESS, dopasowanie odbiornika do modelu jest ważne.

Identyfikator można zmienić ręcznie. Zmienia się również po sklonowaniu modelu.

#### Zakres kanałów {: #channel-range_2 }

Tandem obsługuje 24 kanały. Dla konfigurowanego odbiornika można wybrać zakres 1–8, 1–16, 1–24, 9–16 lub 17–24. Domyślne ustawienie to 1–16.

#### Tryb wyczynowy {: #racing-mode_1 }

**Tryb wyczynowy** zapewnia okres aktualizacji 4 ms z odbiornikami, które go obsługują, np. TD MX.

Przy zakresie kanałów 1–8 możesz wybrać źródło, np. przełącznik, które włącza tryb wyczynowy. Po zbindowaniu odbiornika i włączeniu trybu wyłącz i ponownie włącz odbiornik, aby ustawienie zaczęło działać.

#### 2.4G {: #24g_2 }

Tor RF 2,4 GHz jest już włączony.

W polu **Antena** wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT1. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.

#### 900M {: #900m_1 }

Tor RF 900 MHz jest już włączony.

W polu **Antena** wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT2. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.

W polu **Moc** w wariancie FCC można ustawić 10, 25, 100, 200 lub 500 mW albo wybrać tryb adaptacyjny 10 mW–1 W. W wariancie LBT dostępne jest 25 mW z telemetrią przez tor 868 MHz lub 200 i 500 mW z telemetrią przez tor 2,4 GHz.

W trybie TD oba tory RF korzystają ze wspólnych ustawień rejestracji i bindowania takich jak w ACCESS. Możesz zarejestrować trzy odbiorniki Tandem.

#### Etap pierwszy. Rejestracja {: #phase-one-registration_1 }

#### Rejestruj {: #register_1 }

![Przycisk Rejestruj w trybie TD](../assets/Pictures/modelset_rf_td_register.png)

1. Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dla zarejestrowanego odbiornika przejdź do [Bindowania w trybie TD](#bind_2).

![Oczekiwanie na odbiornik TD podczas rejestracji](../assets/Pictures/modelset_rf_td_register_wait.png)

Aparatura wyświetli **Czekam na odpowiedź odbiornika...** i będzie odtwarzać powtarzający się komunikat głosowy o rejestracji.

2. Przytrzymaj przycisk bindowania na odbiorniku, włącz jego zasilanie i zaczekaj, aż zaświecą się czerwona i zielona dioda.

![Formularz rejestracji TD po wykryciu testowego odbiornika Archer](../assets/Pictures/modelset_rf_td_register_connected.png)

W tym przykładzie **Archer** to nazwa odbiornika zgłoszona przez symulator.

Pojawi się komunikat **Odbiornik połączony**, a pole **Nazwa RX** zostanie uzupełnione automatycznie.

3. Sprawdź ustawienia **ID rejestracyjne**, **Nazwa RX** i **UID**.

    - **ID rejestracyjne** identyfikuje właściciela lub aparaturę. Powinno być unikalne dla Twojej aparatury i wspólne dla pozostałych aparatur, z którymi korzystasz ze **Smart Share**. ETHOS wstawia domyślnie [ID rejestracyjne właściciela](#owner-registration-id), ale można je tutaj zmienić. Przy tym samym identyfikatorze i numerze odbiornika dla modelu możesz przełączać odbiornik między aparaturami przez bindowanie po włączeniu zasilania odbiornika.
    - **Nazwa RX** jest wypełniana automatycznie. Możesz ją zmienić, aby przy kilku odbiornikach łatwiej rozpoznać, który obsługuje dany zestaw kanałów.
    - **UID** rozróżnia kilka odbiorników w jednym modelu. Dla jednego możesz pozostawić wartość domyślną 0. Przy kilku ustaw różne wartości. Ponieważ UID nie da się odczytać z odbiornika, warto oznaczyć go na obudowie.

4. Wybierz **Rejestruj**. W oknie **Rejestracja OK** dotknij **OK**.

![Potwierdzenie rejestracji odbiornika TD](../assets/Pictures/modelset_rf_td_register_ok.png)

5. Wyłącz odbiornik. Po zarejestrowaniu odbiornik jest gotowy do zbindowania z aparaturą.

#### Etap drugi. Bindowanie i opcje modułu {: #phase-two-binding-and-module-options_1 }

#### Bindowanie {: #bind_2 }

Bindowanie łączy odbiornik z jedną z aparatur, w których został zarejestrowany. Pozostanie z nią połączony, dopóki nie zbindowasz go z inną. Przed lotem wykonaj test zasięgu.

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

1. Wyłącz zasilanie odbiornika.
2. Upewnij się, że wybrano **TD MODE**.
3. Wybierz **RX1**, aby rozpocząć bindowanie.

![Pozycja RX1 w trybie TD](../assets/Pictures/modelset_rf_td_bind_rx1.png)

![Oczekiwanie na odbiornik TD podczas bindowania](../assets/Pictures/modelset_rf_td_bind_wait.png)

4. Aparatura zacznie co kilka sekund odtwarzać komunikat głosowy o bindowaniu i wyświetli **Czekam na odpowiedź odbiornika...**.
5. Włącz odbiornik bez naciskania przycisku F/S.

![Testowy odbiornik SR10 na liście urządzeń podczas bindowania w trybie TD](../assets/Pictures/modelset_rf_td_bind_select.png)

Kadry bindowania pokazują testowy odbiornik SR10 z symulatora. Nazwa na aparaturze zależy od podłączonego odbiornika.

6. W oknie **Wybierz urządzenie** znajdź nazwę włączonego odbiornika i wybierz ją.

![Komunikat o pomyślnym bindowaniu TD](../assets/Pictures/modelset_rf_td_bind_ok.png)

Aparatura potwierdzi pomyślne bindowanie.

7. Wyłącz aparaturę i odbiornik.
8. Włącz aparaturę, a potem odbiornik. Jeśli na odbiorniku świeci zielona dioda, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać, dopóki nie wymienisz odbiornika lub modułu nadawczego.

Odbiornik będzie wykonywał polecenia z tej aparatury.

![Zbindowany testowy odbiornik SR10 w pozycji RX1](../assets/Pictures/modelset_rf_td_bound.png)

Nazwa odbiornika pojawi się w pozycji **RX1**. Bindowanie obejmuje jednocześnie tory 2,4 GHz i 900 MHz. Odbiornik jest gotowy do pracy.

W razie potrzeby powtórz procedurę dla **RX2** i **RX3**.

Zobacz również omówienie [RSSI](telemetry.md) w rozdziale **Telemetria**.

#### Opcje odbiornika {: #receiver-options_1 }

![Pozycja RX1 z testowym odbiornikiem SR10 przed otwarciem menu](../assets/Pictures/modelset_rf_td_bound.png)

Dotknij pozycji zbindowanego odbiornika, aby otworzyć jego menu.

![Menu odbiornika TD](../assets/Pictures/modelset_rf_td_rx_menu.png)

Wybierz **Opcje**.

Pierwsze dwa widoki ustawień TD pochodzą z odbiornika testowego SR10 w symulatorze. Pokazują wspólne ustawienia telemetrii i SBUS. Dodatkowe funkcje wyprowadzeń zależą od modelu odbiornika.

![Opcje odbiornika TD](../assets/Pictures/modelset_rf_td_rx_settings.png)

- **Telemetria** pozwala wyłączyć telemetrię wybranego odbiornika.
- **Telemetria 25mW** ogranicza moc telemetrii z typowych 100 mW do 25 mW. Może być przydatna, jeśli sygnał nadawany blisko serw zakłóca ich pracę.
- **Szybkie ramki PWM** ustawiają okres odświeżania wyjść PWM odbiornika na 7 ms zamiast standardowych 20 ms. Upewnij się, że serwa obsługują taki okres.

![Wybór trybu SBUS odbiornika TD](../assets/Pictures/modelset_rf_td_rx_sbus.png)

**SBUS** pozwala wybrać 16 lub 24 kanały. Aby użyć 24 kanałów, wszystkie podłączone urządzenia muszą obsługiwać **SBUS-24**. FrSky opracowało tę odmianę na podstawie protokołu SBUS-16 firmy Futaba.

![Przypisanie kanałów do Pin1–Pin3 w przykładzie TD](../assets/Pictures/modelset_rf_td_demo_pin_assignment.png)

![Opcje przypisania wyprowadzenia odbiornika](../assets/Pictures/modelset_rf_td_rx_pin1_options.png)

W pokazanym odbiorniku TD18R możesz przypisać kanały do wyprowadzeń albo wybrać dla wyjścia **S.Port**, **Wyjście SBUS** lub **FBUS** (dawniej F.Port2). W polu **Pin1** możesz też wybrać **Wejście SBUS**.

F.Port powstał we współpracy z zespołem Betaflight i łączy sygnały SBUS i S.Port. FBUS (F.Port2) dodatkowo pozwala jednemu urządzeniu nadrzędnemu komunikować się z kilkoma urządzeniami podrzędnymi na tej samej linii. Szczegóły protokołów podaje dokumentacja FrSky.

##### Rejestr lotu odbiornika {: #flight-data-record-receiver-black-box }

![Pozycja Rejestr lotu w menu odbiornika](../assets/Pictures/modelset_rf_td_fdr_menu.png)

**Rejestr lotu** zapisuje dane o stanie odbiornika.

![Rejestr resetów i zdarzeń odbiornika](../assets/Pictures/modelset_rf_td_fdr_events.png)

Widać tu m.in. reset po włączeniu, reset wyprowadzenia, wyniki wybudzania oraz dane o pracy mechanizmu watchdog, wykryciu zawieszenia i chwilowego spadku napięcia zasilania.

![Minimalne i maksymalne napięcie odbiorników](../assets/Pictures/modelset_rf_td_fdr_voltage.png)

To minimalne i maksymalne napięcia od chwili włączenia zasilania odbiornika 1 oraz odbiornika 2, jeśli jest obecny.

Ilustracje zakresów RSSI, VFR, napięcia ADC i prądu w trybach TD i TW pokazują przykładowe dane z symulatora.

![Minimalne i maksymalne poziomy RSSI oraz VFR dla 2,4 GHz](../assets/Pictures/modelset_rf_td_fdr_24g.png)

To minimalne i maksymalne wartości RSSI oraz VFR (odsetka poprawnych ramek) dla toru 2,4 GHz od chwili włączenia.

![Minimalne i maksymalne poziomy RSSI oraz VFR dla 900 MHz](../assets/Pictures/modelset_rf_td_fdr_900m.png)

To minimalne i maksymalne wartości RSSI i VFR dla toru 900 MHz od chwili włączenia.

![Wartości wejścia analogowego i prądu odbiornika w rejestrze](../assets/Pictures/modelset_rf_td_fdr_analog.png)

To minimalne i maksymalne wartości wejścia analogowego **AIN** oraz prądu płytki odbiornika od chwili włączenia.

##### Zapis do pliku {: #save-to-file }

![Potwierdzenie zapisu rejestru lotu](../assets/Pictures/modelset_rf_td_fdr_save.png)

![Zapisany rejestr lotu CSV zaznaczony w Menedżerze plików](../assets/Pictures/modelset_rf_td_fdr_csv.png)

Wybierz **Zapisz do pliku**, aby zapisać dane jako plik CSV w folderze `logs`. Plik można odczytać w edytorze tekstu lub w arkuszu, np. w LibreOffice.

##### Odświeżenie danych {: #update }

Dotknij przycisku aktualizacji, aby odświeżyć dane w rejestrze lotu.

![Opcja udostępniania odbiornika Tandem](../assets/Pictures/modelset_rf_td_rx_share.png)

Opcja **Udostępnij** pozwala przekazać odbiornik innej aparaturze Tandem, która ma inne **ID rejestracyjne właściciela**. Po wybraniu opcji zielona dioda odbiornika zgaśnie.

Na aparaturze docelowej B otwórz **System RF**, wybierz pozycję odbiornika i uruchom **Bindowanie**. Aparatura B pominie rejestrację, ponieważ przejmie identyfikator właściciela z aparatury A. Wybierz nazwę odbiornika. Po zbindowaniu jego zielona dioda się zaświeci.

Po pojawieniu się komunikatu **Bindowanie OK** dotknij **OK**. Odbiornik pozostanie zbindowany z aparaturą B do następnej zmiany.

Aby zakończyć udostępnianie, naciśnij przycisk powrotu na aparaturze A. Odbiornik możesz ponownie zbindować z aparaturą A.

Jeżeli wszystkie aparatury mają to samo **ID rejestracyjne właściciela**, wystarczy na docelowej aparaturze uruchomić bindowanie, włączyć odbiornik i wybrać jego nazwę. Przy przenoszeniu odbiornika do innej aparatury postępuj tak samo. Przy kopiowaniu modeli zachowuj numery odbiorników.

![Reset bindowania odbiornika Tandem](../assets/Pictures/modelset_rf_td_rx_reset_bind.png)

Aby cofnąć udostępnienie i przywrócić bindowanie, wybierz **Zresetuj bindowanie**, a następnie wyłącz i włącz odbiornik.

##### Reset fabryczny {: #factory-reset_1 }

Wybierz **Reset**, aby przywrócić ustawienia fabryczne odbiornika i usunąć UID. Odbiornik przestanie być zarejestrowany w X20.

#### Opcje odbiornika przy wyłączonym zasilaniu {: #receiver-options-with-rx-powered-off_1 }

![Polecenie Zresetuj bindowanie w menu RX1 po zaniku telemetrii](../assets/Pictures/modelset_rf_access_rx_offline_reset.png)

Przy wyłączonym odbiorniku dotknij **RX1**, **RX2** lub **RX3**, aby otworzyć jego menu.

- Po wybraniu **Opcje** aparatura spróbuje się połączyć i będzie czekać na odbiornik.
- Opcja **Bindowanie** pozwala np. ponownie zbindować odbiornik używany wcześniej z inną aparaturą.
- Wybierz **Zresetuj bindowanie** i potwierdź, aby usunąć powiązanie odbiornika z aparaturą.

### Failsafe {: #failsafe_2 }

![Ustawienia Failsafe w trybie TD](../assets/Pictures/modelset_rf_td_failsafe.png)

Failsafe określa zachowanie odbiornika po utracie sygnału nadajnika. Nadajnik wysyła ustawienia mniej więcej co 10 s. Odbiorniki TD, TW, AP i AP Plus je zapisują, dzięki czemu ustawienia są dostępne od razu po ponownym uruchomieniu odbiornika. Po aktualizacji wprowadzającej tę funkcję ustaw Failsafe od nowa i sprawdź jego działanie.

Dotknij pola wyboru **Failsafe**, aby wyświetlić tryby.

![Lista trybów Failsafe w trybie TD](../assets/Pictures/modelset_rf_td_failsafe_modes.png)

#### Utrzymuj {: #hold_1 }

Odbiornik zachowuje ostatnie odebrane położenia.

#### Użytkownika {: #custom_1 }

![Ustawienia Failsafe poszczególnych kanałów w trybie TD](../assets/Pictures/modelset_rf_td_failsafe_custom.png)

Możesz ustawić położenie każdego kanału osobno. Dla kanału wybierz **Nie ustawiono**, **Utrzymuj**, **Użytkownika** lub **Brak impulsów**. Po wybraniu opcji **Użytkownika** zapisz aktualną wartość ikoną ze strzałką lub dotknij pola i wpisz własną wartość.

#### Brak impulsów {: #no-pulses_1 }

Odbiornik przestaje wysyłać impulsy sterujące. Ta opcja służy np. do współpracy z kontrolerem lotu, który po utracie sygnału uruchamia powrót z użyciem GPS.

#### Odbiornik {: #receiver_1 }

W odbiornikach serii X i nowszych opcja **Odbiornik** pozwala skonfigurować Failsafe bezpośrednio w odbiorniku.

**Uwaga.** Sprawdź dokładnie wybrane ustawienia Failsafe, szczególnie kanały sterujące żyroskopem w odbiorniku ze stabilizacją.

### Sprawdzenie zasięgu {: #range-check_2 }

Przeprowadź próbę zasięgu na lotnisku, gdy model jest gotowy do lotu.

![Rozpoczęcie próby zasięgu w trybie TD](../assets/Pictures/modelset_rf_td_range_start.png)

Wybierz **Sprawdzenie zasięgu**.

![Wyniki próby zasięgu w trybie TD](../assets/Pictures/modelset_rf_td_range_result.png)

Aparatura odtwarza komunikat głosowy co kilka sekund i pokazuje numer odbiornika oraz wartości VFR i RSSI. Na czas próby moc nadawcza jest obniżana.

Według FrSky moc podczas próby to 0,1 mW (−10 dBm). W normalnym trybie producent podaje +18 dBm mocy i dodatkowe 2 dB zysku anteny, co razem odpowiada +20 dBm po uwzględnieniu anteny.

W idealnych warunkach, przy aparaturze i odbiorniku na wysokości 1 m nad ziemią, alarm krytyczny powinien pojawić się dopiero po oddaleniu ich od siebie o około 30 m.

W TD na każdym z torów, 2,4 GHz i 900 MHz, dane do próby w danej chwili pochodzą z jednego odbiornika. Gdy odbiorniki pracujące na 2,4 GHz są zbindowane w pozycjach **RX1**, **RX2** i **RX3**, czujnik **RX** pokazuje, który aktualnie wysyła VFR i RSSI. Po wyłączeniu czynnego odbiornika telemetrię przejmie następny w kolejności 0, 1, 2. Aby sprawdzić każdy z trzech odbiorników, wyłącz pozostałe.

| Wartość czujnika RX | Odbiornik |
| --- | --- |
| 0 | RX1 |
| 1 | RX2 |
| 2 | RX3 |

Zobacz też omówienie [VFR i RSSI](telemetry.md) w rozdziale **Telemetria**.

## Wewnętrzny moduł TD-ISRM Pro (X20 Pro/R/RS) {: #internal-module-td-isrm-pro-x20-prorrs }

Informacje o module TD-ISRM znajdziesz w sekcji [Wewnętrzny moduł TD-ISRM](#internal-module-td-isrm-x18-and-x20shd).

### Przegląd {: #overview_1 }

Moduł TD-ISRM Pro zapewnia redundancję trzech torów radiowych. Korzysta z FSK i LoRa w paśmie 2,4 GHz oraz z LoRa w paśmie 900 MHz.

#### FSK {: #fsk }

FSK to odmiana modulacji częstotliwości (FM). Wartości sygnału modulującego są dyskretne i przełączają częstotliwość nadawania między ustalonymi wartościami. Gdy przesyłane są tylko dwie wartości, częstotliwości nazywa się niekiedy *mark* i *space*.

#### LoRa {: #lora }

LoRa to technika modulacji radiowej wywodząca się z CSS (*Chirp Spread Spectrum*). Koduje informacje za pomocą impulsów o zmiennej częstotliwości. Transmisja z modulacją LoRa jest odporna na zakłócenia i pozwala odbierać dane z dużych odległości.

Na płytce ISRM są trzy osobno ekranowane sekcje radiowe.

- **TWIN** obsługuje FSK i LoRa w paśmie 2,4 GHz.
- Sekcja **ACCESS 2,4 GHz** obsługuje ACCESS i ACCST D16. Korzysta z niej również Tandem.
- Sekcja **ACCESS 900 MHz** obsługuje Tandem oraz umożliwia użycie dodatkowego odbiornika jako zapasowego.

Trzy sekcje umożliwiają różne konfiguracje modułu.

**Uwaga.** **900M** to ogólne oznaczenie pasma. Częstotliwość zależy od wariantu regionalnego. FrSky określa ją jako 915 MHz dla FCC i 868 MHz dla LBT.

#### Tryby TD-ISRM Pro {: #td-isrm-pro-modes }

##### ACCESS/ACCST D16 {: #accessaccst-d16 }

W trybie ACCESS tory 2,4 GHz i 900 MHz mają wspólne ustawienia. Możesz zarejestrować i zbindować trzy odbiorniki pracujące w paśmie 2,4 GHz, trzy odbiorniki pasma 900 MHz albo odbiorniki obu pasm, łącznie maksymalnie trzy.

Gdy korzystasz z odbiorników w obu pasmach, telemetria obu łączy działa równocześnie. Czujniki w menu **Telemetria** są oznaczone jako **2.4G** lub **900M**. Pasmo 2,4 GHz obsługuje 24 kanały, a pasmo 900 MHz 16 kanałów.

ACCST D16 pozwala użyć zapasowego odbiornika w paśmie 900 MHz. Zobacz [Ustawienia ACCESS/ACCST D16](#accessaccst-d16_1).

##### TD Tandem 2.4G/900M {: #td-tandem-dual-band-24g900m }

W trybie TD moduł korzysta z łączy 2,4 GHz i 900 MHz, aby zapewnić małe opóźnienie i duży zasięg. Obsługuje do trzech odbiorników Tandem i po 24 kanały w każdym paśmie.

Ustawienia są podobne do tych w aparaturze X20. Zobacz [Typ TD](#type-td-mode).

##### TW 2.4G TWIN/900M {: #tw-24g-twin900m }

Tryb TW korzysta z jednego toru FSK i jednego toru LoRa w paśmie 2,4 GHz. Obsługuje do trzech odbiorników TWIN. Przez złącza **SBUS IN/OUT** można dołączyć zapasowy odbiornik 900 MHz, aby zwiększyć niezawodność połączenia, szczególnie na większych odległościach.

Zobacz [Tryb TW](#tw-mode).

##### TD-Pro {: #td-pro }

Tryb przeznaczony dla odbiorników FrSky TD-Pro, które w źródle opisano jako przyszłe modele.

Źródło telemetryczne **RX** zwraca numer odbiornika, który aktualnie wysyła telemetrię. Możesz go używać tak jak innych czujników, np. do wyświetlania na bieżąco, w przełącznikach logicznych, funkcjach specjalnych i logach.

Poniżej opisano konfigurację poszczególnych trybów.

### ACCESS/ACCST D16 {: #accessaccst-d16_1 }

W trybie ACCESS/ACCST D16 tory 2,4 GHz i 900 MHz mogą działać wspólnie i korzystać z jednego zestawu ustawień.

#### ACCESS 2,4 GHz z opcjonalnym odbiornikiem zapasowym 900 MHz {: #access-24g-with-a-900m-receiver-option-for-redundancy }

![Konfiguracja ACCESS w module TD-ISRM Pro](../assets/Pictures/modelset_rf_isrmpro_access.png)

Tryb działa podobnie jak ACCESS w X20. Można zbindować do trzech odbiorników ACCESS, w tym odbiorniki pracujące w paśmie 900 MHz. Zobacz [Typ ACCESS w X20](#type-access).

#### ACCST D16 z opcjonalnym odbiornikiem zapasowym 900 MHz {: #accst-d16-with-a-900m-receiver-option-for-redundancy }

![Konfiguracja ACCST D16 w module TD-ISRM Pro](../assets/Pictures/modelset_rf_isrmpro_d16.png)

Ten tryb jest dostępny w X20 Pro. Możesz połączyć odbiornik ACCST D16 z odbiornikiem zapasowym 900 MHz.

##### ID modelu {: #model-id_3 }

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ funkcja **Model Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Po bindowaniu odbiornik odpowiada tylko dla przekazanego mu identyfikatora. Możesz go zmienić ręcznie.

##### Zakres kanałów {: #channel-range_3 }

To ustawienie określa, które kanały aparatura wysyła drogą radiową. W trybie D16 można przesyłać osiem kanałów z okresem 9 ms lub 16 kanałów z okresem 18 ms.

Częstotliwość aktualizacji wyjść PWM zależy od odbiornika. Sposób wyboru trybu HS (szybkich ramek PWM 9 ms) znajdziesz w instrukcji odbiornika ACCST. Upewnij się, że serwa obsługują taki okres.

##### Tryb wyczynowy {: #racing-mode_2 }

ACCST nie obsługuje trybu wyczynowego.

##### 2.4G FSK {: #24g-fsk }

Możesz włączyć lub wyłączyć tor RF 2,4 GHz.

##### Protokół {: #protocol }

Wybierz **ACCST D16**.

##### Bindowanie {: #bind_3 }

![Przycisk Bindowanie przy aktywnym torze zapasowym 900M](../assets/Pictures/modelset_rf_isrmpro_d16_bind.png)

Na ilustracji tor 900 MHz jest włączony.

1. Wybierz **Bindowanie**. Aparatura potwierdzi tryb bindowania komunikatem głosowym powtarzanym co kilka sekund.

![Wybór grupy kanałów i telemetrii w ACCST D16](../assets/Pictures/modelset_rf_isrmpro_d16_bind_options.png)

W D16 otwiera się menu trybu pracy odbiornika. Cztery opcje łączą włączoną lub wyłączoną telemetrię z zakresem kanałów 1–8 lub 9–16. Przydaje się to przy odbiorniku zapasowym albo przy podłączaniu więcej niż ośmiu serw do dwóch odbiorników.

![Oczekiwanie na odbiornik ACCST D16](../assets/Pictures/modelset_rf_isrmpro_d16_bind_wait.png)

2. Włącz odbiornik w trybie bindowania. Postępuj według jego instrukcji. Zwykle trzeba przytrzymać przycisk Failsafe podczas włączania zasilania.
3. Zaświecą się czerwona i zielona dioda. Po zakończeniu bindowania zielona zgaśnie, a czerwona zacznie migać.
4. Dotknij **OK** na aparaturze. Wyłącz i ponownie włącz odbiornik.
5. Jeśli zielona dioda świeci, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać, dopóki nie wymienisz odbiornika lub modułu nadawczego. Odbiornik będzie wykonywał polecenia z tej aparatury.

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

##### Antena {: #antenna }

Wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT2. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.

##### Moc {: #power }

Możesz wybrać moc nadawania w zakresie od 25 do 100 mW.

##### Dodawanie zapasowego odbiornika 900 MHz {: #adding-a-redundant-900m-receiver }

Mechanizm redundancji FrSky porównuje każdą ramkę sterowania. Jeśli obie ramki są poprawne, główny odbiornik wybiera poprawną ramkę odebraną własnym torem. W razie potrzeby może przełączyć się na tor zapasowy przy każdej ramce. Oba tory pozostają aktywne.

##### 900M {: #900m_2 }

![Ustawienia toru 900 MHz dla odbiornika zapasowego](../assets/Pictures/modelset_rf_isrmpro_900m.png)

Połącz **SBUS OUT** odbiornika zapasowego z **SBUS IN** odbiornika głównego. Sprawdź, czy tor RF 900 MHz jest włączony.

##### Moc {: #power_1 }

W wariancie FCC możesz ustawić 10, 25, 100, 200 lub 500 mW albo wybrać tryb adaptacyjny 10 mW–1 W. W wariancie LBT dostępne jest 25 mW z telemetrią przez tor 868 MHz albo 200 lub 500 mW z telemetrią przez tor 2,4 GHz.

##### Rejestruj {: #register_2 }

![Przycisk rejestrowania odbiornika zapasowego](../assets/Pictures/modelset_rf_isrmpro_900m_register.png)

Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dalsze kroki są takie same jak przy [rejestracji odbiornika ACCESS](#register).

Wyłącz odbiorniki.

##### Bindowanie {: #bind_4 }

![Opcja bindowania odbiornika zapasowego 900 MHz](../assets/Pictures/modelset_rf_isrmpro_900m_bind.png)

Wybierz **Bindowanie** odbiornika 900 MHz.

![Oczekiwanie na odbiornik 900 MHz](../assets/Pictures/modelset_rf_isrmpro_900m_bind_wait.png)

Aparatura odtworzy komunikat głosowy co kilka sekund i wyświetli **Czekam na odpowiedź odbiornika...**.

Włącz odbiorniki.

![Wybór odbiornika R9](../assets/Pictures/modelset_rf_isrmpro_900m_bind_select.png)

Wybierz zapasowy odbiornik R9.

![Potwierdzenie bindowania odbiornika R9](../assets/Pictures/modelset_rf_isrmpro_900m_bind_ok.png)

Dotknij **OK**. Jeśli zielona dioda odbiornika zapasowego świeci, odbiornik został zbindowany.

![Odbiornik zapasowy na liście](../assets/Pictures/modelset_rf_isrmpro_900m_bound.png)

Nazwa odbiornika zapasowego pojawi się na liście.

##### Opcje odbiornika {: #receiver-options_2 }

Opcje są podobne do opisanych w sekcji [Opcje odbiornika ACCESS](#receiver-options).

##### Reset fabryczny {: #factory-reset_2 }

Wybierz **Reset**, aby przywrócić ustawienia fabryczne i usunąć UID. Odbiornik przestanie być zarejestrowany.

#### Failsafe {: #failsafe_3 }

Opcje są podobne do opisanych w sekcji [Failsafe dla ACCESS](#failsafe).

#### Sprawdzenie zasięgu {: #range-check_3 }

Opcje są podobne do opisanych w sekcji [Sprawdzenie zasięgu dla ACCESS](#range-check).

#### Sam tryb ACCST D16 {: #accst-d16-only }

![ACCST D16 z wyłączonym torem 900 MHz](../assets/Pictures/modelset_rf_isrmpro_d16_only.png)

Po wyłączeniu toru 900 MHz pozostanie aktywny tylko tryb ACCST D16.

##### ID modelu {: #model-id_4 }

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ funkcja **Model Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Po bindowaniu odbiornik odpowiada tylko dla przekazanego mu identyfikatora. Możesz go zmienić ręcznie.

##### Zakres kanałów {: #channel-range_4 }

W tym polu wybierasz, które kanały aparatura wysyła drogą radiową. W trybie D16 można przesyłać osiem kanałów z okresem 9 ms lub 16 kanałów z okresem 18 ms.

Częstotliwość aktualizacji wyjść PWM zależy od odbiornika. Sposób wyboru trybu HS (szybkich ramek PWM 9 ms) znajdziesz w instrukcji odbiornika ACCST. Upewnij się, że serwa obsługują taki okres.

##### Tryb wyczynowy {: #racing-mode_3 }

ACCST nie obsługuje trybu wyczynowego.

##### 2.4G FSK {: #24g-fsk_1 }

Włącz tor RF 2,4 GHz.

##### Protokół {: #protocol_1 }

Wybierz **ACCST D16**.

##### Antena {: #antenna_1 }

Wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT2. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.

##### 900M {: #900m_3 }

Wewnętrzny tor RF 900 MHz jest wyłączony.

##### Failsafe {: #failsafe_4 }

Opcje są podobne do opisanych w sekcji [Failsafe dla ACCESS](#failsafe).

##### Akcje {: #actions }

##### Bindowanie {: #bind_5 }

![Przycisk Bindowanie w konfiguracji ACCST D16](../assets/Pictures/modelset_rf_isrmpro_d16_only_bind.png)

1. Wybierz **Bindowanie**. Aparatura potwierdzi tryb bindowania komunikatem głosowym powtarzanym co kilka sekund.

![Wybór grupy kanałów i telemetrii](../assets/Pictures/modelset_rf_isrmpro_d16_only_options.png)

W D16 otwiera się menu trybu pracy odbiornika. Cztery opcje łączą włączoną lub wyłączoną telemetrię z zakresem kanałów 1–8 lub 9–16. Przydaje się to przy odbiorniku zapasowym albo przy podłączaniu więcej niż ośmiu serw do dwóch odbiorników.

![Oczekiwanie na odbiornik podczas bindowania D16](../assets/Pictures/modelset_rf_isrmpro_d16_only_wait.png)

2. Włącz odbiornik w trybie bindowania. Postępuj według jego instrukcji. Zwykle trzeba przytrzymać przycisk Failsafe podczas włączania zasilania.
3. Zaświecą się czerwona i zielona dioda. Po zakończeniu bindowania zielona zgaśnie, a czerwona zacznie migać.
4. Dotknij **OK** na aparaturze. Wyłącz i ponownie włącz odbiornik.
5. Jeśli zielona dioda świeci, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać, dopóki nie wymienisz odbiornika lub modułu nadawczego. Odbiornik będzie wykonywał polecenia z tej aparatury.

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

##### Sprawdzenie zasięgu {: #range-check_4 }

![Opcja Sprawdzenie zasięgu w trybie ACCST D16](../assets/Pictures/modelset_rf_isrmpro_d16_range_start.png)

Wybierz **Sprawdzenie zasięgu**.

![Odczyt VFR i RSSI w trakcie próby zasięgu](../assets/Pictures/modelset_rf_isrmpro_d16_range_result.png)

Aparatura odtwarza komunikat głosowy co kilka sekund. W oknie pokazuje numer odbiornika oraz wartości VFR i RSSI. Na czas próby moc nadawcza jest obniżana. W idealnych warunkach, przy aparaturze i odbiorniku na wysokości 1 m nad ziemią, alarm krytyczny powinien pojawić się dopiero po oddaleniu ich od siebie o około 30 m.

Zobacz też omówienie [VFR i RSSI](telemetry.md) w rozdziale **Telemetria**.

### Tryb TW {: #tw-mode }

W trybie TW jeden tor FSK i jeden tor LoRa pracują w paśmie 2,4 GHz i obsługują do trzech odbiorników TWIN. Przez złącza **SBUS IN/OUT** możesz dołączyć zapasowy odbiornik 900 MHz.

Możesz zarejestrować i zbindować trzy odbiorniki TW, trzy odbiorniki pasma 900 MHz albo odbiorniki obu typów, łącznie maksymalnie trzy.

Gdy korzystasz z odbiorników w obu pasmach, telemetria obu łączy działa równocześnie. Czujniki w menu **Telemetria** są oznaczone jako **2.4G** lub **900M**. Pasmo 2,4 GHz obsługuje 24 kanały, a pasmo 900 MHz 16 kanałów.

Niżej opisano ustawienia poszczególnych torów.

![Ustawienia modułu TD-ISRM Pro w trybie TW](../assets/Pictures/modelset_rf_isrmpro_tw.png)

### Typ {: #type_1 }

To ustawienie określa tryb transmisji wewnętrznego modułu RF. Wybierz tryb obsługiwany przez odbiornik. Po każdej zmianie trybu sprawdź uważnie działanie modelu, zwłaszcza **Failsafe**, i działanie wszystkich kanałów odbiornika.

### Typ TW {: #type-tw-mode }

![Wybór trybu TW w ustawieniach RF](../assets/Pictures/modelset_rf_tw_select.png)

Połączenie odbiornika z aparaturą ma dwa etapy. Najpierw rejestrujesz odbiornik w każdej aparaturze, z którą będzie używany. Każdą parę rejestrujesz raz. Potem odbiornik można zbindować lub ponownie zbindować z dowolną z tych aparatur bezprzewodowo, bez użycia przycisku na odbiorniku.

![Ustawienia modułu po wybraniu trybu TW](../assets/Pictures/modelset_rf_isrmpro_tw.png)

Po wybraniu trybu TW skonfiguruj poniższe ustawienia.

#### ID modelu {: #model-id_5 }

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ funkcja **Smart Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Odbiornik po zbindowaniu odpowiada tylko dla przekazanego mu identyfikatora.

Identyfikator można zmienić ręcznie w zakresie od 00 do 63. Wartość domyślna to 1. Identyfikator zmienia się także po sklonowaniu modelu.

#### Zakres kanałów {: #channel-range_5 }

TW obsługuje do 24 kanałów. Typowo wybierasz zakres 1–8, 1–16 lub 1–24. Domyślne ustawienie to 1–16. Zakres odbieranych kanałów ustawiasz osobno w opcjach każdego odbiornika.

Liczba wysyłanych kanałów wpływa na okres aktualizacji. Aparatura przesyła osiem kanałów co 7 ms, a przy większej liczbie kanałów przesyła kolejne grupy na zmianę.

| Zakres kanałów | Czas między aktualizacjami | Uwagi |
| --- | --- | --- |
| 1–24 | 21 ms | Kolejno grupy 1–8, 9–16 i 17–24 |
| 1–16 | 14 ms | Naprzemiennie grupy 1–8 i 9–16 |
| 1–8 | 7 ms | Kanały 1–8 |
| Tryb wyczynowy | 4 ms | Tylko serwa cyfrowe |

#### Tryb wyczynowy {: #racing-mode_4 }

**Tryb wyczynowy** zapewnia okres aktualizacji 4 ms z odbiornikami, które go obsługują, np. TW MX.

Przy zakresie kanałów 1–8 możesz wybrać źródło, np. przełącznik, które włącza ten tryb. Po zbindowaniu odbiornika i włączeniu trybu wyłącz i ponownie włącz odbiornik.

![Wybór ustawień torów RF w trybie TW](../assets/Pictures/modelset_rf_tw_racing_mode.png)

#### 2.4G FSK {: #24g-fsk_2 }

Możesz włączyć lub wyłączyć tor FSK 2,4 GHz wewnętrznego modułu RF.

##### Antena {: #antenna_2 }

Wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT2. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.

#### 900M {: #900m_4 }

Możesz włączyć lub wyłączyć tor 900 MHz wewnętrznego modułu RF.

##### Antena {: #antenna_3 }

Tor 900 MHz korzysta tylko z anteny wewnętrznej.

W wariancie FCC możesz ustawić 10, 25, 100, 200 lub 500 mW albo wybrać tryb adaptacyjny 100 mW–1 W. W wariancie LBT dostępne jest 25 mW z telemetrią przez tor 868 MHz albo 200 lub 500 mW z telemetrią przez tor 2,4 GHz.

#### 2.4G LoRa {: #24g-lora }

Możesz włączyć lub wyłączyć tor LoRa 2,4 GHz wewnętrznego modułu RF.

##### Antena {: #antenna_4 }

Wybierz antenę wewnętrzną lub zewnętrzną na złączu ANT1. Przed wybraniem anteny zewnętrznej upewnij się, że jest podłączona. ETHOS zapisuje wybór osobno dla każdego modelu i przywraca go po zmianie modelu.

##### Moc {: #power_2 }

Możesz wybrać moc nadawania w zakresie od 25 do 100 mW.

Tory FSK 2,4 GHz, LoRa 2,4 GHz i 900 MHz mają wspólny zestaw ustawień. Możesz używać odbiorników TW i 900 MHz w dowolnej kombinacji, łącznie maksymalnie trzech.

#### Etap pierwszy. Rejestracja {: #phase-one-registration_2 }

#### Rejestruj {: #register_3 }

![Przycisk Rejestruj w ustawieniach TW](../assets/Pictures/modelset_rf_tw_register.png)

1. Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dla zarejestrowanego odbiornika przejdź do [Bindowania w trybie TW](#bind_6).

![Oczekiwanie na odbiornik TW podczas rejestracji](../assets/Pictures/modelset_rf_tw_register_wait.png)

Aparatura wyświetli **Czekam na odpowiedź odbiornika...** i będzie odtwarzać powtarzający się komunikat głosowy o rejestracji.

2. Przytrzymaj przycisk bindowania odbiornika, włącz jego zasilanie i zaczekaj, aż zaświecą się czerwona i zielona dioda.

![Formularz rejestracji wewnętrznego modułu TW po wykryciu testowego odbiornika Archer](../assets/Pictures/modelset_rf_tw_register_connected.png)

W tym przykładzie **Archer** to nazwa odbiornika zgłoszona przez symulator.

Pojawi się komunikat **Odbiornik połączony**, a pole **Nazwa RX** zostanie uzupełnione automatycznie.

3. Sprawdź ustawienia **ID rejestracyjne**, **Nazwa RX** i **UID**.

    - **ID rejestracyjne** identyfikuje właściciela lub aparaturę. Powinno być unikalne dla Twojej aparatury i wspólne dla pozostałych aparatur, z którymi korzystasz ze **Smart Share**. ETHOS wstawia domyślnie [ID rejestracyjne właściciela](#owner-registration-id), ale można je tutaj zmienić. Przy tym samym identyfikatorze i numerze odbiornika dla modelu możesz przełączać odbiornik między aparaturami przez bindowanie po włączeniu zasilania odbiornika.
    - **Nazwa RX** jest wypełniana automatycznie. Możesz ją zmienić, np. aby przy późniejszym bindowaniu rozpoznać, że RX4R1 obsługuje kanały 1–8, RX4R2 kanały 9–16, a RX4R3 kanały 17–24.
    - **UID** rozróżnia kilka odbiorników w jednym modelu. Dla jednego możesz pozostawić wartość domyślną 0. Przy kilku ustaw różne wartości, zwykle 0 dla kanałów 1–8, 1 dla kanałów 9–16 i 2 dla kanałów 17–24. UID nie da się odczytać z odbiornika, więc warto oznaczyć go na obudowie.

4. Wybierz **Rejestruj**. W oknie **Rejestracja OK** dotknij **OK**.

![Potwierdzenie pomyślnej rejestracji odbiornika TW](../assets/Pictures/modelset_rf_tw_register_ok.png)

5. Wyłącz odbiornik. Po zarejestrowaniu odbiornik jest gotowy do zbindowania z aparaturą.

#### Etap drugi. Bindowanie i opcje modułu {: #phase-two-binding-and-module-options_2 }

#### Bindowanie {: #bind_6 }

![Pozycja RX1 z opcją Bindowanie w trybie TW](../assets/Pictures/modelset_rf_tw_bind_rx1.png)

Bindowanie łączy odbiornik z jedną z aparatur, w których został zarejestrowany. Pozostanie z nią połączony, dopóki nie zbindowasz go z inną. Przed lotem wykonaj test zasięgu.

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

1. Wyłącz zasilanie odbiornika.
2. Upewnij się, że wybrano tryb TW.

![Wybór funkcji bindowania w pozycji RX1](../assets/Pictures/modelset_rf_tw_bind_rx1.png)

3. Wybierz **RX1**, a z menu wybierz **Bindowanie**. Aparatura zacznie co kilka sekund odtwarzać komunikat głosowy i wyświetli **Czekam na odpowiedź odbiornika...**.

![Oczekiwanie na odbiornik TW podczas bindowania](../assets/Pictures/modelset_rf_tw_bind_wait.png)

4. Włącz odbiornik bez naciskania przycisku F/S. W oknie **Wybierz urządzenie** pojawi się nazwa włączonego odbiornika.

![Testowy odbiornik SR10 zaznaczony na liście podczas bindowania w trybie TW](../assets/Pictures/modelset_rf_tw_bind_select.png)

Kadry bindowania wewnętrznego modułu TW pokazują testowy odbiornik SR10 z symulatora. Nazwa na aparaturze zależy od podłączonego odbiornika.

5. Wybierz nazwę odbiornika.

![Potwierdzenie bindowania odbiornika TW](../assets/Pictures/modelset_rf_tw_bind_ok.png)

Aparatura potwierdzi pomyślne bindowanie.

6. Wyłącz aparaturę i odbiornik.
7. Włącz aparaturę, a potem odbiornik. Jeśli na odbiorniku świeci niebieska dioda, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać, dopóki nie wymienisz odbiornika lub modułu nadawczego.

Odbiornik będzie wykonywał polecenia z tej aparatury. Jego nazwa pojawi się obok **RX1**.

![Zbindowany testowy odbiornik SR10 w pozycji RX1 modułu TW](../assets/Pictures/modelset_rf_tw_bound.png)

Odbiornik jest gotowy do pracy. W razie potrzeby powtórz procedurę dla **RX2** i **RX3**.

Zobacz również omówienie [RSSI](telemetry.md) w rozdziale **Telemetria**.

#### Opcje odbiornika {: #receiver-options_3 }

![Pozycja RX1 z testowym odbiornikiem SR10 przed otwarciem menu modułu TW](../assets/Pictures/modelset_rf_tw_bound.png)

Dotknij **RX1**, **RX2** lub **RX3**, aby otworzyć menu odbiornika.

![Menu wybranego odbiornika TW](../assets/Pictures/modelset_rf_tw_rx_menu.png)

Wybierz **Opcje**.

![Opcje odbiornika TW](../assets/Pictures/modelset_rf_tw_rx_settings.png)

![Przypisanie kanałów do Pin1–Pin3 w przykładzie TW](../assets/Pictures/modelset_rf_tw_demo_pin_assignment.png)

Te dwa kadry pochodzą z odbiornika testowego SR10 w symulatorze w trybie TW. Pokazują wspólne ustawienia telemetrii, PWM i SBUS oraz przykładowe przypisania kanałów. Lista opcji portu i wyprowadzeń zależy od modelu odbiornika.

- **Telemetria** pozwala wyłączyć telemetrię wybranego odbiornika.
- **Telemetria 25mW** ogranicza moc telemetrii z typowych 100 mW do 25 mW. Może pomóc, jeśli sygnał nadawany blisko serw zakłóca ich pracę.
- **Szybkie ramki PWM** ustawiają okres odświeżania wyjść PWM odbiornika na 7 ms zamiast standardowych 18 ms. Upewnij się, że serwa obsługują taki okres. Niezależnie od tego nadajnik aktualizuje kanały zgodnie z ustawieniem [Zakres kanałów](#channel-range_5).

![Wybór trybu SBUS w ustawieniach odbiornika TW](../assets/Pictures/modelset_rf_tw_rx_sbus.png)

W ustawieniu **SBUS** możesz wybrać 16 lub 24 kanały. Aby użyć 24 kanałów, wszystkie podłączone urządzenia muszą obsługiwać **SBUS-24**. FrSky opracowało tę odmianę na podstawie protokołu SBUS-16 firmy Futaba.

W opcjach odbiornika możesz też zmieniać przypisanie kanałów do jego wyprowadzeń.

![Przypisywanie funkcji do wyprowadzenia odbiornika TW](../assets/Pictures/modelset_rf_tw_rx_pin12_options.png)

W pokazanym odbiorniku TWSR12 możesz zmienić przypisanie kanałów do wyprowadzeń 1–12 albo wybrać **S.Port**, **Wyjście SBUS** lub **FBUS** (dawniej F.Port2).

F.Port powstał we współpracy z zespołem Betaflight i łączy sygnały SBUS i S.Port. FBUS (F.Port2) dodatkowo pozwala jednemu urządzeniu nadrzędnemu komunikować się z kilkoma urządzeniami podrzędnymi na tej samej linii. Szczegóły protokołów podaje dokumentacja FrSky.

![Pierwsze wyprowadzenie skonfigurowane jako Wejście SBUS](../assets/Pictures/modelset_rf_tw_rx_pin1_sbus_in.png)

W polu **Pin1** możesz też wybrać **Wejście SBUS**. W przykładzie kolejne kanały przesunięto o jedno wyprowadzenie. Kanał 1, czyli pierwsza lotka, jest przypisany do wyprowadzenia 2.

##### Rejestr lotu odbiornika {: #flight-data-record-receiver-black-box_1 }

![Pozycja Rejestr lotu w menu odbiornika TW](../assets/Pictures/modelset_rf_tw_fdr_menu.png)

![Rejestr resetów i zdarzeń odbiornika TW](../assets/Pictures/modelset_rf_tw_fdr_events.png)

**Rejestr lotu** zapisuje dane o stanie odbiornika, m.in. reset po włączeniu, reset wyprowadzeń i wyniki wybudzania oraz dane o pracy mechanizmu watchdog, wykryciu zawieszenia i chwilowego spadku napięcia zasilania.

![Minimalne i maksymalne napięcie odbiorników](../assets/Pictures/modelset_rf_tw_fdr_voltage.png)

To minimalne i maksymalne napięcia od chwili włączenia zasilania odbiornika 1 oraz odbiornika 2, jeśli jest obecny.

![Wartości RSSI i VFR w torze 2,4 GHz](../assets/Pictures/modelset_rf_tw_fdr_24g.png)

To minimalne i maksymalne poziomy RSSI oraz VFR dla toru 2,4 GHz od chwili włączenia.

![Wartości RSSI i VFR w torze 900 MHz](../assets/Pictures/modelset_rf_tw_fdr_900m.png)

To minimalne i maksymalne poziomy RSSI oraz VFR dla toru 900 MHz od chwili włączenia.

![Wartości wejścia analogowego i prądu odbiornika](../assets/Pictures/modelset_rf_tw_fdr_analog.png)

To minimalne i maksymalne wartości wejścia analogowego **AIN** oraz prądu płytki odbiornika od chwili włączenia.

##### Zapis do pliku {: #save-to-file_1 }

![Potwierdzenie zapisu rejestru lotu](../assets/Pictures/modelset_rf_tw_fdr_save.png)

![Zapisany rejestr lotu CSV zaznaczony w Menedżerze plików](../assets/Pictures/modelset_rf_tw_fdr_csv.png)

Wybierz **Zapisz do pliku**, aby zapisać dane jako plik CSV w folderze `logs`. Plik można odczytać w edytorze tekstu lub w arkuszu, np. w LibreOffice.

##### Odświeżenie danych {: #update_1 }

Dotknij przycisku aktualizacji, aby odświeżyć dane w rejestrze lotu.

![Opcja udostępniania odbiornika TW](../assets/Pictures/modelset_rf_tw_rx_share.png)

Opcja **Udostępnij** pozwala przekazać odbiornik innej aparaturze pracującej w trybie TW, która ma inne **ID rejestracyjne właściciela**. Po wybraniu opcji zielona dioda odbiornika zgaśnie.

Na aparaturze docelowej B otwórz **System RF** w trybie TW, wybierz pozycję odbiornika i uruchom **Bindowanie**. Aparatura B pominie rejestrację, ponieważ przejmie identyfikator właściciela z aparatury A. Wybierz nazwę odbiornika. Po zbindowaniu jego zielona dioda się zaświeci.

Po pojawieniu się komunikatu **Bindowanie OK** dotknij **OK**. Odbiornik pozostanie zbindowany z aparaturą B do następnej zmiany.

Aby zakończyć udostępnianie, naciśnij przycisk powrotu na aparaturze A. Odbiornik możesz ponownie zbindować z aparaturą A.

Jeżeli wszystkie aparatury mają to samo **ID rejestracyjne właściciela**, wystarczy na docelowej aparaturze uruchomić bindowanie, włączyć odbiornik i wybrać jego nazwę. Przy przenoszeniu odbiornika do innej aparatury postępuj tak samo. Przy kopiowaniu modeli zachowuj numery odbiorników.

![Opcja resetowania bindowania odbiornika TW](../assets/Pictures/modelset_rf_tw_rx_reset_bind.png)

Aby cofnąć udostępnienie i przywrócić bindowanie, wybierz **Zresetuj bindowanie**, a następnie wyłącz i włącz odbiornik.

##### Reset fabryczny {: #factory-reset_3 }

Wybierz **Reset**, aby przywrócić ustawienia fabryczne i usunąć UID. Odbiornik przestanie być zarejestrowany w X20.

#### Dodawanie odbiornika zapasowego {: #adding-a-redundant-receiver_1 }

Jeśli chcesz zapewnić zapasowe łącze na wypadek problemów z odbiorem, zbinduj drugi odbiornik w wolnej pozycji, np. **RX2** lub **RX3**.

Mechanizm redundancji FrSky porównuje każdą ramkę sterowania. Jeśli obie ramki są poprawne, główny odbiornik wybiera poprawną ramkę odebraną własnym torem. W razie potrzeby może przełączyć się na tor zapasowy przy każdej ramce. Oba tory pozostają aktywne.

W przykładzie dodajemy odbiornik 900 MHz.

1. Połącz **SBUS OUT** odbiornika zapasowego z **SBUS IN** odbiornika głównego. Może być potrzebne wybranie funkcji **Wejście SBUS** w ustawieniach tego wyprowadzenia. Zobacz [Opcje odbiornika TW](#receiver-options_3).

![Ustawienia toru 900 MHz w trybie TW](../assets/Pictures/modelset_rf_tw_racing_mode.png)

2. Włącz wewnętrzny tor RF 900 MHz. Korzysta on tylko z anteny wewnętrznej. Następnie ustaw moc.

    - Wariant **FCC** udostępnia 10, 25, 100, 200 lub 500 mW oraz tryb adaptacyjny 100 mW–1 W.
    - Wariant **LBT** udostępnia 25 mW z telemetrią przez tor 868 MHz oraz 200 lub 500 mW z telemetrią przez tor 2,4 GHz.

W przykładzie z symulatora pozycja RX1 wyświetla nazwę testową SR10. Odbiornik zapasowy R9MINI-O wybieramy dla pozycji RX2.

![Polecenie rejestrowania odbiornika zapasowego](../assets/Pictures/modelset_rf_tw_redundant_register.png)

3. Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dla zarejestrowanego odbiornika przejdź do bindowania.

![Dane odbiornika R9MINI-O podczas rejestracji](../assets/Pictures/modelset_rf_tw_redundant_register_r9mini.png)

4. Zarejestruj nowy odbiornik, np. R9MINI-O z ilustracji.
5. Wyłącz odbiorniki.

![Wybór wolnej pozycji dla odbiornika zapasowego](../assets/Pictures/modelset_rf_tw_redundant_slot.png)

6. Dotknij wolnej pozycji **RX2** lub **RX3**, aby rozpocząć bindowanie.

![Oczekiwanie na odbiornik podczas bindowania](../assets/Pictures/modelset_rf_tw_redundant_wait.png)

Aparatura odtworzy komunikat głosowy co kilka sekund i wyświetli **Czekam na odpowiedź odbiornika...**.

7. Włącz odbiorniki.

![Wybór odbiornika R9](../assets/Pictures/modelset_rf_tw_redundant_select.png)

8. Wybierz zapasowy odbiornik R9.

![Potwierdzenie bindowania odbiornika zapasowego](../assets/Pictures/modelset_rf_tw_redundant_ok.png)

9. Dotknij **OK**. Jeśli zielona dioda odbiornika zapasowego świeci, odbiornik został zbindowany.

![Zbindowany odbiornik zapasowy na liście](../assets/Pictures/modelset_rf_tw_redundant_bound.png)

10. Nazwa odbiornika pojawi się na liście. Na ilustracji jest to R9MINI.

Można zbindować oba odbiorniki z tym samym UID, włączając je pojedynczo. Gdy oba pracują, opcje odbiornika będą wtedy niedostępne.

### Failsafe {: #failsafe_5 }

![Ustawienia Failsafe dla trybu TW](../assets/Pictures/modelset_rf_tw_failsafe.png)

Failsafe określa zachowanie odbiornika po utracie sygnału nadajnika. Nadajnik wysyła ustawienia mniej więcej co 10 s. Odbiorniki TD, TW, AP i AP Plus je zapisują, dzięki czemu ustawienia są dostępne od razu po ponownym uruchomieniu odbiornika.

Dotknij pola wyboru **Failsafe**, aby wyświetlić tryby.

![Lista trybów Failsafe w TW](../assets/Pictures/modelset_rf_tw_failsafe_modes.png)

#### Utrzymuj {: #hold_2 }

Odbiornik zachowuje ostatnie odebrane położenia.

![Ustawienia Failsafe dla poszczególnych kanałów](../assets/Pictures/modelset_rf_tw_failsafe_custom.png)

#### Użytkownika {: #custom_2 }

Możesz ustawić położenie każdego kanału osobno. Dla kanału wybierz **Nie ustawiono**, **Utrzymuj**, **Użytkownika** lub **Brak impulsów**. Po wybraniu opcji **Użytkownika** zapisz aktualną wartość ikoną ze strzałką lub dotknij pola i wpisz własną wartość.

#### Brak impulsów {: #no-pulses_2 }

Odbiornik przestaje wysyłać impulsy sterujące. Ta opcja służy np. do współpracy z kontrolerem lotu, który po utracie sygnału uruchamia powrót z użyciem GPS.

#### Odbiornik {: #receiver_2 }

W odbiornikach serii X i nowszych opcja **Odbiornik** pozwala skonfigurować Failsafe bezpośrednio w odbiorniku.

**Uwaga.** Sprawdź dokładnie wybrane ustawienia Failsafe.

### Sprawdzenie zasięgu {: #range-check_5 }

Przeprowadź próbę zasięgu na lotnisku, gdy model jest gotowy do lotu.

![Uruchamianie sprawdzenia zasięgu w trybie TW](../assets/Pictures/modelset_rf_tw_range_start.png)

Wybierz **Sprawdzenie zasięgu**.

![Wyniki próby zasięgu w trybie TW](../assets/Pictures/modelset_rf_tw_range_result.png)

Aparatura odtwarza komunikat głosowy co kilka sekund i pokazuje numer odbiornika oraz wartości VFR i RSSI. Na czas próby moc nadawcza jest obniżana. W idealnych warunkach, przy aparaturze i odbiorniku na wysokości 1 m nad ziemią, alarm krytyczny powinien pojawić się dopiero po oddaleniu ich od siebie o około 30 m.

W TW na każdym z torów, 2,4 GHz i 900 MHz, dane do próby w danej chwili pochodzą z jednego odbiornika. Gdy odbiorniki 2,4 GHz są zbindowane w pozycjach **RX1**, **RX2** i **RX3**, czujnik **RX** pokazuje, który aktualnie wysyła VFR i RSSI. Po wyłączeniu czynnego odbiornika telemetrię przejmie następny w kolejności 0, 1, 2. Aby sprawdzić każdy z trzech odbiorników, wyłącz pozostałe.

| Wartość czujnika RX | Odbiornik |
| --- | --- |
| 0 | RX1 |
| 1 | RX2 |
| 2 | RX3 |

Zobacz też omówienie [VFR i RSSI](telemetry.md) w rozdziale **Telemetria**.

## Zewnętrzny moduł RF FrSky {: #external-rf-module-frsky }

![Ekran ustawień zewnętrznego modułu RF](../assets/Pictures/modelset_rf_ext_settings.png)

ETHOS obsługuje zewnętrzne moduły i tryby FrSky **XJT Lite**, **R9M Lite**, **R9M Lite ACCESS**, **R9M Lite Pro ACCESS**, **TWIN Lite Pro**, **PPM** i **SBUS**. Moduły innych producentów opisano w [osobnej sekcji](#external-rf-modules-third-party).

Zależnie od modułu dostępne są tryby ACCESS, ACCST D16, TD MODE, ELRS i TW MODE.

![Dostępne typy modułów zewnętrznych](../assets/Pictures/modelset_rf_ext_types.png)

### Stan {: #state_1 }

Zewnętrzny moduł RF można włączyć lub wyłączyć.

### Typ XJT Lite {: #type-xjt-lite }

#### Protokół {: #protocol_2 }

![Wybór protokołu XJT Lite](../assets/Pictures/modelset_rf_xjt_lite_protocol.png)

XJT Lite może pracować w trybie D16 (do 16 kanałów), D8 (do 8 kanałów) lub LR12 (do 12 kanałów).

### Typ R9M Lite {: #type-r9m-lite }

##### ![Ustawienia nadajnika R9M Lite](../assets/Pictures/modelset_rf_r9m_lite_settings.png) {: #r9m-lite-settings-image }

#### Protokół {: #protocol_3 }

R9M Lite może pracować w poniższych trybach.

| Tryb | Częstotliwość pracy | Moc |
| --- | --- | --- |
| FCC | 915 MHz | 100 mW z telemetrią |
| EU | 868 MHz | 25 mW z telemetrią lub 100 mW bez telemetrii |
| FLEX 868 MHz | Regulowana | 100 mW z telemetrią |
| FLEX 915 MHz | Regulowana | 100 mW z telemetrią |

### Typ R9M Lite ACCESS {: #type-r9m-lite-access }

![Konfiguracja modułu R9M Lite ACCESS](../assets/Pictures/modelset_rf_r9m_lite_access.png)

#### Protokół {: #protocol_4 }

R9M Lite ACCESS pracuje w trybie ACCESS.

### Typ R9M Lite Pro ACCESS {: #type-r9m-lite-pro-access }

![Konfiguracja modułu R9M Lite Pro ACCESS](../assets/Pictures/modelset_rf_r9m_litepro_access.png)

#### Protokół {: #protocol_5 }

R9M Lite Pro ACCESS pracuje w trybie ACCESS.

| Tryb | Częstotliwość pracy | Moc |
| --- | --- | --- |
| FCC | 915 MHz | 10, 100 lub 500 mW albo 100 mW–1 W w trybie adaptacyjnym |
| EU | 868 MHz | 25 mW z telemetrią lub 200 i 500 mW bez telemetrii |

### Typ TWIN Lite Pro {: #type-twin-lite-pro }

TWIN Lite Pro umożliwia bindowanie odbiorników serii TW z aparaturami ETHOS. Protokół TW wykorzystuje jednocześnie dwa tory w paśmie 2,4 GHz do komunikacji z tym samym odbiornikiem. Oba tory są aktywne równocześnie w module i odbiorniku. W układzie z odbiornikiem oczekującym przejmuje on sterowanie dopiero po przejściu drugiego odbiornika w stan Failsafe.

Moduł ma dwie zewnętrzne anteny 2,4 GHz, które zapewniają pokrycie w różnych kierunkach. Taka konfiguracja sprzyja zmniejszeniu opóźnień i zwiększeniu niezawodności przy większej szybkości transmisji.

TWIN Lite Pro obsługuje także tryby ACCST D16, ACCESS i ELRS 2.4G, dzięki czemu współpracuje z odbiornikami różnych typów. Moduł ma opcje mocy do 500 mW i metalową obudowę obrabianą CNC, która pomaga odprowadzać ciepło. FrSky podaje, że w odpowiednich warunkach zasięg sterowania może sięgać kilkudziesięciu kilometrów.

![Ustawienia modułu TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_settings.png)

#### Stan {: #state_2 }

Zewnętrzny moduł RF można włączyć lub wyłączyć.

#### Protokół {: #protocol_6 }

![Wybór protokołu modułu TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_protocol.png)

TWIN Lite Pro może pracować w trybach TW, ACCST D16, ACCESS i ELRS 2.4G.

Wybierz tryb obsługiwany przez odbiornik, aby go zbindować. Po każdej zmianie trybu sprawdź uważnie działanie modelu, zwłaszcza Failsafe, oraz działanie wszystkich kanałów odbiornika.

#### Protokół TW MODE {: #protocol-tw-mode }

![Konfiguracja trybu TW w module TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_tw.png)

W TW MODE procedura jest podobna do ACCESS. Najpierw rejestrujesz odbiornik w każdej aparaturze, z którą będzie używany. Każdą parę rejestrujesz raz. Potem odbiornik można zbindować i ponownie zbindować bezprzewodowo z dowolną z tych aparatur bez naciskania przycisku na odbiorniku.

Po wybraniu **TW MODE** skonfiguruj poniższe ustawienia.

##### ID modelu {: #model-id_6 }

![Pole ID modelu przy konfiguracji zewnętrznego modułu](../assets/Pictures/modelset_rf_twinlitepro_model_id.png)

ETHOS automatycznie nadaje identyfikator przy tworzeniu modelu. **ID modelu** musi być unikalne, ponieważ **Smart Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Po bindowaniu odbiornik odpowiada tylko dla przekazanego mu identyfikatora. Możesz go zmienić ręcznie. Zmienia się również po sklonowaniu modelu.

##### Zakres kanałów {: #channel-range_6 }

TW MODE obsługuje do 24 kanałów. Typowo wybierasz zakres 1–8, 1–16 lub 1–24. Domyślne ustawienie to 1–16. Zakres odbieranych kanałów ustawiasz osobno w opcjach każdego odbiornika.

Liczba wysyłanych kanałów wpływa na okres aktualizacji. Aparatura przesyła osiem kanałów co 7 ms, a przy większej liczbie kanałów przesyła kolejne grupy na zmianę.

| Zakres kanałów | Czas między aktualizacjami | Uwagi |
| --- | --- | --- |
| 1–24 | 21 ms | Kolejno grupy 1–8, 9–16 i 17–24 |
| 1–16 | 14 ms | Naprzemiennie grupy 1–8 i 9–16 |
| 1–8 | 7 ms | Kanały 1–8 |
| Tryb wyczynowy | 4 ms | Tylko serwa cyfrowe |

##### Tryb wyczynowy {: #racing-mode_5 }

**Tryb wyczynowy** zapewnia okres aktualizacji 4 ms z odbiornikami, które go obsługują, np. TW MX.

Przy zakresie kanałów 1–8 możesz wybrać źródło, np. przełącznik, które włącza ten tryb. Po zbindowaniu odbiornika i włączeniu trybu wyłącz i ponownie włącz odbiornik. Wymaganą wersję firmware'u sprawdź w instrukcji odbiornika.

##### Moc {: #power_3 }

![Dostępne moce modułu TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_power.png)

Dostępne ustawienia mocy to 10, 25, 100, 200 i 500 mW.

Czerwony trójkąt na kilku ilustracjach Twin Lite Pro sygnalizuje [błąd skryptu](../system-setup/info.md#errors) Okulary w symulatorze.

##### Etap pierwszy. Rejestracja {: #phase-one-registration_3 }

##### ![Przycisk Rejestruj dla odbiornika w trybie TW](../assets/Pictures/modelset_rf_twinlitepro_register.png) {: #twin-lite-pro-register-image }

1. Jeśli odbiornik nie był jeszcze rejestrowany, wybierz **Rejestruj**. Dla zarejestrowanego odbiornika przejdź do [bindowania](#phase-two-binding-and-module-options_3).

![Oczekiwanie na odbiornik podczas rejestracji TW](../assets/Pictures/modelset_rf_twinlitepro_register_wait.png)

Aparatura wyświetli komunikat oczekiwania i będzie odtwarzać powtarzający się komunikat głosowy o rejestracji.

2. Przytrzymaj przycisk bindowania odbiornika, włącz jego zasilanie i zaczekaj, aż zaświecą się czerwona i zielona dioda.

![Formularz rejestracji Twin Lite Pro po wykryciu testowego odbiornika Archer](../assets/Pictures/modelset_rf_twinlitepro_register_connected.png)

W tym przykładzie **Archer** to nazwa odbiornika zgłoszona przez symulator.

Pojawi się komunikat **Odbiornik połączony**, a pole **Nazwa RX** zostanie uzupełnione automatycznie.

3. Sprawdź ustawienia **ID rejestracyjne**, **Nazwa RX** i **UID**.

    - **ID rejestracyjne** identyfikuje właściciela lub aparaturę. Powinno być unikalne dla Twojej aparatury i wspólne dla pozostałych aparatur, z którymi korzystasz ze **Smart Share**. ETHOS wstawia domyślnie [ID rejestracyjne właściciela](#owner-registration-id), ale można je tutaj zmienić. Przy tym samym identyfikatorze i numerze odbiornika dla modelu możesz przełączać odbiornik między aparaturami przez bindowanie po włączeniu zasilania odbiornika.
    - **Nazwa RX** jest wypełniana automatycznie. Możesz ją zmienić, np. aby przy późniejszym bindowaniu rozpoznać, że RX4R1 obsługuje kanały 1–8, RX4R2 kanały 9–16, a RX4R3 kanały 17–24.
    - **UID** rozróżnia kilka odbiorników w jednym modelu. Dla jednego możesz pozostawić wartość domyślną 0. Przy kilku ustaw różne wartości, zwykle 0 dla kanałów 1–8, 1 dla kanałów 9–16 i 2 dla kanałów 17–24. UID nie da się odczytać z odbiornika, więc warto oznaczyć go na obudowie.

4. Wybierz **Rejestruj**.

![Potwierdzenie pomyślnej rejestracji w TW](../assets/Pictures/modelset_rf_twinlitepro_register_ok.png)

5. W oknie **Rejestracja OK** dotknij **OK**.
6. Wyłącz odbiornik. Po zarejestrowaniu odbiornik jest gotowy do zbindowania z aparaturą.

##### Etap drugi. Bindowanie i opcje modułu {: #phase-two-binding-and-module-options_3 }

Bindowanie łączy odbiornik z jedną z aparatur, w których został zarejestrowany. Pozostanie z nią połączony, dopóki nie zbindowasz go z inną. Przed lotem wykonaj test zasięgu.

Sprawdź numer odbiornika dla bieżącego modelu. Funkcja **Smart Match** pozwala odbiornikowi współpracować tylko z właściwym modelem. Po zbindowaniu odbiornik odpowiada tylko dla przekazanego mu identyfikatora. **ID modelu** możesz zmienić ręcznie.

![Wybór bindowania w module TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_bind.png)

**Uwaga.** Przed bindowaniem odłącz silnik elektryczny. Silnik spalinowy musi być wyłączony.

1. Wyłącz zasilanie odbiornika.
2. Upewnij się, że wybrano **TW MODE**.
3. Wybierz **RX1**, a z menu wybierz **Bindowanie**. Aparatura zacznie co kilka sekund odtwarzać komunikat głosowy i wyświetli **Czekam na odpowiedź odbiornika...**.

![Oczekiwanie na odbiornik podczas bindowania](../assets/Pictures/modelset_rf_tw_bind_wait.png)

4. Włącz odbiornik bez naciskania przycisku F/S. W oknie **Wybierz urządzenie** pojawi się nazwa włączonego odbiornika.

![Lista urządzeń podczas bindowania testowego odbiornika w module Twin Lite Pro](../assets/Pictures/modelset_rf_twinlite_tw_bind_list.png)

Kadry modułu Twin Lite Pro w trybie TW również pokazują testowy odbiornik SR10.

5. Wybierz nazwę odbiornika. Aparatura potwierdzi pomyślne bindowanie.

![Komunikat o pomyślnym bindowaniu](../assets/Pictures/modelset_rf_tw_bind_ok.png)

6. Wyłącz aparaturę i odbiornik.
7. Włącz aparaturę, a potem odbiornik. Jeśli na odbiorniku z przykładu świeci zielona dioda, a czerwona jest zgaszona, odbiornik jest połączony z aparaturą. Bindowania nie trzeba powtarzać, dopóki nie wymienisz odbiornika lub modułu nadawczego.

Odbiornik będzie wykonywał polecenia z tej aparatury. W pozycji **RX1** pojawi się jego nazwa. W źródle przykładem jest **TDMX**.

Odbiornik jest gotowy do pracy. W razie potrzeby powtórz procedurę dla **RX2** i **RX3**.

Zobacz również opis [RSSI](telemetry.md) w rozdziale **Telemetria**.

##### Opcje odbiornika {: #receiver-options_4 }

![Testowy odbiornik SR10 zbindowany w pozycji RX1 modułu Twin Lite Pro](../assets/Pictures/modelset_rf_twinlite_tw_bound_rx1.png)

Dotknij **RX1**, **RX2** lub **RX3**, aby otworzyć menu odbiornika.

![Menu wybranego odbiornika](../assets/Pictures/modelset_rf_tw_rx_menu.png)

Wybierz **Opcje**.

Na ilustracji symulator używa odbiornika testowego o nazwie SR10. Dostępne pola zależą od modelu odbiornika.

![Ustawienia odbiornika w trybie TW modułu TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_rx_settings.png)

##### Opcje {: #options }

- **Telemetria 25mW** ogranicza moc telemetrii z typowych 100 mW do 25 mW. Może pomóc, jeśli sygnał nadawany blisko serw zakłóca ich pracę.
- **Szybkie ramki PWM** ustawiają okres odświeżania wyjść PWM odbiornika na 7 ms zamiast standardowych 18 ms. Upewnij się, że serwa obsługują taki okres. Niezależnie od tego nadajnik aktualizuje kanały zgodnie z ustawieniem [Zakres kanałów](#channel-range_6).

![Wybór protokołu portu telemetrycznego](../assets/Pictures/modelset_rf_twinlitepro_rx_telem_port.png)

W ustawieniu portu wybierz, czy złącze Smart Port odbiornika ma działać jako S.Port, F.Port czy FBUS (F.Port2). F.Port powstał we współpracy z zespołem Betaflight i łączy sygnały SBUS i S.Port. FBUS (F.Port2) dodatkowo pozwala jednemu urządzeniu nadrzędnemu komunikować się z kilkoma urządzeniami podrzędnymi na tej samej linii. Szczegóły protokołów podaje dokumentacja FrSky.

![Wybór SBUS-16 lub SBUS-24](../assets/Pictures/modelset_rf_twinlitepro_rx_sbus.png)

W ustawieniu **SBUS** możesz wybrać 16 lub 24 kanały. Aby użyć 24 kanałów, wszystkie podłączone urządzenia muszą obsługiwać **SBUS-24**. FrSky opracowało tę odmianę na podstawie protokołu SBUS-16 firmy Futaba.

Opcje odbiornika pozwalają również zmienić przypisanie kanałów do jego wyprowadzeń.

![Przypisanie kanałów do wyprowadzeń Pin1–Pin3](../assets/Pictures/modelset_rf_twinlite_demo_pin_assignment.png)

##### Rejestr lotu {: #flight-data-record }

Rejestr zapisuje stan odbiornika, m.in. reset po włączeniu, reset wyprowadzeń i wyniki wybudzania oraz dane o pracy mechanizmu watchdog, wykryciu zawieszenia i chwilowego spadku napięcia zasilania.

##### Udostępnij {: #share }

Opcja **Udostępnij** pozwala przekazać odbiornik innej aparaturze, która ma inne **ID rejestracyjne właściciela**. Po wybraniu opcji zielona dioda odbiornika zgaśnie.

Na aparaturze docelowej B otwórz **System RF**, wybierz pozycję odbiornika i uruchom **Bindowanie**. Aparatura B pominie rejestrację, ponieważ przejmie identyfikator właściciela z aparatury A. Wybierz nazwę odbiornika. Po zbindowaniu jego zielona dioda się zaświeci.

Po pojawieniu się komunikatu **Bindowanie OK** dotknij **OK**. Odbiornik pozostanie zbindowany z aparaturą B do następnej zmiany.

Aby zakończyć udostępnianie, naciśnij przycisk powrotu na aparaturze A. Odbiornik możesz ponownie zbindować z aparaturą A.

Jeżeli wszystkie aparatury mają to samo **ID rejestracyjne właściciela**, wystarczy na docelowej aparaturze uruchomić bindowanie, włączyć odbiornik i wybrać jego nazwę. Przy przenoszeniu odbiornika do innej aparatury postępuj tak samo. Przy kopiowaniu modeli zachowuj numery odbiorników.

##### Reset bindowania {: #reset-bind }

Aby cofnąć udostępnienie i przywrócić bindowanie, wybierz **Zresetuj bindowanie**, a następnie wyłącz i włącz odbiornik.

##### Reset fabryczny {: #factory-reset_4 }

Wybierz **Reset**, aby przywrócić ustawienia fabryczne i usunąć UID. Odbiornik przestanie być zarejestrowany w X20.

#### Failsafe {: #failsafe_6 }

![Ustawienia Failsafe w module TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_failsafe.png)

Failsafe określa zachowanie odbiornika po utracie sygnału nadajnika. Dotknij pola wyboru **Failsafe**, aby wyświetlić opcje.

![Lista trybów Failsafe](../assets/Pictures/modelset_rf_twinlitepro_failsafe_modes.png)

##### Utrzymuj {: #hold_3 }

Odbiornik zachowuje ostatnie odebrane położenia.

![Ustawienia Failsafe dla poszczególnych kanałów](../assets/Pictures/modelset_rf_twinlitepro_failsafe_custom.png)

##### Użytkownika {: #custom_3 }

Możesz ustawić położenie każdego kanału osobno. Dla kanału wybierz **Nie ustawiono**, **Utrzymuj**, **Użytkownika** lub **Brak impulsów**. Po wybraniu opcji **Użytkownika** zapisz aktualną wartość ikoną ze strzałką lub dotknij pola i wpisz własną wartość.

##### Brak impulsów {: #no-pulses_3 }

Odbiornik przestaje wysyłać impulsy sterujące. Ta opcja służy np. do współpracy z kontrolerem lotu, który po utracie sygnału uruchamia powrót z użyciem GPS.

##### Odbiornik {: #receiver_3 }

W odbiornikach serii X i nowszych opcja **Odbiornik** pozwala skonfigurować Failsafe bezpośrednio w odbiorniku.

**Uwaga.** Sprawdź dokładnie wybrane ustawienia Failsafe.

#### Sprawdzenie zasięgu {: #range-check_6 }

Przeprowadź próbę zasięgu na lotnisku, gdy model jest gotowy do lotu.

![Uruchamianie sprawdzenia zasięgu modułu TWIN Lite Pro](../assets/Pictures/modelset_rf_twinlitepro_range_start.png)

Wybierz **Sprawdzenie zasięgu**. Aparatura odtwarza komunikat głosowy co kilka sekund i pokazuje numer odbiornika oraz wartości VFR i RSSI. Na czas próby moc nadawcza jest obniżana. W idealnych warunkach, przy aparaturze i odbiorniku na wysokości 1 m nad ziemią, alarm krytyczny powinien pojawić się dopiero po oddaleniu ich od siebie o około 30 m.

![Wyniki próby zasięgu dla dwóch torów 2,4 GHz](../assets/Pictures/modelset_rf_twinlitepro_range_result.png)

W TW MODE dane do próby w danej chwili pochodzą z jednego odbiornika i obejmują oba tory 2,4 GHz. Gdy trzy odbiorniki są zbindowane w pozycjach **RX1**, **RX2** i **RX3**, czujnik **RX** pokazuje, który aktualnie wysyła VFR i RSSI. Po wyłączeniu czynnego odbiornika telemetrię przejmie następny w kolejności 0, 1, 2. Aby sprawdzić każdy z trzech odbiorników, wyłącz pozostałe.

| Wartość czujnika RX | Odbiornik |
| --- | --- |
| 0 | RX1 |
| 1 | RX2 |
| 2 | RX3 |

Zobacz też omówienie [VFR i RSSI](telemetry.md) w rozdziale **Telemetria**.

#### Typ ELRS {: #type-elrs }

![Tryb ELRS modułu TWIN Lite Pro](../assets/Pictures/modelset_rf_elrs_mode.png)

Tryb ELRS obsługuje otwarty protokół ExpressLRS. Wariant 2,4 GHz łączy dużą szybkość transmisji, małe opóźnienie i duży zasięg.

Jeśli korzystasz z osobnego modułu ExpressLRS, zainstaluj skrypt Lua w folderze `scripts/elrs`, aby opcja **ELRS** pojawiła się na liście modułów. W TWIN Lite Pro możesz wybrać tryb ELRS bez osobnego modułu.

##### Zakres kanałów {: #channel-range_7 }

Konfiguracja opisana tutaj obsługuje 12 kanałów. Sposób przesyłania kanałów pomocniczych opisano w sekcji [Tryb przełączników](#switch-mode).

##### Konfiguracja modułu {: #set-config }

![Wejście do konfiguracji ELRS](../assets/Pictures/modelset_rf_elrs_config_open.png)

![Ustawienia modułu w trybie ELRS](../assets/Pictures/modelset_rf_elrs_config.png)

##### Częstotliwość pakietów {: #packet-rate }

![Wybór częstotliwości pakietów ELRS](../assets/Pictures/modelset_rf_elrs_packet_rate.png)

**Packet Rate** pozwala dobrać kompromis między zasięgiem a opóźnieniem. Wyższa częstotliwość pakietów skraca opóźnienie kosztem zasięgu.

##### Częstotliwość telemetrii {: #telemetry-ratio }

![Ustawienia częstotliwości telemetrii ELRS](../assets/Pictures/modelset_rf_elrs_telem_ratio.png)

**Telemetry Ratio** określa, jak często odbiornik wysyła telemetrię. Przy 1:64 odbywa się to co 64 ramki. Opcje wymienione w źródle to 1:128, 1:64, 1:32, 1:16, 1:8, 1:4 i 1:1.

##### Tryb przełączników {: #switch-mode }

![Wybór trybu wysyłania kanałów AUX](../assets/Pictures/modelset_rf_elrs_switch_mode.png)

**Switch Mode** określa, jak odbiornik otrzymuje kanały AUX1–AUX8, czyli kanały 5–12. Cztery główne kanały są przesyłane z rozdzielczością 10 bitów. Dostępne tryby to **Hybrid** i **Wide**.

W trybie **Hybrid** większość kanałów pomocniczych jest przeznaczona do przesyłania kilku pozycji przełącznika przy małym opóźnieniu.

W trybie **Wide** kanały AUX2–AUX8 mogą mieć po 64 lub 128 pozycji. [Dokumentacja konfiguracji ExpressLRS 3.x](https://www.expresslrs.org/3.0/quick-start/transmitters/lua-howto/#switch-mode)

Kanał AUX1 (kanał 5) służy do uzbrajania i działa dwustanowo. Dolna pozycja (1000 µs) rozbraja, a górna (2000 µs) uzbraja.

##### Model Match {: #model-match }

Po włączeniu **Model Match** odbiornik sprawdza, czy na aparaturze wybrano właściwy model.

##### Moc nadajnika {: #tx-power }

##### Dynamiczna regulacja mocy {: #dynamic-power }

Opcja **Dynamic Power** pozwala automatycznie dostosowywać moc wyjściową do wskazań VFR i RSSI. Może to zmniejszyć zużycie baterii. Telemetria musi być włączona.

##### Moc {: #power_4 }

![Dostępne poziomy mocy w trybie ELRS](../assets/Pictures/modelset_rf_elrs_power.png)

Dostępne wartości to 10, 25, 50, 100, 250, 500 i 1000 mW.

##### Telemetria ELRS {: #elrs-telemetry }

![Pierwsza część listy czujników ELRS](../assets/Pictures/modelset_rf_elrs_telem_list.png)

![Druga część listy czujników ELRS](../assets/Pictures/modelset_rf_elrs_telem_list_more.png)

Ilustracje pokazują typowe dane telemetryczne z odbiornika ELRS.

### Typ PPM {: #type-ppm }

![Konfiguracja wyjścia PPM zewnętrznego modułu](../assets/model-rf-trainer-ppm.png)

Moduł zewnętrzny może działać w trybie PPM. Sygnał **PPM Out** wychodzi przez styk **PXX OUT** we wnęce modułu. Konfigurację aparatury ucznia opisano w rozdziale [Trener](trainer.md).

##### Zakres kanałów {: #channels-range }

Domyślnie wysyłane są kanały 1–8.

### Typ SBUS {: #type-sbus }

![Konfiguracja wyjścia SBUS zewnętrznego modułu](../assets/model-rf-trainer-sbus.png)

Moduł zewnętrzny może działać w trybie SBUS. Sygnał **SBUS Out** wychodzi przez styk **PXX OUT** we wnęce modułu. Konfigurację aparatury ucznia opisano w rozdziale [Trener](trainer.md).

##### Zakres kanałów {: #channels-range_1 }

Domyślnie tryb SBUS wysyła 16 kanałów.

### Tryb trenera PPM {: #type-trainer-master-ppm }

![Wybór trybu trenera z wejściem PPM](../assets/model-rf-trainer-master-ppm-select.png)

Moduł zewnętrzny może działać jako wejście PPM aparatury instruktora.

![Ustawienia trybu trenera PPM](../assets/model-rf-trainer-master-ppm.png)

##### Konfiguracja aparatury instruktora {: #trainer-master-configuration }

Zobacz [konfigurację aparatury instruktora](trainer.md).

##### Podłączenie modułu we wnęce {: #external-module-connections }

Podłączenie jest podobne jak w opisanym niżej [trybie trenera SBUS](#type-trainer-master-sbus).

Tryb trenera PPM udostępnia wejście PPM na styku **PXX IN** we wnęce modułu. Możesz do niego podłączyć starszy odbiornik z wyjściem CPPM.

### Tryb trenera SBUS {: #type-trainer-master-sbus }

![Wybór trybu trenera z wejściem SBUS](../assets/model-rf-trainer-master-sbus-select.png)

Moduł zewnętrzny może działać jako wejście SBUS aparatury instruktora.

![Ustawienia trybu trenera SBUS](../assets/model-rf-trainer-master-sbus.png)

##### Konfiguracja aparatury instruktora {: #trainer-master-configuration_1 }

Zobacz [konfigurację aparatury instruktora](trainer.md).

##### Podłączenie modułu we wnęce {: #external-module-connections_1 }

Ten tryb udostępnia wejście SBUS na styku **PXX IN** we wnęce modułu. Możesz zamontować tam odbiornik FrSky z wyjściem SBUS, np. Archer RS. Dzięki temu do X20 można bezprzewodowo podłączyć inną aparaturę FrSky jako aparaturę ucznia.

Aparaturę ucznia zbinduj z tym odbiornikiem. Będzie nadawać jak zwykle. Gdy instruktor włączy funkcję trenera, kanały odbierane z aparatury ucznia będą mogły sterować modelem.

##### Układ styków modułu zewnętrznego {: #external-module-pinout-diagram }

![Rozmieszczenie styków w złączu modułu zewnętrznego](../assets/Pictures/modelset_rf_ext_pinout.png)

## Zewnętrzne moduły RF innych producentów {: #external-rf-modules-third-party }

### Typ {: #type_2 }

![Wybór typu modułu RF innego producenta](../assets/Pictures/modelset_rf_thirdparty_type.png)

ETHOS obsługuje zewnętrzne moduły RF **Ghost**, **Multimodule**, **ExpressLRS** i **Crossfire**. Obsługa kolejnych modułów może być dodawana w następnych wydaniach.

Aby korzystać z modułu innego producenta, zainstaluj odpowiedni skrypt Lua. Dopiero wtedy dany typ modułu pojawi się na liście w menu **System RF**.

Zobacz wpis [Third-Party External Modules](https://www.rcgroups.com/forums/showpost.php?p=49550649&postcount=18844) w wątku o X20 i ETHOS na RCGroups oraz opis [folderów skryptów modułów zewnętrznych](../system-setup/file-manager.md#scripts-for-external-modules).

#### Multimodule {: #multimodule }

W ETHOS można aktualizować firmware modułu IRX4 Lite Multimodule.

![Polecenie programowania modułu IRX4 Lite](../assets/Pictures/modelset_rf_multimodule_flash.png)

Skopiuj plik firmware'u modułu do folderu `firmware` w aparaturze. Otwórz menu **Pliki**, znajdź plik, dotknij jego nazwy i wybierz **Programuj zewn. moduł multi**. Aparatura rozpocznie aktualizację i wyświetli pasek postępu.
