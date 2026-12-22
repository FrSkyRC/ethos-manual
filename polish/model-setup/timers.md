# Liczniki

![Kafelek Liczniki w menu Model](../assets/model-icon-timers.png)

![Lista liczników modelu](../assets/model-timers.png)

ETHOS udostępnia osiem liczników. Każdy może zliczać czas w górę lub w dół.

Aby dodać licznik, dotknij przycisku [+] obok nagłówka listy.

![Opcje wybranego licznika](../assets/model-timers-action-select.png)

Dotknij wiersza licznika, aby otworzyć menu. Możesz go wyzerować, edytować, przenieść lub skopiować i wkleić ustawienia.

## Licznik odliczający w dół {: #countdown-timer }

![Ustawienia licznika odliczającego w dół](../assets/model-timer1-edit.png)

### Wartość {: #value }

Pole pokazuje bieżącą wartość licznika.

### Nazwa {: #name }

Nadaj licznikowi nazwę.

### Tryb {: #mode }

Licznik może odliczać **W górę** lub **W dół**.

### Wartość początkowa {: #start-value }

W trybie **W dół** licznik zaczyna od tej wartości i odlicza do zera.

### Warunek startu {: #start-condition }

Spełnienie warunku startu uruchamia licznik. Przy domyślnym warunku zatrzymania licznik działa tak długo, jak długo jest spełniony warunek startu. Jeśli ustawisz inny warunek zatrzymania, licznik uruchomi się po pierwszym spełnieniu warunku startu. Od tej chwili jego działaniem steruje warunek zatrzymania.

### Warunek zatrzymania {: #stop-condition }

Przy domyślnym ustawieniu licznik jest sterowany przez warunek startu.

![Warunek zatrzymania licznika powiązany z telemetrią](../assets/model-timer1-edit-stop.png)

Przy innym ustawieniu uruchomiony licznik zatrzymuje się, gdy warunek zatrzymania jest spełniony, i wznawia pracę, gdy warunek przestaje być spełniony.

W przykładzie licznik startuje po spełnieniu warunku **Gaz aktywny** i zatrzymuje się, gdy telemetria przestaje być aktywna.

### Źródło tempa zliczania {: #proportional-timing-source }

Po wybraniu **---** licznik odmierza czas rzeczywisty. Możesz też wybrać źródło, np. drążek lub kanał gazu, od którego zależy prędkość zliczania. Przy −100% licznik stoi, przy +100% zlicza w czasie rzeczywistym, a między tymi wartościami prędkość zliczania zmienia się proporcjonalnie.

![Dalsze ustawienia licznika i przycisk dodawania akcji](../assets/model-timer1-add-action.png)

### Reset {: #reset }

Licznik możesz zresetować pozycją przełącznika lub trymera albo za pomocą przełącznika funkcyjnego lub logicznego. Dopóki warunek resetu jest spełniony, licznik pozostaje na wartości początkowej.

### Zapamiętuj stan {: #persistent }

Po włączeniu tej opcji aparatura zapisze stan licznika przy wyłączeniu zasilania lub zmianie modelu. Po ponownym wczytaniu modelu licznik odzyska zapisaną wartość.

### Głos {: #voice }

