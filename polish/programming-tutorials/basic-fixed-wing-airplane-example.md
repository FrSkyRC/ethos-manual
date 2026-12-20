# Prosty samolot z napędem {: #basic-fixed-wing-airplane-example }

Przykład pokazuje konfigurację samolotu z silnikiem i dwiema lotkami, opcjonalnie także z chowanym podwoziem i dwiema klapami. Każda powierzchnia sterowa ma własne serwo.

## Krok 1. Sprawdź ustawienia systemowe {: #step-1-confirm-system-settings }

Zacznij od [wstępnej konfiguracji aparatury](initial-radio-setup-example.md), która obejmuje ustawienia wspólne dla wszystkich modeli. W tym przykładzie używamy domyślnej kolejności kanałów LWGK[^aetr] (lotki, ster wysokości, gaz i ster kierunku).

## Krok 2. Ustal, ile potrzeba serw i kanałów {: #step-2-identify-the-servoschannels-required }

**Mikser** pozwala łączyć sygnały z różnych źródeł i przypisywać je do dowolnych kanałów wyjściowych. ETHOS udostępnia 100 kanałów miksera do konfiguracji modelu. Serwa zwykle przypisuje się do kanałów o najniższych numerach, ponieważ odpowiadają one numerom kanałów w odbiorniku. Wewnętrzny moduł RF aparatury X20 obsługuje maksymalnie 24 kanały wyjściowe.

Kanałów miksera o wyższych numerach możesz używać jako kanałów wirtualnych w bardziej rozbudowanych konfiguracjach lub jako rzeczywistych wyjść przy użyciu modułu wewnętrznego i zewnętrznego oraz SBUS. Kolejność kanałów możesz wybrać według przyjętej konwencji, własnych przyzwyczajeń lub wymagań odbiornika. W tym przykładzie użyjemy LWGK.

W modelu przewidziano następujące wyjścia:

- jeden silnik
- dwie lotki
- dwie klapy
- jeden ster wysokości
- jeden ster kierunku

Chowane podwozie dodamy później.

## Krok 3. Utwórz nowy model {: #step-3-create-a-new-model }

Skorzystaj z rozdziału **Ustawienia modelu** → [Modele](../model-setup/model-select.md). Rozdział [Interfejs użytkownika i nawigacja](../user-interface-and-navigation/index.md) pomoże Ci odszukać potrzebne funkcje.

Dotknij zakładki **Model** z ikoną samolotu, a następnie wybierz **Modele**. Wybierz kategorię, w której chcesz utworzyć model, i dotknij przycisku **+**, aby otworzyć kreator. Jeśli trzeba najpierw utworzyć kategorię, zobacz sekcję [Dodawanie nowego modelu](../model-setup/model-select.md).

![Wybór kreatora samolotu](../assets/tut-fw-eg-wiz-create-airplane.png)

Dotknij ikony **Samolot**.

![Wybór typu odbiornika](../assets/tut-fw-eg-wiz-rx.png)

Kreator może przygotować gotowe miksery dla odbiorników FrSky ze stabilizacją. W tym przykładzie wybieramy **Odbiornik bez stabilizacji**.

![Jeden kanał silnika](../assets/tut-fw-eg-wiz-engine.png)

Zachowaj domyślne ustawienie jednego kanału silnika.

![Dwa kanały lotek i dwa kanały klap](../assets/tut-fw-eg-wiz-ail-flaps.png)

Zachowaj domyślne dwa kanały lotek, a dla klap wybierz **2 kanały**.

![Tradycyjne usterzenie ogona](../assets/tut-fw-eg-wiz-tail.png)

Pozostaw domyślne **Tradycyjne** usterzenie ogona ze sterem wysokości i sterem kierunku.

![Po jednym kanale steru wysokości i steru kierunku](../assets/tut-fw-eg-wiz-ele-rudd.png)

Zachowaj domyślne ustawienie jednego kanału steru wysokości i jednego kanału steru kierunku.

![Nazwa FWexample w kreatorze](../assets/tut-fw-eg-wiz-name.png)

Nadaj modelowi nazwę „FWexample” i dokończ pracę z kreatorem. Nazwa modelu może mieć maksymalnie 15 znaków. Model pojawi się w grupie samolotów i stanie się aktywny, więc możesz od razu przejść do dalszej konfiguracji.

## Krok 4. Sprawdź i skonfiguruj miksery {: #step-4-review-and-configure-the-mixes }

