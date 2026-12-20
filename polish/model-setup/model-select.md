# Modele

![Kafelek Modele w menu Model](../assets/model-icon-modelselect.png)

Wybierz **Model → Modele**, aby zmienić aktywny model, dodać, sklonować lub usunąć model albo przesłać go między aparaturami przez Bluetooth.

## Foldery modeli {: #managing-model-folders }

W ETHOS możesz grupować modele we własnych folderach, np. Samoloty, Szybowce, Śmigłowce, Wielowirnikowce, Samoloty wojskowe, Łodzie, Samochody, Szablony i Archiwum.

![Foldery kategorii modeli](../assets/model-modelselect-folders.png)

Dopóki nie przypiszesz modeli do własnych folderów, ETHOS utworzy dla nich folder **Bez kategorii**. Dzieje się tak np. po aktualizacji do ETHOS 1.1.0 alpha 17 lub nowszego albo po skopiowaniu pliku modelu do folderu `models` na karcie SD lub w pamięci eMMC. ETHOS automatycznie usunie folder **Bez kategorii**, gdy nie będzie już potrzebny.

Aby utworzyć pierwszy folder, dotknij przycisku [+] po prawej stronie nazwy **Bez kategorii** lub przytrzymaj przycisk zmiany strony.

![Wprowadzanie nazwy nowego folderu](../assets/model-modelselect-create-airplane-folder.png)

Wpisz nazwę w oknie **Utwórz folder** i dotknij **OK**. Nazwa folderu może mieć maksymalnie 15 znaków. W ten sam sposób dodaj pozostałe kategorie. Każda kategoria pojawi się jako podfolder folderu `models` na karcie SD lub w pamięci eMMC.

Foldery kategorii są sortowane alfabetycznie. Folder **Bez kategorii** zawsze pojawia się na końcu.

![Opcje wybranego folderu modeli](../assets/model-modelselect-folder-options.png)

Dotknij nazwy folderu, aby otworzyć menu zmiany nazwy lub usuwania. Gdy usuniesz folder zawierający modele, ETHOS przeniesie je do folderu **Bez kategorii**.

## Dodawanie modelu {: #adding-a-new-model }

![Wybrany folder kategorii i przycisk dodawania modelu](../assets/model-modelselect-folder-airplane-select.png)

Wybierz kategorię, do której chcesz dodać model, i dotknij przycisku [+]. Możesz utworzyć nowy model albo odebrać go przez Bluetooth z innej aparatury ETHOS.

![Menu dodawania modelu](../assets/model-modelselect-model-create.png)

Wybierz **Tworzenie modelu**, aby uruchomić kreator. Jeśli potrzebnej kategorii jeszcze nie ma, najpierw utwórz jej folder.

![Wybór rodzaju modelu w kreatorze](../assets/model-modelselect-model-wizard-airplane.png)

Wybierz rodzaj modelu i postępuj według wskazówek kreatora. Dostępne są następujące rodzaje.

- Samolot
- Szybowiec
- Helikopter
- Multikopter
- Inny

Kreator pomaga wprowadzić podstawowe ustawienia danego rodzaju modelu.

![Wybór odbiornika w kreatorze](../assets/model-modelselect-model-wizard-rx.png)

W kreatorze możesz dodać gotowe miksy dla odbiorników FrSky ze stabilizacją, np. regulację wzmocnienia i wybór trybu stabilizacji.

### Odbiorniki ze stabilizacją {: #stabilized-receivers }

Odbiorniki FrSky ze stabilizacją wymagają kolejności kanałów **LWGK**[^aetr]. Aby kreator przypisał kanały w odpowiedniej kolejności, w menu [Drążki](../system-setup/sticks.md) pozostaw domyślną **Kolejność kanałów** i włącz **Zachowaj kolejność kanałów 1-4**.

[^aetr]: W angielskim interfejsie kolejność **LWGK** to **AETR** (*Aileron, Elevator, Throttle, Rudder*).

![Wybór liczby kanałów napędu w kreatorze samolotu](../assets/model-modelselect-model-wizard-engine.png)

