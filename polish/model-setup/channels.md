# Kanały

![Kafelek Kanały w menu Model](../assets/model-icon-outputs.png)

W [mikserze](mixes.md) określasz działanie poszczególnych funkcji sterujących. W menu **Kanały** dostosowujesz wyniki miksów do mechaniki modelu, np. serw, popychaczy, powierzchni sterowych i innych napędów. Możesz ustawić minimalne i maksymalne wychylenia, odwrócić kierunek pracy serwa lub kanału, wyregulować środek PWM albo dodać przesunięcie za pomocą subtrymu. Możesz także użyć krzywej, aby skorygować ruch mechanizmu, lub wyrównać pracę kilku kanałów. Kanały są wyjściami. Przy domyślnych ustawieniach protokołu kanał **KN1** odpowiada gniazdu serwa nr 1 w odbiorniku.

Aparaturę konfigurujesz w procentach, a serwa i pozostałe urządzenia wykonawcze są sterowane sygnałem PWM (*Pulse Width Modulation*) o szerokości impulsu wyrażonej w mikrosekundach.

| Wartość kanału | Szerokość impulsu PWM |
| --- | --- |
| −150% | 732 µs |
| −100% | 988 µs |
| 0% | 1500 µs |
| +100% | 2012 µs |
| +150% | 2268 µs |

Jeśli do kanału nie przypisano żadnego miksu albo wszystkie przypisane miksy są nieaktywne, jego wyjście ma wartość neutralną (0%, 1500 µs). Upewnij się, że każdy używany kanał ma aktywny miks. Na kanale gazu wartość neutralna oznacza połowę gazu.

![Monitor kanałów z paskami miksera i wyjść](../assets/model-outputs.png)

W menu **Kanały** przy każdym kanale widać dwa paski. Dolny, zielony, pokazuje wynik miksów na tym kanale. Górny, pomarańczowy, pokazuje w procentach i mikrosekundach wartość wyjściową po przetworzeniu w menu **Kanały**. Ta wartość jest wysyłana do odbiornika. Na ilustracji wynik miksów i wyjście kanału gazu **KN3** są równe −100%.

Wyszarzone odcinki pomarańczowego paska oznaczają granice ustawione w polach **Minimum** i **Maksimum**. Sposób ich ustawiania opisano poniżej.

Kanały niewysyłane do modułu RF mają ciemniejsze tło. Na ilustracji jest transmitowanych osiem kanałów, wyróżnionych jaśniejszym tłem.