![Kafelek Mikser w menu Model](../assets/tut-fw-eg-mixes-icon.png)

Dotknij ikony **Mikser**, aby obejrzeć miksery utworzone przez kreator samolotu.

![Miksery utworzone przez kreator](../assets/tut-fw-eg-mixes.png)

Kreator utworzył mikser dwóch lotek na kanałach 1 i 5, a dalej miksery steru wysokości, gazu, steru kierunku i klap. Kreski przy klapach oznaczają, że nie przypisano im jeszcze źródła sterowania.

![Polecenie Edytuj w menu miksera lotek](../assets/tut-fw-eg-mixes-ail-edit.png)

### Lotki {: #ailerons }

Dotknij wiersza **Lotki** i wybierz **Edytuj** z menu kontekstowego.

![Ustawienia miksera lotek](../assets/tut-fw-eg-mixes-ail-mix.png)

#### Waga i zakres wychyleń {: #weightrates }

Warto ustawić zakresy wychyleń, szczególnie przed pierwszym lotem nowym modelem. Zakres określa proporcję między wychyleniem drążka a zmianą wyjścia. Do latania sportowego zwykle wystarczą umiarkowane wychylenia powierzchni sterowych, więc możesz ograniczyć zakres np. do 30%. Do lotu 3D potrzebujesz jak największych wychyleń, czyli 100%.

![Wagi 100%, 60% i 30% w ustawieniach lotek](../assets/tut-fw-eg-mixes-ail-weight-rates.png)

Wybierz **Dodaj nową wagę** i ustaw 60% dla środkowego położenia SB.

Wybierz ponownie **Dodaj nową wagę** i ustaw 30% dla dolnego położenia SB. Pogrubione oznaczenie **SB−** wskazuje bieżące, środkowe położenie przełącznika. Pionowa oś wykresu pokazuje dostępny zakres 60%. W górnym położeniu SB zakres wynosi 100%.

#### Expo {: #expo }

![Krzywe expo dla trzech położeń SB](../assets/tut-fw-eg-mixes-ail-expo-rates.png)

Przy samych ustawieniach zakresu wyjście reaguje liniowo na ruch drążka. Krzywa expo łagodzi reakcję w pobliżu neutrum. Zmniejsza tam ruch powierzchni sterowej i zwiększa go wraz z wychylaniem drążka. W tym przykładzie ustawiliśmy expo na 60%, 40% i 20% dla kolejnych położeń SB. Wykres pokazuje krzywą bardziej płaską w pobliżu środka.

#### Różnicowanie {: #differential }

![Różnicowanie lotek ustawione na 50%](../assets/tut-fw-eg-mixes-ail-diff-50.png)

Gdy obie lotki wychylają się o tyle samo, lotka wychylona w dół stawia większy opór niż lotka wychylona w górę. Powoduje to odchylenie w kierunku przeciwnym do zakrętu. Dodatnia wartość ustawienia **Różnicowanie** zmniejsza wychylenie lotki w dół, co widać na wykresie. Ogranicza to odchylenie i poprawia zachowanie w zakręcie. Często stosuje się różnicowanie lotek równe 50%.

![Wybór źródła różnicowania](../assets/tut-fw-eg-mixes-ail-diff-use-source.png)

Możesz przypisać różnicowanie do potencjometru i dobrać wartość w locie. Przytrzymaj [ENT], aby otworzyć menu opcji, i wybierz **Użyj źródła**.

![Potencjometr S1 jako źródło różnicowania](../assets/tut-fw-eg-mixes-ail-diff-use-pot1.png)

Na liście źródeł wybierz potencjometr **S1**. Wykres po prawej pokazuje wpływ jego położenia.

![Zamiana położenia S1 na stałą wartość](../assets/tut-fw-eg-mixes-ail-diff-convert-to-value.png)

Po dobraniu różnicowania w locie możesz zapisać ustawienie potencjometru jako stałą wartość. Przytrzymaj [ENT] i wybierz **Zamień na wartość**.

#### Trym {: #trim }

![Opcja Trym w mikserze lotek](../assets/tut-fw-eg-mixes-ail-trim.png)

Możesz odłączyć trymer od miksu. Pozostanie dostępny i będzie można użyć go w innym miejscu.

### Ster wysokości i ster kierunku {: #elevator-and-rudder }

