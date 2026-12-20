# Elementy sterujące edycją {: #editing-controls }

## Dodawanie elementów {: #adding-functional-elements }

Nowy element, np. licznik, przełącznik logiczny, funkcję specjalną, krzywą lub zmienną, można utworzyć, dotykając symbolu „+” obok nagłówków kolumn w odpowiednim menu.

W aparaturach bez ekranu dotykowego zaznacz przycisk „+” pokrętłem i naciśnij ENT.

## Klawiatura ekranowa {: #virtual-keyboard }

W aparaturach z ekranem dotykowym ETHOS udostępnia klawiaturę ekranową do edycji pól tekstowych.

![Klawiatura ekranowa do wpisywania tekstu](../assets/keyboard-text-azerty.png)

Dotknij dowolnego pola tekstowego lub naciśnij \[ENT\], aby otworzyć klawiaturę.

Klawisz Backspace nad przyciskiem Enter kasuje znaki po lewej stronie kursora. Przycisk \[Page\] kasuje znaki po prawej. Gdy kursor znajdzie się na końcu tekstu, \[Page\] zacznie usuwać pozostałe znaki po lewej.

Dotknij wybranego miejsca w polu, aby przenieść tam kursor. Możesz też przesuwać kursor przyciskiem \[SYS\] w lewo lub \[DISP\] w prawo.

![Klawiatura ekranowa z cyframi i znakami specjalnymi](../assets/keyboard-text-numbers.png)

Klawisze „?123” i „abc” przełączają między klawiaturą literową a numeryczną. Na klawiaturze numerycznej są też znaki specjalne. Klawiatura ma również blokadę wielkich liter.

### Aparatury bez ekranu dotykowego {: #radios-without-a-touchscreen }

W aparaturze bez ekranu dotykowego naciśnij \[ENT\] na dowolnym polu tekstowym, aby rozpocząć edycję.

Obracając pokrętło, przechodzisz przez wielkie i małe litery, cyfry, a potem znaki specjalne. Naciśnij \[ENT\], aby wstawić znak. Przycisk \[MDL\] zmienia wielkość litery bezpośrednio po prawej stronie kursora. Kolejne znaki zachowują wybraną wielkość do następnej zmiany.

Naciśnij \[Page\], aby skasować znaki po prawej stronie kursora.

Przycisk \[SYS\] przesuwa kursor w lewo, a \[DISP\] w prawo.

## Edycja wartości liczbowych {: #number-value-controls }

![Przyciski edycji wartości liczbowej](../assets/keyboard-numbers.png)

Dotknięcie wartości liczbowej otwiera u dołu ekranu okno z przyciskami do jej edycji.

- Przyciski „<” i „>” zmieniają krok regulacji. Od najmniejszego dostępnego kroku kolejne są dziesięciokrotnie większe, np. 0,01%, 0,1%, 1,0% lub 10,0%.
- Przyciski „−” i „+” zmniejszają lub zwiększają wartość o wybrany krok. Wartość można zmieniać również pokrętłem.
- Przycisk po prawej stronie otwiera dodatkowe opcje opisane poniżej.

![Dodatkowe opcje edycji wartości liczbowej](../assets/keyboard-numbers-options.png)

W dodatkowym oknie można:

- przywrócić wartość domyślną,
- ustawić minimum,
- ustawić maksimum,
- zastąpić przyciski regulacji suwakiem.

![Suwak do edycji wartości liczbowej](../assets/keyboard-numbers-slider.png)

Suwak pozwala szybko zmienić wartość. Można także użyć pokrętła.

![Opcja Wyłącz suwak](../assets/keyboard-numbers-options-disable-slider.png)

Aby wrócić do przycisków regulacji, wybierz **Wyłącz suwak**.

![Edycja zakresu wartości telemetrycznej](../assets/keyboard-numbers-on-telemetry.png)

W podobny sposób można edytować np. zakres wartości telemetrycznej.

## Funkcja Opcje {: #options-feature }

W ETHOS długie naciśnięcie Enter otwiera okno opcji niemal w każdym polu, w którym można podać wartość lub wybrać źródło.

![Pole z ikoną dodatkowych opcji](../assets/source-with-options.png)

Takie pola oznaczono ikoną menu z trzema poziomymi kreskami w lewym górnym rogu.

Przy ustawieniach aparatury, takich jak głośność główna, wyciszenie głośnika, głośność wariometru, jasność ekranu i jasność po wygaszeniu, nie można wybierać źródeł zależnych od modelu, np. przełącznika logicznego, przełącznika funkcyjnego lub fazy lotu.

### Opcje wartości {: #value-options }

![Opcje wartości dla wagi miksera](../assets/source-menu.png)

Okno opcji wartości pokazuje nazwę edytowanego parametru. W tym przykładzie dla wagi można ustawić maksimum, zero lub minimum albo wybrać **Użyj źródła**. Użycie potencjometru jako źródła pozwala regulować wagę w locie.