Ikony ![Odwrócony kierunek](../assets/icon_inverted.png) ![Krzywa](../assets/icon_curve.png) ![Spowolnienie](../assets/icon_slow.png) ![Równoważenie](../assets/icon_balance.png) oznaczają odpowiednio zmianę domyślnego [kierunku](#direction), ustawienie [krzywej](#curve) lub [spowolnienia](#slow-updown) oraz skonfigurowane [równoważenie kanałów](#balance-channels).

Aby szybko otworzyć monitor kanałów z menu **Mikser** lub **Fazy lotu**, przytrzymaj [ENT].

## Ustawienia kanału {: #channels-setup }

Dotknij kanału, którego ustawienia chcesz sprawdzić lub zmienić.

![Ustawienia kanału gazu](../assets/model-outputs-throttle-edit.png)

### Podgląd kanału {: #channel-preview }

Podgląd znajduje się u góry ekranu ustawień. W domyślnym motywie wartość miksów jest zielona, a wartość wyjścia kanału pomarańczowa.

Wyszarzone odcinki pomarańczowego paska oznaczają granice ustawione w polach **Minimum** i **Maksimum**.

### Nazwa {: #name }

Możesz zmienić nazwę kanału.

### Kierunek {: #direction }

Pole **Kierunek** zmienia kierunek wyjścia kanału. Zwykle używa się go do odwrócenia pracy serwa.

![Odwrócony kierunek](../assets/icon_inverted.png) Przy odwróconym kanale na jego pasku pojawia się ikona podwójnej strzałki. Powyżej widać ją przy kanale 6, **Flap1 L**.

Zmiana kierunku nie wpływa na miksy sterujące kanałem ani nie zamienia jego wartości **Minimum** i **Maksimum**.

### Minimum i Maksimum {: #minmax }

**Minimum** i **Maksimum** wyznaczają nieprzekraczalne granice wychyleń. Ustaw je tak, aby mechanika modelu nie blokowała się na krańcach ruchu. Są to ustawienia zakresu pracy, więc zmniejszenie ich wartości zmniejsza wychylenie w całym zakresie po danej stronie. Domyślne granice to −100,0% i +100,0%. Można je zwiększyć do −150,0% i +150,0%.

Wyszarzone odcinki pomarańczowego paska pokazują ustawione granice.

#### Uwaga dotycząca SBUS {: #warning }

W układzie redundantnym z SBUS zakres ruchu serwa jest ograniczony do około ±125%.

Zakres dostępnych wartości **Minimum** to od −150% do 0%, a **Maksimum** od 0% do +150%. Jeśli używasz zmiennej jako źródła i ma ona inny zakres, włącz ignorowanie zakresu zmiennej, aby uniknąć przeliczania wartości. Zobacz [Opcje zmiennej](../user-interface-and-navigation/editing-controls.md#var-options).

![Ostrzeżenie o przekroczeniu zakresu SBUS](../assets/model-outputs-sbus-warning.png)

Jeśli główny odbiornik steruje wyjściami PWM poza zakresem ±125% i przejdzie w stan **Failsafe**, położenia przekazywane z odbiornika zapasowego przez SBUS będą ograniczone do ±125%.

Jeśli główny odbiornik podaje na wyjściu np. więcej niż +125%, w chwili przełączenia na odbiornik zapasowy wyjście zmieni się na +125%.

#### Wskazanie regulowanego końca zakresu {: #setup-aid }

![Podświetlenie końca zakresu podczas ustawiania steru wysokości](../assets/model-outputs-elevator-edit.png)

W czasie regulacji granic kanału aktualnie regulowany koniec zakresu jest wyróżniony pogrubieniem.

Aby np. ustawić **Maksimum** kanału steru wysokości, przesuń drążek lekko do przodu. Aparatura wyróżni wartość **Maksimum**. Po przesunięciu drążka do tyłu wyróżni **Minimum**.

### Środek/Subtrym {: #centersubtrim }

**Subtrym** dodaje przesunięcie do wyjścia, np. aby wycentrować ramię serwa. Ustawienia krańcowe pozostają takie same.

#### Uwaga dotycząca subtrymu {: #warning_1 }

Duże wartości subtrymu powodują wyraźnie nierówne wychylenia serwa po obu stronach środka. Jeśli potrzebujesz dużego przesunięcia, użyj miksu **Przesunięcie**.

### Środek PWM {: #pwm-center }

**Środek PWM** działa podobnie jak subtrym, ale przesuwa cały zakres ruchu serwa, łącznie z położeniami krańcowymi. Zmiany nie zobaczysz na monitorze kanałów, bo zachodzi przy sterowaniu serwem. Możesz w ten sposób wycentrować powierzchnię sterową niezależnie od trymowania.

### Krzywa {: #curve }

Możesz zmienić przebieg sygnału wyjściowego za pomocą **Expo** lub własnej krzywej. W menu możesz wybrać istniejącą krzywą albo utworzyć nową. Po wybraniu krzywej pojawi się przycisk **Edytuj**.

![Krzywa](../assets/icon_curve.png) Gdy ustawisz krzywą, na pasku kanału pojawi się jej ikona. Powyżej widać ją przy kanale 5, **Rudders**.

### Krzywa równoważenia {: #balance-curve }

Krzywa równoważenia jest tworzona automatycznie po użyciu funkcji [Równoważ kanały](#balance-channels). Możesz za jej pomocą zsynchronizować ruch dwóch, trzech lub czterech kanałów.

### Spowolnienie w górę i w dół {: #slow-updown }

Możesz spowolnić zmianę sygnału wyjściowego, np. aby zwolnić ruch podwozia napędzanego zwykłym serwem proporcjonalnym. Wartość oznacza liczbę sekund potrzebnych na zmianę wyjścia od 0 do +100%.

![Spowolnienie](../assets/icon_slow.png) Po ustawieniu spowolnienia na pasku kanału pojawia się ikona zegara. Powyżej widać ją przy kanałach 6 (**Flap1 L**) i 7 (**Flap2 R**).

### Opóźnienie {: #delay }

Opóźnienie możesz ustawić w [przełącznikach logicznych](logic-switches.md).

### Zamiana kanałów {: #swap-channels }

![Opcja Zamień kanały](../assets/model-outputs-swap-channels-select.png)

Funkcja **Zamień kanały** umożliwia zamianę dwóch wyjść.

![Wybór drugiego kanału do zamiany](../assets/model-outputs-swap-channels.png)

W oknie zamiany pierwsze pole jest już uzupełnione. Wybierz drugi kanał i dotknij **OK**. Kanały są zamieniane natychmiast. Aparatura odpowiednio aktualizuje przypisania w miksach i pozostałych ustawieniach.

### Resetowanie ustawień {: #reset-settings }

![Opcja Resetuj ustawienia dla kanału](../assets/model-outputs-reset-select.png)

**Resetuj ustawienia** przywraca wartości domyślne w wybranym kanale. Przed resetem aparatura poprosi o potwierdzenie.

Korzystaj z tej opcji, gdy kanał przestał być używany i będzie później przypisany do innej funkcji.

### Równoważenie kanałów {: #balance-channels }

Funkcja **Równoważ kanały** umożliwia zsynchronizowanie ruchu pary kanałów lub grupy do czterech kanałów. Nierówny ruch klap może wywołać niepożądane przechylenie, a nierówny gaz w modelu wielosilnikowym może powodować odchylenie.

#### Przegląd {: #overview }

Aparatura automatycznie tworzy dla każdego wybranego kanału krzywą korygującą różnice w wychyleniu. Możesz wybrać liczbę punktów. Porównaj rzeczywiste położenia powierzchni sterowych, np. klap, w kolejnych punktach i wyreguluj krzywe tak, aby ruch powierzchni był zgodny.

#### Przygotowanie {: #prerequisites }

1. Ustaw kierunki serw tak, aby powierzchnie poruszały się we właściwych kierunkach.
2. Przy neutralnych wartościach miksów możesz użyć opcji **Środek PWM**, aby ustawić ramiona serw pod kątem prostym.
3. Ustaw **Minimum**, **Maksimum** i **Subtrym**.
4. Skonfiguruj pozostałe krzywe.
5. Skonfiguruj spowolnienie.
6. Uruchom **Równoważ kanały** i wyrównaj położenia powierzchni w kilku punktach zakresu ruchu.

#### Użycie funkcji {: #how-to-use }

![Opcja Równoważ kanały w ustawieniach kanału](../assets/model-outputs-balance-select.png)

Otwórz ustawienia lewego skrajnego kanału w grupie, którą chcesz wyrównać. W przykładzie jest to kanał 6, **Flap1 L**. Przewiń w dół i dotknij **Równoważ kanały**.

![Okno wyboru kanałów do równoważenia](../assets/model-outputs-balance-choose_channels.png)

Otworzy się lista kanałów.

![Zaznaczenie kanałów 6 i 7](../assets/model-outputs-balance-choose-ch7-and-ch6.png)

Wybierz kanały w kolejności, w której mają być wyświetlane. W przykładzie kanał **KN6 (Flap1 L)** jest już zaznaczony, ponieważ z niego otwarto funkcję.

W aparaturze bez ekranu dotykowego zaznacz kanał enkoderem i naciśnij [ENT]. Następnie naciśnij [PAGE], aby podświetlić **OK**, i zatwierdź przyciskiem [ENT].

![Porównanie krzywych kanałów 6 i 7](../assets/model-outputs-balance-ch7-and-ch6.png)

Kanały pojawią się w kolejności wyboru. Tutaj najpierw wybrano domyślny **KN6 (Flap1 L)**, a potem **KN7 (Flap2 R)**. Oś X pokazuje wynik miksów, a oś Y wartość korekty równoważenia.

![Edycja krzywej kanału z włączonym magnesem](../assets/model-outputs-balance-ch6-magnet-on.png)

Dotknij wykresu kanału lub zaznacz go i naciśnij [ENT], aby edytować krzywą. Podczas edycji możesz przełączać kanały przyciskiem [PAGE].

Przed regulacją ustaw źródło tak, aby pionowy biały znacznik wartości X pokrył się z wybranym punktem krzywej.

##### Przyciski menu {: #menu-buttons }

![Automatyczne wejście analogowe](../assets/Pictures/modelset_channels_auto_analog.png) Możesz użyć źródła przypisanego w miksach kanału albo wybrać inne wejście analogowe. Przy automatycznym wyborze pierwszy poruszony drążek, suwak lub potencjometr staje się źródłem osi X w wykresie i w modelu.

![Wybór najbliższego punktu](../assets/Pictures/modelset_channels_nearest_point.png) Po włączeniu magnesu aparatura automatycznie zaznacza najbliższy punkt na osi X. Możesz go wtedy regulować enkoderem. Przed regulacją ustaw wejście tak, aby znacznik pokrył się z punktem krzywej.

![Blokada wejść](../assets/Pictures/modelset_channels_input_lock.png) Dotknięcie ikony lub naciśnięcie [ENT] podczas edycji wykresu włącza lub wyłącza blokadę. Przy włączonej blokadzie wszystkie wejścia zachowują aktualne wartości. Możesz puścić drążek, aby przyjrzeć się powierzchniom podczas regulacji krzywej.

![Konfiguracja krzywych](../assets/Pictures/modelset_channels_curve_config.png) Otwiera ustawienia wybranych kanałów. Możesz zmienić liczbę punktów dla wszystkich lub tylko niektórych krzywych i zdecydować, czy krzywe mają być wygładzone.

**?** otwiera pomoc. Możesz ją również wywołać przyciskiem [MDL].

![Edycja krzywej kanału z wyłączonym magnesem](../assets/model-outputs-balance-ch6-magnet-off.png)

W przykładzie magnes jest wyłączony. Punkt do edycji jest podświetlony. Między punktami możesz przechodzić przyciskami [SYS] i [DISP].

Przed zmianą ustaw wejście tak, aby znacznik na osi X pokrył się z wybranym punktem.

#### Równoważenie do czterech kanałów {: #multichannel-option }

![Równoważenie czterech kanałów](../assets/model-outputs-balance-ch2-9-8-1.png)

Możesz równoważyć do czterech kanałów jednocześnie. Wybieraj je w kolejności, w której mają być wyświetlane, zwykle od lewej i naprzemiennie od zewnątrz do środka. Powyżej pokazano przypisania kanałów odbiornika TD SR12.

#### Sprawdzanie, edycja i czyszczenie krzywej {: #review-edit-or-clear-balance-curve }

![Opcje istniejącej krzywej równoważenia](../assets/model-outputs-balance-curve-edit.png)

Po zrównoważeniu kanału możesz obejrzeć, edytować lub usunąć krzywą w jego ustawieniach.

![Równoważenie](../assets/Pictures/modelset_channels_balance.png) Ikona równoważenia pojawia się na pomarańczowym pasku kanału. W przykładzie jest też ikona zmiany kierunku. Widać, że wartość wyjścia ma przeciwny znak do wartości z miksera.
