# Trymy

![Kafelek Trymy w menu Model](../assets/model-icon-trims.png)

W menu **Trymy** zmienisz zakres, krok i sposób działania trymera każdego z czterech drążków. Ustawisz tutaj także przypisanie trymerów do innych drążków oraz trym natychmiastowy.

Aparatury X20 Pro/R/RS i X18 mają dwa dodatkowe trymery, T5 i T6, które można wykorzystać do regulacji w locie. W razie potrzeby możesz także utworzyć dodatkowe trymy.

![Ustawienia trymerów czterech drążków](../assets/model-trims.png)

Każdy drążek ma własne ustawienia trymera.

![Ustawienia dodatkowych trymerów T5 i T6](../assets/model-trims-pro-t5-t6.png)

W X20 Pro i X18 dostępne są także ustawienia trymerów T5 i T6.

## Ustawienia trymerów {: #trim-settings }

### Zakres {: #range }

Domyślny zakres trymera to ±25%. Możesz go zwiększyć do pełnego zakresu drążka, czyli ±100%. Przy dużym zakresie unikaj zbyt długiego przytrzymywania trymera, ponieważ duża korekta może uniemożliwić bezpieczne sterowanie modelem.

Na ekranie głównym domyślny zakres jest wyświetlany jako od −100 do +100. Dla zakresu ±100% wskazanie wynosi od −400 do +400, czyli czterokrotnie więcej.

### Krok {: #step }

![Opcje kroku trymera](../assets/model-trims-step-options.png)

Ustawienie kroku pozwala wyłączyć trym lub określić wielkość zmiany po jednym naciśnięciu. Dostępne są opcje **Bardzo dokładny**, **Dokładny**, **Średni**, **Zgrubny**, **Wykładniczy** i **Definiowany**. Krok wykładniczy jest mały blisko środka i rośnie wraz z oddalaniem się od niego. W trybie **Definiowany** możesz podać krok w procentach.

Przy domyślnym zakresie ±25% krok impulsu na naciśnięcie wynosi:

| Krok | Zmiana impulsu |
| --- | --- |
| Bardzo dokładny | 0,5 µs |
| Dokładny | 1 µs |
| Średni | 2 µs |
| Zgrubny | 4 µs |
| Wykładniczy | od 0,3 µs do 16 µs |

Dla kroku definiowanego zmiana zależy również od zakresu trymera.

| Zakres trymera | Krok 1% | Krok 100% |
| --- | --- | --- |
| ±25% | 1 µs | 128 µs |
| ±100% | 5 µs | 512 µs |

### Tryb {: #mode }

![Ustawienie trybu trymera steru wysokości](../assets/model-trims-mode-elevator.png)

Domyślnie trymy są zawsze aktywne. Możesz skonfigurować ich działanie zależnie od wybranych warunków.

Zmiana trybu zeruje wartość trymera. Do wyboru są cztery tryby.

#### WYŁ {: #off }

![Opcja wyłączenia trymera](../assets/model-trims-mode-option-off.png)

Ustawienie **WYŁ** wyłącza trym dla drążka.

W modelach z napędem elektrycznym można np. wyłączyć trym gazu i przypisać jego przełącznik do regulacji zmiennej. Zobacz [Użycie trymera do regulacji zmiennej](variables-vars.md).

#### Tryb uproszczony {: #easy-mode }

![Opcja Tryb uproszczony](../assets/model-trims-mode-option-easy.png)

W tym trybie wszystkie fazy lotu korzystają z jednej wspólnej wartości dla danego trymera. Zwykle wystarcza to dla lotek i steru kierunku, gdy ich trymy nie zmieniają się między fazami lotu.

#### Trym niezależny per Faza Lotu {: #independent-per-flight-mode }

![Opcja niezależnego trymera dla każdej fazy lotu](../assets/model-trims-mode-option-fm.png)

#### Użytkownika {: #custom }

![Wybór własnego trybu działania trymera](../assets/model-trims-mode-elevator-custom-select.png)

W trybie **Użytkownika** możesz zdefiniować odrębne zachowania trymera.

![Przycisk Dodaj zachowanie](../assets/model-trims-mode-elevator-add-behaviour.png)

Po wybraniu tego trybu pojawi się sekcja **Zachowanie**. Wybierz **Dodaj zachowanie**.

