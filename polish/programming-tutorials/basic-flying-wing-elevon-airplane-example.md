# Latające skrzydło ze sterolotkami {: #basic-flying-wing-elevon-airplane-example }

Przykład pokazuje konfigurację prostego latającego skrzydła z dwoma serwami sterolotek[^elevon]. Użyjemy wychyleń, expo i proporcji miksowania zalecanych dla modelu Dreamflight Weasel.

## Krok 1. Sprawdź ustawienia systemowe {: #step-1-confirm-system-settings }

Zacznij od [wstępnej konfiguracji aparatury](initial-radio-setup-example.md), która obejmuje ustawienia wspólne dla wszystkich modeli. W tym przykładzie używamy domyślnej kolejności kanałów **LWGK** (lotki, ster wysokości, gaz, ster kierunku, po angielsku AETR). Upewnij się, że opcja **Zachowaj kolejność kanałów 1-4** jest wyłączona.

W menu [System RF](../model-setup/rf-system.md) zarejestruj odbiornik, jeśli korzysta z ACCESS, a następnie zbinduj go, aby przygotować się do konfiguracji modelu.

## Krok 2. Ustal, ile potrzeba serw i kanałów {: #step-2-identify-the-servoschannels-required }

Miksery są podstawą konfiguracji aparatury. W modelu ze sterolotkami łączą sygnały lotek i steru wysokości tak, aby oba drążki sterowały obiema powierzchniami.

W tym przykładzie dwa kanały łączą wejścia lotek i steru wysokości.

## Krok 3. Utwórz nowy model {: #step-3-create-a-new-model }

Skorzystaj z rozdziału **Ustawienia modelu** → [Modele](../model-setup/model-select.md). Rozdział [Interfejs użytkownika i nawigacja](../user-interface-and-navigation/index.md) pomoże Ci odszukać potrzebne funkcje.

Dotknij zakładki **Model** z ikoną samolotu, a następnie wybierz **Modele**. Dotknij przycisku **+**, aby wyświetlić dostępne kreatory.

![Wybór typu nowego modelu](../assets/tut-wing-eg-wiz-create-airplane.png)

Dotknij ikony **Samolot**, aby uruchomić kreator.

![Wybór odbiornika w kreatorze](../assets/tut-wing-eg-wiz-rx.png)

Kreator może przygotować miksery dla odbiorników FrSky ze stabilizacją. W tym przykładzie wybieramy **Odbiornik bez stabilizacji**.

![Ustawienie modelu bez silnika](../assets/tut-wing-eg-wiz-no-engine.png)

W polu **Motor** wybierz **Bez motoru**.

![Dwa kanały lotek i brak klap](../assets/tut-wing-eg-wiz-ail-flaps.png)

Zachowaj domyślne dwa kanały lotek i w polu **Klapy** wybierz **Bez klap**.

![Wybór modelu bez usterzenia](../assets/tut-wing-eg-wiz-no-tail.png)

W ustawieniach usterzenia wybierz **Brak**. Kreator utworzy miksery sterolotek, korzystając z wejść lotek i steru wysokości.

![Nazwa modelu Weasel w kreatorze](../assets/tut-wing-eg-wiz-name.png)

Nadaj modelowi nazwę „Weasel”, wybierz jego bitmapę i dokończ pracę z kreatorem. Model pojawi się w grupie samolotów i stanie się aktywny, więc możesz od razu przejść do dalszej konfiguracji.

## Krok 4. Sprawdź i skonfiguruj miksery {: #step-4-review-and-configure-the-mixes }

![Kafelek Mikser w menu Model](../assets/tut-wing-eg-mixes-icon.png)

Dotknij ikony **Mikser**, aby obejrzeć miksery utworzone przez kreator samolotu.

![Miksery lotek i steru wysokości na kanałach 1 i 2](../assets/tut-wing-eg-mixes.png)

Kreator utworzył mikser lotek na kanałach 1 i 2, a za nim mikser steru wysokości na tych samych kanałach. Oba wejścia sterują więc obydwoma kanałami sterolotek.

### Lotki {: #ailerons }

Dotknij wiersza miksera lotek i wybierz **Edytuj** z menu kontekstowego.

![Wagi miksera lotek](../assets/tut-wing-eg-mixes-ail-mix-weight.png)

#### Waga i zakres wychyleń {: #weightrates }

Instrukcja Weasela zaleca wychylenia od lotek mniej więcej trzy razy większe niż od steru wysokości. Obie wagi mają się sumować do 100%, ustaw więc wagę lotek na 75%, a steru wysokości na 25%.

Według instrukcji Weasela małe wychylenia powinny wynosić około połowy dużych. Dla małych wychyleń przyjmij zatem 36% dla lotek i 12% dla steru wysokości.

#### Expo {: #expo }

![Krzywe expo w mikserze lotek](../assets/tut-wing-eg-mixes-ail-mix.png)