Wybierz głos komunikatów. Zobacz [Wybór pakietów głosowych](../system-setup/general.md#choice-of-voices).

### Akcje dźwiękowe {: #audio-actions }

Akcje dźwiękowe określają, jakie komunikaty lub sygnały odtworzy licznik i kiedy to nastąpi.

Wybierz **Dodaj akcję dźwiękową**.

![Ustawienia akcji Odliczanie](../assets/model-timer1-action-countdown.png)

Wybierz rodzaj akcji. W przykładzie pokazano **Odliczanie**.

#### Start {: #start }

Ustaw czas pozostały na liczniku, od którego ma się zacząć odliczanie głosowe.

#### Krok {: #step }

Ustaw odstęp między komunikatami o pozostałym czasie. Maksymalna wartość to 10 minut (600 s).

#### Wibracje {: #haptic }

Po włączeniu tej opcji aparatura wibruje podczas komunikatów.

![Lista rodzajów akcji dźwiękowych licznika](../assets/model-timer1-action-type-select.png)

Dostępne akcje to **Odliczanie** (głosem), **Sygnał** (tonem), **Odtwórz plik** i **Odczytaj wartość**.

![Podsumowanie akcji dźwiękowych dla licznika odliczającego w dół](../assets/model-timer1-actions-summary.png)

W przykładzie ustawiono trzy akcje.

1. Gdy pozostaną dwie minuty, licznik zacznie podawać pozostały czas co 30 s. Komunikatom będą towarzyszyć wibracje.
2. Gdy pozostanie 10 s, licznik zacznie emitować sygnał co sekundę. Włączono także wibracje.
3. Po dojściu do zera licznik odtworzy plik `timer-1-elapsed` i włączy wibracje.

Aby dodać kolejny wiersz, dotknij **Dodaj**. Ułóż akcje według priorytetu, umieszczając na końcu akcję o najwyższym priorytecie.

## Licznik odliczający w górę {: #count-up-timer }

![Ustawienia licznika odliczającego w górę](../assets/model-timer2-edit.png)

### Wartość {: #value_1 }

Pole pokazuje bieżącą wartość licznika.

### Nazwa {: #name_1 }

Nadaj licznikowi nazwę.

### Tryb {: #mode_1 }

Licznik może odliczać **W górę** lub **W dół**.

### Wartość alarmu {: #alarm-value }

![Widżet licznika z czerwoną wartością po upływie ustawionego czasu](../assets/model-timers-widget.png)

W trybie **W górę** ustawienie **Alarm / Start** określa czas, po którym licznik sygnalizuje upływ ustawionego czasu. Licznik nadal zlicza, ale jego wartość w widżetach zmienia kolor na czerwony.

### Warunek startu {: #start-condition_1 }

Spełnienie warunku startu uruchamia licznik. Przy domyślnym warunku zatrzymania licznik działa tak długo, jak długo jest spełniony warunek startu. Jeśli ustawisz inny warunek zatrzymania, licznik uruchomi się po pierwszym spełnieniu warunku startu. Od tej chwili jego działaniem steruje warunek zatrzymania.

### Warunek zatrzymania {: #stop-condition_1 }

Przy ustawieniu domyślnym licznik jest sterowany przez warunek startu.

Przy innym ustawieniu uruchomiony licznik zatrzymuje się, gdy warunek zatrzymania jest spełniony, i wznawia pracę, gdy warunek przestaje być spełniony.

### Źródło tempa zliczania {: #proportional-timing-source_1 }

Po wybraniu **---** licznik odmierza czas rzeczywisty. Możesz też wybrać źródło, np. drążek lub kanał gazu, od którego zależy prędkość zliczania. Przy −100% licznik stoi, przy +100% zlicza w czasie rzeczywistym, a między tymi wartościami prędkość zliczania zmienia się proporcjonalnie.

### Reset {: #reset_1 }

Licznik możesz zresetować pozycją przełącznika lub trymera albo za pomocą przełącznika funkcyjnego lub logicznego. Dopóki warunek resetu jest spełniony, licznik pozostaje na wartości początkowej.

### Zapamiętuj stan {: #persistent_1 }

Po włączeniu tej opcji aparatura zapisze stan licznika przy wyłączeniu zasilania lub zmianie modelu. Po ponownym wczytaniu modelu licznik odzyska zapisaną wartość.

### Głos {: #voice_1 }

Wybierz głos komunikatów. Zobacz [Wybór pakietów głosowych](../system-setup/general.md#choice-of-voices).

### Akcje dźwiękowe {: #audio-actions_1 }

Możesz ustawić niezależne akcje dźwiękowe dla poszczególnych progów licznika.

![Podsumowanie akcji dźwiękowych dla licznika zliczającego w górę](../assets/model-timer2-actions-summary.png)

W przykładzie ustawiono trzy akcje.

1. Przy wskazaniu 1:00 licznik zacznie podawać komunikaty co 30 s. W tym przykładzie alarm ustawiono na 2:00. Komunikatom będą towarzyszyć wibracje.
2. Gdy do wartości alarmu pozostanie 10 s, licznik zacznie emitować sygnał co sekundę. Włączono także wibracje.
3. Po osiągnięciu wartości alarmu licznik odtworzy plik `timer-2-elapsed` i włączy wibracje.

Aby dodać kolejny wiersz, dotknij **Dodaj**. Ułóż akcje według priorytetu, umieszczając na końcu akcję o najwyższym priorytecie.