![Nowy wiersz zachowania trymera](../assets/model-trims-mode-elevator-edit-behaviour.png)

Na liście pojawi się nowy wiersz.

![Dostępne zachowania trymera](../assets/model-trims-mode-elevator-edit-behaviour-offset.png)

Na początku dostępne są następujące zachowania:

- **Odłączony**
- **Zwykły** (domyślne)
- **Równe Domyślny**
- **Przesunięcie + Domyślny**

##### Wyłączenie trymera pod warunkiem {: #disable-trims }

![Wybór zachowania Odłączony](../assets/model-trims-mode-elevator-edit-behaviour-unplugged.png)

Opcja **Odłączony** pozwala wyłączyć trym w określonych warunkach.

![Wybór warunku wyłączającego trymer](../assets/model-trims-mode-unplugged-select.png)

Zmień **Zawsze włączony** na żądany warunek. Aby całkowicie wyłączyć trymer, ustaw jego tryb na **WYŁ**.

##### Wartość równa innemu trymerowi {: #equal-to-another-trim }

![Wybór wartości równej wartości trymera z innego warunku](../assets/model-trims-mode-elevator-edit-behaviour-equal.png)

Trym przy określonym warunku może przyjmować tę samą wartość co trym ustawiony dla innego warunku.

##### Przesunięcie względem innego trymera {: #offset-another-trim }

![Wybór przesunięcia względem trymera domyślnego](../assets/model-trims-mode-elevator-edit-behaviour-offset.png)

Możesz ustawić, aby przy określonym warunku niezależna poprawka dodawała się do wartości trymera z innego warunku.

##### Przykład trymera z przesunięciem {: #offset-trim-example }

W wielu modelach najpierw ustawia się bazowy trym steru wysokości dla zwykłego lotu, a dla pozostałych faz dodaje poprawki względem tej wartości.

W szybowcu bazową fazą jest często **Cruise** (przelot). Najpierw wytrymuj w niej ster wysokości do lotu poziomego.

Następnie dodaj dwa zachowania dla faz **Speed** (szybki lot) i **Thermal** (termika).

![Opcja dodawania przesunięcia do trymera domyślnego](../assets/model-trims-mode-elevator-edit-behaviour-offset.png)

![Trymer z przesunięciem w fazie Speed](../assets/model-trims-mode-elevator-custom-speed.png)

W pierwszym zachowaniu wybierz dodawanie przesunięcia do trymera domyślnego i ustaw warunek **FL5 (Speed)**. Zmiany trymera w tej fazie będą zapisywane jako poprawka do wartości bazowej z **FL0 (Cruise)**. Faza **Speed** ma więc własną poprawkę, a jej wynik nadal zależy od trymera bazowego.

![Opcje zachowania odwołujące się do fazy Speed](../assets/model-trims-mode-elevator-custom-select-2.png)

Podczas ustawiania drugiego zachowania można już wybrać wartość równą trymerowi z **FL5 (Speed)** lub dodać do niego przesunięcie. Obie opcje pojawiły się po dodaniu pierwszego zachowania.

![Dwa przesunięcia trymera dla faz Speed i Thermal](../assets/model-trims-mode-elevator-custom-speed-thermal.png)

W drugim zachowaniu również wybierz przesunięcie względem trymera domyślnego i ustaw warunek **FL4 (Thermal)**. Zmiany trymera w termice będą wtedy zapisywane jako osobna poprawka do wartości bazowej z **FL0 (Cruise)**.

Jeśli po zmianie położenia środka ciężkości zmienisz trym w fazie bazowej, wartości w fazach **Speed** i **Thermal** zmienią się o tyle samo.

### Audio {: #audio }

Dźwięk trymera można wyłączyć, np. jeśli jego przełącznik został przypisany do innej funkcji.

### Przenieś trym do subtrymu {: #move-trim-to-subtrim }

![Opcja przeniesienia trymera do subtrymu](../assets/model-trims-mode-elevator-trim-to-subtrim-select.png)

Po wytrymowaniu modelu do lotu poziomego możesz przenieść wybraną wartość trymera, np. steru wysokości, do pola **Subtrym** w menu **Kanały**. Wartość trymera na ekranie głównym wróci do zera. Łatwiej wtedy zauważyć późniejszą zmianę trymu.