![Zakresy i expo w mikserze steru wysokości](../assets/tut-fw-eg-mixes-ele-expo-rates.png)

Tak samo jak dla lotek możesz ustawić trzy zakresy wychyleń i trzy wartości expo dla steru wysokości i steru kierunku, korzystając z przełącznika SC.

### Gaz {: #throttle }

![Edycja miksera gazu](../assets/tut-fw-eg-mixes-thr-edit.png)

Jako **Wejście** pozostaw drążek gazu. Zakresy i expo nie są tu potrzebne. Ustaw jednak przełącznik zabezpieczający przed nieoczekiwanym uruchomieniem silnika. Silniki modeli mogą spowodować ciężkie obrażenia lub śmierć.

#### Trym min. gazu {: #low-position-trim }

![Ustawienie Trym min. gazu](../assets/tut-fw-eg-mixes-thr-low-pos-trim.png)

W modelach z silnikiem żarowym lub benzynowym **Trym min. gazu** służy do regulacji obrotów biegu jałowego. Obroty te mogą się zmieniać choćby w zależności od pogody, dlatego warto je regulować bez wpływu na położenie pełnego gazu.

Po włączeniu opcji kanał gazu przechodzi na −75%, gdy drążek znajduje się w dolnym położeniu, jak na ilustracji. Trymerem gazu możesz wtedy ustawić bieg jałowy w zakresie od −100% do −50%. Aby gasić silnik przełącznikiem, skonfiguruj **Odcięcie gazu**.

#### Odcięcie gazu {: #throttle-cut }

![Odcięcie gazu po spełnieniu warunku SA w dół](../assets/tut-fw-eg-mixes-thr-cut.png)

**Odcięcie gazu** zabezpiecza kanał gazu. W przykładzie warunkiem aktywacji jest dolne położenie SA. Pogrubienie oznacza, że warunek został spełniony. Wyjście zostanie utrzymane na −100%, gdy gaz spadnie poniżej −85%. Porównaj wykresy na ilustracjach.

![Odcięcie gazu z włączonym Podtrzymaniem](../assets/tut-fw-eg-mixes-thr-cut-sticky-on.png)

Po włączeniu **Podtrzymania** gaz zostanie odcięty natychmiast po przestawieniu SA w dół.

Po zwolnieniu odcięcia, czyli po przestawieniu SA z dolnego położenia, opuść drążek lub inny element sterujący gazem poniżej −85%, zanim ponownie zwiększysz gaz. Zapobiega to nieoczekiwanemu uruchomieniu silnika przy wysokim położeniu gazu.

#### Blokada gazu {: #throttle-hold }

![Blokada gazu ustawiona na −100%](../assets/tut-fw-eg-mixes-thr-hold.png)

**Blokada gazu** pozwala awaryjnie zatrzymać silnik przy dowolnym położeniu drążka. Po spełnieniu warunku wyjście natychmiast przyjmuje −100% albo inną ustawioną wartość. Na wykresie wyjście wynosi −100%, mimo że drążek gazu jest powyżej połowy zakresu.

### Klapy {: #flaps }

![Przełącznik SE jako wejście miksera klap](../assets/tut-fw-eg-mixes-flaps-input.png)

W tym przykładzie przypisz klapy do przełącznika SE.

![Oba wyjścia klap z wagą 100%](../assets/tut-fw-eg-mixes-flaps-weights.png)

Zwiększ też wagi obu wyjść do 100%.

## Krok 5. Zbinduj odbiornik {: #step-5-bind-the-receiver }

W menu [System RF](../model-setup/rf-system.md) zarejestruj odbiornik, jeśli korzysta z ACCESS, a następnie zbinduj go, aby przygotować się do konfiguracji kanałów.

Przed dalszą konfiguracją przeczytaj kolejną sekcję. Żeby nie uszkodzić serw przez przypadkowe wychylenie poza bezpieczny zakres, odłącz popychacze lub zmniejsz zakres ruchu serw do czasu ustawienia ich wartości minimalnych i maksymalnych.

## Krok 6. Skonfiguruj kanały {: #step-6-configure-the-channels }

Ekran **Kanały** łączy ustawienia aparatury z elementami fizycznymi modelu: serwami, popychaczami, powierzchniami sterowymi i silnikami. Na poprzednich etapach określiliśmy działanie poszczególnych elementów sterujących. Teraz możesz dostosować je do mechaniki modelu. Kanał jest wyjściem. Na przykład KN1 odpowiada gniazdu serwa nr 1 w odbiorniku.