W kreatorze samolotu na kolejnym ekranie, **Motor**, ustaw liczbę kanałów silnika, jeśli model ma napęd.

![Wybór liczby kanałów lotek i klap](../assets/model-modelselect-model-wizard-ail-and-flaps.png)

Następnie ustaw liczbę kanałów lotek i klap.

Od ETHOS 26.1.0 kreatory nowych modeli numerują powierzchnie sterowe od lewej strony, naprzemiennie od zewnątrz do środka. Taka kolejność odpowiada instrukcjom odbiorników FrSky.

W prostym modelu z dwiema lotkami, jednym sterem wysokości, jednym sterem kierunku i jednym silnikiem domyślna kolejność **LWGK** z włączoną opcją **Zachowaj kolejność kanałów 1-4** daje następujące przypisania.

| Kanał | Funkcja |
| --- | --- |
| KN1 | Lewa lotka |
| KN2 | Ster wysokości |
| KN3 | Gaz |
| KN4 | Ster kierunku |
| KN5 | Prawa lotka |

### Konwersja modeli po aktualizacji do ETHOS 26.1.0 {: #upgrading-models-to-ethos-2610 }

Podczas aktualizacji do ETHOS 26.1.0 istniejące modele można dostosować do nowej kolejności liczenia od lewej strony. Sposób konwersji zależy od konfiguracji modelu.

1. Jeśli model używa domyślnej kolejności ETHOS 1.6.x, liczonej od prawej, ETHOS zmieni kolejność miksów na liczoną od lewej. Przypisania fizycznych kanałów pozostaną takie same, więc okablowanie modelu nie wymaga zmian.

    | Kolejność przed konwersją | Kolejność po konwersji |
    | --- | --- |
    | KN1 Prawa lotka | KN5 Lewa lotka |
    | KN2 Ster wysokości | KN2 Ster wysokości |
    | KN3 Gaz | KN3 Gaz |
    | KN4 Ster kierunku | KN4 Ster kierunku |
    | KN5 Lewa lotka | KN1 Prawa lotka |

2. Jeśli użytkownik wcześniej zamienił kanały, aby liczyć od lewej, ETHOS uporządkuje miksy tak, aby różnicowość lotek nadal działała prawidłowo. Przypisania do kanałów pozostaną takie same.
3. Jeśli użytkownik wcześniej odwrócił miks lotek i zmienił nazwy kanałów wyjściowych, po aktualizacji model nadal będzie działał, ale nazwy kanałów mogą się nie zgadzać. Aby to poprawić, cofnij wcześniejsze odwrócenie miksu.

    1. W miksie lotek ponownie ustaw dodatnie wartości wagi i różnicowości.
    2. Zamień kanały wyjściowe miksu lotek za pomocą opcji **Zamień kanały** w menu **Kanały**.
    3. Zmień nazwy kanałów tak, aby odpowiadały lewej i prawej lotce.
    4. **Uwaga!** Zdejmij śmigło lub śmigła, a potem sprawdź działanie miksów i kolejność kanałów wyjściowych.

Wszystkie trzy przypadki opisano dokładniej w [dodatku A o konwersji modeli z ETHOS 1.6.x do 26.1.x](../appendix-a-conversion-of-ethos-models-from-1-6-x-to-26-1-x/index.md).

![Wybór rodzaju usterzenia w kreatorze](../assets/model-modelselect-model-wizard-tail.png)

W kreatorze samolotu możesz wybrać usterzenie klasyczne, usterzenie V lub brak usterzenia, np. dla delty albo latającego skrzydła.

### Skrzydła typu delta {: #delta-wings }

Aby skonfigurować sterolotki, utwórz model typu **Samolot** z dwiema lotkami i bez usterzenia. Kreator automatycznie utworzy miks sterolotek. Domyślna waga każdej składowej to 50%. Przy jednoczesnym pełnym wychyleniu lotek i steru wysokości suma wyniesie 100%.

Przy odbiorniku ze stabilizacją miks delty może wykonywać odbiornik. W takim przypadku wybierz w kreatorze jedną lotkę i jeden ster wysokości. Szczegóły znajdziesz w instrukcji odbiornika.

