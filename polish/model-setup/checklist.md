# Lista kontrolna

![Kafelek Lista kontrolna w menu Model](../assets/model-icon-checklist.png)

**Lista kontrolna** pozwala skonfigurować kontrole przed lotem. ETHOS wykonuje je przy włączaniu aparatury lub po wczytaniu modelu z listy modeli.

![Ostrzeżenie listy kontrolnej po wczytaniu modelu](../assets/model-checklist-at_start.png)

Domyślne kontrole obejmują m.in. tryb cichy aparatury, brak ustawionego failsafe, pozycje przełączników i potencjometrów oraz niskie napięcie akumulatora aparatury lub baterii zegara RTC. Czerwone kropki na ekranie ostrzeżenia wskazują, w którą stronę należy przestawić przełączniki.

Kontrole przed lotem można pominąć zarówno przyciskiem **OK**, jak i klawiszem [RTN].

Dodatkowe kontrole można skonfigurować w ustawieniach modelu.

![Główny ekran listy kontrolnej](../assets/model-checklist.png)

## Gaz {: #throttle-check }

![Lista operatorów kontroli gazu](../assets/model-checklist-check_function.png)

Aby włączyć kontrolę gazu, wybierz operator **<** (mniej niż), **~** (w przybliżeniu równe) lub **>** (więcej niż). ETHOS ostrzeże, jeśli położenie drążka gazu nie spełnia ustawionego warunku.

## Failsafe {: #failsafe-check }

Gdy kontrola jest włączona, ETHOS ostrzega, jeśli nie ustawiono failsafe dla bieżącego modelu. Zalecamy pozostawienie tej kontroli włączonej.

## Przełączniki {: #switches-check }

![Ustawienia wymaganych pozycji przełączników](../assets/model-checklist-switches.png)

Dla każdego przełącznika możesz określić, czy ETHOS ma sprawdzać jego położenie i jakiej pozycji wymagać. Jeśli przełączniki mają własne nazwy nadane w **System** → **Sprzęt**, ETHOS pokaże te nazwy na liście.

Polecenie **Ustal pozycje przełączników** przyjmuje bieżące położenia fizycznych przełączników jako wymagane. Pomija przełączniki ustawione na **Ignoruj**.

![Opcje kontroli położenia przełącznika](../assets/model-checklist-switches-options.png)

Na ilustracji pokazano dostępne opcje kontroli.

## Przełącz. funkcyjne {: #function-switches-check }

![Ustawienia kontroli przełączników funkcyjnych](../assets/model-checklist-function-switches.png)

![Dostępne stany przełącznika funkcyjnego](../assets/model-checklist-function-switches-options.png)

Dla każdego przełącznika funkcyjnego możesz określić, czy ETHOS ma sprawdzać jego stan i jakiego stanu wymagać. Dostępne opcje pokazano na ilustracjach.

Polecenie **Ustal pozycje przełącz. funkcyjnych.** przyjmuje bieżące stany jako wymagane dla wszystkich przełączników funkcyjnych z wyjątkiem tych ustawionych na **Ignoruj**.

## Pot. / Suwaki {: #pots-sliders-check }

![Ustawienia kontroli potencjometrów i suwaków](../assets/model-checklist-pots.png)

Ta opcja określa, czy ETHOS ma sprawdzać położenie potencjometrów i suwaków przy uruchomieniu. Wymaganą wartość można wpisać osobno dla każdego elementu.

Polecenie **Ustal pozycje potencjometrów** przyjmuje bieżące położenia jako wymagane, z wyjątkiem elementów ustawionych na **Ignoruj**. Po odczycie sprawdź, czy ETHOS dobrał właściwe operatory **~**, **<** lub **>**.

![Operatory kontroli potencjometru lub suwaka](../assets/model-checklist-pots-options.png)

Operatory można też ustawić osobno dla każdego elementu.

## Własny tekst {: #user-defined-text }

**Lista kontrolna** może wyświetlać własny tekst, zwykły lub z formatowaniem.

![Lista kontrolna z tekstem przypisanym do modelu](../assets/model-checklist-user-checklist.png)

Po umieszczeniu pliku z tekstem dla danego modelu ETHOS wyświetli listę kontrolną przy wczytaniu modelu. Zobacz [przykład konfiguracji własnej listy kontrolnej](../programming-tutorials/how-to-section.md).