![Kafelek Kanały w menu Model](../assets/tut-fw-eg-outputs-icon.png)

Dotknij ikony **Kanały**, aby przejść do ustawień wyjść.

![Podgląd kanałów wyjściowych](../assets/tut-fw-eg-outputs.png)

Dotknij kanału, który chcesz skonfigurować.

### Przykład 1. Lewa lotka {: #example-1-aileron-left }

![Edycja kanału lewej lotki](../assets/tut-fw-eg-outputs-edit-ail.png)

Po ustawieniu mechaniki popychaczy wyreguluj położenia środkowe serw za pomocą ustawienia **Środek PWM**.

Następnie ustaw granice serwa w polach minimum i maksimum. Żeby ułatwić regulację, możesz tymczasowo przypisać potencjometr najpierw do minimum, a później do maksimum. Przytrzymaj pole wartości i wybierz **Użyj źródła**, tak jak wcześniej przy różnicowaniu lotek.

### Klapy {: #flaps_1 }

Do skutecznego hamowania klapy zwykle potrzebują dużego wychylenia w dół. Możesz uzyskać większy ruch w tym kierunku kosztem części ruchu w górę, regulując mechanikę popychaczy. W środkowym położeniu serwa klapy będą wtedy opuszczone mniej więcej do połowy. Ustaw minimum i maksimum tak, aby uzyskać wymagane położenie klap schowanych i w pełni opuszczonych.

Krzywe pozwalają także skorygować ruch powierzchni i zgrać pracę lotek lub klap po obu stronach. Często używa się krzywej pięciopunktowej po jednej stronie, aby zgrać wychylenia w pięciu punktach.

### Równoważenie kanałów {: #channel-balancing }