Jeśli delta ma oddzielne powierzchnie sterowe lotek i steru wysokości, przeprowadź kreator tak, jak dla modelu z usterzeniem. Kreator utworzy potrzebne kanały lotek i steru wysokości, a w razie potrzeby także steru kierunku.

![Wybór liczby kanałów steru wysokości i kierunku](../assets/model-modelselect-model-wizard-ele-and-rudder.png)

Jeśli w kreatorze samolotu wybierzesz np. usterzenie klasyczne, możesz następnie ustawić liczbę kanałów steru wysokości i kierunku.

![Zmiana przypisań funkcji do kanałów w kreatorze](../assets/model-modelselect-model-wizard-ch-reassignment.png)

Po ustawieniu opcji kanałów możesz zmienić przypisanie funkcji do poszczególnych kanałów. Kreator korzysta z **Kolejności kanałów** ustawionej w menu **Drążki**. Na tym ekranie możesz ją zmienić dla modelu. Jeśli używasz odbiornika FrSky ze stabilizacją, zachowaj kolejność kanałów stabilizowanych wymaganą przez odbiornik. Szczegóły podano w jego instrukcji.

![Ustawianie nazwy i obrazu modelu](../assets/model-modelselect-model-wizard-name.png)

Na ostatnim ekranie ustaw nazwę modelu i wybierz jego obraz. Nazwa może mieć maksymalnie 15 znaków.

![Potwierdzenie utworzenia modelu](../assets/model-modelselect-model-wizard-ultimate.png)

Nowy model został utworzony.

![Utworzony model w wybranym folderze kategorii](../assets/model-modelselect-model-airplane-category.png)

Model pojawi się w folderze kategorii aktywnym przy uruchomieniu kreatora. W obrębie każdego folderu modele są sortowane alfabetycznie.

Pełny przykład pokazano w rozdziale [Podstawowa konfiguracja samolotu](../programming-tutorials/basic-fixed-wing-airplane-example.md).

## Nazwy kanałów wyjściowych tworzonych przez kreator {: #wizard-output-channel-naming }

Kreator stosuje następujące zasady.

- Jeśli miks ma jedno wyjście, nazwa nie zawiera numeru ani dodatkowego oznaczenia.
- Jeśli miks wykonuje różne obliczenia dla poszczególnych wyjść, nazwa określa ich funkcję, np. lewa lub prawa lotka.
- Jeśli miks wykonuje te same obliczenia dla wszystkich wyjść, do ich nazw dopisywane są tylko numery.

## Wybór modelu {: #selecting-a-model }

![Kafelek Modele w menu Model](../assets/model-icon-modelselect.png)

Dotknij kafelka **Modele**, aby wyświetlić listę modeli.

![Lista modeli w folderach](../assets/model-modelselect-folders.png)

Po aktualizacji ETHOS konwertuje każdy model dopiero wtedy, gdy wybierzesz go na ekranie **Modele**. Możesz to zrobić później, nawet po kolejnej aktualizacji. Konwersja nie powoduje zauważalnego opóźnienia. Po konwersji data ostatniej modyfikacji na dole ekranu zmieni się na bieżącą. Jeśli model nie wymaga konwersji, data zmieni się dopiero po jego edycji.

### Szybki wybór {: #quick-select }

