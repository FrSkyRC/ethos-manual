# Jak to zrobić {: #how-to-section }

## 1. Jak ustawić ostrzeżenie o niskim napięciu akumulatora {: #1-how-to-set-up-a-low-battery-voltage-warning }

Telemetria pozwala kontrolować napięcie akumulatora pod obciążeniem i ostrzegać, gdy spadnie poniżej wybranego progu.

Możesz użyć czujnika napięcia akumulatora, np. FrSky FLVSS.

![Czujnik LiPo na liście czujników telemetrycznych](../assets/how-to-low-batt-telemetry-lipo-sensor.png)

W opcjach odbiornika ustaw port telemetrii na **S.Port**. Połącz FLVSS z odbiornikiem przewodem S.Port i w menu **Model** → **Telemetria** włącz wyszukiwanie nowych czujników. Dodatkowy czujnik LiPo widać na ilustracji.

![Czujnik LiPo jako źródło przełącznika logicznego](../assets/how-to-low-batt-lsw-battlow-lipo.png)

Dodaj przełącznik logiczny i w polu **Źródło** wybierz czujnik LiPo.

![Wybór najniższego napięcia ogniwa](../assets/how-to-low-batt-lsw-battlow-lipo-select-lowest.png)

Z zaznaczonym czujnikiem LiPo przytrzymaj [ENT], aby otworzyć menu opcji. Wybierz **Najniższy**, czyli najniższe napięcie ogniwa. Pozostałe opcje to minimalne i maksymalne napięcie pakietu, najwyższe napięcie ogniwa, liczba ogniw oraz napięcia poszczególnych ogniw.

Poszczególne ogniwa można wybrać jako źródła tylko wtedy, gdy czujnik FLVSS lub MLVSS jest podłączony do zbindowanego odbiornika i do pakietu LiPo.

![Próg 3,4 V i opóźnienie czterech sekund](../assets/how-to-low-batt-lsw-battlow-lipo-lowest.png)

Ustaw wartość np. na 3,4 V, a **Opóźnienie włączenia** na 4 sekundy. Przełącznik logiczny zadziała, jeśli najniższe napięcie ogniwa przez co najmniej 4 sekundy pozostanie poniżej 3,4 V. Po zdjęciu obciążenia napięcie, które pod obciążeniem wynosiło 3,4 V, wzrośnie do około 3,7 V.

![Gotowy przełącznik logiczny Niska bateria](../assets/how-to-low-batt-lsw-summary.png)

Ilustracja pokazuje gotowy przełącznik logiczny ostrzegający o niskim napięciu.

![Ustawienia funkcji specjalnej wyzwalanej przez BattLow](../assets/how-to-low-batt-sf-battlow.png)

Dodaj funkcję specjalną, która odczyta łączne napięcie pakietu LiPo, gdy zadziała przełącznik logiczny Niska bateria (BattLow na ekranach źródłowych).

W polu **Warunek aktyw.** wybierz przełącznik Niska bateria. Wybierz głos, którego chcesz używać.

![Odczyt napięcia pakietu LiPo w sekwencji](../assets/how-to-low-batt-sf-play-value-lipo.png)

W sekcji **Sekwencja** dodaj akcję **Odczytaj wartość** i jako źródło wybierz **LiPo**.

![Podsumowanie sekwencji alarmu napięcia](../assets/how-to-low-batt-sf-play-value-lipo-summary.png)

Aparatura będzie odczytywać napięcie pakietu co 10 sekund, gdy przez 4 sekundy napięcie ogniwa będzie się utrzymywać poniżej ustawionego progu 3,4 V.

## 2. Jak ustawić ostrzeżenie o zużyciu akumulatora z regulatorem Neuron {: #2-how-to-set-up-a-battery-capacity-warning-using-a-neuron-esc }

Pozostałą pojemność akumulatora można oszacować na podstawie pobranego ładunku w mAh. Regulatory FrSky Neuron udostępniają taki pomiar. Jeśli Twój regulator go nie obsługuje, możesz użyć czujnika prądu z czujnikiem syntetycznym **Zużycie**, jak w kolejnym przykładzie.

![Czujniki telemetryczne regulatora Neuron](../assets/Pictures/tutorial_neuron_telem_sensors.png)

W opcjach odbiornika ustaw port telemetrii na **S.Port**. Połącz port telemetrii regulatora Neuron z odbiornikiem przewodem S.Port i w menu **Model** → **Telemetria** włącz wyszukiwanie nowych czujników. Na liście pojawią się dodatkowe czujniki, w tym **ESC zużycie**, którego użyjemy w tym przykładzie.

![Przełącznik logiczny ustawiony na 900 mAh](../assets/Pictures/tutorial_neuron_capacity_switch.png)

Dodaj przełącznik logiczny, który zadziała, gdy **ESC zużycie** przekroczy np. 900 mAh, czyli około 60% pojemności akumulatora. Pozostanie zapas na lądowanie, po którym w akumulatorze powinno zostać około 30%.

![Funkcja specjalna wyzwalana przez BattCons](../assets/Pictures/tutorial_neuron_capacity_sf.png)

Dodaj funkcję specjalną odczytującą **ESC zużycie**, gdy zadziała przełącznik logiczny BattCons.

![Odczyt wartości ESC zużycie](../assets/Pictures/tutorial_neuron_capacity_readout.png)

W sekcji **Sekwencja** dodaj akcję **Odczytaj wartość**. W polu **Źródło** wybierz **ESC zużycie**.

Jako dodatkowe zabezpieczenie możesz ustawić alarm napięcia akumulatora za pomocą czujnika **ESC Napięcie** regulatora Neuron.

![Przełącznik logiczny z progiem 13,6 V dla pakietu 4S](../assets/Pictures/tutorial_neuron_voltage_switch.png)