[Równoważenie kanałów](../model-setup/channels.md#balance-channels) pozwala zsynchronizować ruch lewych i prawych powierzchni, np. lotek lub klap.

## Krok 7. Wprowadzenie do faz lotu {: #step-7-introduction-to-flight-modes }

Fazy lotu pozwalają dostosować model do różnych zadań. Szybowiec może mieć fazy do przelotu, szybkiego lotu, termiki, startu i lądowania. Każda może zapamiętać własne ustawienia trymerów. Po wytrymowaniu szybowca w każdej fazie nie musisz ponownie poprawiać trymów przy zmianie zadania w locie. Przełączanie faz przypomina zmianę biegów w samochodzie. W innym firmware fazy lotu mogą występować pod nazwą *Conditions*.

W tym przykładzie konfigurujemy trzy fazy: domyślną, klapy do połowy i klapy w pełni wysunięte.

Model może mieć 20 faz wraz z domyślną. Aktywna jest pierwsza faza na liście, której warunek został spełniony. Jeśli żadna nie spełnia warunku, działa faza domyślna. Dlatego nie ma przy niej pola wyboru przełącznika.

![Lista faz lotu](../assets/model-fm-0to3.png)

Pozostawiliśmy domyślną fazę lotu i dodaliśmy **Klapy 50%** dla środkowego położenia SE oraz **Klapy 100%** dla górnego.

![Czasy przejścia między fazami lotu](../assets/model-fm-form.png)

W przypadku klap możesz spowolnić przejście między fazami. Na ilustracji czasy przejścia aktywacji i dezaktywacji wynoszą po 1 sekundzie.

## Krok 8. Skonfiguruj trymy {: #step-8-configure-the-trims }

### Trymy niezależne {: #option-independent-trims }

![Wybór trymu niezależnego dla faz lotu](../assets/model-trims-mode-option-fm.png)

W menu **Trymy** pierwsza możliwość to ustawienie dla steru wysokości opcji **Trym niezależny per Faza Lotu**. Każde z dwóch wysuniętych położeń klap będzie wtedy miało własną kompensację sterem wysokości. Przy obsłudze klap przełącznikiem SE przyciski trymera będą automatycznie regulowały ustawienie bieżącej fazy.

Ponieważ trymy są w pełni niezależne, każdą fazę trzeba wytrymować od początku. Możesz użyć funkcji **Trym natychmiastowy** najpierw do zwykłego lotu, a potem dla każdego położenia klap. Możesz też wylądować po wytrymowaniu do zwykłego lotu i przepisać uzyskaną wartość jako punkt wyjścia dla faz z wysuniętymi klapami.

### Trym bazowy z przesunięciem {: #option-base-trim-with-offset }

Możesz także ustawić trym bazowy i dodać osobne przesunięcie dla każdego z dwóch położeń klap. Trymowanie do zwykłego lotu odbywa się w fazie FL0. W fazie z wysuniętymi klapami nadal obowiązuje trym bazowy, a korekta steru wysokości jest do niego dodawana jako przesunięcie.

![Dodawanie zachowania trymera steru wysokości](../assets/tut-fw-eg-trims-ele-add-behavior.png)

Najpierw ustaw średni **Krok**, aby szybciej dojść do żądanego trymu. Do dokładnej korekty możesz później zmniejszyć krok.

Zmień **Tryb** na **Użytkownika** i wybierz **Dodaj zachowanie**.

![Środkowe położenie klap jako warunek pierwszego zachowania](../assets/tut-fw-eg-trims-ele-custom-default-plus-offset-fm-select.png)

W polu **Warunek aktyw.** wybierz fazę FL1 z klapami wychylonymi do połowy.

![Wybór trybu Przesunięcie + Domyślny](../assets/tut-fw-eg-trims-ele-custom-default-plus-offset-select.png)

Wybierz tryb **Przesunięcie + Domyślny**.

![Zachowanie trymera dla fazy FL1](../assets/tut-fw-eg-trims-ele-custom-default-plus-offset-fm1.png)

Pierwsze zachowanie jest gotowe. W fazie FL1 trym jest sumą wartości bazowej i przesunięcia zapamiętanego podczas regulacji trymera w tej fazie.

![Zachowania trymera dla faz FL1 i FL2](../assets/tut-fw-eg-trims-ele-custom-default-plus-offset-fm2.png)

Powtórz czynności dla fazy FL2 z klapami wysuniętymi do końca.

Możesz teraz trymować kompensację sterem wysokości osobno dla obu położeń klap. Jeśli zmienisz trym bazowy fazy FL0, oba ustawienia kompensacji zmienią się o tę samą wartość. Przydaje się to np. wtedy, gdy trym bazowy wymaga korekty z powodu zmian położenia serwa pod wpływem temperatury.

## Krok 9. Ustaw licznik czasu pracy akumulatora modelu {: #step-9-set-up-a-flight-battery-timer }

![Edycja licznika 1](../assets/model-timer1-edit.png)

W menu **Model** → **Liczniki** dotknij licznika 1 i wybierz **Edytuj**. W przykładzie ustaw odliczanie w dół od 5 minut. Na ilustracji licznik jest ustawiony na 4 minuty. Licznik działa, gdy zdarzenie systemowe **Gaz aktywny** ma wartość prawdziwą, o ile licznik nie jest przytrzymywany w stanie resetu.

Jeśli ustawisz źródło tempa zliczania, tempo będzie zależeć np. od położenia drążka gazu. Przy pełnym gazie licznik odmierza czas rzeczywisty, a przy zmniejszeniu gazu zwalnia.

![Podsumowanie akcji licznika 1](../assets/model-timer1-actions-summary.png)

Pozostałe ustawienia opisano w sekcji [Licznik odliczający w dół](../model-setup/timers.md#countdown-timer).

## Krok 10. Dodaj miks chowanego podwozia {: #step-10-add-a-mix-for-retracts }

![Przycisk dodawania miksu na ekranie Mikser](../assets/tut-fw-eg-mixes.png)

Na głównym ekranie **Mikser** dotknij **+** obok nagłówków kolumn, aby dodać miks.

![Dowolny miks w bibliotece mikserów](../assets/tut-fw-eg-mixes-library.png)

W bibliotece wybierz **Dowolny miks**.

![Przełącznik SF jako źródło miksu podwozia](../assets/tut-fw-eg-retracts-source.png)

Nadaj miksowi nazwę „Podwozie”. Miks może być zawsze włączony, a w polu **Źródło** możesz użyć przełącznika SF.

![Kanał 8 jako wyjście podwozia](../assets/tut-fw-eg-retracts-outputs.png)

Pozostaw domyślną wagę akcji miksu równą 100%.

W dolnej części ustawień widać, że do podwozia przypisano kanał 8.

[^aetr]: W angielskim interfejsie kolejność LWGK jest oznaczona jako AETR (*Aileron, Elevator, Throttle, Rudder*).