![Wybór trymera do przeniesienia](../assets/model-trims-mode-elevator-trim-to-subtrim-options.png)

Po uruchomieniu opcji z ustawień trymera steru wysokości ten trymer jest zaznaczony domyślnie. Możesz dodać kolejne pozycje lub skorzystać z ogólnej opcji [Przenieś trymy do subtrymów](#move-trims-to-subtrims), która domyślnie zaznacza wszystkie trymy.

## Dodatkowe trymy {: #additional-trims }

![Opcja Dodaj dodatkowy trym](../assets/model-trims-add-trim-select.png)

Wybierz **Dodaj dodatkowy trym**, aby utworzyć nowy trymer.

![Ustawienia dodatkowego trymera](../assets/model-trims-add-trim-edit.png)

### Nazwa {: #name }

Nadaj trymerowi nazwę.

### Góra {: #up }

Wybierz źródło zwiększające wartość trymu.

### Dół {: #down }

Wybierz źródło zmniejszające wartość trymu.

### Zakres {: #range_1 }

Zobacz [Zakres](#range) standardowych trymerów.

### Krok {: #step_1 }

Zobacz [Krok](#step) standardowych trymerów.

### Tryb {: #mode_1 }

Zobacz [Tryb](#mode) standardowych trymerów.

### Audio {: #audio_1 }

Możesz wyłączyć standardowy dźwięk trymera, np. jeśli został przypisany do innej funkcji.

## Przypisanie do drążków {: #cross-trim }

![Przypisywanie trymerów do drążków](../assets/model-trims-cross-edit.png)

Możesz wybrać, który trymer będzie odpowiadał każdemu drążkowi. W przykładzie dodatkowe trymery T5 i T6 są dostępne w aparaturach X20 Pro i X18.

## Trym natychmiastowy {: #instant-trim }

![Konfiguracja trymu natychmiastowego](../assets/model-trims-instant-trim.png)

W chwili aktywacji funkcja dodaje bieżące położenia drążków do odpowiadających im wartości trymów, również przy zmienionym przypisaniu trymerów. Przypisz ją do przełącznika, do którego możesz sięgnąć bez puszczania drążków. W locie prostym i poziomym aktywuj funkcję, aby od razu zapisać potrzebne korekty. Po zakończeniu lotu trymującego wyłącz tę funkcję, aby przypadkowo nie nadpisać trymów.

**Trym natychmiastowy** działa wyłącznie w widokach głównych.

## Przenieś trymy do subtrymów {: #move-trims-to-subtrims }

![Polecenie Przenieś trymy do subtrymów](../assets/model-trims-move-trims-to-subtrims.png)

Po wytrymowaniu modelu do lotu poziomego możesz przenieść wartości trymów do pól **Subtrym** w menu **Kanały**. Wskazania trymerów na ekranie głównym wrócą do zera. Łatwiej wtedy zauważyć późniejszą zmianę trymu.

![Wybór trymerów przenoszonych do subtrymów](../assets/model-trims-move-trims-to-subtrims-options.png)

Sprawdź, które trymy zostaną przeniesione. Możesz np. odznaczyć trym gazu.

W modelu z fazami lotu dany kanał może mieć kilka wartości trymu. **Subtrym** ma jedną wartość wspólną dla wszystkich faz, a trym może różnić się między fazami. Funkcja przenosi wartość trymu z aktywnej fazy do subtrymu, zeruje ten trym i odpowiednio koryguje trymy pozostałych faz. Po operacji powierzchnie sterowe powinny zachować te same położenia w każdej fazie lotu.

Duże wartości trymu lub subtrymu mogą powodować nierówne wychylenia po dwóch stronach środka. Lepiej skorygować ustawienie mechanicznie. Przy neutralnych powierzchniach sterowych dąż do uzyskania kąta 90° na połączeniach z popychaczami. Wyjątkiem są klapy, w których można ograniczyć ruch w górę, aby zwiększyć wychylenie w dół. Po ustawieniu mechaniki jak najbliżej 90° skoryguj pozostałą różnicę opcją **Środek PWM**.

Operację można powtórzyć. Wykonuj ją zawsze w tej samej, bazowej fazie lotu. W szybowcu zwykle jest to faza przelotu, którą trymuje się jako pierwszą.
