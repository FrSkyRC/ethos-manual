# Przełączniki logiczne

![Kafelek przełączników logicznych w menu Model](../assets/model-icon-lsw.png)

Przełączniki logiczne to wirtualne przełączniki programowane przez użytkownika. Tak jak fizyczne przełączniki mogą wyzwalać działania w modelu. ETHOS włącza je lub wyłącza zależnie od tego, czy zaprogramowane warunki są spełnione. Mogą korzystać z fizycznych manipulatorów i przełączników, innych przełączników logicznych, odczytów telemetrii, wartości mikserów i liczników, żyroskopu oraz kanałów trenera. Przewidziano również obsługę wartości zwracanych przez skrypt modelu Lua.

ETHOS obsługuje maksymalnie 100 przełączników logicznych.

![Przycisk dodawania pierwszego przełącznika logicznego](../assets/model-lsw-add.png)

Po utworzeniu modelu lista przełączników logicznych jest pusta. Aby dodać przełącznik, naciśnij **+**.

![Menu przełącznika logicznego](../assets/model-lsw-menu.png)

Po naciśnięciu istniejącego przełącznika otwiera się menu, z którego możesz go edytować, przenieść, skopiować i wkleić, sklonować lub usunąć.

![Strzałka do przenoszenia przełącznika logicznego](../assets/model-lsw-move.png)

Polecenie **Przenieś** udostępnia strzałki pozwalające przesunąć przełącznik w górę lub w dół listy.

## Dodawanie przełączników logicznych {: #adding-logic-switches }

![Konfiguracja funkcji A ~ X](../assets/model-lsw-A~X.png)

Nazwa przełącznika w nagłówku ma kolor zielony, gdy warunek jest spełniony i przełącznik jest aktywny. Po wyłączeniu przełącznika nazwa zmienia kolor na czerwony.

### Nazwa {: #name }

Możesz nadać przełącznikowi własną nazwę.

### Funkcja {: #function }