Dodaj przełącznik logiczny, który zadziała, gdy **ESC Napięcie** spadnie na 4 sekundy poniżej 3,4 V na ogniwo. W przykładzie monitorujemy pakiet LiPo 4S, więc próg wynosi 3,4 × 4 = 13,6 V. Po zdjęciu obciążenia napięcie ogniwa, które pod obciążeniem wynosiło 3,4 V, wzrośnie do około 3,7 V.

![Funkcja specjalna odczytująca napięcie co pięć sekund](../assets/Pictures/tutorial_neuron_voltage_sf.png)

Dodaj funkcję specjalną, która co 5 sekund odczyta wartość **ESC Napięcie**, gdy aktywny jest przełącznik logiczny BattLow.

![Odczyt wartości ESC Napięcie](../assets/Pictures/tutorial_neuron_voltage_readout.png)

W sekcji **Sekwencja** dodaj akcję **Odczytaj wartość**. W polu **Źródło** wybierz **ESC Napięcie**.

## 3. Jak ustawić ostrzeżenie o zużyciu akumulatora z czujnikiem syntetycznym {: #3-how-to-set-up-a-battery-capacity-warning-using-a-calculated-sensor }

W tym przykładzie również mierzymy pobrany ładunek w mAh, aby oszacować pozostałą pojemność akumulatora. Jeśli regulator nie udostępnia takiego pomiaru, możesz użyć czujnika prądu, np. z serii FrSky FASxxx, wraz z czujnikiem syntetycznym **Zużycie**.

![Czujnik prądu na liście czujników telemetrycznych](../assets/how-to-consumption-telemetry-current-sensor.png)

Połącz port telemetrii czujnika FASxxx z odbiornikiem przewodem S.Port i w menu **Model** → **Telemetria** włącz wyszukiwanie nowych czujników. Na liście pojawi się m.in. **Current** (prąd), jak na ilustracji.

![Zakres czujnika FAS100](../assets/how-to-consumption-telemetry-current-sensor-edit.png)

W przykładzie użyto FAS100, dlatego zakres wynosi 0–100 A.

![Polecenie Utwórz czujnik syntetyczny](../assets/how-to-consumption-create-calc-sensor.png)

W menu **Telemetria** wybierz **Utwórz czujnik syntetyczny**.

![Wybór formuły Zużycie](../assets/how-to-consumption-create-calc-select.png)

Z menu wybierz **Zużycie**.

![Jednostka mAh i zakres czujnika Zużycie](../assets/how-to-consumption-sensor-edit.png)

Ustaw jednostkę **mAh** oraz zakres pasujący do pakietu LiPo, np. 2800 mAh.

![Ustawienie warunku resetu i źródła Prąd](../assets/how-to-consumption-sensor-edit2.png)

Wybierz warunek resetu, np. zanegowane zdarzenie systemowe aktywności telemetrii. Najpierw wybierz zdarzenie, następnie przytrzymaj [ENT] i z menu opcji wybierz **Odwróć**. Czujnik wyzeruje się, gdy po wyłączeniu modelu telemetria przestanie działać.

W polu **Źródło** wybierz **Current**.

![Przełącznik logiczny wykrywający kolejne 200 mAh](../assets/how-to-consumption-lsw-delta200mAh.png)

Dodaj przełącznik logiczny z funkcją delty (∆>X), który zareaguje na każdy przyrost wskazania **Zużycie** o np. 200 mAh lub inną dogodną część pojemności akumulatora.

Aby funkcja mierzyła aż do osiągnięcia progu, w polu **Sprawdzany interwał** ustaw **---**, czyli brak limitu czasu.

Ustawienie minimalnego czasu trwania powyżej zera pozwala zauważyć zadziałanie przełącznika podczas sprawdzania konfiguracji. Przy 0,0 s następuje ono zbyt szybko, by je dostrzec.

![Funkcja audio wyzwalana przez delta200mAh](../assets/how-to-consumption-sf-play-delta200mAh.png)

Dodaj funkcję specjalną odtwarzającą dźwięk. Ustaw przełącznik delta200mAh jako warunek, aby aparatura odczytywała wartość **Zużycie** przy każdym jego zadziałaniu.

![Odczyt wartości czujnika Zużycie](../assets/how-to-consumption-sf-play-value-consumption.png)

Dodaj akcję odczytu wartości czujnika **Zużycie**.

![Przełącznik BattLow z progiem 2000 mAh](../assets/how-to-consumption-lsw2-play-battlow.png)

Możesz też dodać przełącznik logiczny, który po osiągnięciu ustalonego limitu uruchomi odczyt **Zużycia** co 10 sekund. W przykładzie próg dla pakietu LiPo 2800 mAh wynosi 2000 mAh.

![Funkcja specjalna uruchamiana po osiągnięciu 2000 mAh](../assets/how-to-consumption-sf2-play-battlow.png)

Ustaw funkcję specjalną odczytującą **Zużycie**, gdy po osiągnięciu 2000 mAh zadziała przełącznik BattLow.

Wybierz głos, którego chcesz używać.

![Odczyt zużycia powtarzany co dziesięć sekund](../assets/how-to-consumption-sf2-play-value-consumption.png)

Ustaw powtarzanie co 10 sekund i dodaj akcję odczytującą wartość czujnika **Zużycie**.

## 4. Jak utworzyć model z odbiornikiem ze stabilizacją {: #4-how-to-create-a-model-utilizing-a-stabilized-receiver }