W przykładach powyżej zależność między ruchem drążka a wyjściem jest liniowa. Jeśli reakcja ma być łagodniejsza blisko neutrum, użyj krzywej expo. Zmniejszy ona ruch powierzchni sterowej blisko środka i zwiększy go w miarę wychylania drążka. Dla Weasela zalecane expo wynosi 35% przy dużych wychyleniach i 20% przy małych, więc dodaj krzywą aktywną w dolnym położeniu przełącznika SB. Wykres pokazuje teraz krzywą o mniejszym nachyleniu w pobliżu środka.

![Różnicowość lotek ustawiona na 4%](../assets/tut-wing-eg-mixes-ail-diff-04.png)

W mikserze lotek dostępne jest też ustawienie **Różnicowanie**. Jeśli obie lotki wychylają się o tyle samo, lotka wychylona w dół stawia większy opór niż lotka wychylona w górę. Powoduje to odchylenie skrzydła w kierunku przeciwnym do zakrętu. Dodatnia różnicowość zmniejsza wychylenie lotki w dół, ogranicza to odchylenie i poprawia zachowanie w zakręcie. Zalecana różnicowość dla Weasela jest niewielka i wynosi około 4%.

### Ster wysokości {: #elevator }

![Wagi i expo miksera steru wysokości](../assets/tut-wing-eg-mixes-ele-mix.png)

Ustaw wychylenia i expo steru wysokości tak samo jak dla lotek. Wagi dla steru wysokości wynoszą 25% i 12%. Dla expo użyj tych samych wartości co dla lotek.

### Ster kierunku {: #rudder }

Weasel nie ma steru kierunku i go nie potrzebuje. W innych modelach ze sterolotkami może być potrzebny. W takim przypadku dodaj go na kanale 3 za pomocą dowolnego miksu.

![Dowolny miks steru kierunku](../assets/tut-wing-eg-mixes-rud-mix.png)

## Krok 5. Zbinduj odbiornik {: #step-5-bind-the-receiver }

W menu [System RF](../model-setup/rf-system.md) zarejestruj odbiornik, jeśli korzysta z ACCESS, a następnie zbinduj go, aby przygotować się do ustawienia kanałów.

Przed dalszą konfiguracją przeczytaj dwie kolejne sekcje dotyczące sprawdzania mikserów i konfiguracji kanałów. Żeby nie uszkodzić serw przez przypadkowe wychylenie poza bezpieczny zakres, odłącz popychacze lub zmniejsz zakres ruchu serw do czasu ustawienia ich wartości minimalnych i maksymalnych.

## Krok 6. Sprawdź działanie mikserów {: #step-6-review-the-mixes }

Działanie mikserów możesz sprawdzić na ekranie **Kanały**. Kanałom 1 i 2 możesz nadać nazwy Elevon1 i Elevon2.

![Wskazania kanałów przy pełnym wychyleniu lotek w prawo](../assets/tut-wing-eg-outputs-full-ail.png)

Przy pełnym wychyleniu lotek w prawo kanał 2 ma wartość 75%. Kanał 1, odpowiadający wychylonej w dół lewej lotce, ma wartość −72% z powodu różnicowości.

![Wskazania kanałów przy pełnym wychyleniu lotek w prawo i steru wysokości w dół](../assets/tut-wing-eg-outputs-full-ail-full-ele.png)

W tym przykładzie wychylono również w pełni ster wysokości w dół. Kanał 2 osiąga 75 + 25 = 100%, a kanał 1, odpowiadający lewej lotce, ma wartość −72 + 25 = −47%.

## Krok 7. Ustaw maksymalne wychylenia serw {: #step-7-configure-the-maximum-servo-throws }

Zacznij od ustawienia położeń środkowych serw przy użyciu ustawienia środka PPM.

Następnie ustaw maksymalny zakres ruchu serw tak, aby uzyskać zalecane wychylenia bez przekraczania ograniczeń mechanicznych. Maksymalne wychylenia zalecane dla Weasela wynoszą 25 mm (lotki) + 10 mm (ster wysokości) = 35 mm. Sprawdź pełne wychylenia, gdy sygnały lotek i steru wysokości się sumują oraz gdy działają w przeciwnych kierunkach. Ustaw maksymalne wychylenia powierzchni tak, aby nie przekroczyć ograniczeń serw i popychaczy.

#### Min./maks. {: #minmax }

Wartości minimalna i maksymalna kanału wyznaczają granice, których wyjście nie może przekroczyć. Ustaw je tak, aby układ sterowania mechanicznie się nie blokował. Działają jak regulacja wzmocnienia lub punktów końcowych. Zmniejszenie tych wartości skraca cały zakres ruchu i nie powoduje obcinania sygnału. Domyślne granice to ±100,0%. W razie potrzeby możesz je rozszerzyć do ±150,0%.

#### Krzywa {: #curve }

Krzywe pozwalają szybciej i z większą swobodą ustawić środek oraz granice kanału, a ich działanie widać na wykresie. Do większości kanałów wystarczy krzywa trzypunktowa. Dla drugiej sterolotki warto użyć krzywej pięciopunktowej, aby zgrać ruch obu powierzchni w pięciu punktach. Gdy używasz krzywej, pozostaw minimum, maksimum i subtrym odpowiednio na −100, 100 i 0 albo na −150, 150 i 0 przy rozszerzonych granicach.

[^elevon]: Sterolotka to po angielsku *elevon*.
