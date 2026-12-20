# Trener

![Kafelek Trener w menu Model](../assets/model-icon-trainer.png)

Funkcję trenera można skonfigurować w trybie **Trener** albo **Uczeń**. W trybie **Trener** aparatura instruktora może przejąć do 16 sygnałów sterujących z aparatury ucznia po spełnieniu ustawienia **Warunek aktyw.**. W trybie **Uczeń** aparatura przesyła do instruktora skonfigurowaną liczbę kanałów.

Połączenie można skonfigurować na pięć sposobów. Mogą działać jednocześnie i w obu kierunkach, z wyjątkiem wskazanego ograniczenia.

- Przewód trenera
- Bluetooth
- SBUS na złączu modułu zewnętrznego
- PPM na złączu modułu zewnętrznego, którego nie można używać jednocześnie z SBUS na tym samym złączu
- SBUS na złączu S.Port aparatury

Tych połączeń można też używać w innych zastosowaniach, np. do przesyłania sygnałów z czujnika ruchu głowy, które aparatura wykorzysta do sterowania kamerą FPV.

![Przycisk dodawania połączenia trenera](../assets/model-trainer-add.png)

Po utworzeniu modelu lista połączeń trenera jest pusta. Aby dodać połączenie, naciśnij **+**.

![Lista sposobów połączenia aparatur](../assets/model-trainer-options.png)

Wybierz jedną z czterech pozycji w menu. Pozycja **Moduł zew.** obejmuje zarówno PPM, jak i SBUS.

## Przewód trenera {: #trainer-cable }

![Wybór połączenia przez przewód trenera](../assets/model-trainer-cable-select.png)

Wybierz **Przewód trenera**, aby połączyć aparatury przewodem z monofonicznymi wtykami jack 3,5 mm.

### Stan {: #cable-state }

Możesz wyłączyć połączenie przewodowe. Dzięki temu możesz włączać po jednej karcie trenera, zachowując konfigurację pozostałych połączeń.

### Tryb trenera {: #cable-trainer-mode }

#### Uczeń {: #cable-slave }

![Połączenie przewodowe w trybie Uczeń](../assets/model-trainer-cable-slave.png)

Domyślny tryb połączenia przewodowego to **Uczeń**.

##### Zakres kanałów {: #cable-channel-range }

Aparatura przesyła osiem kolejnych kanałów. Możesz wybrać numer pierwszego kanału.

#### Trener {: #cable-master }

![Wybór trybu Trener dla połączenia przewodowego](../assets/model-trainer-cable-master-select.png)

Aby przygotować aparaturę instruktora, wybierz tryb **Trener**.

![Ustawienia połączenia przewodowego w trybie Trener](../assets/model-trainer-cable-master.png)

##### Konfiguracja aparatury instruktora {: #cable-trainer-master-configuration }