Najpierw zapoznaj się z sekcją [System → Konf. osprzętu → Odbiorniki](../system-setup/device-config.md#receivers-example).

Kreatory modeli korzystają z kolejności kanałów ustawionej w menu **System** → **Drążki**. Domyślna kolejność LWGK (AETR) oznacza, że kanały 1–4 odpowiadają lotkom, sterowi wysokości, gazowi i sterowi kierunku. Jeśli model ma więcej niż jedną powierzchnię sterową danego typu, kreator zwykle umieszcza ich kanały obok siebie. Przy dwóch lotkach otrzymasz na przykład LLWGK (AAETR).

Odbiorniki FrSky ze stabilizacją oczekują kolejności LWGKL (AETRA). W menu **System** → **Drążki** włącz zachowanie kolejności pierwszych czterech kanałów.

### Krok 1. Sprawdź domyślną kolejność kanałów {: #step-1-confirm-the-default-channel-order }

W menu **System** → **Drążki** sprawdź, czy domyślna kolejność to **LWGK**.

### Krok 2. Włącz zachowanie kolejności kanałów 1–4 {: #step-2-enable-first-four-channels-fixed }

W menu **System** → **Drążki** włącz **Zachowaj kolejność kanałów 1-4**. Dzięki temu kreator zachowa kolejność pierwszych czterech kanałów, nawet jeśli model ma np. dwie lotki.

### Krok 3. Utwórz model w kreatorze {: #step-3-create-the-model-using-the-wizard }

W menu **Model** → **Modele** dotknij **+**, a następnie na ekranie wyboru odbiornika wskaż swój odbiornik ze stabilizacją. Dodaj wszystkie potrzebne kanały. Pierwszych pięć będzie miało kolejność LWGKL (AETRA). Kreator przygotuje też kanały do regulacji czułości żyroskopu i wyboru trybu stabilizacji. Szczegóły znajdziesz w sekcji [Dodawanie modelu](../model-setup/model-select.md#adding-a-new-model).

### Krok 4. Skonfiguruj stabilizację {: #step-4-configure-stabilization }

W sekcji [Stabilizer config](../system-setup/device-config.md#stabilizer-config-option_1) opisano konfigurację stabilizacji i dobór narzędzia Lua do odbiornika. Znajdziesz tam też odnośniki do szczegółowej instrukcji i filmu.

#### Uwagi {: #notes }

W odbiornikach Archer autotest wykonuje się w menu **System** → **Konf. osprzętu** za pomocą narzędzia SxR. Odbiornik Archer musi mieć firmware w wersji co najmniej 2.1.10.

Przy starszym firmware autotest uruchomi się dopiero po ustawieniu kanału 3 (gaz) na −100%. Od wersji 3.0.0 takie ustawienie kanału gazu nie jest już wymagane.

Tryb ratunkowy na kanale 12 również nie jest już dostępny.

## 5. Jak zmienić kolejność kanałów, np. dla SR8 lub SR10 {: #5-how-to-reorder-channels-eg-for-sr8sr10 }

Aby użyć istniejącego modelu z odbiornikiem FrSky ze stabilizacją, może być konieczna zmiana kolejności kanałów.

![Pierwotna kolejność kanałów modelu](../assets/Pictures/tutorial_sr_channel_order.png)

Model może mieć kolejność LLWGKFF (AAETRFF).

| Kanał | Funkcja |
| --- | --- |
| KN1 | Lotka 1 (prawa) |
| KN2 | Lotka 2 (lewa) |
| KN3 | Ster wysokości |
| KN4 | Gaz |
| KN5 | Ster kierunku |
| KN6 | Klapa 1 (prawa) |
| KN7 | Klapa 2 (lewa) |
| KN8 | Chowane podwozie |

W odbiornikach FrSky ze stabilizacją obowiązuje kolejność LWGKLW (AETRAE).

| Kanał | Funkcja |
| --- | --- |
| KN1 | Lotka 1 (prawa) |
| KN2 | Ster wysokości |
| KN3 | Gaz |
| KN4 | Ster kierunku |
| KN5 | Lotka 2 (lewa) lub AUX1 |
| KN6 | Ster wysokości 2 lub AUX2 |
| KN9 | Czułość |
| KN10 i KN11 | Tryby lotu |
| KN12 | Autotest w starszych odbiornikach SxR |

### Krok 1. Przenieś lewą lotkę z KN2 na KN9 {: #step-1-change-ch2-aileron2-to-ch9 }

Przenieś lewą lotkę na tymczasowy kanał, aby zwolnić KN2.

1. Przejdź do menu **Model** → **Kanały** i dotknij KN2 (lewa lotka), aby go zaznaczyć.

    ![Zaznaczony kanał lewej lotki](../assets/Pictures/tutorial_sr_channel_select.png)

2. Otwórz ustawienia kanału, przewiń na dół i wybierz **Zamień kanały**.

    ![Okno zamiany kanałów](../assets/Pictures/tutorial_sr_channel_swap.png)

3. W otwartym oknie pierwszy kanał, czyli KN2, jest już wpisany. Jako drugi wybierz KN9.
4. Wybierz **OK**, aby zamienić ustawienia KN2 i KN9. Zamiana następuje od razu, a ustawienia mikserów i powiązanych funkcji są odpowiednio aktualizowane.
5. Lewa lotka jest teraz na KN9.

### Krok 2. Zamień KN3 (ster wysokości) z KN2 {: #step-2-swap-ch3-elevators-and-ch2 }

Powtórz czynności, aby przenieść ster wysokości z KN3 na KN2.

### Krok 3. Przenieś gaz z KN4 na KN3 {: #step-3-change-ch4-throttle-to-ch3 }

Powtórz czynności, aby przenieść gaz z KN4 na KN3.

### Krok 4. Zamień KN5 (ster kierunku) z KN4 {: #step-4-swap-ch5-rudders-and-ch4 }

Powtórz czynności, aby przenieść ster kierunku z KN5 na KN4.

### Krok 5. Przenieś lewą lotkę z KN9 na KN5 {: #step-5-swap-ch9-aileron2-to-ch5 }

Powtórz czynności, aby przenieść lewą lotkę z KN9 na KN5.

### Krok 6. Sprawdź nową kolejność kanałów {: #step-6-confirm-new-channel-order }

Po zamianie kanały w tym przykładzie mają kolejność odpowiednią dla odbiorników FrSky ze stabilizacją.

| Kanał | Funkcja |
| --- | --- |
| KN1 | Lotka 1 (prawa) |
| KN2 | Ster wysokości |
| KN3 | Gaz |
| KN4 | Ster kierunku |
| KN5 | Lotka 2 (lewa) |
| KN6 | Klapa 1 (prawa) |
| KN7 | Klapa 2 (lewa) |
| KN8 | Chowane podwozie |

## 6. Jak skonfigurować miks Motyl {: #6-how-to-configure-a-butterfly-aka-crow-mix }

Układ **Motyl**[^butterfly] pozwala kontrolować prędkość opadania i najczęściej stosuje się go w szybowcach. Lotki wychylają się nieznacznie w górę, np. o 20%, a klapy mocno w dół. Duży opór pozwala skutecznie hamować i kontrolować podejście do lądowania.

W przykładzie dodajemy Motyla do szybowca, w którym kreator modelu utworzył już kanały klap. W szybowcach do hamowania zwykle używa się drążka gazu. Przy drążku wychylonym całkowicie w górę Motyl ma być nieaktywny, a w miarę opuszczania drążka siła hamowania ma rosnąć.

Potrzebna jest też kompensacja sterem wysokości, aby szybowiec nie zadzierał po włączeniu Motyla. Do kompensacji użyjemy krzywej, ponieważ reakcja nie jest liniowa.

### Krok 1. Wyłącz domyślny mikser klap {: #step-1-disable-the-default-flaps-mix }

![Wyłączanie domyślnego miksera klap](../assets/how-to-butterfly-flaps-disable.png)

W tym przykładzie domyślny mikser **Klapy** nie będzie używany. Jeśli jest nadal aktywny, ustaw w polu **Warunek aktyw.** wartość **---**.

### Krok 2. Utwórz miks Motyl {: #step-2-create-the-butterfly-mix }

Na głównym ekranie **Mikser** dotknij **+** obok nagłówków kolumn, aby dodać miks.

![Nowy miks Motyl](../assets/how-to-butterfly-mix-added.png)

### Krok 3. Skonfiguruj wejście miksu Motyl {: #step-3-configure-the-input-to-the-butterfly-mix }

![Drążek gazu jako wejście miksu Motyl](../assets/how-to-butterfly-mix-source-thr.png)

W polu **Wejście** wybierz **Gaz**, aby sterować Motylem drążkiem gazu.

![Polecenie odwrócenia wejścia](../assets/how-to-butterfly-mix-source-thr-neg-select.png)

Domyślnie sygnał gazu jest maksymalny przy drążku całkowicie wychylonym w górę. Motyl ma wtedy otrzymywać wartość 0. Przytrzymaj pole **Gaz** i wybierz **Odwrócenie**.

![Odwrócone wejście miksu Motyl](../assets/how-to-butterfly-mix-source-thr-neg.png)

Przy drążku wychylonym całkowicie w górę wartość wejściowa wynosi teraz 0. Znak minus przed nazwą gazu oznacza, że wejście zostało odwrócone.

Jeśli Motyl ma działać tylko w określonych warunkach, wybierz w polu **Warunek aktyw.** np. fazę lądowania lub inny element sterujący.

### Krok 4. Dodaj krzywą ze strefą nieczułości {: #step-4-add-a-deadband-curve }

Mała strefa nieczułości przy zerowym wychyleniu zabezpiecza przed przypadkowym wysunięciem klap, gdy drążek nieznacznie odsunie się od położenia krańcowego.

![Wybór pola Krzywa](../assets/how-to-butterfly-mix-curve-select.png)

Dotknij pola **Krzywa**.

![Trzypunktowa krzywa Martwa strefa](../assets/how-to-butterfly-mix-curve-3pt.png)

Utwórz krzywą typu **Użytkownika** z trzema punktami i nadaj jej nazwę, np. „Martwa strefa”. Wyłącz **Tryb uproszczony**, aby można było przesuwać punkty w osi X.

![Punkty krzywej ze strefą nieczułości](../assets/how-to-butterfly-mix-curve-3pt-points.png)

Po dodaniu własnej krzywej do Motyla przestaje działać wewnętrzne przesunięcie, które ograniczało zakres sygnału sterującego do 0–100%. Krzywa musi więc również przeliczać sygnał wejściowy na ten zakres.

Na ilustracji wyjście krzywej wynosi 0% do chwili, gdy sygnał na osi X osiągnie −90%. Potem rośnie liniowo do 100%.

![Krzywa Martwa strefa przypisana do miksu Motyl](../assets/how-to-butterfly-mix-curve-added.png)

Wejście gazu ma teraz strefę nieczułości.

### Krok 5. Skonfiguruj lotki i klapy {: #step-5-configure-the-ailerons-and-flaps }

![Wyjścia lotek przy pełnym hamowaniu](../assets/how-to-butterfly-mix-ailerons.png)

W ustawieniu Motyl lotki zwykle wychylają się nieznacznie w górę, np. o 20%, a klapy mocno w dół. Powstający opór skutecznie hamuje model. Na wykresie górna linia dla lotek odpowiada 20%, a pozostałe kanały mają jeszcze 10%. Pionowa żółta linia oznacza, że drążek gazu znajduje się całkowicie na dole, czyli Motyl jest w pełni wysunięty, a wyjścia lotek wynoszą 20%.

![Klapy wychylone w dół](../assets/how-to-butterfly-mix-flaps-down.png)

Klapy wymagają dużego wychylenia w dół, a w górę zwykle poruszają się w niewielkim zakresie lub wcale. Możesz zyskać ruch w dół kosztem ruchu w górę. W praktyce orczyki serw klap można przesunąć względem neutrum np. o 20–30°.

![Ustawienie klap przy środkowym położeniu serw](../assets/how-to-butterfly-mix-flaps-up.png)

W takim układzie przy środkowym położeniu serw klapy są opuszczone mniej więcej do połowy, jak na ilustracji. Żeby w zwykłym locie wracały do neutrum, dodaj miks przesunięcia opisany w kolejnym kroku.

Dla maksymalnego ruchu w przykładzie ustawiono wagi klap na −180%. Rzeczywiste wychylenia ustawisz na ekranie **Kanały**. Aby nie przeciążyć serw, zacznij od granic rzędu ±30% na wyjściach kanałów i zwiększaj je podczas końcowej regulacji, pilnując ograniczeń ruchu. Na ilustracjach przykładowych użyto pełnego zakresu, aby pokazać działanie miksu.

### Krok 6. Dodaj miks przesunięcia do neutrum klap {: #step-6-add-a-flaps-neutral-offset-mix }

Jeśli orczyki serw przesunięto w celu uzyskania większego ruchu w dół, przy środkowym położeniu serw klapy będą prawdopodobnie wychylone w dół o około 20–30%. Miks **Przesunięcie** podniesie je do neutrum, w którym pozostaną podczas zwykłego lotu.

![Miks Przesunięcie o wartości 80%](../assets/how-to-butterfly-offset-mix-80.png)

Dodaj miks **Przesunięcie**. Zacznij od 80%, a następnie dostosuj wartość tak, aby klapy znajdowały się w neutrum.

![Wyjścia klap przy wyłączonym Motylu](../assets/how-to-butterfly-offset-mix-flaps-up.png)

Przesuń drążek gazu całkowicie w górę, aby wyłączyć Motyla i usunąć jego wpływ na kanały klap.

Ustaw **Liczbę wyjść** na 2 i przypisz do miksu kanały klap. W przykładzie są to kanały 6 i 7, a wartości miksera wynoszą 80%, zgodnie z ustawionym przesunięciem. Pomarańczowe paski wyjść kanałów mają wyższą wartość niż paski miksera, ponieważ minimum i maksimum klap w menu **Kanały** ustawiono na ±150%.

![Wyjścia klap przy pełnym wychyleniu](../assets/how-to-butterfly-offset-mix-flaps-down.png)

Przesuń drążek do położenia pełnego wysunięcia klap. Wyjścia miksera zmieniły się zgodnie z wagą o 180 punktów procentowych, od +80% do −100%.

Rzeczywisty zakres ruchu serw klap ustaw na ekranie **Kanały**, korzystając z minimum i maksimum lub z krzywej.

### Krok 7. Dodaj krzywą i miks kompensacji sterem wysokości {: #step-7-add-the-elevator-compensation-curve-and-mix }

Kompensacja sterem wysokości zapobiega zadzieraniu szybowca podczas hamowania Motylem. Ponieważ reakcja nie jest liniowa, do kompensacji przyda się krzywa.

W polu **Waga** przy wyjściu steru wysokości miksu Motyl użyjemy sygnału z osobnego miksu, który korzysta z krzywej kompensacji.

![Krzywa kompensacji Korekta wys.](../assets/how-to-butterfly-comp-curve.png)

Utwórz krzywą **Korekta wys.** typu **Użytkownika** z pięcioma punktami.

![Początkowe wartości punktów krzywej kompensacji](../assets/how-to-butterfly-comp-curve-points.png)

Początkowe wartości punktów wynoszą 12%, 10%, 8%, 5% i 0%. Jeśli producent modelu nie podał krzywej kompensacji sterem wysokości, wartości dobierz doświadczalnie.

![Dowolny miks z krzywą Korekta wys.](../assets/how-to-butterfly-comp-mix.png)

Dodaj **Dowolny miks**, który przeliczy krzywą kompensacji na zmienną wartość wagi w miksie Motyl. Wybierz gaz jako źródło, przypisz krzywą **Korekta wys.** i nazwij miks **Reg. korekty**.

![Kanał 20 jako wyjście miksu Reg. korekty](../assets/how-to-butterfly-comp-mix-ch20.png)

Ustaw wyjście miksu **Reg. korekty** na kanał o wyższym numerze, np. KN20.

![Użycie źródła dla wagi wyjścia steru wysokości](../assets/how-to-butterfly-mix-ele-use-source.png)

Wróć do miksu **Motyl** i przewiń do ustawień wyjścia steru wysokości. Przytrzymaj [ENT] w polu **Waga** i wybierz **Użyj źródła**.

![Wybór KN20 jako źródła kompensacji](../assets/how-to-butterfly-mix-ele-use-ch20.png)

Dotknij pola ponownie, wybierz kategorię **Kanały**, a następnie **KN20 (Reg. korekty)**.

![Motyl z kompensacją sterem wysokości](../assets/how-to-butterfly-mix-ele-comp.png)

Miks Motyl jest gotowy.

![Działanie Motyla w widoku według kanałów](../assets/how-to-butterfly-mix-ele-comp-view-per-ch.png)

Wybierz **Widok wg kanałów**, aby jednocześnie obserwować wpływ ruchu drążka gazu na wszystkie wyjścia. Ułatwia to sprawdzanie konfiguracji.

[^butterfly]: Miks Motyl jest znany również jako *Butterfly* lub *Crow*.

## 7. Jak skonfigurować system FBUS {: #7-how-to-configure-an-fbus-system }

Protokół FBUS, wcześniej nazywany F.Port 2.0, łączy sterowanie SBUS i telemetrię S.Port w jednej linii. Jedno urządzenie nadrzędne może w ten sposób komunikować się z kilkoma urządzeniami podrzędnymi. Na przykład serwa FBUS połączone w łańcuch odbierają sygnał sterujący i przesyłają dane telemetryczne do odbiornika tym samym połączeniem. Urządzenia FBUS podłączone do odbiornika można konfigurować bezprzewodowo z aparatury.

W przykładzie skonfigurujemy dwa serwa Xact na kanałach lotek 1 i 5 w modelu opisanym w poradniku [Prosty samolot z napędem](basic-fixed-wing-airplane-example.md).

### Krok 1. Pobierz aktualny firmware {: #step-1-download-the-latest-firmware }

FBUS wymaga aktualnego firmware odbiorników i urządzeń. Na przykład serwa Xact muszą mieć firmware co najmniej w wersji 2.0.1.

Pobierz odpowiednie aktualizacje odbiornika i urządzenia FBUS, np. serwa Xact, z [sekcji pobierania na stronie FrSky](https://www.frsky-rc.com/download/).

### Krok 2. Wgraj firmware {: #step-2-flash-the-firmware }

Skopiuj pobrane pliki firmware do folderu **Firmware** na karcie SD lub w pamięci eMMC.

![Plik aktualizacji serwa Xact HV5201](../assets/Pictures/tutorial_xact_firmware_file.png)

Przejdź do menu **System** → **Pliki** i odszukaj właściwy plik. W przykładzie wybrano plik aktualizacji serwa Xact HV5201 z datą 2022-02-15, odpowiadającą wersji 2.0.1.

![Menu aktualizacji urządzenia zewnętrznego](../assets/Pictures/tutorial_xact_firmware_flash.png)

Podłącz przewód serwa do gniazda S.Port u góry aparatury. Biały lub żółty przewód ma być po stronie wycięcia. Dotknij zaznaczonej nazwy pliku i wybierz **Programuj urządzenie zewnętrzne**. Postęp wgrywania będzie widoczny na pasku.

### Krok 3. Skonfiguruj identyfikatory fizyczne {: #step-3-configure-the-physical-ids }

Ustaw **ID fizyczne** (**Physical ID**) oraz **ID aplikacji** (**Application ID**) obu serw Xact. Identyfikatory muszą być unikalne, aby uniknąć konfliktu na magistrali FBUS. Pole kanału w skrypcie nosi nazwę **Channel**.

#### Krok 3a. Ustaw ID fizyczne i ID aplikacji pierwszego serwa {: #step-3a-configure-the-physical-id-and-application-id-for-servo-1 }

Podłącz pierwsze serwo do gniazda S.Port u góry aparatury. Biały lub żółty przewód ma być po stronie wycięcia.

![Kafelek XAct w menu Konf. osprzętu](../assets/Pictures/tutorial_xact_tool_icon.png)

Przejdź do menu **System** → **Konf. osprzętu** → **Serwa** → **XAct**.

![Wybór gniazda S.Port w narzędziu XAct](../assets/Pictures/tutorial_xact_sport_select.png)

W skrypcie XAct 2.0.7 otwórz **Connection Type** (typ połączenia) i wybierz **S.Port interface** (gniazdo S.Port). FrSky podaje, że połączenie przez gniazdo S.Port wymaga ETHOS 26.1.1 lub nowszego.

Na ilustracjach parametrów wybrano połączenie przez moduł RF. W obsługiwanej wersji ETHOS te same pola służą do konfiguracji przez S.Port.

![Domyślne identyfikatory serwa Xact](../assets/Pictures/tutorial_xact_servo1_ids.png)

Sprawdź, czy **ID fizyczne** ma domyślną wartość 0C, a **ID aplikacji** 6800. Obie wartości podano szesnastkowo. W pierwszym serwie możesz pozostawić ustawienia domyślne.

Pozostaw też domyślny numer kanału. Przewiń ekran w dół i sprawdź, czy pole **Kanał** ma wartość KN1.

![Kanał pierwszego serwa Xact](../assets/Pictures/tutorial_fbus_xact_servo_1_channel.png)

Jeśli zmieniłeś ustawienia, wybierz **Save to Flash** (zapisz w pamięci serwa) u góry ekranu.

#### Krok 3b. Ustaw ID fizyczne i ID aplikacji drugiego serwa {: #step-3b-configure-the-physical-id-and-application-id-for-servo-2 }

W drugim serwie zmień domyślne **ID fizyczne** 0C na wolną wartość. Sprawdź [tabelę ID fizycznych](../model-setup/telemetry.md#physical-id) w rozdziale **Telemetria**. W przykładzie użyjemy wartości szesnastkowej 0D.

Sprawdź, czy **ID fizyczne** wynosi 0C, a **ID aplikacji** 6800.

![Ustawienia drugiego serwa Xact](../assets/Pictures/tutorial_xact_servo2_ids.png)

W polu **ID fizyczne** wybierz 0D, a w polu **ID aplikacji** wybierz 6801.

Przewiń ekran w dół i zmień wartość pola **Kanał** na KN5, aby serwo reagowało na ten kanał.

![Kanał drugiego serwa Xact](../assets/Pictures/tutorial_fbus_xact_servo_2_channel.png)

Wróć na górę ekranu i wybierz **Save to Flash**.

### Krok 4. Skonfiguruj odbiornik do pracy w FBUS {: #step-4-configure-the-receiver-for-fbus }

#### 4a. Skonfiguruj odbiornik SR10 Pro {: #4a-configure-an-sr10-pro-receiver-for-fbus }

![Odbiornik SR10 w menu System RF](../assets/Pictures/tutorial_fbus_sr10_rx.png)

Po zarejestrowaniu i zbindowaniu SR10 Pro przejdź do **Systemu RF** i dotknij przycisku **SR10**.

![Menu odbiornika SR10](../assets/Pictures/tutorial_fbus_sr10_menu.png)

Wybierz **Opcje** odbiornika.

![Wybór FBUS dla portu telemetrii](../assets/Pictures/tutorial_fbus_sr10_telem_port.png)

Przewiń do pola **Port telem.** i wybierz **FBUS**. Port telemetrii odbiornika będzie pracował w tym protokole. Możesz do niego podłączyć serwa Xact w łańcuchu. Serwa mają po jednym gnieździe, dlatego do rozgałęzienia połączenia można użyć wielokanałowych rozdzielaczy F.Port 2.0, np. FP2CH4, FP2CH6 lub FP2CH8.

#### 4b. Skonfiguruj odbiornik Tandem TD-R18 {: #4b-configure-a-td-r18-tandem-receiver-for-fbus }

![Odbiornik Tandem TD-R18 w menu System RF](../assets/Pictures/tutorial_fbus_tdr18_rx.png)

Po zarejestrowaniu i zbindowaniu TD-R18 przejdź do **Systemu RF** i dotknij przycisku **TD18R**.

![Opcje odbiornika TD-R18](../assets/Pictures/tutorial_fbus_tdr18_menu.png)

Wybierz **Opcje** odbiornika.

![FBUS przypisany do wyjścia Pin1](../assets/Pictures/tutorial_fbus_tdr18_pin1.png)

Przewiń w dół i dotknij **Pin1**. Wybierz **FBUS**, aby zmienić domyślny protokół PWM tego wyjścia.

![FBUS przypisany do wyjścia Pin5](../assets/Pictures/tutorial_fbus_tdr18_pin5.png)

Powtórz czynność dla **Pin5**.

![Wyjścia FBUS na odbiorniku TD-R18](../assets/Pictures/tutorial_fbus_tdr18_pin_assignment.png)

Odbiornik TD-R18 jest gotowy do obsługi dwóch serw Xact podłączonych przez FBUS do Pin1 i Pin5. Możesz przypisać FBUS do tylu wyjść, ilu potrzebujesz, aby uniknąć stosowania rozdzielaczy wielokanałowych.

### Krok 5. Skonfiguruj identyfikatory przez odbiornik {: #step-5-configure-the-physical-ids }

Poniżej opisano drugi sposób konfiguracji **ID fizycznego** i **ID aplikacji** serw Xact. Każde z nich musi mieć unikalne identyfikatory, aby na magistrali FBUS nie wystąpił konflikt.

#### Krok 5a. Ustaw ID fizyczne pierwszego serwa {: #step-5a-configure-the-physical-id-for-servo-1 }

![Kafelek XAct w menu Konf. osprzętu](../assets/Pictures/tutorial_xact_tool_icon.png)

Podłącz tylko pierwsze serwo do Pin18 i przejdź do menu **System** → **Konf. osprzętu** → **Serwa** → **XAct**.

![Wybór modułu wewnętrznego w narzędziu XAct](../assets/Pictures/tutorial_fbus_xact_internal.png)

W skrypcie XAct 2.0.7 otwórz **Connection Type** i wybierz **RF module** (moduł RF). Skrypt rozpoznaje moduł na podstawie odebranej telemetrii. W tym przykładzie serwo jest podłączone do odbiornika powiązanego z modułem wewnętrznym.

![Domyślne identyfikatory pierwszego serwa](../assets/Pictures/tutorial_xact_servo1_ids.png)

Sprawdź, czy **ID fizyczne** wynosi 0C, a **ID aplikacji** 6800. Dla pierwszego serwa możesz pozostawić te wartości domyślne.

Pozostaw również domyślny numer kanału. Przewiń ekran w dół i sprawdź, czy w polu **Kanał** ustawiono KN1.

Wróć na górę ekranu i wybierz **Save to Flash**.

#### Krok 5b. Ustaw ID fizyczne drugiego serwa {: #step-5b-configure-the-physical-id-for-servo-2 }

![Pola identyfikatorów drugiego serwa](../assets/Pictures/tutorial_xact_servo2_ids.png)

W drugim serwie zmień domyślne **ID fizyczne** 0C na wolną wartość. Sprawdź [tabelę ID fizycznych](../model-setup/telemetry.md#physical-id) w rozdziale **Telemetria**. W przykładzie wybierzemy wartość szesnastkową 0D.

Narzędzie **Konf. osprzętu** łączy się tylko z jednym serwem naraz. Podłącz tylko drugie serwo do Pin17, otwórz **Konf. osprzętu** → **Serwa** → **XAct** i sprawdź, czy **ID fizyczne** wynosi 0C, a **ID aplikacji** 6800.

W polu **ID fizyczne** wybierz 0D, a w polu **ID aplikacji** wybierz 6801.

Przewiń ekran do pola **Kanał** i zmień jego wartość na KN5.

Wróć na górę ekranu i wybierz **Save to Flash**.

Zamknij ekran, otwórz ponownie **Konf. osprzętu** → **Serwa** → **XAct** i sprawdź, czy **ID fizyczne** zmieniło się na 0D, **ID aplikacji** na 6801, a **Kanał** na KN5.

### Krok 6. Sprawdź sterowanie serwami przez FBUS {: #step-6-check-fbus-control-of-the-servos }

Podłącz pierwsze serwo do Pin1 odbiornika TD-R18, a drugie do Pin5. W przykładzie prostego samolotu odpowiadają one kanałom lotek. Wszystkie wyjścia odbiornika ustawione na FBUS przenoszą ten sam sygnał. Użycie kilku wyjść ułatwia podłączenie poszczególnych serw i pozostałych urządzeń FBUS.

Włącz aparaturę i odbiornik, po czym sprawdź, czy kanały 1 i 5 sterują odpowiednimi serwami.

### Krok 7. Sprawdź telemetrię FBUS {: #step-7-check-the-fbus-telemetry }

Gdy oba serwa są podłączone, przejdź do menu **Telemetria**, usuń czujniki **SRV** i ponownie uruchom wykrywanie czujników.

![Prąd, napięcie i temperatura obu serw](../assets/Pictures/tutorial_fbus_telem_values.png)

W ETHOS 26.1.0 dla każdego serwa pojawiają się trzy odczyty. Są to prąd, napięcie i temperatura. Starsze wersje wyświetlają też stan serwa. Przy prawidłowej pracy pole stanu pokazuje **OK**.

### Krok 8. Zmień ustawienia skonfigurowanego serwa {: #step-8-making-configuration-changes }

![Wybór czujnika skonfigurowanego serwa Xact](../assets/Pictures/tutorial_fbus_servo_sensor.png)

W gotowym modelu odłączanie pozostałych serw w celu konfiguracji jednego z nich przez **Konf. osprzętu** byłoby kłopotliwe.

W menu **Telemetria** przewiń listę do czujników Xact i zaznacz czujnik należący do serwa, które chcesz skonfigurować, np. **SRV1 prąd**.

![Polecenie XAct w menu czujnika serwa](../assets/Pictures/tutorial_fbus_servo_sensor.png)

Wybierz **XAct**.

![Ekran ustawień wybranego serwa](../assets/Pictures/tutorial_xact_servo1_ids.png)

Otworzy się ekran wybranego serwa. Po wprowadzeniu zmian wybierz **Save to Flash** u góry ekranu. Uważaj, aby nie zmienić **ID fizycznego** ani **ID aplikacji**.

## 8. Jak sprawdzić układ z odbiornikiem zapasowym {: #8-how-to-test-a-redundant-receiver-setup }

Przed lotem dokładnie sprawdź działanie modelu, w tym przełączanie na odbiornik zapasowy.

Próba zakłada, że odbiornik zapasowy został już skonfigurowany. Zobacz także opis [dodawania odbiornika zapasowego](../model-setup/rf-system.md#adding-a-redundant-receiver) w rozdziale **System RF**.

### A. Próba w terenie {: #a-real-world-test }

Jeżeli główny odbiornik pracuje w paśmie 2,4 GHz, a zapasowy w paśmie 900 MHz, włącz test zasięgu i oddalaj się, aż łącze 2,4 GHz przestanie działać, już po alarmie o krytycznym RSSI. Odbiornik zapasowy powinien wtedy przejąć sterowanie.

### B. Próba na stanowisku {: #b-bench-test }

#### Krok 1. Sprawdź zwykły układ {: #step-1-confirm-normal-setup }

- Sprawdź, czy **SBUS Out** odbiornika zapasowego jest połączone z **SBUS In** odbiornika głównego.
- Jeżeli główny odbiornik pracuje w paśmie 2,4 GHz, a zapasowy w paśmie 900 MHz, sprawdź, czy oba są zbindowane i czy świecą się zielone diody. Sprawdź reakcję modelu na sterowanie.

#### Krok 2. Sprawdź przełączanie na odbiornik zapasowy {: #step-2-redundancy-test }

- Sklonuj model pod innym ID modelu.
- Żeby łatwo odróżnić kopię, zmień jej nazwę, np. dodając przyrostek.
- Zbinduj główny odbiornik ze sklonowanym modelem. Kopia zachowuje wszystkie miksery i ustawienia, więc wyjścia będą działać tak jak w oryginale.
- Wróć do właściwego modelu. Czerwona dioda odbiornika głównego powinna migać, ponieważ zbindowano go z kopią. Dioda odbiornika zapasowego powinna świecić na zielono. Jeśli model reaguje na sterowanie, działa odbiornik zapasowy.
- Jeśli zewnętrzne czujniki telemetryczne są połączone w łańcuch przez S.Port z obydwoma odbiornikami, ich telemetria powinna nadal docierać do aparatury.

#### Krok 3. Zbinduj ponownie odbiornik główny z właściwym ID modelu {: #step-3-rebind-the-main-receiver-to-its-normal-model-id }

Po zakończeniu próby wykonaj następujące czynności.

- Zbinduj ponownie odbiornik główny z jego zwykłym ID modelu.
- Sprawdź, czy oba odbiorniki znów mają zapalone zielone diody i czy model reaguje prawidłowo.
- Usuń kopię modelu użytą w próbie.

## 9. Jak dodać własną tekstową listę kontrolną {: #9-how-to-set-up-a-user-defined-text-checklist }

Lista kontrolna wyświetlana przy uruchamianiu aparatury może zawierać własny tekst, prosty lub sformatowany. Po zapisaniu pliku dla danego modelu aparatura będzie wyświetlała jego listę kontrolną przy każdym uruchomieniu z tym modelem.

### Krok 1. Przygotuj treść listy kontrolnej {: #step-1-create-the-user-defined-checklist-text }

#### Opcja A. Zwykły tekst {: #option-a-plain-text }

Napisz listę w edytorze takim jak Notepad++ albo w programie Word i zapisz jako plik tekstowy. Plik powinien mieć nazwę modelu i rozszerzenie .txt.

#### Opcja B. Tekst sformatowany {: #option-b-enhanced-text }

ETHOS obsługuje składnię Markdown, dzięki czemu możesz dodać formatowanie tekstu.

Aby oznaczyć nagłówek, wstaw przed nim dwa znaki #. Aby pogrubić wyrażenie, wstaw po dwie gwiazdki przed nim i po nim, np. **ten tekst jest pogrubiony** zapiszesz jako &#42;&#42;ten tekst jest pogrubiony&#42;&#42;.

Możesz użyć zwykłego edytora tekstu i samemu wpisać znaki formatujące. Zapisz plik pod nazwą modelu z rozszerzeniem .md. Możesz też użyć edytora Markdown, np. Nextpad albo Marktext.

Przykłady formatowania są na [następnej stronie](emphasis.md).
