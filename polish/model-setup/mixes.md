# Mikser

![Kafelek Mikser w menu Model](../assets/model-icon-mixes.png)

W mikserze konfigurujesz funkcje sterujące modelem. Możesz połączyć sygnały z różnych źródeł i przypisać wynik do wybranych kanałów wyjściowych.

## Przepływ sygnału sterującego {: #high-level-control-path-overview }

![Przebieg sygnału od elementów sterujących przez mikser i kanały do napędów w modelu](../assets/control_flow.png)

Sygnał z elementów sterujących aparatury trafia do **Miksera**, gdzie przetwarzają go zaprogramowane miksy. Następnie w menu **Kanały** możesz dostosować sygnał wyjściowy do mechaniki modelu.

W mikserze określasz, co ma robić dany element sterujący. Możesz przekształcać sygnały wejściowe przez wagi, przesunięcia, krzywe, różnicowanie lub spowolnienie, a potem łączyć je według potrzeb.

W menu **Kanały** dopasowujesz wyjścia miksów do serw, popychaczy, powierzchni sterowych, silników i przetworników.

ETHOS udostępnia 120 miksów i 64 kanały wyjściowe. Najniższe numery kanałów zwykle przypisuje się do serw, ponieważ odpowiadają bezpośrednio numerom kanałów w odbiorniku. Wewnętrzny moduł RF obsługuje maksymalnie 24 kanały wyjściowe.

Kanałów o wyższych numerach możesz używać jako kanałów wirtualnych w bardziej złożonych konfiguracjach lub jako rzeczywistych wyjść przy użyciu modułu wewnętrznego i zewnętrznego oraz SBUS. Kolejność kanałów możesz wybrać według własnych preferencji lub przyjętej konwencji, o ile odbiornik nie wymaga konkretnej kolejności. W przykładzie używamy kolejności **LWGK**[^aetr].

[^aetr]: W angielskim interfejsie kolejność **LWGK** to **AETR** (*Aileron, Elevator, Throttle, Rudder*), czyli lotki, ster wysokości, gaz i ster kierunku.

Źródłem miksu może być wejście analogowe, np. drążek, pokrętło lub suwak, a także przełącznik, przycisk, przełącznik logiczny, trymer, kanał, oś żyroskopu, kanał trenera, licznik, czujnik telemetryczny, wartość systemowa (np. napięcie baterii głównej lub baterii zegara) albo wartość specjalna, np. minimum, maksimum lub zero.

Sygnał ze źródła możesz przekształcić przez wagę, zakres wychyleń, przesunięcie lub krzywą, np. Expo. Działanie miksu może zależeć od przełącznika, fazy lotu lub obu tych warunków. Możesz też spowolnić zmianę sygnału. Opóźnienia przełączania ustawia się w przełącznikach logicznych.

Edytor wyświetla podpowiedzi zależne od zaznaczonej opcji. W pierwszym wierszu pokazuje typ miksu, np. **Lotki**, **Ster wysokości** lub **Dowolny miks**.

Możesz zdefiniować do 120 miksów.

![Lista miksów modelu i wykres wybranego miksu](../assets/model-mixes.png)

Jeśli model powstał w kreatorze w menu **Model → Modele**, w mikserze zobaczysz jego podstawowe miksy. Po zaznaczeniu miksu pojawia się jego wykres. Pod wykresem aparatura pokazuje fazę lotu i warunek aktywacji. Jeśli są aktywne, wyświetla je pogrubionym tekstem.

Poza gotowymi miksami najczęściej używanych funkcji możesz dodawać własne miksy. Dotknij przycisku [+] w nagłówku listy miksów.

Każda funkcja sterująca ma własny miks z wykresem.

![Menu wybranego miksu lotek z opcją Edytuj](../assets/model-mixes-ail-edit.png)