Dotknij ikony modelu i przytrzymaj ją lub zaznacz model i przytrzymaj [ENT], aby od razu się na niego przełączyć. Możesz też [ustawić model jako aktywny](#set-current-model) z menu zarządzania.

## Menu zarządzania modelami {: #model-management-menu }

![Zaznaczony model na liście](../assets/model-modelselect-folders-2.png)

Dotknij modelu, aby go zaznaczyć. Dotknij go ponownie, aby wyświetlić menu zarządzania.

### Ustawianie aktywnego modelu {: #set-current-model }

![Opcja ustawienia aktywnego modelu](../assets/model-modelselect-model-set.png)

Wybierz **Ustaw jako aktywny**, aby przełączyć się na zaznaczony model. Możesz również użyć [szybkiego wyboru](#quick-select).

### Klonowanie modelu {: #clone-a-model }

![Opcja klonowania modelu](../assets/model-modelselect-clone-select.png)

Wybierz **Sklonuj**, aby utworzyć kopię zaznaczonego modelu.

![Opcje klonowania](../assets/model-modelselect-clone-options.png)

W otwartym oknie wybierz, które ustawienia skopiować.

Domyślnie konfiguracja RF nie jest kopiowana. W sklonowanym modelu moduł RF będzie wyłączony, a model otrzyma inny numer. Jeśli zaznaczysz opcję **System RF**, skopiujesz konfigurację RF wraz z numerem modelu.

Możesz również odznaczyć miksy, liczniki i krzywe, aby pominąć je w kopii.

Dotknij **OK**. Po zakończeniu pojawi się komunikat **Model został pomyślnie sklonowany**.

### Zmiana folderu {: #change-folder }

![Opcja zmiany folderu modelu](../assets/model-modelselect-folder-change-select.png)

Dotknij ikony modelu i wybierz **Zmień folder**.

![Wybór folderu docelowego dla modelu](../assets/model-modelselect-folder-change-glider.png)

Dotknij nazwy folderu, do którego chcesz przenieść model.

### Odbieranie modelu {: #receive-model }

![Opcja odbierania modelu przez Bluetooth](../assets/model-modelselect-receive-model-select.png)

Wybierz **Odbierz model**, aby odebrać model przez Bluetooth z innej aparatury ETHOS. Odbiór uruchom przed wybraniem opcji **Wyślij model** na aparaturze wysyłającej.

![Oczekiwanie na połączenie z aparaturą wysyłającą](../assets/model-modelselect-receive-model-waiting.png)

Do czasu nawiązania połączenia Bluetooth aparatura wyświetla komunikat **Oczekiwanie na połączenie...**.

![Potwierdzenie odebrania modelu](../assets/model-modelselect-receive-model-dialog.png)

Po nawiązaniu połączenia pojawi się pytanie o potwierdzenie odbioru.

![Pasek postępu odbierania modelu](../assets/model-modelselect-receive-model-receiving.png)

W trakcie przesyłania pliku widać pasek postępu. Po zakończeniu aparatura wyświetli potwierdzenie.

### Wysyłanie modelu {: #send-model }

![Opcja wysyłania modelu przez Bluetooth](../assets/model-modelselect-send-model-select.png)

Wybierz **Wyślij model**, aby przesłać model przez Bluetooth do innej aparatury ETHOS. Najpierw uruchom **Odbierz model** na aparaturze odbierającej.

![Oczekiwanie na wykrycie aparatury odbierającej](../assets/model-modelselect-send-model-waiting-devices.png)

Do czasu wykrycia połączenia Bluetooth aparatura wyświetla komunikat **Wykrywam urządzenia...**.

![Wybór aparatury odbierającej model](../assets/model-modelselect-send-model-dialog.png)

Po wykryciu urządzeń pojawi się ich lista. Wybierz aparaturę, do której chcesz wysłać model.

![Potwierdzenie pomyślnego wysłania modelu](../assets/model-modelselect-send-model-success.png)

Podczas wysyłania pliku widać pasek postępu. Po zakończeniu aparatura wyświetli potwierdzenie.

### Usuwanie modelu {: #delete }

Wybierz **Usuń**, aby usunąć zaznaczony model. Opcja jest niedostępna dla aktywnego modelu.

## Odbieranie modelu z innej aparatury ETHOS {: #receiving-a-model-from-another-ethos-radio }

![Przycisk dodawania modelu w wybranej kategorii](../assets/model-modelselect-folder-airplane-select.png)

Odbiór możesz rozpocząć bezpośrednio w menu **Modele**. Wybierz kategorię, w której chcesz zapisać model, i dotknij przycisku [+].

![Opcja odbierania modelu w menu dodawania](../assets/model-modelselect-model-receive.png)

Wybierz **Odbierz model**, aby rozpocząć odbiór przez Bluetooth z innej aparatury ETHOS. Zobacz procedurę [Odbieranie modelu](#receive-model).