Każda z poniższych funkcji może mieć wyjście zwykłe lub odwrócone. Zobacz też [parametry wspólne](#shared-parameters), [zastosowanie telemetrii](#logic-switches-use-with-telemetry) i [porównywanie źródeł](#comparison-of-sources).

#### A ~ X {: #a-x }

Warunek jest spełniony, gdy wartość wybranego źródła **A** jest w przybliżeniu równa ustawionej wartości **X**, z tolerancją około 10%.

W większości przypadków lepiej korzystać z przybliżonej równości niż z dokładnego porównania.

#### A = X {: #a-equals-x }

Warunek jest spełniony, gdy wartość wybranego źródła **A** jest dokładnie równa ustawionej wartości **X**.

Korzystaj ostrożnie z dokładnego porównania. Na przykład gdy sprawdzasz równość z napięciem 8,4 V, odczyt telemetryczny może przeskoczyć z 8,5 V prosto do 8,35 V. Warunek nigdy nie będzie spełniony i przełącznik się nie włączy.

#### A > X {: #a-greater-than-x }

Warunek jest spełniony, gdy wartość źródła **A** jest większa od ustawionej wartości **X**.

#### A < X {: #a-less-than-x }

Warunek jest spełniony, gdy wartość źródła **A** jest mniejsza od ustawionej wartości **X**.

#### |A| > X {: #absolute-a-greater-than-x }

Warunek jest spełniony, gdy wartość bezwzględna źródła **A** jest większa od ustawionej wartości **X**. Wartość bezwzględna pomija znak liczby.

#### |A| < X {: #absolute-a-less-than-x }

Warunek jest spełniony, gdy wartość bezwzględna źródła **A** jest mniejsza od ustawionej wartości **X**. Wartość bezwzględna pomija znak liczby.

#### ∆ > X {: #delta-greater-than-x }

![Warunek porównujący zmianę wartości źródła z progiem](../assets/model-lsw-delta-gtX.png)

Warunek jest spełniony, gdy zmiana wartości źródła **A** w ustawionym czasie, czyli delta, jest większa lub równa wartości **X**. Czas określa pole **Sprawdzany interwał**. Wartość **---** oznacza brak ograniczenia czasu.

Zobacz [przykład wykorzystania funkcji ∆](../programming-tutorials/how-to-section.md).

#### |∆| > X {: #absolute-delta-greater-than-x }

Warunek jest spełniony, gdy bezwzględna zmiana wartości źródła **A** jest większa lub równa wartości **X**. Liczy się wielkość zmiany bez względu na jej kierunek. Ustawienie **---** w polu **Sprawdzany interwał** oznacza brak ograniczenia czasu.

#### Zakres {: #range }

![Ustawienia funkcji Zakres](../assets/model-lsw-range.png)

Warunek jest spełniony, gdy wartość źródła **A** mieści się w zadanym zakresie.

#### AND {: #and }

![Konfiguracja funkcji AND](../assets/model-lsw-AND.png)

Funkcja AND (logiczne „i”) może mieć wiele wejść. Warunek jest spełniony, gdy wszystkie źródła ustawione w polach **Wartość 1**, **Wartość 2** itd. są aktywne.

#### OR {: #or }

![Konfiguracja funkcji OR](../assets/model-lsw-OR.png)

Funkcja OR (logiczne „lub”) spełnia warunek, gdy co najmniej jedno źródło ustawione w polach **Wartość 1**, **Wartość 2** itd. jest aktywne.

#### XOR (alternatywa wykluczająca) {: #xor-exclusive-or }

![Konfiguracja funkcji XOR](../assets/model-lsw-XOR.png)

Warunek funkcji XOR jest spełniony, gdy dokładnie jedno źródło ustawione w polach **Wartość 1**, **Wartość 2** itd. jest aktywne.

#### Generator Impulsów {: #timer-generator }

![Konfiguracja generatora impulsów](../assets/model-lsw-timer-generator.png)

Przełącznik naprzemiennie się włącza i wyłącza. Pozostaje włączony przez ustawiony **Czas trwania impulsu**, a następnie wyłączony przez **Czas trwania przerwy**.

#### Podtrzymanie {: #sticky }

![Ustawienia funkcji Podtrzymanie](../assets/model-lsw-sticky.png)

Wyzwalanie stanem można zmienić na wyzwalanie zboczem.

![Polecenie Zbocze w menu warunku wyzwolenia](../assets/model-lsw-sticky-edge-select.png)

Przytrzymaj [ENT] na polu **Wyzwolenie WŁĄCZENIA** lub **Wyzwolenie WYŁĄCZENIA** i wybierz **Zbocze**. Znak **†** przed nazwą źródła wskazuje, że działa wyzwalanie zboczem.

![Podtrzymanie z warunkami wyzwalanymi zboczem](../assets/model-lsw-sticky-with-edge.png)

**Podtrzymanie** działa jak przerzutnik z wejściem ustawiającym i zerującym. Jego działanie przypomina przerzutnik JK i daje jednoznaczny stan wyjścia. Po spełnieniu warunku włączenia funkcja zapamiętuje stan aktywny i utrzymuje go do spełnienia warunku wyłączenia. Opcjonalny **Warunek aktyw.** steruje przekazaniem zapamiętanego stanu na wyjście. Gdy warunek aktywacji jest spełniony, wyjście przyjmuje zapamiętany stan z uwzględnieniem opóźnień. Gdy warunek aktywacji jest niespełniony, wyjście pozostaje wyłączone.

Od ETHOS 1.6.2 oba wejścia wyzwalające obsługują opcję **Zbocze**. Sprawdź dokładnie działanie przełącznika po konfiguracji.

##### Wyzwolenie WŁĄCZENIA {: #trigger-on-condition }

Jeśli wybierzesz **SA↑** bez opóźnienia, przełącznik włączy się po przestawieniu SA do górnej pozycji.

Jeśli wybierzesz **SA↑** z opóźnieniem 1 s, przełącznik włączy się po 1 s, o ile SA przez cały ten czas pozostanie w górnej pozycji.

Jeśli wybierzesz **†SA↑** z opóźnieniem 1 s, przełącznik włączy się po 1 s od przestawienia SA do górnej pozycji, nawet gdy w tym czasie SA zmieni położenie.

##### Wyzwolenie WYŁĄCZENIA {: #trigger-off-condition }

Jeśli wybierzesz **SB↑** bez opóźnienia, przełącznik wyłączy się po przestawieniu SB do górnej pozycji.

Jeśli wybierzesz **SB↑** z opóźnieniem 1 s, przełącznik wyłączy się po 1 s, o ile SB przez cały ten czas pozostanie w górnej pozycji.

Jeśli wybierzesz **†SB↑** z opóźnieniem 1 s, przełącznik wyłączy się po 1 s od przestawienia SB do górnej pozycji, nawet gdy w tym czasie SB zmieni położenie.

##### Warunek aktyw. {: #sticky-active-condition }

**Podtrzymanie** nadal aktualizuje zapamiętany stan, gdy **Warunek aktyw.** blokuje wyjście. Po ponownym spełnieniu warunku zapamiętany stan trafia na wyjście z uwzględnieniem opóźnień.

##### Opóźnienie włączenia i wyłączenia {: #delay-before-activeinactive }

Opóźnienia włączenia i wyłączenia są naliczane po uwzględnieniu **Warunku aktyw.**. Po zmianie tego warunku zapamiętany stan pojawi się na wyjściu po upływie ustawionego opóźnienia.

##### Zmiana stanu {: #toggle-function }

Jeśli oba warunki wyzwolenia jednocześnie przejdą ze stanu niespełnionego do spełnionego, wyjście funkcji **Podtrzymanie** zmieni stan jeden raz.

Zobacz też [parametry wspólne](#shared-parameters).

#### Zbocze {: #edge }

![Ustawienia funkcji Zbocze](../assets/model-lsw-edge.png)

**Zbocze** włącza przełącznik na ustawiony czas trwania, gdy zostanie spełniony warunek wyzwolenia.

##### Zbocze narastające {: #rising-edge-option }

![Wybór zbocza narastającego](../assets/model-lsw-edge-rising-edge.png)

##### Przez = 0,0 s {: #rising-edge-without-delay }

Pole **Przez** składa się z dwóch części, [t1:t2]. Gdy **t1** wynosi 0,0 s, a **t2** to **Zbocze narastające**, przełącznik włącza się na ustawiony czas w chwili, gdy warunek włączenia zmieni się z niespełnionego na spełniony.

![Zbocze narastające z dodatnim czasem t1](../assets/model-lsw-edge-during-gt0-rising-edge.png)

##### Przez > 0,0 s {: #rising-edge-with-delay }

Gdy **t1** ma wartość dodatnią, np. 5,0 s, a **t2** to **Zbocze narastające**, przełącznik włączy się na ustawiony czas 5 s po spełnieniu warunku włączenia. Kolejne krótkie impulsy w trakcie **t1** są ignorowane.

##### Zbocze opadające {: #falling-edge-option }

![Ustawienia funkcji Zbocze dla zbocza opadającego](../assets/model-lsw-edge.png)

##### Przez = 0,0 s {: #falling-edge-without-minimum }

Gdy **t1** wynosi 0,0 s, a **t2** ma wartość **---** (zbocze opadające), przełącznik włącza się na ustawiony czas w chwili, gdy warunek włączenia zmieni się ze spełnionego na niespełniony.

![Ustawienia zbocza opadającego z polem Przez](../assets/model-lsw-edge-during-eq0.png)

##### Przez > 0,0 s {: #falling-edge-with-minimum }

Gdy **t1** ma wartość dodatnią, np. 3,0 s, a **t2** ma wartość **---** (zbocze opadające), przełącznik włącza się na ustawiony czas, gdy warunek włączenia przestanie być spełniony po co najmniej 3 s.

##### Impuls {: #pulse-option }

Jeśli ustawisz liczby w obu częściach pola **Przez**, [t1:t2], przełącznik czeka na impuls o odpowiedniej długości.

![Impuls trwający od 2 do 5 sekund jako warunek wyzwolenia](../assets/model-lsw-edge-during-gt0.png)

W przykładzie przełącznik włączy się na ustawiony czas, jeśli warunek włączenia zostanie spełniony, a następnie przestanie być spełniony po co najmniej 2 s i nie później niż po 5 s.

## Parametry wspólne {: #shared-parameters }

![Parametry wspólne przełączników logicznych](../assets/model-lsw-common-parameters.png)

Przełączniki logiczne mają następujące parametry wspólne.

### Warunek aktyw. {: #active-condition }

Opcjonalny **Warunek aktyw.** decyduje, czy wynik funkcji ma trafić na wyjście. Gdy warunek jest spełniony, wyjście przełącznika odpowiada wynikowi funkcji. Gdy warunek jest niespełniony, wyjście przełącznika pozostaje wyłączone.

Jako warunek aktywacji można wybrać następujące opcje.

- Zawsze włączony
- Pozycje przełączników
- Przełączniki funkcyjne
- Przełączniki logiczne
- Pozycje trymerów
- Telemetria
- Fazy lotu
- Zdarzenia systemowe
    - Podtrzymanie gazu
    - Odcięcie gazu
    - Gaz aktywny
    - Telemetria aktywna
    - Niski odczyt RSSI
    - Trener aktywny
    - Reset lotu

Funkcja **Podtrzymanie** aktualizuje swój stan również wtedy, gdy warunek aktywacji blokuje wyjście. Po ponownym spełnieniu warunku ETHOS przekazuje stan funkcji na wyjście przełącznika logicznego.

### Opóźnienie włączenia {: #delay-before-active }

Określa, jak długo warunki przełącznika muszą być spełnione, zanim włączy się jego wyjście. Opóźnienie można ustawić do 60,0 s. Parametr nie dotyczy funkcji **Generator Impulsów** ani **Zbocze**.

Zobacz [przykład wykrywania spadku napięcia regulatora Neuron poniżej 4,2 V przez zadany czas](../programming-tutorials/how-to-section.md).

### Opóźnienie wyłączenia {: #delay-before-inactive }

Określa, jak długo warunki muszą pozostać niespełnione, zanim wyjście zostanie wyłączone. Opóźnienie można ustawić do 60,0 s. Parametr nie dotyczy funkcji **Generator Impulsów** ani **Zbocze**.

### Potwierdź przed włączeniem {: #confirmation-before-active }

Po wykryciu warunku włączenia ETHOS prosi o potwierdzenie, zanim przełącznik zmieni stan na aktywny.

Przycisk **Anuluj** pozwala odrzucić zmianę, np. gdy okno potwierdzenia pojawia się zbyt często.

![Potwierdzenie włączenia przełącznika logicznego](../assets/model-lsw-confirm-lsw-true.png)

Przykłady zastosowań:

1. Potwierdzenie przed uruchomieniem niebezpiecznego mechanizmu w modelu naziemnym.
2. Potwierdzenie przed zdalnym odłączeniem zasilania modelu za pomocą przełącznika NFC.

### Potwierdź przed wyłączeniem {: #confirmation-before-inactive }

Po wykryciu warunku wyłączenia ETHOS prosi o potwierdzenie, zanim przełącznik zmieni stan na nieaktywny.

Przycisk **Anuluj** pozwala odrzucić zmianę, np. gdy okno potwierdzenia pojawia się zbyt często.

![Potwierdzenie wyłączenia przełącznika logicznego](../assets/model-lsw-confirm-lsw-false.png)

### Min czas trwania {: #min-duration }

Po włączeniu przełącznik pozostaje aktywny co najmniej przez ustawiony czas. Przy domyślnej wartości **---** krótki impuls może trwać tylko jeden cykl przetwarzania miksera. To za krótko, aby zobaczyć pogrubienie wiersza przełącznika na liście. Czas można ustawić do 60,0 s.

### Maks. czas trwania {: #max-duration }

Jeśli ustawisz maksymalny czas, po włączeniu przełącznik pozostanie aktywny najwyżej przez ten czas. Możesz ustawić wartość do 60,0 s.

### Komentarz {: #comment }

Możesz dodać komentarz wyjaśniający działanie lub zastosowanie przełącznika. Komentarz jest wyświetlany po dodaniu przełącznika do widżetu **Wartość**.

## Przełączniki logiczne korzystające z telemetrii {: #logic-switches-use-with-telemetry }

W przełącznikach logicznych i funkcjach specjalnych można wybrać zdarzenie systemowe **Telemetria aktywna**. Jest ono aktywne, gdy ETHOS odbiera telemetrię.

Gdy źródłem przełącznika logicznego jest czujnik telemetrii, ETHOS może oceniać warunek na podstawie odczytu aktywnego czujnika.

!!! warning "Uwaga"
    Jeśli miks korzysta z przełącznika logicznego opartego na telemetrii, dodaj działanie dla odwróconego stanu tego przełącznika. Dzięki temu miks będzie miał zadaną wartość także po utracie telemetrii. Gdy miks jest nieaktywny, jego wkład wynosi 0%. Jeśli jest to jedyny miks kanału gazu, w domyślnym zakresie oznacza to pozycję neutralną 1500 µs, czyli połowę zakresu gazu.

![Miks z osobnymi działaniami dla stanu aktywnego i nieaktywnego](../assets/model-mix-eg-using-weight.png)

Przykład pokazuje przełącznik **VFRlow** oraz jego odwrócony stan **!VFRlow**, użyte do zapewnienia poprawnych wartości miksu w obu stanach.

Możesz też użyć działania **Przesunięcie**.

![Dwie wartości działania Przesunięcie](../assets/model-mix-eg-using-offset-actions.png)

Działanie **Przesunięcie** ma domyślnie dwie wartości, po jednej dla stanu aktywnego i nieaktywnego.

![Wiersz podsumowania miksu z działaniem Przesunięcie](../assets/model-mix-eg-using-offset.png)

Na liście miksów widać podsumowanie ustawień. Źródłem jest wartość specjalna 0, więc przesunięcie jest dodawane do 0%. Na wyjściu otrzymasz +100%, gdy **VFRlow** jest aktywny, albo −100%, gdy jest nieaktywny.

## Porównywanie źródeł {: #comparison-of-sources }

![Porównywanie jednego źródła z drugim](../assets/model-lsw-delta-AgtX.png)

Zazwyczaj przełącznik porównuje źródło **A** ze stałą wartością **X**. Możesz też porównać dwa źródła o tym samym formacie i jednostce, np. dwa liczniki, dwa odczyty napięcia lub dwa odczyty prędkości obrotowej.

## Ignoruj wejście trenera {: #option-to-ignore-trainer-input-from-slave }

![Opcja Ignoruj wejście trenera dla źródła przełącznika logicznego](../assets/trainer-take-back-ailinput-ignore.png)

W ustawieniach źródła przełącznika logicznego możesz włączyć opcję **Ignoruj wejście trenera**, aby to źródło pomijało sygnał z aparatury ucznia.

Typowe zastosowanie to wykrywanie ruchu drążków instruktora, np. lotek i steru wysokości, aby mógł natychmiast przejąć sterowanie. Włączenie tej opcji zapobiega wyzwalaniu przełącznika przez drążki ucznia.

Zwykle przełącznika logicznego używa się razem z przełącznikiem trenera, aby sterować polem **Warunek aktyw.** w konfiguracji aparatury instruktora.

Zobacz [przykład konfiguracji natychmiastowego przejęcia sterowania w trybie trenera](../programming-tutorials/emphasis.md) w samouczku nr 11.