![Opcja zamiany bieżącego wskazania źródła na stałą wartość](../assets/source-convert-to-value.png)

Jeśli pole korzysta już ze źródła, długie naciśnięcie Enter otwiera okno, w którym można zamienić bieżące wskazanie źródła na stałą wartość.

Wybranie **Opcje...** otwiera ustawienia źródła opisane poniżej.

### Opcje źródła {: #source-options }

#### Opcje źródła dla przełączników logicznych {: #source-option-for-logic-switches }

![Opcje przełącznika użytego jako źródło](../assets/switch-options.png)

##### Odwrócenie {: #invert }

Opcja **Odwrócenie** odwraca działanie źródła, np. położenia przełącznika. Zamiast aktywować się przy górnym położeniu SA, źródło aktywuje się wtedy, gdy SA jest w położeniu środkowym lub dolnym.

##### Zbocze {: #edge }

Wybierz **Zbocze**, gdy działanie ma nastąpić raz, w chwili zmiany stanu źródła z fałszu na prawdę lub z prawdy na fałsz. Liczy się sama zmiana stanu.

Opcja **Zbocze** jest oznaczana znakiem „†” przed nazwą źródła.

Dostępność tej opcji dla przełączników zależy od kontekstu. Jest ona również dostępna dla warunków wyzwalania przełącznika logicznego [Sticky](../model-setup/logic-switches.md).

#### Opcje źródła dla przełączników {: #source-option-for-switches }

![Opcje przełącznika dwupozycyjnego](../assets/source-2pos-options.png)

##### Odwrócenie {: #invert_1 }

Opcja **Odwrócenie** odwraca działanie przełącznika.

##### Połowa zakresu {: #half-range }

Opcja **Połowa zakresu** jest dostępna dla przełącznika dwupozycyjnego lub logicznego użytego jako źródło. Zakres zmienia się z \[−100%, +100%\] na \[0%, 100%\].

#### Opcje źródła dla wejścia gazu {: #source-option-for-the-throttle-input }

![Opcje źródła gazu w mikserze](../assets/model-mixes-thr-options.png)

- Po włączeniu opcji **Dodatni** mikser uwzględnia tylko dodatnią połowę zakresu wejścia.
- Po włączeniu opcji **Ujemny** mikser uwzględnia tylko ujemną połowę zakresu wejścia.

Obie opcje są często używane w modelach naziemnych, w których spust steruje zarówno gazem (dodatnia połowa zakresu), jak i hamulcem (ujemna połowa).

- Włącz **Odwrócenie**, aby odwrócić działanie wejścia.
- Opcja **Ignoruj wejście trenera** sprawia, że sygnał z aparatury ucznia nie wpływa na mikser. Więcej informacji znajduje się w sekcji „Ignoruj wejście trenera”.

#### Opcje źródła dla trymerów {: #source-option-for-trims }

![Opcje trymera użytego jako źródło](../assets/source-trim-options.png)

##### Odwrócenie {: #invert_2 }

Opcja **Odwrócenie** odwraca działanie trymera. Jest to przydatne w akcjach mikserów.

##### Pełny zakres {: #full-range }

Domyślnie trymery mają zakres ±25%. Po użyciu trymera jako źródła możesz zmienić ten zakres na ±100%. W tym celu zaznacz pole trymera i przytrzymaj Enter.

#### Ignoruj wejście trenera {: #ignore-trainer-input }

![Opcja Ignoruj wejście trenera w ustawieniach przełącznika logicznego](../assets/model-lsw-ignore-trainer-input.png)

W przełącznikach logicznych ta opcja pozwala pominąć sygnały z wejścia trenera. Typowe zastosowanie to wykrywanie ruchu drążka trenera, np. steru wysokości, aby mógł natychmiast przejąć sterowanie w razie problemu. Dzięki tej opcji drążki ucznia nie wyzwalają przełącznika logicznego.

### Opcje zmiennych {: #var-options }

![Opcje zmiennej użytej jako źródło](../assets/source-var-options.png)

#### Odwrócenie {: #invert_3 }

Włączenie opcji **Odwrócenie** zmienia znak wartości zmiennej w tym miejscu.

#### Ignoruj zakres {: #ignore-range }

Niektóre parametry mają zakresy asymetryczne. Przykładowo w ustawieniach kanałów minimum ma zakres od −150% do 0%, a maksimum od 0% do +150%. Jeśli używasz zmiennej jako źródła dla minimum lub maksimum, a jej zakres jest inny niż zakres parametru, włącz **Ignoruj zakres**. Pozwoli to uniknąć nieoczekiwanych wartości wynikających z przeliczania zakresu.

### Opcje czujników {: #sensor-options }

![Opcje źródła telemetrycznego](../assets/source-sensor-options.png)

W oknie opcji źródła telemetrycznego można wybrać jego wartość maksymalną lub minimalną.

![Dodatkowe opcje czujnika telemetrycznego](../assets/source-sensor-maxi.png)

Niektóre czujniki mają własne dodatkowe opcje.