Aby edytować miks, dotknij go, a następnie dotknij ponownie i wybierz **Edytuj**. Możesz również przełączyć na [widok według kanałów](#view-per-channel-option-mixes-grouping), przenieść miks wyżej lub niżej, sklonować go albo usunąć.

Nieaktywne miksy są wyszarzone, co ułatwia sprawdzanie konfiguracji.

Przed usunięciem miksu aparatura poprosi o potwierdzenie.

## Miksy lotek, steru wysokości i steru kierunku {: #aileron-elevator-rudder-mixes }

Poniżej opisano miks lotek. Miksy steru wysokości i kierunku konfiguruje się podobnie.

![Podstawowe ustawienia miksu lotek](../assets/model-mixes-ail.png)

### Nazwa {: #name }

Domyślna nazwa to **Lotki**. Możesz ją zmienić.

### Warunek aktyw. {: #active-condition }

Domyślnie zaznaczono **Zawsze włączony**, co zwykle sprawdza się dla lotek. Możesz zamiast tego wybrać położenie przełącznika lub przycisku, przełącznik funkcyjny, fazę lotu, przełącznik logiczny, zdarzenie systemowe (np. odcięcie lub blokadę gazu) albo położenie trymera.

### Fazy lotu {: #flight-modes }

Jeśli model ma dodatkowe [fazy lotu](flight-modes.md), możesz włączać miks tylko w wybranych fazach. Wybierz **Edytuj** i zaznacz fazy, w których miks ma działać.

### Krzywa {: #curve }

![Krzywa Expo ustawiona na 30%](../assets/model-mixes-ail-expo.png)

Jedną z dostępnych krzywych jest **Expo**. Przy domyślnej wartości 0% reakcja jest liniowa. Dodatnia wartość zmniejsza czułość w pobliżu środka, a ujemna ją zwiększa. Na ilustracji ustawiono 30%.

Możesz wybrać wcześniej zdefiniowaną krzywą lub dodać nową. Krzywa zmienia przebieg sygnału w miksie.

Do jednego miksu można przypisać maksymalnie sześć krzywych, każdą z własnym warunkiem. Jeśli spełniony jest więcej niż jeden warunek, działa krzywa położona wyżej na liście. Krzywa jest stosowana przed wagą.

### Waga / Zakres {: #weight-rates }

![Trzy zakresy wychyleń przypisane do położeń przełącznika SB](../assets/model-mixes-ail-weight.png)

Możesz ustawić kilka wag lub zakresów wychyleń[^rates] wybieranych położeniem przełącznika, przełącznikiem funkcyjnym lub logicznym, położeniem trymera albo fazą lotu. Każdy zakres zajmuje osobny wiersz. Domyślny zakres, widoczny w pierwszym wierszu, działa wtedy, gdy pozostałe są nieaktywne. Aby usunąć zakres, dotknij małego krzyżyka po lewej stronie jego wiersza. W przykładzie ustawiono trzy zakresy na przełączniku SB.

[^rates]: Zakresy wychyleń określa się po angielsku jako *rates*. Określenie *dual rates* odnosi się do dwóch przełączanych zakresów.

### Różnicowanie {: #differential }

![Różnicowanie lotek i wykres ich wychyleń](../assets/model-mixes-ail-diff.png)

Różnicowanie umożliwia większe wychylenie w jedną stronę. Gdy lotka idzie dalej w górę niż w dół, zwykle zmniejsza to niepożądane odchylenie i poprawia zachowanie w zakręcie. Dodatnia wartość różnicowania zmniejsza wychylenie lotki w dół, jak na powyższym wykresie. Wartość domyślna to 0, a zakres ustawienia wynosi od −100 do +100.

W przykładzie po przytrzymaniu [ENT] można wybrać źródło zamiast stałej wartości. Wybrano prawy suwak. Wykres pokazuje położenie 50%, które odpowiada wadze zakresu lotek. Suwak pozwala ją regulować w locie.

W miksie steru wysokości różnicowanie pozwala np. ustawić mniejsze wychylenie w dół niż w górę. Bywa stosowane w modelach wyścigowych.

Pole **Różnicowanie** pojawia się, gdy miks ma więcej niż jeden kanał wyjściowy.

W miksie steru kierunku pole pojawia się tylko w modelu z usterzeniem V.

### Trym {: #trim }

Możesz odłączyć przypisany trymer od miksu. Trymer pozostanie dostępny i można go użyć w innej funkcji.

### Liczba wyjść {: #channels-count }

![Wybór dwóch kanałów wyjściowych dla lotek](../assets/model-mixes-ail-ch-count.png)

Pole **Liczba wyjść** określa liczbę wyjść miksu. W przykładzie w kreatorze modelu wybrano dwie lotki.

### Wyjście lewe i prawe {: #output-left-output-right }

Kreator przypisał lewą lotkę do **KN1**, ponieważ w menu **System → Drążki** ustawiono domyślną kolejność **LWGK** i włączono **Zachowaj kolejność kanałów 1-4**. Prawa lotka trafiła na **KN5**.

Przypisania można zmienić. Przed zmianą sprawdź, jakie inne funkcje lub połączenia od nich zależą. Po wyłączeniu opcji **Zachowaj kolejność kanałów 1-4** kreator grupuje wyjścia tej samej funkcji. Dwie lotki zajmą wtedy pierwsze dwa kanały (LLWGK zamiast LWGKL).

Przytrzymaj [ENT] na wybranym wyjściu, aby przejść bezpośrednio do jego ustawień w menu **Kanały**.

Kolory wykresu odpowiadają kolorom wyjść. W przykładzie lewe wyjście i jego krzywa są czerwone, a prawe wyjście i jego krzywa pomarańczowe.

## Miks gazu {: #throttle-mix }

W miksie **Gaz** możesz ustawić **Odcięcie gazu** i **Blokadę gazu**. Odcięcie ma zabezpieczenie sprawdzające położenie gazu. Blokada włącza lub wyłącza zadaną wartość wyjściową.

![Podstawowe ustawienia miksu Gaz](../assets/model-mixes-thr.png)

### Wejście {: #input }

Domyślnym źródłem miksu **Gaz** jest drążek gazu. Możesz wybrać inne wejście analogowe, przełącznik, trymer, kanał, oś żyroskopu, kanał trenera, licznik lub wartość specjalną.

Przytrzymaj [ENT] w polu **Wejście**, aby wyświetlić opcje.

#### Opcje wejścia {: #input-options }

![Menu opcji wejścia miksu Gaz](../assets/model-mixes-thr-options.png)

- **Dodatni** przekazuje do miksu dodatnią połowę zakresu wejścia.
- **Ujemny** przekazuje do miksu ujemną połowę zakresu wejścia.

Te opcje są przydatne w modelach naziemnych, gdzie spust steruje gazem w dodatniej połowie zakresu i hamulcem w ujemnej.

- **Odwrócenie** zmienia kierunek działania wejścia.
- **Ignoruj wejście trenera** sprawia, że sygnał z aparatury ucznia nie wpływa na miks. Zobacz [Ignorowanie wejścia trenera](../model-setup/logic-switches.md).

Zobacz również opis [opcji źródła](../user-interface-and-navigation/editing-controls.md).

### Trym {: #trim_1 }

Możesz zmienić domyślne działanie trymera gazu.

![Wybór trymera przypisanego do gazu](../assets/model-mixes-thr-trim-menu.png)

Do trymowania wyjścia gazu można przypisać trymer steru kierunku, steru wysokości, gazu albo lotek. W aparaturach X20 Pro/R/RS i X18 można przypisać również trymery T5 i T6.

#### Trym min. gazu {: #low-position-trim }

![Trymer minimalnego gazu włączony w miksie Gaz](../assets/model-mixes-thr-trim-low-position.png)

W silnikach żarowych i benzynowych **Trym min. gazu** służy do ustawiania obrotów biegu jałowego. Obroty te mogą zmieniać się np. pod wpływem pogody. Trymer pozwala je skorygować bez zmiany położenia pełnego gazu.

Po włączeniu opcji przy drążku gazu w dolnym położeniu wyjście kanału przechodzi na −75%, jak widać na pasku kanału u dołu ilustracji. Trymer gazu pozwala wtedy regulować obroty biegu jałowego w zakresie od −100% do −50%. Aby gasić silnik przełącznikiem, skonfiguruj **Odcięcie gazu**.

### Odcięcie gazu {: #throttle-cut }

![Ustawienia odcięcia gazu](../assets/model-mixes-thr-cut.png)

Opcja **Odcięcie gazu** ma zabezpieczenie, które pozwala uruchomić silnik tylko z niskiej pozycji gazu.

Możesz połączyć ją z opcją **Trym min. gazu**, aby ustawiać bieg jałowy i gasić silnik w modelach z napędem żarowym lub benzynowym.

#### Warunek aktyw. {: #active-condition_1 }

Warunkiem może być położenie przełącznika, przycisku lub trymera, przełącznik funkcyjny, faza lotu albo przełącznik logiczny.

#### Podtrzymanie {: #sticky }

Gdy **Podtrzymanie** jest włączone, kanał gazu przechodzi na wartość **Wyjście po odcięciu** (domyślnie −100%) natychmiast po włączeniu odcięcia.

Po wyłączeniu **Podtrzymania** aktywne odcięcie przełączy kanał na tę wartość dopiero wtedy, gdy drążek gazu zejdzie poniżej progu zadziałania (domyślnie −85%).

#### Próg zadziałania {: #trigger-value }

**Próg zadziałania** określa wartość wejścia gazu, poniżej której działa zabezpieczenie.

#### Wyjście po odcięciu {: #idle-output-value }

Po wyłączeniu odcięcia kanał gazu może opuścić wartość **Wyjście po odcięciu** dopiero po zejściu wejścia gazu poniżej progu zadziałania. Dzięki temu silnik może ruszyć tylko z niskiej pozycji gazu.

Zabezpieczenie działa też po włączeniu aparatury, jeśli odcięcie gazu jest nieaktywne, a wejście gazu stoi powyżej minimum. Aby odblokować kanał i uruchomić silnik, najpierw obniż gaz poniżej progu zadziałania.

### Blokada gazu {: #throttle-hold }

**Blokada gazu** ustawia zadaną wartość wyjściową bez sprawdzania położenia wejścia gazu.

W modelach z napędem elektrycznym FrSky zaleca użycie **Odcięcia gazu**, które ma zabezpieczenie sprawdzające wejście gazu.

![Ustawienia blokady gazu](../assets/model-mixes-thr-hold.png)

#### Warunek aktyw. {: #active-condition_2 }

Warunkiem może być położenie przełącznika, przycisku lub trymera, przełącznik funkcyjny, faza lotu albo przełącznik logiczny.

#### Wartość {: #value }

Gdy blokada jest aktywna, kanał gazu przyjmuje ustawioną **Wartość**. W modelach z napędem elektrycznym zwykle jest to −100%.

Wartość blokady można również pobierać z wybranego źródła.

### Fazy lotu {: #flight-modes_1 }

Jeśli model ma dodatkowe fazy lotu, możesz ograniczyć działanie miksu do wybranych faz. Dotknij **Edytuj** i zaznacz fazy, w których ma działać.

### Krzywa {: #curve_1 }

Możesz utworzyć krzywą sygnału gazu lub wybrać wcześniej zdefiniowaną. Typowe zastosowanie to krzywa z martwą strefą przy minimalnym gazie. Wyjście pozostaje na −100%, aż przesuniesz drążek o określoną wartość. Pomaga to skompensować niedokładność kalibracji drążka.

### Liczba wyjść {: #channels-count_1 }

![Ustawienie liczby kanałów miksu Gaz](../assets/model-mixes-thr-ch-count.png)

Pole **Liczba wyjść** określa liczbę wyjść miksu. Domyślnie miks gazu ma jedno wyjście.

## Widok wg kanałów {: #view-per-channel-option-mixes-grouping }

Przy złożonej konfiguracji trudno ocenić wpływ poszczególnych miksów na kanał. **Widok wg kanałów** grupuje wszystkie miksy wpływające na wybrany kanał, co ułatwia sprawdzenie ich działania.

![Lista miksów na wyjściu steru wysokości](../assets/model-mixes-chview-elevator.png)

W przykładzie sprawdzimy ster wysokości, zapisany w modelu jako **Elevators**. W powyższej tabeli widać, że ster wysokości jest przypisany do kanału 2 i że inne miksy również mają wyjście na tym kanale.

![Opcja Widok wg kanałów w menu miksu](../assets/model-mixes-chview-select.png)

Dotknij miksu steru wysokości i wybierz **Widok wg kanałów**, aby zobaczyć wpływ wszystkich miksów na ten kanał.

![Suma sygnałów i udział poszczególnych miksów na kanale steru wysokości](../assets/model-mixes-chview-elevator-channel.png)

Na kanał wpływają dwa miksy. Pierwszy bierze sygnał z drążka steru wysokości. Drugi to **Motyl**, zapisany w modelu jako **Butterfly**. Dodaje kompensację sterem wysokości po wysunięciu klap. W zaznaczonym wierszu kanału 2 widać łączną wartość 12%. Drążek daje −3%, a kompensacja dodaje +15%. Gdy zmienisz wysunięcie klap, zmieni się też wartość kompensacji.

W tym widoku wkład każdego miksu jest pokazany na pasku i jako liczba.

### Obsługa widoku według kanałów {: #managing-the-view-per-channel-display }

#### Przechodzenie między kanałami {: #a-moving-between-channels-in-view-per-channel }

![Rozwinięta lista miksów na kanale 2](../assets/model-mixes-chview-elevator-channel.png)

Dotknij zaznaczonego wiersza podsumowania, aby zwinąć miksy kanału.

![Zwinięta lista kanałów](../assets/model-mixes-chview-collapsed.png)

Po zwinięciu kanału 2 przewiń listę i rozwiń inny kanał, aby zobaczyć przypisane do niego miksy.

#### Powrót do widoku tabeli {: #b-switching-back-to-table-view }

![Zaznaczony miks w widoku według kanałów](../assets/model-mixes-chview-elevator-channel-view.png)

Dotknięcie wiersza jednego z miksów otwiera menu. Możesz edytować lub usunąć miks albo przełączyć widok.

![Opcja powrotu do widoku tabeli](../assets/model-mixes-chview-table-view-select.png)

Wybierz **Widok tabeli**, aby wrócić do zwykłej listy miksów.

![Lista miksów po powrocie do widoku tabeli](../assets/model-mixes-chview-back-at-mixes-view.png)

## Biblioteki miksera {: #mixes-libraries }

### Biblioteka samolotów {: #airplane-library }

![Gotowe miksy dla samolotu](../assets/model-mixes-library-airplane.png)

Na ilustracji pokazano gotowe miksy dostępne dla samolotów.

Niektóre pojawiają się tylko wtedy, gdy model ma wymagane kanały. Na przykład miksy sterujące klapami pojawiają się dopiero po skonfigurowaniu klap.

#### Dodawanie miksu {: #add-mix }

![Przycisk dodawania miksu na liście](../assets/model-mixes.png)

Na liście miksów dotknij przycisku [+] obok nagłówków kolumn.

Wybierz gotowy miks z biblioteki. W przykładzie dodajemy **Dowolny miks**.

![Wybór miejsca nowego miksu na liście](../assets/model-mix-free-add-position.png)

Następnie wybierz miejsce nowego miksu. W przykładzie wybrano **Jako ostatni**.

![Nowy miks na końcu listy](../assets/model-mix-free-added.png)

Zaraz po dodaniu miks otwiera się do edycji. Na ilustracji wróciliśmy do listy, aby pokazać dodany miks.

Dotknij pozycji **Dowolny miks**, aby otworzyć jej menu.

![Opcja Edytuj dla dowolnego miksu](../assets/model-mix-free-select-edit.png)

Wybierz **Edytuj**, aby otworzyć ustawienia miksu.

#### Dowolny miks {: #free-mix }

**Dowolny miks** służy do samodzielnego definiowania funkcji. Gotowe miksy mają opcje dostosowane do konkretnego zastosowania. Czasem do odtworzenia działania jednego gotowego miksu potrzebujesz kilku dowolnych miksów.

Wykres po prawej pokazuje sygnał wyjściowy i wpływ zmienianych ustawień.

![Pola edycji dowolnego miksu](../assets/model-mix-free-edit.png)

##### Nazwa {: #name_1 }

Nadaj miksowi nazwę opisującą jego funkcję.

##### Warunek aktyw. {: #active-condition_3 }

Domyślna wartość to **Zawsze włączony**. Możesz wybrać warunek zależny od położenia przełącznika, przycisku lub trymera, przełącznika funkcyjnego lub logicznego, fazy lotu albo zdarzenia systemowego, np. odcięcia lub blokady gazu.

##### Fazy lotu {: #flight-modes_2 }

Jeśli model ma dodatkowe fazy lotu, wybierz **Edytuj** i zaznacz fazy, w których miks ma działać.

##### Źródło {: #source }

![Pole źródła dowolnego miksu](../assets/model-mix-free-source.png)

Na wejściu dowolnego miksu możesz użyć dowolnego źródła lub stałej wartości.

##### Kategorie źródeł {: #source-categories }

Źródło miksu możesz wybrać z poniższych kategorii.

![Pierwsza część listy kategorii źródeł](../assets/model-mix-free-source-categories.png)

Ikona przy nazwie kategorii odróżnia ją od pozycji nazwanych przez użytkownika. Po wyborze źródła ikona kategorii pojawi się przed jego nazwą. Pokazano to niżej na przykładzie lotek.

- Wejścia analogowe, np. drążki, pokrętła i suwaki
- Przełączniki i przyciski
- Przełączniki funkcyjne
- Zdefiniowane przełączniki logiczne
- Trymery
- Zdefiniowane kanały

![Dalsza część listy kategorii źródeł](../assets/model-mix-free-source-categories-2.png)

- Zdefiniowane zmienne
- Osie żyroskopu
- Kanały trenera
- Liczniki
- Czujniki telemetryczne
- Wartości systemowe, np. napięcie baterii głównej i baterii zegara, bieżąca godzina, dostępna pamięć RAM lub czas pracy aparatury
- Wartości specjalne, np. minimum, maksimum lub zero

##### Dodawanie zmiennej podczas wyboru źródła {: #ability-to-add-a-var-while-in-source-select }

![Opcja utworzenia zmiennej na ekranie wyboru źródła](../assets/model-mix-free-source-categories-create-var.png)

W oknie wyboru źródła możesz od razu utworzyć zmienną.

##### Stała wartość na wejściu {: #source-as-a-fixed-value }

![Opcja Zamień na wartość w menu źródła](../assets/model-mix-free-source-convert-to-value.png)

Przytrzymaj [ENT] w polu **Źródło** i wybierz **Zamień na wartość**, aby użyć stałej wartości jako wejścia miksu.

Możesz również użyć zmiennej o stałej wartości. Dzięki temu najważniejsze liczby do regulacji możesz zgromadzić w jednym menu pod opisowymi nazwami. Zobacz [Zmienne](variables-vars.md).

![Edycja stałej wartości na wejściu miksu](../assets/model-mix-free-source-as-value.png)

Ustaw żądaną wartość.

![Opcje dostępne dla stałej wartości](../assets/model-mix-free-use-a-source.png)

Gdy przytrzymasz [ENT] na polu wartości, możesz wybrać **Maksimum**, **Domyślny** (zero), **Minimum** lub wrócić do źródła opcją **Użyj źródła**.

![Pole po przywróceniu wyboru źródła](../assets/model-mix-free-source.png)

Po powrocie w polu znowu można wybrać źródło.

![Drążek lotek wybrany jako źródło](../assets/model-mix-free-source-ail.png)

W przykładzie wybrano drążek lotek. Przed nazwą **Lotki** pojawia się ikona kategorii wejść analogowych.

Obok nazwy źródła widać jego bieżącą wartość, co ułatwia sprawdzanie działania miksu.

##### Operacja {: #operation }

Pole **Operacja** określa, jak miks oddziałuje z innymi miksami na tym samym kanale. Dostępne są następujące operacje.

##### Dodawanie {: #addition }

Wynik miksu jest dodawany do wyników pozostałych miksów na tym kanale. Kolejność miksów, które tylko dodają wyniki, nie zmienia sumy (A + B + C = C + B + A).

##### Mnożenie {: #multiply }

Wynik miksu mnoży dotychczasowy wynik miksów znajdujących się wyżej na liście dla tego kanału.

##### Zamiana {: #replace }

Wynik miksu zastępuje dotychczasowy wynik innych miksów na tym kanale.

##### Priorytet {: #lock }

Gdy aktywny jest miks z operacją **Priorytet**, żaden inny miks nie może zmienić wyjścia kanału. W OpenTX podobną rolę pełni funkcja *Override*.

Łącząc te operacje, możesz zbudować bardziej złożone obliczenia.

##### Akcje {: #actions }

W dowolnym miksie możesz zdefiniować do 50 akcji.

![Przycisk dodawania akcji do dowolnego miksu](../assets/model-mix-free-add-action.png)

Dotknij **+ Dodaj akcję**, aby dodać akcję.

![Lista dostępnych akcji miksu](../assets/model-mix-free-action-types.png)

Dostępne akcje to **Krzywa**, **Waga**, **Różnicowanie**, **Przesunięcie**, **Powoli** i **Trym**.

Możesz je łączyć, np. ustawić kilka zakresów wychyleń, każdy z własną krzywą Expo i własnym różnicowaniem.

Zalecana kolejność to **Powoli**, **Krzywa**, **Waga**, **Różnicowanie**, **Przesunięcie** i **Trym**. Zmień ją, jeśli masz konkretny powód, np. chcesz najpierw skorygować przesunięcie sygnału wejściowego. Zobacz [Zmiana kolejności akcji](#reordering-free-mix-actions).

![Warunek aktywacji akcji Waga](../assets/model-mix-free-actions-weight-active-condition.png)

Każda akcja może mieć własny **Warunek aktyw.**.

![Wybór kierunku działania akcji](../assets/model-mix-free-actions-direction-select.png)

Domyślna wartość to **Zawsze włączony**. Możesz uzależnić akcję od położenia przełącznika, przycisku lub trymera, przełącznika funkcyjnego lub logicznego, fazy lotu albo zdarzenia systemowego, np. odcięcia lub blokady gazu.

Warunek działania akcji może również uwzględniać **Kierunek**.

![Dostępne kierunki aktywacji akcji](../assets/model-mix-free-actions-directions.png)

Dostępne są kierunki **Prawo**, **Lewo**, **Góra** i **Dół**.

![Dwie wagi z warunkami zależnymi od kierunku](../assets/model-mix-free-actions-directions-summary.png)

Aby ustawić różne wagi dla wychylenia w górę i w dół (jak w dawnych ustawieniach wagi góra i waga dół), użyj warunku **Góra** i domyślnego **W przeciwnym razie**. Zobacz także opis akcji **Waga** poniżej.

##### Akcja Waga {: #weight-action }

![Domyślna waga dowolnego miksu](../assets/model-mix-free-actions-weight.png)

Dowolny miks zaczyna z akcją **Waga** ustawioną na 100% i warunkiem **Zawsze włączony**. W przykładzie źródłem są **Lotki**.

![Opcja edycji istniejącej akcji Waga](../assets/model-mix-free-actions-weight-edit-select.png)

**Ważne.** Aby zmienić domyślną wagę lub dodać do niej inne wartości, dotknij istniejącego wiersza **Waga** i wybierz **Edytuj**. Przycisk [+] na liście akcji utworzyłby drugą akcję **Waga**.

![Dodawanie kolejnej wagi w obrębie jednej akcji](../assets/model-mix-free-actions-weight-add-weight.png)

Wybierz **+ Dodaj nową wagę**. Możesz w ten sposób ustawić kilka zakresów wychyleń, np. wybieranych przełącznikiem trójpozycyjnym.

![Wybór środkowego położenia SA jako warunku wagi](../assets/model-mix-free-actions-weight-edit-select-SA.png)

W przykładzie warunkiem dodanej wagi jest środkowe położenie przełącznika **SA-**.

![Trzy ustawienia wagi zależne od pozycji SA](../assets/model-mix-free-actions-weight-edit.png)

Dodano dwie wagi zależne od położenia SA.

![Podsumowanie zakresów wychyleń na przełączniku SA](../assets/model-mix-free-actions-weight-summary.png)

W środkowym położeniu SA waga wynosi 70%, w dolnym 50%, a w pozostałym 100%.

##### Krzywa {: #curve_2 }

![Akcja Krzywa na liście akcji](../assets/model-mix-free-action-types.png)

Aby dodać krzywe do miksu, wybierz **Krzywa** w menu akcji.

![Opcja krzywej Expo](../assets/model-mix-free-actions-curve-expo-select.png)

Przy domyślnym **Expo** 0% reakcja jest liniowa. Dodatnia wartość zmniejsza czułość wokół środka, a ujemna ją zwiększa.

##### Przykład kilku wartości Expo {: #example-for-multiple-expo-rates }

![Edycja trzech wartości Expo](../assets/model-mix-free-actions-curve-expo-edit.png)

W przykładzie do skonfigurowanych wcześniej wag dodano trzy wartości Expo.

![Podsumowanie Expo i wag przełączanych za pomocą SA](../assets/model-mix-free-actions-curve-expo-edit-summary.png)

W środkowym położeniu SA waga wynosi 70%, a Expo 40%. W dolnym położeniu waga wynosi 50%, a Expo 30%. W górnym położeniu obowiązują wartości domyślne, czyli waga 100% i Expo 50%.

![Opcja przeniesienia akcji Krzywa](../assets/model-mix-free-actions-curve-expo-select-move-option.png)

Zalecana kolejność to **Powoli**, **Krzywa**, **Waga**, **Różnicowanie**, **Przesunięcie** i **Trym**. Przenieś więc akcję **Krzywa** przed **Wagę**. Naciśnij [ENT] przy zaznaczonej krzywej i wybierz **Przenieś**.

![Przenoszenie krzywej przed akcję Waga](../assets/model-mix-free-actions-curve-expo-select-move.png)

Użyj podświetlonej strzałki w górę lub enkodera, aby przesunąć krzywą przed wagę.

![Krzywa na pierwszej pozycji listy akcji](../assets/model-mix-free-actions-curve-expo-edit-summary-moved.png)

Krzywa jest teraz pierwszą akcją na liście.

![Wybór uprzednio zdefiniowanej krzywej](../assets/model-mix-free-actions-curve-cv1-select.png)

Możesz również użyć wcześniej zdefiniowanej krzywej, np. CV1 w przykładzie. Krzywa zmieni przebieg wyjścia miksu.

Dowolny miks i niektóre inne miksy pozwalają przypisać do sześciu krzywych, każdą z własnym warunkiem. Jeśli spełniony jest więcej niż jeden warunek, działa krzywa położona wyżej na liście.

Krzywe stosuje się przed wagą.

##### Różnicowanie {: #differential_1 }

![Akcja Różnicowanie na liście akcji](../assets/model-mix-free-actions-type-differential.png)

Aby dodać różnicowanie, wybierz **Różnicowanie** w menu akcji.

![Różnicowanie ustawione na 50%](../assets/model-mix-free-actions-diff-edit.png)

Dodatnia wartość zmniejsza wychylenie w dół. Domyślna wartość to 0, a zakres wynosi od −100 do +100. Przy 50%, jak na ilustracji, wychylenie w dół jest o połowę mniejsze niż w górę.

Więcej informacji podano w [opisie różnicowania lotek](#differential).

##### Przesunięcie {: #offset }

![Akcja Przesunięcie na liście akcji](../assets/model-mix-free-actions-type-offset.png)

Aby dodać przesunięcie, wybierz **Przesunięcie** w menu akcji.

![Edycja przesunięcia miksu](../assets/model-mix-free-actions-offset-edit.png)

Przesunięcie dodaje ustawioną wartość do sygnału wyjściowego miksu. Możesz używać wartości dodatnich i ujemnych.

Można ustawić oddzielne przesunięcie na czas, gdy miks jest aktywny, i na czas, gdy jest nieaktywny.

##### Przypisanie trymera do dowolnego miksu {: #adding-a-trim-to-a-free-mix }

![Opcja użycia źródła zamiast stałego przesunięcia](../assets/model-mix-free-actions-offset-use-source.png)

Aby użyć trymera w dowolnym miksie, przytrzymaj [ENT] w polu wartości akcji **Przesunięcie** i wybierz trymer jako źródło.

![Trymer gazu jako źródło przesunięcia](../assets/model-mix-free-actions-offset-use-source-thr-trim.png)

W przykładzie przesunięcie ustawia trymer gazu.

![Opcja pełnego zakresu trymera](../assets/model-mix-free-actions-offset-use-source-thr-trim-full-range.png)

Domyślny zakres trymera to od −25% do +25%. Gdy trymer służy jako źródło, przytrzymaj [ENT], aby zmienić zakres na pełny, od −100% do +100%.

Za pomocą opcji **Odwrócenie** możesz zmienić kierunek działania trymera.

##### Spowolnienie {: #slow }

![Akcja Powoli na liście akcji](../assets/model-mix-free-actions-type-slow.png)

Wybierz akcję **Powoli**, aby spowolnić zmianę sygnału wyjściowego po zmianie sygnału wejściowego.

![Ustawienie czasów spowolnienia](../assets/model-mix-free-actions-slow-edit.png)

Spowolnienia często używa się do wysuwania klap. Nagły wzrost siły nośnej może utrudnić sterowanie modelem.

Jeśli spowolnienie jest pierwszą akcją, ustawiony czas oznacza czas potrzebny na zmianę sygnału od 0 do +100%, czyli o 100 punktów procentowych.

W pierwszym przykładzie ustawiono **Spowolnienie (+)** i **Spowolnienie (-)** na 2 s, a za tą akcją ustawiono **Wagę** 50%. Po zmianie wejścia od −100% do +100% wyjście zmienia się od −50% do +50% w 4 s (2 s + 2 s).

Jeśli akcja **Powoli** nastąpi po **Wadze**, przejście potrwa proporcjonalnie krócej. Ustaw najpierw **Wagę** 50%, a dopiero potem oba czasy na 2 s. Przy tej samej zmianie wejścia przejście wyjścia od −50% do +50% zajmie 2 s, czyli 50% z 4 s.

Czasy dla wzrostu i spadku sygnału można ustawić niezależnie.

![Podsumowanie akcji ze spowolnieniem](../assets/model-mix-free-actions-slow-summary.png)

Powyżej widać podsumowanie akcji. Niżej pokazano, jak przenieść spowolnienie na początek listy.

##### Trym {: #trim_2 }

![Akcja Trym na liście akcji](../assets/model-mix-free-actions-type-trim.png)

Aby dodać trymer, możesz też wybrać akcję **Trym**. Jest to prostsze niż przypisanie trymera jako źródła przesunięcia.

![Wybór trymera przypisanego do miksu](../assets/model-mix-free-actions-trim-edit.png)

Wybierz trymer, którego chcesz użyć.

![Podsumowanie wszystkich akcji miksu](../assets/model-mix-free-actions-trim-summary.png)

##### Zmiana kolejności akcji {: #reordering-free-mix-actions }

Zalecana kolejność to **Powoli**, **Krzywa**, **Waga**, **Różnicowanie**, **Przesunięcie** i **Trym**. Możesz ją zmienić, np. gdy chcesz skorygować przesunięcie sygnału przed dalszym przetwarzaniem.

Nowe akcje są dodawane za domyślną akcją **Waga**. Najłatwiej zmienić ich kolejność za pomocą opcji **Przenieś**. Możesz też usunąć domyślną wagę przed dodaniem innych akcji.

![Przenoszenie akcji Powoli](../assets/model-mix-free-actions-slow-move.png)

Dotknij akcji, którą chcesz przenieść, i wybierz **Przenieś** z jej menu. Strzałki pozwalają przesunąć akcję w górę lub w dół.

![Akcje Powoli i Krzywa na początku listy](../assets/model-mix-free-actions-slow-at-top.png)

W przykładzie **Powoli** i **Krzywa** przesunięto wyżej. **Trym** powinien pozostać ostatnią akcją.

![Ustawienia kanałów wyjściowych dowolnego miksu](../assets/model-mix-free-output.png)

##### Liczba wyjść {: #channels-count_2 }

To pole określa liczbę wyjść miksu.

##### Odwróć {: #reverse }

Ta opcja odwraca sygnał wyjściowy miksu, jeśli wymaga tego jego logika. Kierunek pracy serwa ustawiaj w menu **Kanały**.

##### Wyjście {: #output }

Sygnał z miksu możesz przekazać na dowolny kanał. Jeśli miks ma więcej niż jedno wyjście, wybierz kanał dla każdego z nich.

### Pozostałe miksy w bibliotece samolotów {: #airplane-mixes-library-continued }

#### Lotki, ster wysokości i ster kierunku {: #aileron-elevator-rudder }

Zobacz [szczegółowy opis tych miksów](#aileron-elevator-rudder-mixes).

#### Klapy {: #flaps }

Miks **Klapy** przekazuje sygnał wejściowy na jeden lub kilka kanałów, dla każdego z osobną wagą. Dostępne są również czasy spowolnienia ruchu w obu kierunkach.

#### Gaz {: #throttle }

Miks **Gaz** steruje napędem i obsługuje odcięcie oraz blokadę gazu. Zobacz [Miks gazu](#throttle-mix).

#### Lotki → klapy {: #aileron-to-flap }

W szybowcach ten miks porusza klapami razem z lotkami, aby zwiększyć skuteczność sterowania przechyleniem.

#### Lotki → ster kierunku {: #aileron-to-rudder }

Miks pomaga ograniczyć ślizg w zakręcie. Ustawienie jest właściwe tylko dla określonej prędkości i położenia modelu. Lepiej nauczyć się korygować ślizg ręcznie sterem kierunku.

#### Hamulec aero {: #airbrake }

**Hamulec aero** działa podobnie jak **Motyl**, ale steruje nim dwustanowy warunek aktywacji.

#### Motyl {: #butterfly }

**Motyl**[^butterfly] pozwala kontrolować tempo zniżania. Lotki wychylają się nieco w górę, a klapy mocno w dół. Zwiększa to opór i pozwala skutecznie hamować model podczas podejścia do lądowania. Jako wejście zwykle wybiera się suwak lub, w szybowcu, drążek gazu.

[^butterfly]: Angielskie określenia tej konfiguracji to *Butterfly* i *crow braking*.

Dodaj kompensację sterem wysokości, aby model nie zadzierał nosa po wysunięciu klap.

Miks ma wbudowane przesunięcie. Sygnał miksu wynosi zero przy schowanych klapach, czyli gdy drążek gazu lub inne źródło jest w dolnym położeniu. Przy całkowicie wysuniętych klapach, gdy źródło jest w górnym położeniu, sygnał jest maksymalny. Po dodaniu krzywej użytkownika wbudowane przesunięcie przestaje działać. Przebieg sygnału określa wtedy krzywa.

#### Profil {: #camber }

Miks **Profil**[^camber] zwykle służy do zwiększania siły nośnej poprzez zmianę ugięcia profilu skrzydła.

[^camber]: W angielskim interfejsie ten miks nazywa się **Camber**.

#### Klapy → ster wysokości {: #flap-to-elevator }

Ten miks pozwala kompensować wpływ klap, zmiany profilu lub hamowania motylem, gdy potrzebujesz własnej krzywej kompensacji.

#### Ster wysokości → profil {: #elevator-to-camber }

Ten miks, nazywany również *Snap Flap*, zmienia ugięcie profilu skrzydła wraz z wychyleniem steru wysokości. Pozwala skrzydłu skuteczniej wytwarzać siłę nośną podczas zmiany pochylenia modelu.

#### Ster kierunku → lotki {: #rudder-to-aileron }

W locie na nożu ten miks służy do kompensowania wpływu steru kierunku na pozostałe osie.

#### Ster kierunku → ster wysokości {: #rudder-to-elevator }

Ten miks pomaga skorygować sprzężenia między sterami podczas lotu na nożu.

#### Beczka szybka {: #snap-roll }

**Beczka szybka**[^snap-roll] to figura oparta na autorotacji w przeciągnięciu. Jedno skrzydło ulega przeciągnięciu, a drugie przyspiesza obrót wokół osi przechylenia. Daje to nagły wzrost prędkości obrotu, którego przy użyciu samych lotek nie da się uzyskać. W modelu potrzeba do tego jednoczesnych wychyleń steru wysokości, steru kierunku i lotek. Przykładową beczkę szybką do wewnątrz w lewo można zaprogramować, wychylając przez 1–2 s ster wysokości w górę, ster kierunku w lewo i lotki w lewo. Aby wyjść z figury, wróć drążkami do środka i od razu skoryguj zmianę kierunku sterem kierunku w prawo.

[^snap-roll]: W angielskim interfejsie ten miks nazywa się **Snap Roll**.

#### Gaz → ster wysokości {: #throttle-to-elevator }

Miks pozwala skompensować zmianę pochylenia modelu przy zmianie obrotów silnika.

Wbudowane przesunięcie sprawia, że sygnał miksu wynosi zero przy dolnym położeniu drążka gazu i osiąga maksimum przy górnym położeniu. Po dodaniu krzywej użytkownika sygnałem steruje sama krzywa.

#### Gaz → ster kierunku {: #throttle-to-rudder }

Ten miks pomaga utrzymać prosty tor lotu przy pełnym gazie. Najczęściej przydaje się podczas pionowego wznoszenia.

Wbudowane przesunięcie sprawia, że sygnał miksu wynosi zero przy dolnym położeniu drążka gazu i osiąga maksimum przy górnym położeniu. Po dodaniu krzywej użytkownika sygnałem steruje sama krzywa.

#### Miks testowy {: #test-mix }

Miks służy do dłuższych prób serw. Możesz ustawić zakres ruchu oraz spowolnienie w obu kierunkach.

Ze względów bezpieczeństwa miks pomija kanały gazu.

#### Przesunięcie {: #offset_1 }

Miks **Przesunięcie** dodaje wartość stałą do sygnału wyjściowego. Przydaje się np. wtedy, gdy ramię serwa klapy montuje się z przesunięciem, aby uzyskać większe wychylenie w dół. Klapa jest wtedy częściowo opuszczona przy serwie ustawionym w środku. Miks **Przesunięcie** pozwala podnieść klapę do położenia neutralnego, gdy wyjście miksu **Klapy** wynosi zero.

#### Sekwencer {: #sequencer }

![Sekwencer w bibliotece miksera](../assets/model-mixes-library-seq.png)

**Sekwencer** steruje kilkoma kanałami w przód i wstecz według ustawionych czasów i krzywych. Przydaje się np. do sterowania chowanym podwoziem i klapami jego wnęk. Dostępne ustawienia pozwalają niezależnie zaprogramować ruch każdego wyjścia w obu kierunkach.

Przed rozpoczęciem konfiguracji ustal, w jakiej kolejności i jak szybko mają się poruszać poszczególne elementy.

![Ustawienia miksu Sekwencer](../assets/model-mixes-seq.png)

##### Nazwa {: #name_2 }

Nadaj sekwencerowi nazwę opisującą jego funkcję.

##### Warunek aktyw. {: #active-condition_4 }

Domyślna wartość to **Zawsze włączony**. Warunek może zależeć od położenia przełącznika, przycisku lub trymera, przełącznika funkcyjnego lub logicznego, fazy lotu albo zdarzenia systemowego, np. odcięcia lub blokady gazu.

##### Fazy lotu {: #flight-modes_3 }

Jeśli model ma dodatkowe fazy lotu, wybierz **Edytuj** i zaznacz fazy, w których sekwencer ma działać.

##### Tryb pętli {: #loop-mode }

Po włączeniu pętli sekwencer przechodzi w przód i wstecz bez przerwy. Przy wyłączonej pętli ruch w danym kierunku zaczyna się po spełnieniu właściwego warunku.

Pętla przydaje się np. w sekwencji do testowania serw.

##### Warunek ruchu w przód {: #forward-condition }

Warunek uruchamia ruch sekwencera w przód. Sekwencja działa do końca przez ustawiony czas ruchu, chyba że jest włączona opcja **Wcześnie**.

##### Wcześnie {: #early }

Po włączeniu tej opcji można przerwać ruch w przód przed końcem, jeśli spełni się warunek ruchu wstecz.

##### Warunek ruchu wstecz {: #backward-condition }

Warunek uruchamia ruch sekwencera wstecz. Sekwencja działa do końca przez ustawiony czas ruchu, chyba że jest włączona opcja **Wcześnie**.

##### Wcześnie {: #early_1 }

Po włączeniu tej opcji można przerwać ruch wstecz przed końcem, jeśli spełni się warunek ruchu w przód.

##### Warunek pauzy {: #pause-condition }

Spełnienie warunku wstrzymuje sekwencję. Ruch zostaje wznowiony, gdy warunek przestanie być spełniony.

##### Czas ruchu w przód {: #forward-duration }

Ustaw czas wykonania sekwencji w przód.

##### Czas ruchu wstecz {: #backward-duration }

Ustaw czas wykonania sekwencji wstecz. Może być inny niż czas ruchu w przód.

##### Wyjście 1 {: #output1 }

![Pierwsze wyjście sekwencera i jego menu](../assets/model-mixes-seq-op1-menu.png)

Do wyjścia sekwencera możesz przypisać dowolny kanał.

##### Menu wyjścia 1 {: #output1-menu }

Dotknij trzech kropek, aby otworzyć opcje krzywej.

##### Opcje krzywej {: #curve-options }

![Opcje krzywej sekwencera](../assets/model-mixes-seq-op1-options.png)

##### Edycja krzywej {: #edit-curve }

![Edycja punktów krzywej sekwencera](../assets/model-mixes-seq-op1-curve.png)

Domyślnie krzywa ma pięć punktów. Możesz dodać ich do 21. Dla każdego punktu możesz ustawić współrzędne X i Y.

##### Dodawanie krzywej powrotu {: #add-a-backward-curve }

![Polecenie dodania krzywej powrotu](../assets/model-mixes-seq-op1-options.png)

Domyślnie jedna krzywa służy do ruchu w obu kierunkach. Możesz dodać osobną krzywą powrotu.

![Menu wyjścia po dodaniu drugiej krzywej](../assets/model-mixes-seq-op1-options-2.png)

Po dodaniu krzywej powrotu w menu możesz edytować każdą krzywą osobno.

##### Edycja krzywej ruchu w przód {: #edit-forward-curve }

![Edycja krzywej ruchu w przód](../assets/model-mixes-seq-op1-curve-fwd.png)

Gdy dostępne są dwie krzywe, strzałka wskazuje tę, którą edytujesz. Krzywa z przykładu nadaje się do sekwencji testującej serwo.

##### Edycja krzywej powrotu {: #edit-backward-curve }

![Edycja krzywej ruchu wstecz](../assets/model-mixes-seq-op1-curve-bkwd.png)

Podczas edycji krzywej powrotu strzałka wskazuje kierunek ruchu. Jeśli dodasz krzywą powrotu po ustawieniu krzywej ruchu w przód, nowa krzywa będzie jej kopią. Możesz ją potem zmienić.

##### Użycie jednej krzywej {: #use-only-one-curve }

Aby ponownie używać tej samej krzywej w obu kierunkach, wybierz **Użyj jednej krzywej**. Krzywa powrotu zostanie usunięta.

##### Usuwanie wyjścia {: #remove-output }

Jeśli wyjście jest zbędne, możesz je usunąć.

##### Dodawanie wyjścia {: #add-a-new-output }

Możesz dodać kolejne wyjścia i dla każdego ustawić osobne krzywe.

Jedno wyjście może np. sterować klapami wnęk podwozia, a drugie samym podwoziem. Ustaw krzywe tak, aby najpierw powoli otworzyć klapy, następnie wysunąć lub schować podwozie, a na końcu ponownie zamknąć klapy. Zostaw na każdy etap wystarczająco dużo czasu. Nachylony odcinek krzywej zapewnia stopniową zmianę wyjścia. Możesz też ustawić skok wartości, np. gdy sterownik podwozia sam reguluje prędkość ruchu.

Przykład znajdziesz w sekcji [Sekwencer podwozia i klap wnęk](../programming-tutorials/emphasis.md).

##### Jak działa sekwencer {: #sequencer-operation-summary }

Po spełnieniu warunku ruchu w przód każde wyjście przechodzi po swojej krzywej od lewej do prawej przez ustawiony czas ruchu w przód. Po spełnieniu warunku ruchu wstecz wyjście przechodzi po krzywej powrotu lub wspólnej krzywej od prawej do lewej przez ustawiony czas ruchu wstecz.

Opcja **Wcześnie** umożliwia wcześniejszą zmianę kierunku. **Warunek pauzy** pozwala wstrzymać ruch. W trybie pętli sekwencja powtarza się bez przerwy.

Całość podlega ustawionym warunkom aktywacji i fazom lotu.

### Biblioteka szybowców {: #glider-library }

![Gotowe miksy dla szybowca](../assets/model-mixes-library-glider.png)

Na ilustracji pokazano gotowe miksy dostępne dla szybowców. Niektóre pojawiają się tylko wtedy, gdy model ma wymagane kanały. Aby zobaczyć miksy sterujące klapami, skonfiguruj klapy w menu **Edytuj model**.

#### Dowolny miks {: #free-mix_1 }

Zobacz [Dowolny miks](#free-mix) w opisie biblioteki samolotów.

#### Lotki, ster wysokości i ster kierunku {: #aileron-elevator-rudder_1 }

Zobacz [szczegółowy opis tych miksów](#aileron-elevator-rudder-mixes).

#### Klapy {: #flaps_1 }

Miks przekazuje sygnał wejściowy na jeden lub kilka kanałów, dla każdego z osobną wagą. Można też ustawić czasy spowolnienia w obu kierunkach.

#### Gaz {: #throttle_1 }

Miks steruje napędem i obsługuje odcięcie oraz blokadę gazu. Zobacz [Miks gazu](#throttle-mix).

#### Lotki → klapy {: #aileron-to-flap_1 }

Miks porusza klapami razem z lotkami, aby zwiększyć skuteczność sterowania przechyleniem.

#### Lotki → ster kierunku {: #aileron-to-rudder_1 }

Miks pomaga ograniczyć ślizg w zakręcie. Ustawienie jest właściwe tylko dla określonej prędkości i położenia modelu. Lepiej nauczyć się korygować ślizg ręcznie sterem kierunku.

#### Hamulec aero {: #airbrake_1 }

**Hamulec aero** działa podobnie jak **Motyl**, ale steruje nim dwustanowy warunek aktywacji.

#### Motyl {: #butterfly_1 }

**Motyl**[^butterfly] pozwala kontrolować tempo zniżania. Lotki wychylają się nieco w górę, a klapy mocno w dół. Zwiększony opór pozwala skutecznie hamować model podczas podejścia do lądowania. Jako wejście zwykle wybiera się suwak lub drążek gazu.

Dodaj kompensację sterem wysokości, aby szybowiec nie zadzierał nosa po wysunięciu klap.

Wbudowane przesunięcie sprawia, że sygnał wynosi zero przy schowanych klapach (źródło w dolnym położeniu) i osiąga maksimum przy całkowicie wysuniętych klapach (źródło w górnym położeniu). Po dodaniu krzywej użytkownika sygnałem steruje sama krzywa.

#### Profil {: #camber_1 }

Miks **Profil**[^camber] zwykle służy do zwiększania siły nośnej poprzez zmianę ugięcia profilu skrzydła.

#### Klapy → ster wysokości {: #flap-to-elevator_1 }

Miks pozwala skompensować wpływ klap, zmiany profilu lub hamowania motylem, gdy potrzebujesz własnej krzywej kompensacji.

#### Ster wysokości → profil {: #elevator-to-camber_1 }

Ten miks, nazywany również *Snap Flap*, zmienia ugięcie profilu skrzydła wraz z wychyleniem steru wysokości. Pozwala skrzydłu skuteczniej wytwarzać siłę nośną podczas zmiany pochylenia modelu.

#### Ster kierunku → lotki {: #rudder-to-aileron_1 }

Miks pozwala skorygować niepożądany wpływ wychylenia steru kierunku na ruch modelu.

#### Ster kierunku → ster wysokości {: #rudder-to-elevator_1 }

Miks pomaga skorygować sprzężenia między sterami. Można go także użyć do uzyskania różnicowania usterzenia V.

#### Gaz → ster wysokości {: #throttle-to-elevator_1 }

Miks kompensuje zmianę pochylenia modelu przy zmianie obrotów silnika.

#### Gaz → ster kierunku {: #throttle-to-rudder_1 }

Miks pomaga utrzymać prosty tor lotu przy pełnym gazie. Najczęściej przydaje się podczas pionowego wznoszenia.

#### Miks testowy {: #test-mix_1 }

Miks służy do dłuższych prób serw. Możesz ustawić zakres ruchu oraz spowolnienie w obu kierunkach.

#### Przesunięcie {: #offset_2 }

Miks dodaje stałą wartość do sygnału wyjściowego. Przydaje się np. wtedy, gdy ramię serwa klapy montuje się z przesunięciem, aby uzyskać większe wychylenie w dół. Klapa jest wtedy częściowo opuszczona przy serwie ustawionym w środku. Miks pozwala podnieść klapę do położenia neutralnego, gdy wyjście miksu **Klapy** wynosi zero.

### Biblioteka helikopterów {: #heli-library }

![Gotowe miksy dla helikoptera](../assets/model-mixes-library-heli.png)

#### Dowolny miks {: #free-mix_2 }

Zobacz [Dowolny miks](#free-mix) w opisie biblioteki samolotów.

#### Lotki, ster wysokości i ster kierunku {: #aileron-elevator-rudder_2 }

Zobacz [szczegółowy opis tych miksów](#aileron-elevator-rudder-mixes).

#### Skok {: #pitch }

Miks steruje skokiem ogólnym wirnika. Domyślnym wejściem jest drążek gazu, a wyjściem zwykle kanał 6.

#### Bank {: #bank }

W typowych systemach FBL **Bank** pozwala przełączać zapisane zestawy ustawień podczas lotu. Jeśli przypiszesz do wejścia miksu przełącznik trójpozycyjny, możesz wybierać bank 0, 1 lub 2, aby szybko zmienić parametry lotu lub uruchomić funkcję ratunkową.

#### Gaz {: #throttle_2 }

Miks steruje napędem i obsługuje odcięcie oraz blokadę gazu. Zobacz [Miks gazu](#throttle-mix).

#### Żyro {: #gyro }

Miks przekazuje ustawienie wzmocnienia do kontrolera FBL. Wzmocnienie może zależeć np. od fazy lotu. Żyroskop często korzysta z kanału 5.

#### Skok → Kier {: #pitch-to-rudder }

Miks dodaje do kanału kierunku sygnał zależny od skoku ogólnego.

#### Miks testowy {: #test-mix_2 }

Miks służy do dłuższych prób serw. Możesz ustawić zakres ruchu oraz spowolnienie w obu kierunkach.

#### Przesunięcie {: #offset_3 }

Miks dodaje stałą wartość do sygnału wyjściowego.

### Biblioteka multikopterów {: #multirotor-library }

![Gotowe miksy dla multikoptera](../assets/model-mixes-library-multirotor.png)

#### Dowolny miks {: #free-mix_3 }

Zobacz [Dowolny miks](#free-mix) w opisie biblioteki samolotów.

#### Przechył, pochył i odchylenie {: #roll-pitch-yaw }

Te miksy działają podobnie jak [miksy lotek, steru wysokości i steru kierunku](#aileron-elevator-rudder-mixes).

#### Bank {: #bank_1 }

Kontrolery lotu mogą pozwalać na przełączanie zapisanych zestawów ustawień podczas lotu. Przypisz do wejścia miksu przełącznik trójpozycyjny, aby wybierać bank 0, 1 lub 2 i zmieniać parametry lotu lub uruchamiać funkcje w razie potrzeby.

#### Gaz {: #throttle_3 }

Miks steruje napędem i obsługuje odcięcie oraz blokadę gazu. Zobacz [Miks gazu](#throttle-mix).

#### Miks testowy {: #test-mix_3 }

Miks służy do dłuższych prób serw. Możesz ustawić zakres ruchu oraz spowolnienie w obu kierunkach.

#### Przesunięcie {: #offset_4 }

Miks dodaje stałą wartość do sygnału wyjściowego.