Zobacz [konfigurację aparatury instruktora](#trainer-master-configuration), aby ustawić warunek przejęcia sterowania i kanały ucznia.

#### Opcje karty Przewód trenera {: #trainer-cable-options }

![Menu karty połączenia przewodowego z opcją usunięcia](../assets/model-trainer-cable-master-delete-select.png)

Naciśnij kartę **Przewód trenera**, aby wyświetlić jej opcje.

Po skonfigurowaniu trybu **Trener** dostępne jest kopiowanie ustawień. Możesz je następnie wkleić na karcie innego sposobu połączenia.

Opcja usunięcia pozwala skasować kartę konfiguracji połączenia przewodowego.

## Bluetooth {: #bluetooth }

![Wybór połączenia Bluetooth](../assets/model-trainer-bt-select.png)

Wybierz **Bluetooth**, aby połączyć aparatury bezprzewodowo.

### Stan {: #bluetooth-state }

Możesz wyłączyć połączenie Bluetooth. Dzięki temu możesz włączać po jednej karcie trenera, zachowując konfigurację pozostałych połączeń.

### Tryb trenera {: #bluetooth-trainer-mode }

#### Uczeń {: #bluetooth-slave }

![Połączenie Bluetooth w trybie Uczeń](../assets/model-trainer-bt-slave.png)

Domyślnym trybem połączenia Bluetooth jest **Uczeń**.

##### Nazwa własna (lokalna) {: #bluetooth-slave-local-name }

Nazwa Bluetooth widoczna na urządzeniach nawiązujących połączenie. ETHOS domyślnie używa nazwy modelu aparatury. Możesz ją zmienić.

##### Adres własny (lokalny) {: #bluetooth-slave-local-address }

Lokalny adres Bluetooth aparatury.

##### Urządzenie {: #bluetooth-slave-device }

Informacje o połączeniu Bluetooth.

##### Zakres kanałów {: #bluetooth-slave-channel-range }

Aparatura domyślnie przesyła pierwszych osiem kanałów. Zakres można zmienić.

#### Trener {: #bluetooth-master }

![Wybór trybu Trener dla Bluetooth](../assets/model-trainer-bt-master-select.png)

Aby przygotować aparaturę instruktora, wybierz tryb **Trener**.

![Ustawienia Bluetooth aparatury instruktora](../assets/model-trainer-bt-master.png)

##### Nazwa własna (lokalna) {: #bluetooth-master-local-name }

Nazwa Bluetooth widoczna na urządzeniach nawiązujących połączenie. ETHOS domyślnie używa nazwy modelu aparatury. Możesz ją zmienić.

##### Adres własny (lokalny) {: #bluetooth-master-local-address }

Lokalny adres Bluetooth aparatury.

##### Urządzenie {: #bluetooth-master-device }

##### Wyszukiwanie {: #search }

![Szukanie urządzeń Bluetooth w trybie Trener](../assets/model-trainer-bt-master-search.png)

Naciśnij **Wyszukaj urządzenia**, aby rozpocząć wyszukiwanie urządzeń Bluetooth.

![Wybór aparatury ucznia na liście urządzeń Bluetooth](../assets/model-trainer-bt-master-alice.png)

Znalezione urządzenia pojawią się w oknie wyboru. Wybierz adres Bluetooth odpowiadający aparaturze ucznia.

![Potwierdzenie połączenia z wybranym urządzeniem Bluetooth](../assets/model-trainer-bt-master-connected-ok.png)

Aparatura nawiązała połączenie z wybranym urządzeniem Bluetooth.

![Adres połączonego urządzenia na karcie Bluetooth](../assets/model-trainer-bt-master-connected.png)

Po nawiązaniu połączenia pole **Urządzenie** pokazuje adres Bluetooth drugiej aparatury.

![Polecenie Rozłącz w menu urządzenia Bluetooth](../assets/model-trainer-bt-master-disconnect-select.png)

##### Rozłącz {: #disconnect }

Naciśnij pole **Urządzenie**, aby wyświetlić polecenie **Rozłącz**.

#### Konfiguracja aparatury instruktora {: #trainer-master-configuration }

##### Warunek aktyw. {: #active-condition }

![Warunek przekazania sterowania uczniowi](../assets/model-trainer-bt-master-active-condition.png)

Sterowanie można przekazać uczniowi zależnie od położenia przełącznika lub przycisku, stanu przełącznika funkcyjnego lub logicznego, położenia trymera albo aktywnej fazy lotu.

##### Kanały trenera {: #trainer-channels }

![Lista kanałów trenera](../assets/model-trainer-bt-master-channels.png)

Po spełnieniu warunku aktywacji ustawionego powyżej do aparatury instruktora może trafić maksymalnie 16 sygnałów sterujących z aparatury ucznia.

![Edycja pojedynczego kanału ucznia](../assets/model-trainer-bt-master-channel-edit.png)

Naciśnij kanał, aby skonfigurować go osobno.

##### Warunek aktyw. {: #trainer-channel-active-condition }

Każdy kanał ucznia może mieć osobny warunek aktywacji. Możesz np. odebrać uczniowi sterowanie sterem wysokości podczas sesji.

##### Tryb {: #mode }

##### WYŁ {: #off }

Wyłącza kanał w funkcji trenera.

##### Dodaj {: #add }

Dodaje sygnał ucznia do sygnału instruktora. Obaj mogą sterować daną funkcją.

##### Zamiana {: #replace }

Zastępuje sygnał instruktora sygnałem ucznia. Gdy **Warunek aktyw.** jest spełniony, uczeń przejmuje pełną kontrolę. To typowy tryb pracy.

##### Procent {: #percent }

Zwykle ustawiony na 100%. Możesz zmienić tę wartość, aby przeskalować sygnał ucznia.

##### Cel {: #destination }

Przypisuje kanał aparatury ucznia do odpowiedniej funkcji.

### Ignoruj wejście trenera {: #option-to-ignore-trainer-input }

![Opcja Ignoruj wejście trenera w ustawieniach źródła Lotki](../assets/trainer-take-back-ailinput-ignore.png)

W ustawieniach źródła przełącznika logicznego możesz włączyć opcję **Ignoruj wejście trenera**, aby wykluczyć sygnał z aparatury ucznia. Pozwala to np. wykryć ruch drążka lotek instruktora i natychmiast przejąć sterowanie. Sygnał z drążka ucznia nie wyzwoli wtedy przełącznika.

![Przekreślone kółko przy źródle Lotki](../assets/trainer-take-back-ailinput-ignore-enabled.png)

Mała ikona przekreślonego kółka wskazuje, że źródło **Lotki** pomija sygnał lotek z aparatury ucznia.

### Opcje karty Bluetooth {: #bluetooth-trainer-options }

![Menu karty Bluetooth](../assets/model-trainer-bt-master-options.png)

Naciśnij kartę **Bluetooth**, aby wyświetlić jej opcje.

Po skonfigurowaniu trybu **Trener** dostępne jest kopiowanie ustawień. Możesz je następnie wkleić na karcie innego sposobu połączenia.

![Usuwanie karty Bluetooth](../assets/model-trainer-bt-master-delete-select.png)

Opcja usunięcia pozwala skasować kartę konfiguracji połączenia Bluetooth.

## Moduł zew. {: #external-module }

![Wybór połączenia przez moduł zewnętrzny](../assets/model-trainer-ext-select.png)

Wybierz **Moduł zew.**, aby skonfigurować połączenie przez złącze modułu zewnętrznego aparatury.

### Stan {: #external-module-state }

Możesz wyłączyć połączenie przez moduł zewnętrzny. Dzięki temu możesz włączać po jednej karcie trenera, zachowując konfigurację pozostałych połączeń.

### Tryb trenera {: #external-module-trainer-mode }

#### Uczeń {: #external-module-slave }

![Moduł zewnętrzny w trybie Uczeń](../assets/model-trainer-ext-slave.png)

Domyślnym trybem połączenia przez moduł zewnętrzny jest **Uczeń**.

##### Protokół {: #external-module-slave-protocol }

![Wybór protokołu modułu zewnętrznego dla ucznia](../assets/model-trainer-ext-slave-protocol-select.png)

W trybie **Uczeń** złącze modułu z tyłu aparatury obsługuje dwa protokoły.

##### SBUS {: #sbus }

Konfigurację złącza opisano w sekcji [Typ SBUS](rf-system.md#type-sbus) w rozdziale **System RF**.

##### PPM {: #ppm }

Konfigurację złącza opisano w sekcji [Typ PPM](rf-system.md#type-ppm) w rozdziale **System RF**.

##### Zakres kanałów {: #external-module-channel-range }

W SBUS jest przesyłanych 16 kanałów. W PPM jest przesyłanych osiem kanałów. Możesz wybrać numer pierwszego kanału PPM.

#### Trener {: #external-module-master }

![Moduł zewnętrzny w trybie Trener](../assets/model-trainer-ext-master.png)

##### Protokół {: #external-module-master-protocol }

![Wybór protokołu modułu zewnętrznego dla instruktora](../assets/model-trainer-ext-master-protocol-select.png)

W trybie **Trener** złącze modułu z tyłu aparatury obsługuje dwa protokoły.

##### Tryb trenera SBUS {: #trainer-master-sbus }

Konfigurację złącza opisano w sekcji [Tryb trenera SBUS](rf-system.md#type-trainer-master-sbus) w rozdziale **System RF**.

##### Tryb trenera PPM {: #trainer-master-ppm }

Konfigurację złącza opisano w sekcji [Tryb trenera PPM](rf-system.md#type-trainer-master-ppm) w rozdziale **System RF**.

##### Konfiguracja aparatury instruktora {: #external-module-trainer-master-configuration }

Zobacz [konfigurację aparatury instruktora](#trainer-master-configuration), aby ustawić warunek przejęcia sterowania i kanały ucznia.

#### Opcje karty Moduł zew. {: #external-module-options }

Naciśnij kartę **Moduł zew.**, aby wyświetlić jej opcje.

Po skonfigurowaniu trybu **Trener** dostępne jest kopiowanie ustawień. Możesz je następnie wkleić na karcie innego sposobu połączenia.

Opcja usunięcia pozwala skasować kartę konfiguracji modułu zewnętrznego.

## Złącze S.Port {: #sport-connector }

![Wybór połączenia przez złącze S.Port](../assets/model-trainer-sport-select.png)

Wybierz **Złącze S.Port**, aby użyć gniazda S.Port u góry aparatury.

### Stan {: #sport-state }

Możesz wyłączyć połączenie przez S.Port. Dzięki temu możesz włączać po jednej karcie trenera, zachowując konfigurację pozostałych połączeń.

### Tryb trenera {: #sport-trainer-mode }

#### Uczeń {: #sport-slave }

![Złącze S.Port w trybie Uczeń](../assets/model-trainer-sport-slave.png)

Domyślnym trybem połączenia przez S.Port jest **Uczeń**.

##### Zakres kanałów {: #sport-channel-range }

W przykładzie przesyłane są kanały od KN1 do KN16. Zakres można zmienić.

#### Trener {: #sport-master }

![Wybór trybu Trener dla złącza S.Port](../assets/model-trainer-sport-master-select.png)

Aby przygotować aparaturę instruktora, wybierz tryb **Trener**.

![Złącze S.Port w trybie Trener](../assets/model-trainer-sport-master.png)

##### Konfiguracja aparatury instruktora {: #sport-trainer-master-configuration }

Zobacz [konfigurację aparatury instruktora](#trainer-master-configuration), aby ustawić warunek przejęcia sterowania i kanały ucznia.

#### Opcje karty Złącze S.Port {: #sport-options }

Naciśnij kartę **Złącze S.Port**, aby wyświetlić jej opcje.

Po skonfigurowaniu trybu **Trener** dostępne jest kopiowanie ustawień. Możesz je następnie wkleić na karcie innego sposobu połączenia.

Opcja usunięcia pozwala skasować kartę konfiguracji złącza S.Port.

