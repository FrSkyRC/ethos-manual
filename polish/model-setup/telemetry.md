# Telemetria

![Kafelek Telemetria w menu Model](../assets/model-icon-telemetry.png)

System telemetrii FrSky przesyła do aparatury dane z odbiornika i czujników w modelu. Pozwala śledzić stan modelu w locie i korzystać z tych danych w konfiguracji ETHOS.

## Telemetria Smart Port {: #smart-port-telemetry }

Czujniki FrSky nie wymagają koncentratora. Smart Port (S.Port) korzysta z trzech przewodów: GND, V+ i sygnałowego. Urządzenia telemetryczne łączy się jedno za drugim w dowolnej kolejności, a cały łańcuch podłącza do portu S.Port w zgodnym odbiorniku serii X, S lub nowszej. Odbiornik komunikuje się w trybie półdupleksu z wieloma urządzeniami przez to samo złącze, zwykle bez ręcznej konfiguracji. S.Port pracuje z szybkością 57 600 bit/s. F.Port i FBUS są szybsze.

### ID fizyczne {: #physical-id }

Smart Port obsługuje maksymalnie 28 urządzeń, łącznie z odbiornikiem nadrzędnym. Każde urządzenie musi mieć unikalne **ID fizyczne**, aby zapobiec kolizjom na magistrali. Zakres wynosi od 00 do 1B w zapisie szesnastkowym, czyli od 0 do 27 w zapisie dziesiętnym.

| Dzies. | Szesn. | Urządzenie z domyślnym ID | | Dzies. | Szesn. | Urządzenie z domyślnym ID |
| --- | --- | --- | --- | --- | --- | --- |
| 00 | 00 | Wariometr | | 14 | 0E | |
| 01 | 01 | FLVSS | | 15 | 0F | |
| 02 | 02 | Czujnik prądu | | 16 | 10 | SD1 |
| 03 | 03 | GPS | | 17 | 11 | |
| 04 | 04 | Obroty (RPM) | | 18 | 12 | VS600 |
| 05 | 05 | SP2UART (nadrzędny) | | 19 | 13 | |
| 06 | 06 | SP2UART (zdalny) | | 20 | 14 | |
| 07 | 07 | FAS-xxx | | 21 | 15 | |
| 08 | 08 | TBD (SBEC) | | 22 | 16 | Gas Suite |
| 09 | 09 | Prędkość względem powietrza | | 23 | 17 | FSD |
| 10 | 0A | ESC | | 24 | 18 | Bramka |
| 11 | 0B | | | 25 | 19 | Redundancy Bus |
| 12 | 0C | Serwo XACT | | 26 | 1A | SxR |
| 13 | 0D | | | 27 | 1B | Urządzenie nadrzędne magistrali |

Tabela pokazuje domyślne identyfikatory fizyczne urządzeń FrSky S.Port. Gdy podłączysz kilka urządzeń tego samego typu, zmień ich identyfikatory tak, aby każde urządzenie w łańcuchu S.Port miało własne **ID fizyczne**.

### ID aplikacji {: #application-id }

Czujnik może mieć kilka identyfikatorów aplikacji, po jednym dla każdej przesyłanej wartości. **ID fizyczne** i **ID aplikacji** są od siebie niezależne. Na przykład wariometr ma jedno **ID fizyczne** (domyślnie 00), ale dwa identyfikatory aplikacji. Dla wysokości jest to 0100, a dla prędkości pionowej 0110.

Czujnik napięcia LiPo FLVSS ma domyślne **ID fizyczne** 01 i **ID aplikacji** 0300 dla pomiaru napięcia. Aby monitorować dwa pakiety LiPo 6S za pomocą dwóch czujników FLVSS, użyj menu **Konf. osprzętu** i zmień **ID fizyczne** drugiego czujnika na wolne, np. 0F (szesnastkowo). Zmień również jego **ID aplikacji**, np. z 0300 na 0301. Osobne identyfikatory fizyczne umożliwiają odbiornikowi komunikację z każdym czujnikiem z osobna. Osobne identyfikatory aplikacji pozwalają rozróżnić dane z pierwszego i drugiego pakietu.

W szczególnych zastosowaniach można użyć czujników o takim samym **ID aplikacji** i różnych identyfikatorach fizycznych po wyłączeniu ostrzeżenia o konflikcie. Zobacz [Ostrzeżenie o konflikcie czujników](#sensor-lost-conflict-alerts).

| Urządzenie | ID aplikacji (szesn.) | Parametr |
| --- | --- | --- |
| Wariometr | 010x | Wysokość |
|  | 011x | Prędkość pionowa |
| Czujnik napięcia LiPo FLVSS | 030x | Napięcie LiPo |
| Czujnik prądu FAS100S | 020x | Prąd |
|  | 021x | VFAS |
|  | 040x | Temperatura 1 |
|  | 041x | Temperatura 2 |
| Serwo XACT | 680x | Prąd, napięcie, temperatura |

Tabela pokazuje przykładowe identyfikatory aplikacji. W menu **Konf. osprzętu** pole **ID aplikacji** pokazuje czteroznakowy identyfikator. Czwarty znak ma domyślnie wartość 0. Możesz ustawić wartość od 0 do F szesnastkowo (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F), aby nadać czujnikom unikalne identyfikatory.

1. Urządzenie może korzystać z kilku zakresów identyfikatorów aplikacji, jak pokazuje przykład czujnika prądu w tabeli.
2. Jeśli dwa odbiorniki w układzie redundantnym mają połączone porty S.Port, dane z tego samego czujnika są scalane także wtedy, gdy odbiornik zapasowy pracuje w innym paśmie lub współpracuje z innym modułem RF.

### Właściwości telemetrii S.Port {: #sport-key-features }

ETHOS traktuje każdą wartość otrzymaną przez telemetrię jako osobny czujnik. Ma on następujące właściwości.

- Odczyt czujnika
- **ID fizyczne** S.Port oraz identyfikator danych, czyli **ID aplikacji**
- Nazwa czujnika, którą można zmienić
- Jednostka pomiaru
- Dokładność po przecinku
- Opcja zapisu danych na karcie SD albo w pamięci eMMC

Czujnik zapamiętuje również wartość minimalną i maksymalną.

Możesz podłączyć kilka czujników tego samego typu. W menu **Konf. osprzętu**, w aplikacji FrSky AirLink lub za pomocą programatora SBUS SCC ustaw dla każdego czujnika w łańcuchu S.Port inne **ID fizyczne**. Możesz w ten sposób nadzorować np. poszczególne ogniwa dwóch pakietów LiPo 6S lub prąd pobierany przez poszczególne silniki w modelu wielosilnikowym.

Ten sam czujnik można powielić, np. by używać różnych jednostek lub wykorzystywać odczyt w obliczeniach wysokości bezwzględnej, wysokości względem punktu startu czy odległości.

Każdy czujnik można zresetować oddzielnie za pomocą funkcji specjalnej. Możesz np. ponownie wyzerować wysokość względem punktu startu bez utraty wartości minimalnych i maksymalnych innych czujników.

Przy pierwszej instalacji uruchom ręcznie wykrywanie, aby ETHOS rozpoznał czujniki FrSky. Po tej konfiguracji aparatura rozpoznaje je automatycznie po włączeniu całego systemu.

Odczyty czujników telemetrii można:

- odczytywać za pomocą komunikatów głosowych
- wykorzystywać w czujnikach syntetycznych
- wykorzystywać w przełącznikach logicznych, np. do wyzwalania ostrzeżeń
- wykorzystywać w zmiennych
- wykorzystywać w mikserach do sterowania proporcjonalnego
- pokazywać na własnych ekranach telemetrii
- odczytywać bezpośrednio na stronie konfiguracji telemetrii, bez ustawiania własnego ekranu

Odczyty na ekranie są aktualizowane po otrzymaniu danych. ETHOS wykrywa utratę komunikacji z czujnikiem.

## Sterowanie i telemetria FBUS {: #fbus-control-and-telemetry }

FBUS, wcześniej nazywany F.Port 2.0, łączy sterowanie SBUS i telemetrię S.Port na jednej linii. Jedno urządzenie nadrzędne może w ten sposób komunikować się z kilkoma urządzeniami podrzędnymi. Na przykład serwa FBUS są sterowane przez wspólne połączenie szeregowe i po tym samym połączeniu odsyłają dane telemetryczne do odbiornika. Wszystkie urządzenia FBUS podłączone do odbiornika nadrzędnego można konfigurować bezprzewodowo z aparatury.

FBUS pracuje z szybkością 460 800 bit/s, F.Port z szybkością 115 200 bit/s, a S.Port z szybkością 57 600 bit/s. Już sama różnica szybkości sprawia, że te trzy protokoły nie są ze sobą zgodne.

## Telemetria w ACCESS {: #telemetry-features-in-access }

W konfiguracji z jednym odbiornikiem telemetria ACCESS działa tak samo jak w ACCST.

### Telemetria z wielu odbiorników {: #multi-receiver-telemetry }

Funkcja ACCESS Trio Control pozwala zarejestrować i zbindować w aparaturze ACCESS trzy odbiorniki na każdy tor RF. W menu **System RF** odbiorniki binduje się do pozycji **RX1**, **RX2** i **RX3**. Dzięki temu do każdego odbiornika można wejść osobno, np. by zmienić przypisanie kanałów do wyjść.

ACCESS zwykle ma jeden tor zwrotny telemetrii na każde łącze RF, czyli po jednym na moduł RF. Wyjątkiem są systemy Tandem, gdzie jeden moduł obsługuje dwa tory RF w pasmach 2,4 GHz i 900 MHz. Zależnie od warunków radiowych odbiornik przesyłający telemetrię może się zmienić podczas lotu. Czujnik RX pokazuje na bieżąco, który odbiornik przesyła dane. Odczyt RX można również zapisywać w logu.

Typowe zastosowanie S.Port polega na połączeniu łańcucha czujników ze wszystkimi trzema odbiornikami ze wspólnym zasilaniem.

- Zarejestruj i zbinduj odbiorniki. Zobacz [Ustawienia modelu](index.md).
- Połącz porty S.Port czujników i odbiorników w łańcuch.
- [Wykryj podłączone czujniki](#discover-new-sensors) i dokładnie sprawdź, czy przełączanie S.Port działa prawidłowo.

Źródło telemetrii przełącza się automatycznie w zależności od tego, który odbiornik jest aktywny. Wewnętrzny czujnik RX pokazuje identyfikator aktywnego odbiornika przesyłającego telemetrię: RX1, RX2 lub RX3.

Po zmianie źródła telemetrii połączone porty S.Port odbiorników nadal przesyłają dane z podłączonych czujników zewnętrznych. Dane czujników wewnętrznych nie są scalane. Odczyty RSSI, VFR, RxBatt, ADC2 i RX(n) pochodzą z aktywnego odbiornika i zmieniają się wraz z nim.

Jednoczesna telemetria z trzech odbiorników jest przewidywana w przyszłości.

### Typy czujników {: #sensor-types }

#### 1. Czujniki wewnętrzne {: #1-internal-sensors }

Aparatury i odbiorniki FrSky mają wbudowane funkcje telemetrii do monitorowania siły sygnału odbieranego przez model.

RSSI (*Receiver Signal Strength Indicator*) to wartość przesyłana z odbiornika w modelu do aparatury, określająca siłę odbieranego sygnału. Możesz ustawić ostrzeżenia, które zadziałają poniżej wybranego progu, gdy modelowi grozi utrata zasięgu. Na jakość sygnału wpływają m.in. zakłócenia zewnętrzne, nadmierna odległość oraz niewłaściwie ustawione lub uszkodzone anteny.

W trybach ACCESS, TD i TW domyślne progi wynoszą 35 dla niskiego RSSI i 32 dla krytycznego RSSI. Przy RSSI około 28 następuje utrata sterowania.

##### Alarm RSSI osobno dla pasm {: #individual-rssi-alert-per-band }

![Ustawienie Alarm RSSI osobno dla pasm](../assets/model-telemetry-rssi-individual-alert.png)

Przy protokołach TD i TW na karcie **Ustawienia** możesz włączyć osobny alarm głosowy RSSI dla każdego pasma.

Gdy opcja jest wyłączona, dla każdego wewnętrznego lub zewnętrznego modułu RF otrzymasz jeden alarm niskiego lub krytycznego RSSI. ETHOS odtwarza komunikat, gdy oba odczyty RSSI spadną poniżej progu. Ostrzeżenie pojawi się również wtedy, gdy nie wykryto żadnego czujnika RSSI.

Po włączeniu opcji alarmy RSSI są odtwarzane osobno dla torów używanych przez odbiornik TD (2.4G i 900M) lub TW (2.4FSK, 2.4LoRa i 900M).

W ACCESS domyślne progi również wynoszą 35 dla niskiego RSSI i 32 dla krytycznego RSSI. Przy RSSI około 28 następuje utrata sterowania.

W ACCST domyślne progi wynoszą odpowiednio 45 i 42. Do utraty sterowania dochodzi przy RSSI około 38.

Przy całkowitej utracie telemetrii aparatura zgłosi komunikat o utracie telemetrii. Kolejne alarmy nie zabrzmią, ponieważ łącze telemetryczne przestało działać. Aparatura nie może wówczas ostrzec o spadku RSSI ani o innych stanach alarmowych wymagających telemetrii. W takiej sytuacji warto zawrócić modelem i sprawdzić przyczynę.

Gdy aparatura znajduje się bardzo blisko odbiornika, poniżej 1 m, silny sygnał może go przesterować. Może to wywołać naprzemienne komunikaty o utracie i odzyskaniu telemetrii.

VFR lepiej opisuje stan łącza sterowania. RSSI dobrze przybliża jego skuteczny zasięg.

Przed ACCESS V2.1 w obliczeniach RSSI uwzględniano siłę sygnału i odsetek utraconych ramek. Utracone ramki usunięto z obliczeń RSSI i wprowadzono osobny czujnik VFR (*Valid Frame Rate*), który mierzy jakość łącza.

VFR to liczba poprawnych pakietów na 100 odebranych pakietów.

Możesz ustawić alarm uruchamiany po spadku VFR poniżej progu, gdy jakość łącza staje się niebezpiecznie niska. Domyślna wartość progu ostrzeżenia wynosi 50.

Odbiorniki TD (2.4 FSK i 900M) oraz TW (2.4 FSK i 2.4 LoRa) przesyłają po dwa odczyty RSSI i VFR oraz mają odpowiadające im alarmy. ETHOS odtwarza komunikat, gdy oba odczyty VFR spadną poniżej progu.

##### VFR odbiornika {: #rx-vfr }

Odbiorniki TD, TW, AP i AP Plus udostępniają nową wartość telemetryczną **VFR odbiornika** (Rx VFR). W zależności od odbiornika obok **VFR odbiornika** zobaczysz również VFR dla FSK, LoRa lub 900M.

![Zaznaczony czujnik VFR odbiornika](../assets/model-telemetry-edit-rx-vfr-sensor-select.png)

**VFR odbiornika** korzysta z danych FSK, LoRa lub 900M, zależnie od toru, którym docierają ramki. Liczy każdą poprawną ramkę bez względu na pasmo. Jeśli zamierzasz obserwować tylko jeden odczyt VFR, wybierz **VFR odbiornika**.

Kolejny standardowy czujnik wewnętrzny mierzy napięcie zasilania odbiornika.

Niektóre odbiorniki obsługują drugie analogowe wejście napięciowe, dostępne w telemetrii jako czujnik ADC2.

#### 2. Czujniki zewnętrzne {: #2-external-sensors }

System telemetrii FrSky korzysta z czujników Smart Port. Złącze S.Port mają odbiorniki serii X, S i nowszych obsługujące telemetrię. Czujniki Smart Port można łączyć szeregowo, jeden za drugim. Większość odbiorników ma też jedno lub oba wejścia analogowe A1/A2, przydatne np. do pomiaru napięcia akumulatora.

## Konfiguracja telemetrii {: #telemetry-configuration }

### Przegląd {: #overview }

![Lista czujników w menu Telemetria](../assets/model-telemetry.png)

Menu **Telemetria** ma dwie karty.

#### Karta Czujniki {: #sensors-tab }

Na karcie **Czujniki** możesz wykrywać nowe czujniki, dodawać własne czujniki (DIY) i czujniki syntetyczne oraz edytować ich ustawienia. ETHOS obsługuje do 100 czujników.

Czujniki syntetyczne mogą obliczać m.in. zużycie, odległość, przebytą drogę, pomiary wielu pakietów LiPo, wartość procentową, moc oraz wartości według własnej formuły.

W ustawieniach czujnika możesz włączyć zapisywanie danych i skonfigurować progi alarmów. Po wykryciu czujników dane z torów 2.4G i 900M pojawiają się osobno, więc możesz korzystać z tych wartości niezależnie w całym systemie.

#### Karta Ustawienia {: #settings-tab }

Na karcie **Ustawienia** możesz włączyć tryb zawodów, przesyłanie telemetrii przez Bluetooth i osobne alarmy RSSI dla pasm w odbiornikach TD i TW. Zobacz [ustawienia telemetrii](#telemetry-settings).

### Opcje karty Czujniki {: #sensors-tab-options }

![Menu opcji karty Czujniki](../assets/model-telemetry-tab-options.png)

Aby otworzyć menu opcji, naciśnij przycisk **+** po prawej stronie karty **Czujniki**.


#### Wykryj podłączone czujniki {: #discover-new-sensors }

![Polecenie Wykryj podłączone czujniki](../assets/model-telemetry-discover-new-sensors-select.png)

Podłącz czujniki. Zbinduj odbiornik z aparaturą i włącz oba urządzenia. Wybierz **Wykryj podłączone czujniki**, aby odszukać dostępne czujniki.

![Postęp wykrywania czujników](../assets/model-telemetry-discover-new-sensors-searching.png)

![Lista wykrytych czujników](../assets/model-telemetry-discover-new-sensors-result.png)

Podczas wykrywania lista automatycznie zapełnia się znalezionymi czujnikami. Gdy pojawią się wszystkie, wybierz [Zakończ wykrywanie](#stop-discovery).

Migająca biała kropka w lewej kolumnie wskazuje odbiór danych z czujnika. Jeśli dane nie docierają, wartość jest wyświetlana na czerwono. ETHOS obsługuje do 100 czujników.

Przykład na ilustracji pokazuje czujniki wewnętrzne odbiornika SR10 Pro oraz czujniki zewnętrzne.

- **RSSI 2.4G** – siła sygnału odbieranego w paśmie 2,4 GHz.
- **RX 0** – odczyt RX wskazuje numer aktywnego odbiornika, który aktualnie przesyła telemetrię. Możesz wyświetlać go na żywo, wykorzystywać w przełącznikach logicznych i funkcjach specjalnych oraz zapisywać w logu, tak jak dane innych czujników.
- **RSSI 900M** – siła sygnału odbieranego w paśmie 900 MHz.
- **RX 0** – odczyt RX, jak wyżej.
- **SWR** – współczynnik fali stojącej przy korzystaniu z anteny zewnętrznej.
- **VFR 2.4G** – odsetek poprawnych ramek odbiornika w paśmie 2,4 GHz.

Na liście mogą znaleźć się także następujące czujniki.

- **VFR 900M** – odsetek poprawnych ramek odbiornika w paśmie 900 MHz.
- **RxBatt** – napięcie zasilania odbiornika.
- **ADC2** – pomiar napięcia na wejściu analogowym odbiornika.
- **R.Angle** – kąt przechylenia odbiornika.
- **P.Angle** – kąt pochylenia odbiornika.
- **AccY**, **AccZ** i **AccX** – przyspieszenie w osiach Y, Z i X odbiornika.

Każdy czujnik ma też wartość minimalną i maksymalną, choć lista ich nie pokazuje. Na przykład gdy dostępny jest odczyt wysokości **Altitude**, można także wybrać **Altitude-** i **Altitude+**, czyli minimalną i maksymalną wysokość. Szczegóły znajdziesz w [opcjach czujnika](../user-interface-and-navigation/editing-controls.md).

Wykrywanie uruchom osobno dla każdego modelu i po dodaniu każdego nowego czujnika.

##### Ostrzeżenia o utracie i konflikcie czujników {: #sensor-lost-conflict-alerts }

![Czerwona kropka obok czujnika telemetrii](../assets/model-telemetry-discover-new-sensors-red-dot_manually_generated.png)

Po utracie czujnika obok jego nazwy pojawia się czerwona kropka. Zastępuje migającą białą kropkę, która wskazuje odbiór danych.

Czerwona kropka sygnalizuje też konflikt między czujnikami. Konflikt występuje, jeśli **ID fizyczne** lub **ID aplikacji** nie jest unikalne. Szczegóły znajdziesz w opisach tych identyfikatorów powyżej.

Czerwone kropki znikają dopiero po zresetowaniu czujnika lub telemetrii. Reset lotu również resetuje telemetrię.

##### Zakończ wykrywanie {: #stop-discovery }

![Polecenie Zakończ wykrywanie](../assets/model-telemetry-stop-discovery-select.png)

W ETHOS 26.1.0 po znalezieniu wszystkich czujników naciśnij **+** na karcie **Czujniki** i wybierz **Zakończ wykrywanie**. W 26.2.1 możesz przerwać wykrywanie przyciskiem **Zamknij** w oknie postępu.

#### Usuń wszystkie czujniki {: #delete-all-sensors }

![Polecenie usunięcia wszystkich czujników](../assets/model-telemetry-sensors-delete-select.png)

Otwórz menu karty **Czujniki** i wybierz **Usuń wszystkie czujniki**. Na ilustracji z ETHOS 26.2.1 przycisk menu ma ikonę trzech kropek. Po potwierdzeniu ETHOS usunie wszystkie czujniki. Możesz wtedy zacząć konfigurację od nowa.

![Lista po usunięciu wszystkich czujników](../assets/model-telemetry-sensors-deleted.png)

Aby ponownie wykryć czujniki, naciśnij **+** po prawej stronie karty **Czujniki** i wybierz **Wykryj podłączone czujniki**.

#### Edycja czujników {: #editing-and-configuring-sensors }

![Polecenie Edytuj w menu czujnika ADC2](../assets/model-telemetry-edit-adc2-sensor-select.png)

Naciśnij czujnik i w wyświetlonym menu wybierz **Edytuj**. Możesz też wybrać **Przenieś**, aby zmienić jego miejsce na liście, **Reset** w celu zresetowania czujnika lub **Usuń**, aby go usunąć.

![Ustawienia czujnika ADC2](../assets/model-telemetry-edit-adc2-sensor.png)

##### Wartość {: #value }

Bieżący odczyt i częstotliwość aktualizacji danych z czujnika.

##### ID {: #id }

Pokazuje **ID fizyczne**, **ID aplikacji** oraz identyfikator odbiornika przesyłającego dane.

##### Nazwa {: #name }

Nazwa czujnika, którą możesz zmienić. W przykładzie jest to ADC2, czyli wejście analogowe.

##### Jednostka {: #unit }

Jednostka pomiaru, w tym przykładzie wolty.

##### Dokładność po przecinku {: #decimals }

Liczba miejsc po przecinku.

##### Zakres {: #range }

Możesz ustawić dolną i górną granicę zakresu na stałe, aby przeskalować wartości. Przydaje się to przede wszystkim wtedy, gdy czujnik telemetrii jest źródłem sygnału kanału. W nowszych odbiornikach FrSky wejście analogowe ma zakres od 0 do 36 V.

##### Zapisuj logi {: #write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane na karcie SD albo w pamięci eMMC.

![Dalsze ustawienia czujnika ADC2](../assets/model-telemetry-edit-adc2-sensor-2.png)

##### Reset {: #reset }

Możesz przypisać źródło, które zresetuje czujnik. Reset usuwa też czerwone kropki wskazujące [utratę lub konflikt czujnika](#sensor-lost-conflict-alerts).

##### Ostrzeżenie o utracie czujnika {: #sensor-lost-warning-delay }

Wybierz **Ostrzeżenie wyłączone**, aby pomijać komunikat o utracie czujnika. Możesz też ustawić opóźnienie od 1 do 30 s. Domyślna wartość wynosi 10 s. Opóźnienie pozwala odfiltrować krótkie przerwy w odbiorze danych, ale opóźnia też reakcję na faktyczną utratę czujnika.

Jeśli kilka czujników zostanie utraconych jednocześnie, komunikat głosowy odpowiadający plikowi „sensor-lost” odtworzy się tylko raz.

Dla wewnętrznych czujników odbiornika ostrzeżenie jest domyślnie wyłączone, ponieważ ich utrata jest mało prawdopodobna.

#### Ustawienia zależne od czujnika {: #sensor-specific-warnings }

Zawartość menu edycji zależy od czujnika.

##### ADC2 {: #adc2 }

Zobacz wcześniejszy przykład ekranu ustawień ADC2.

##### Mnożnik {: #ratio }

Mnożnik pozwala skorygować skalę odczytu czujnika.

##### Przesunięcie {: #offset }

Możesz też dodać stałe przesunięcie odczytu.

##### RSSI {: #rssi }

![Ustawienia czujnika RSSI](../assets/model-telemetry-edit-rssi-sensor.png)

![Progi alarmów czujnika RSSI](../assets/model-telemetry-edit-rssi-sensor-2.png)

##### Wartość krytyczna {: #critical-value }

Niektóre czujniki mają wbudowane alarmy. RSSI ma dwa progi. Pierwszy wyzwala alarm po osiągnięciu wartości krytycznej.

##### Wartość ostrzegawcza {: #rssi-low-value-warning }

Drugi próg wyzwala ostrzeżenie o niskim RSSI. Zobacz [opis alarmów RSSI](#1-internal-sensors).

##### VFR {: #vfr }

![Ustawienia czujnika VFR](../assets/model-telemetry-edit-vfr-sensor.png)

VFR określa odsetek poprawnych ramek odbiornika.

![Ustawienie progu ostrzeżenia VFR](../assets/model-telemetry-edit-vfr-sensor-2.png)

##### Wartość ostrzegawcza {: #vfr-low-value-warning }

Domyślny próg ostrzeżenia VFR wynosi 50%. Niższa wartość wskazuje na znaczne pogorszenie jakości łącza.

##### VSpeed {: #vspeed }

![Ustawienia czujnika prędkości pionowej VSpeed](../assets/model-telemetry-edit-vspeed-sensor.png)

VSpeed to prędkość pionowa modelu mierzona przez wariometr.

##### Wartość {: #vspeed-value }

Bieżący odczyt i częstotliwość aktualizacji danych z czujnika.

##### ID {: #vspeed-id }

Pokazuje **ID fizyczne**, **ID aplikacji** oraz identyfikator odbiornika przesyłającego dane.

##### Nazwa {: #vspeed-name }

Nazwa czujnika, którą możesz zmienić. W przykładzie jest to VSpeed.

##### Jednostka {: #vspeed-unit }

Jednostka pomiaru, w tym przykładzie m/s.

##### Dokładność po przecinku {: #vspeed-decimals }

Liczba miejsc po przecinku.

##### Zakres {: #vspeed-range }

Domyślny zakres to ±10 m/s. Możesz go zwiększyć do ±100 m/s.

##### Zapisuj logi {: #vspeed-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane na karcie SD albo w pamięci eMMC.

![Dalsze ustawienia czujnika VSpeed](../assets/model-telemetry-edit-vspeed-sensor-2.png)

##### Reset {: #vspeed-reset }

Możesz przypisać źródło, które zresetuje czujnik. Reset usuwa też czerwone kropki wskazujące [utratę lub konflikt czujnika](#sensor-lost-conflict-alerts).

##### Ostrzeżenie o utracie czujnika {: #vspeed-sensor-lost-warning-delay }

Wybierz **Ostrzeżenie wyłączone**, aby pomijać komunikat o utracie czujnika. Możesz też ustawić opóźnienie od 1 do 10 s. Domyślna wartość wynosi 5 s. Opóźnienie pozwala odfiltrować krótkie przerwy w odbiorze danych, ale opóźnia też reakcję na faktyczną utratę czujnika.

Dla wewnętrznych czujników odbiornika ostrzeżenie jest domyślnie wyłączone, ponieważ ich utrata jest mało prawdopodobna.

Ustawienia dźwięku wariometru znajdziesz w [funkcji specjalnej wariometru](special-functions.md#action-play-vario).

#### Utwórz własny czujnik (DIY) {: #create-diy-sensor }

![Polecenie Utwórz własny czujnik (DIY)](../assets/model-telemetry-diy-sensor-select.png)

Naciśnij **+** po prawej stronie karty **Czujniki** i wybierz **Utwórz własny czujnik (DIY)**, aby dodać samodzielnie zbudowany czujnik lub czujnik innego producenta.

![Ustawienia czujnika własnego](../assets/model-telemetry-diy-sensor-edit.png)

##### Wartość {: #diy-value }

Wartość odbierana z czujnika.

##### Nazwa {: #diy-name }

Nazwa czujnika, którą możesz zmienić.

##### Auto wykrywanie {: #auto-detect }

![Oczekiwanie na urządzenia podczas automatycznego wykrywania](../assets/model-telemetry-diy-sensor-auto-detect.png)

**Auto wykrywanie** wyszukuje czujnik własny, o ile nie jest jeszcze na liście. Jeśli inne czujniki również czekają na wykrycie, pojawią się na liście wyników.

##### ID fizyczne {: #diy-physical-id }

Dwuznakowy identyfikator fizyczny czujnika. Funkcja **Auto wykrywanie** może uzupełnić to pole.

##### ID aplikacji {: #diy-application-id }

Czteroznakowy identyfikator aplikacji czujnika. Funkcja **Auto wykrywanie** może uzupełnić to pole.

##### Moduł {: #diy-module }

Wybór wewnętrznego lub zewnętrznego modułu RF. Funkcja **Auto wykrywanie** może uzupełnić to pole.

##### Dokładność protokołu / jdn {: #protocol-decimals-unit }

Ustaw dokładność odbieranych danych od 0 do 3 miejsc po przecinku oraz jednostkę pomiaru.

##### Dokładność wyświetlania / jdn {: #display-decimals-unit }

Ustaw liczbę wyświetlanych miejsc po przecinku od 0 do 3 oraz jednostkę wyświetlaną na ekranie.

##### Zakres {: #diy-range }

Możesz ustawić dolną i górną granicę zakresu na stałe, aby przeskalować wartości. Przydaje się to przede wszystkim wtedy, gdy czujnik telemetrii jest źródłem sygnału kanału.

##### Mnożnik {: #diy-ratio }

Domyślny mnożnik wynosi 100%. Możesz go zmienić, aby skorygować odczyty czujnika.

##### Przesunięcie {: #diy-offset }

Domyślne przesunięcie wynosi 0. Możesz je zmienić, aby skorygować odczyty czujnika.

##### Zapisuj logi {: #diy-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane na karcie SD albo w pamięci eMMC. Opcja jest domyślnie włączona.

##### Reset {: #diy-reset }

Możesz przypisać źródło, które zresetuje czujnik. Reset usuwa też czerwone kropki wskazujące [utratę lub konflikt czujnika](#sensor-lost-conflict-alerts).

##### Ostrzeżenie o utracie czujnika {: #diy-sensor-lost-warning-delay }

Ustawienie **Nie ustawiono** wyłącza komunikat o utracie czujnika. Możesz też ustawić opóźnienie od 1 do 10 s. Domyślna wartość wynosi 5 s. Opóźnienie pozwala odfiltrować krótkie przerwy w odbiorze danych, ale opóźnia też reakcję na faktyczną utratę czujnika.


#### Utwórz czujnik syntetyczny {: #create-calculated-sensor }

![Polecenie Utwórz czujnik syntetyczny](../assets/model-telemetry-calculated-sensor-select.png)

Naciśnij **+** po prawej stronie karty **Czujniki**, aby otworzyć menu opcji. Wybierz **Utwórz czujnik syntetyczny**.

![Lista formuł czujnika syntetycznego](../assets/model-telemetry-calculated-sensor-consumption-select.png)

Dostępne formuły to m.in. **Zużycie**, **Odległość**, **Trasa**, **Wiele pakietów LiPo**, **Procent**, **Moc** i **Użytkownika**.

##### Czujnik Zużycie {: #consumption-sensor }

![Ustawienia – Czujnik Zużycie](../assets/model-telemetry-calculated-sensor-consumption.png)

Czujnik **Zużycie** oblicza ładunek pobrany przez silnik na podstawie odczytów czujnika prądu, np. z serii FAS.

##### Wartość {: #consumption-value }

Pokazuje bieżącą wartość wybranego czujnika. Zobacz ustawienia źródła poniżej.

##### Formuła {: #consumption-formula }

Wybierz **Zużycie**.

##### Nazwa {: #consumption-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #consumption-unit }

Wynik można wyświetlać w mAh lub Ah.

##### Dokładność po przecinku {: #consumption-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #consumption-range }

Zakres wynosi od 0 do 1000 Ah.

##### Zapisuj logi {: #consumption-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #consumption-reset }

Możesz przypisać źródło, które zresetuje czujnik.

##### Źródło {: #consumption-source }

Po wykryciu czujników wybierz czujnik prądu.

##### Zapamiętuj stan {: #consumption-persistent }

Ta opcja pozwala zachować wartość czujnika po wyłączeniu aparatury lub zmianie modelu. ETHOS wczyta ją przy następnym użyciu modelu.

Przycisk **Reset** pozwala zresetować czujnik na ekranie edycji.

##### Czujnik Odległość {: #distance-sensor }

![Ustawienia – Czujnik Odległość](../assets/model-telemetry-calculated-sensor-distance.png)

Czujnik **Odległość** oblicza odległość na podstawie danych z czujnika GPS.

##### Wartość {: #distance-value }

Pokazuje bieżącą wartość wybranego czujnika. Zobacz ustawienia źródła poniżej.

##### Formuła {: #distance-formula }

Wybierz **Odległość**.

##### Nazwa {: #distance-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #distance-unit }

Wynik można wyświetlać w cm, m, km lub stopach.

##### Dokładność po przecinku {: #distance-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #distance-range }

Zakres wynosi od 0 do 20 km.

##### Zapisuj logi {: #distance-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #distance-reset }

Możesz przypisać źródło, które zresetuje czujnik.

##### Źródło GPS {: #distance-gps-source }

Po wykryciu czujników wybierz czujnik GPS.

##### Źródło wysokości {: #distance-altitude-source }

Po wykryciu czujników wybierz czujnik wysokości.

##### Zapamiętuj stan {: #distance-persistent }

Ta opcja pozwala zachować wartość czujnika po wyłączeniu aparatury lub zmianie modelu. ETHOS wczyta ją przy następnym użyciu modelu.

Przycisk **Reset** pozwala zresetować czujnik na ekranie edycji.

##### Czujnik Trasa {: #trip-sensor }

![Ustawienia – Czujnik Trasa](../assets/model-telemetry-calculated-sensor-trip.png)

Czujnik **Trasa** oblicza przebytą drogę, sumując odległości między kolejnymi pozycjami GPS.

##### Wartość {: #trip-value }

Pokazuje bieżącą wartość wybranego czujnika. Zobacz ustawienia źródła poniżej.

##### Formuła {: #trip-formula }

Wybierz **Trasa**.

##### Nazwa {: #trip-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #trip-unit }

Wynik można wyświetlać w cm, m, km lub stopach.

##### Dokładność po przecinku {: #trip-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #trip-range }

Zakres wynosi od 0 do 1000 km.

##### Zapisuj logi {: #trip-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #trip-reset }

Możesz przypisać źródło, które zresetuje czujnik.

##### Źródło {: #trip-source }

Po wykryciu czujników wybierz czujnik GPS.

##### Zapamiętuj stan {: #trip-persistent }

Ta opcja pozwala zachować wartość czujnika po wyłączeniu aparatury lub zmianie modelu. ETHOS wczyta ją przy następnym użyciu modelu.

Przycisk **Reset** pozwala zresetować czujnik na ekranie edycji.

##### Czujnik Wiele pakietów LiPo {: #multi-lipo-sensor }

![Ustawienia – Czujnik Wiele pakietów LiPo](../assets/model-telemetry-calculated-sensor-multi-lipo.png)

Czujnik **Wiele pakietów LiPo** łączy odczyty z dwóch czujników LiPo, aby monitorować pakiety o liczbie ogniw większej niż 6S.

##### Wartość {: #multi-lipo-value }

Pokazuje bieżącą wartość wybranego czujnika. Zobacz ustawienia źródła poniżej.

##### Formuła {: #multi-lipo-formula }

Wybierz **Wiele pakietów LiPo**.

##### Nazwa {: #multi-lipo-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #multi-lipo-unit }

Wynik można wyświetlać w V lub mV.

##### Dokładność po przecinku {: #multi-lipo-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #multi-lipo-range }

Na ekranie w przykładzie zakres wynosi od 0 do 70,40 V.

##### Zapisuj logi {: #multi-lipo-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #multi-lipo-reset }

Możesz przypisać źródło, które zresetuje czujnik.

##### Ilo?? {: #multi-lipo-count }

Liczba czujników LiPo do skonfigurowania.

![Liczba czujników i wybór źródeł LiPo](../assets/model-telemetry-calculated-sensor-multi-lipo-2.png)

##### LiPo1, LiPo2, …, LiPo n {: #multi-lipo-lipo-inputs }

Wybierz czujniki LiPo w kolejności od najniższego do najwyższego ogniwa.

Aby uniknąć kolizji na magistrali S.Port, w narzędziu do konfiguracji pomiaru napięcia LiPo w menu **Konf. osprzętu** zmień zarówno **ID fizyczne**, jak i **ID aplikacji** dodatkowych czujników. Warto wykryć je po kolei i zmienić ich nazwy, aby łatwo je rozróżnić.

##### Czujnik Procent {: #percent-sensor }

![Ustawienia – Czujnik Procent](../assets/model-telemetry-calculated-sensor-percent.png)

Czujnik **Procent** przelicza wartości z czujnika na procenty.

##### Wartość {: #percent-value }

Pokazuje bieżącą wartość wybranego czujnika. Zobacz ustawienia źródła poniżej.

##### Formuła {: #percent-formula }

Wybierz **Procent**.

##### Nazwa {: #percent-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #percent-unit }

Stałą jednostką jest %.

##### Dokładność po przecinku {: #percent-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #percent-range }

Zakres wynosi od 0% do 100%.

##### Zapisuj logi {: #percent-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #percent-reset }

Możesz przypisać źródło, które zresetuje czujnik.

##### Czujnik {: #percent-sensor-input }

Po wykryciu czujników wybierz czujnik, którego odczyt chcesz przeliczyć na procenty.

**Odwróć** odwraca wskazanie, aby pokazać np. pozostałą część w procentach.

##### Czujnik Moc {: #power-sensor }

![Ustawienia – Czujnik Moc](../assets/model-telemetry-calculated-sensor-power.png)

Czujnik **Moc** oblicza moc na podstawie odczytów napięcia i prądu.

##### Wartość {: #power-value }

Pokazuje bieżącą moc obliczoną z odczytów czujników prądu i napięcia.

##### Formuła {: #power-formula }

Wybierz **Moc**.

##### Nazwa {: #power-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #power-unit }

Wynik można wyświetlać w mW lub W.

##### Dokładność po przecinku {: #power-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #power-range }

Zakres wynosi od 0 do 1 000 000 W.

##### Zapisuj logi {: #power-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #power-reset }

![Ustawienia źródeł prądu i napięcia](../assets/model-telemetry-calculated-sensor-power-2.png)

Pozwala zresetować czujnik.

##### Natęż. prądu {: #power-current }

Po wykryciu czujników wybierz czujnik prądu.

##### Napięcie {: #power-voltage }

Po wykryciu czujników wybierz czujnik napięcia.

##### Czujnik użytkownika {: #custom-sensor }

![Ustawienia – Czujnik użytkownika](../assets/model-telemetry-edit-custom-sensor.png)

Formuła **Użytkownika** pozwala obliczać wartość z kilku źródeł według własnego wzoru.

##### Wartość {: #custom-value }

Pokazuje bieżącą wartość obliczoną przez czujnik użytkownika.

##### Formuła {: #custom-formula }

Wybierz **Użytkownika**.

##### Nazwa {: #custom-name }

Nazwa czujnika, którą możesz zmienić.

##### Jednostka {: #custom-unit }

Dostępne jednostki to mV, V, mA, A, mAh, Ah, mW, W, cm, m, km, ft, cm/s, m/s, m/min, ft/s, ft/min, km/h, mph, węzły, °C, °F, %, µs, ms, s, min, h, dB, dBm, Hz, MHz, g, °, rad, ml, ml/m, ml/p, r/m, Pa, kPa, MPa, bar i PSI.

##### Dokładność po przecinku {: #custom-decimals }

Wynik można wyświetlać z dokładnością od 0 do 4 miejsc po przecinku.

##### Zakres {: #custom-range }

Zakres wynosi od −1 000 000 do 1 000 000.

##### Zapisuj logi {: #custom-write-logs }

Po włączeniu tej opcji dane czujnika są zapisywane w katalogu Logs na karcie SD albo w pamięci eMMC.

##### Reset {: #custom-reset }

Pozwala zresetować czujnik.

##### Źródło {: #custom-source }

![Dodawanie wiersza obliczeń](../assets/model-telemetry-edit-custom-sensor-add-action.png)

Po wykryciu czujników wybierz pierwszy czujnik, którego odczyt posłuży do obliczeń.

Użyj przycisku **Dodaj**, aby w razie potrzeby dodać kolejne wiersze.

![Lista działań matematycznych](../assets/model-telemetry-edit-custom-sensor-add-action-select.png)

Dostępne działania obejmują:

- dodawanie (+)
- odejmowanie (−)
- mnożenie (×)
- dzielenie (/)
- minimum
- maksimum
- pierwiastek kwadratowy

##### Przykłady {: #examples }

##### Pomiar maksymalnej mocy {: #maximum-power-example }

![Nazwa czujnika użytkownika do pomiaru maksymalnej mocy](../assets/model-telemetry-edit-custom-sensor-maxpower.png)

Czujnik użytkownika w tym przykładzie ma nazwę **Moc maks.**.

![Mnożenie napięcia przez prąd i zapamiętywanie maksimum](../assets/model-telemetry-edit-custom-sensor-maxpower-2.png)

Aby obliczyć moc, pomnóż odczyt napięcia **VFAS** przez odczyt prądu **Current**. Następnie dodaj funkcję maksimum i użyj w niej bieżącej wartości czujnika **Moc maks.**. Pole **Wartość** na ilustracji pokazuje 100 W, czyli największą moc zarejestrowaną podczas próby.

##### Obliczenia ze stałą {: #arithmetic-with-a-constant }

![Nazwa czujnika użytkownika do przykładu odejmowania](../assets/model-telemetry-edit-custom-sensor-subtrexample.png)

Czujnik użytkownika w tym przykładzie ma nazwę **Odejmowanie**.

![Źródło RSSI 2.4G i wiersz odejmowania](../assets/model-telemetry-edit-custom-sensor-subtrexample-subtract.png)

Ustaw **RSSI 2.4G** jako źródło. Na ilustracji odczyt RSSI wynosi 64 dB.

Dodaj wiersz obliczeń i wybierz odejmowanie.

![Polecenie Zamień na wartość w menu źródła](../assets/model-telemetry-edit-custom-sensor-subtrexample-conv2val.png)

Przejdź do źródła w nowym wierszu, przytrzymaj [ENTER] i wybierz **Zamień na wartość**.

![Wynik odjęcia stałej 20 od odczytu RSSI](../assets/model-telemetry-edit-custom-sensor-subtr-20.png)

Możesz teraz wpisać stałą używaną w odejmowaniu.

Pole **Wartość** pokazuje 44 dB. To wynik odjęcia 20 od początkowej wartości 64 dB.

##### Wewnętrzna wartość źródła używana w obliczeniach {: #internal-calculation-value-of-a-source }

![Wewnętrzna wartość drążka gazu przy 100%](../assets/model-telemetry-edit-custom-sensor-internal-value-max.png)

Aby zobaczyć, jaką wartość źródła ETHOS wykorzystuje w obliczeniach, utwórz czujnik z formułą **Użytkownika** i wybierz drążek gazu jako źródło. Przy 100% wewnętrzna wartość wynosi +1024.

![Wewnętrzna wartość drążka gazu przy −100%](../assets/model-telemetry-edit-custom-sensor-internal-value-min.png)

Przy −100% wewnętrzna wartość wynosi −1024. Zakresowi od −100% do +100% odpowiadają więc wartości od −1024 do +1024.

### Ustawienia telemetrii {: #telemetry-settings }

![Karta Ustawienia w menu Telemetria](../assets/model-telemetry-settings.png)

Na karcie **Ustawienia** możesz włączyć tryb zawodów, skonfigurować przekazywanie telemetrii i włączyć osobne alarmy RSSI dla pasm odbiorników TD i TW.

#### Zawody (tylko RSSI i bateria) {: #competition-only-rssi-and-battery }

Ten tryb przydaje się na zawodach, których regulamin pozwala zostawić czujniki w modelu, jeśli wyłączysz odczyt ich danych. W tym trybie ETHOS zachowuje dane o stanie łącza, takie jak RSSI i napięcie zasilania odbiornika.

![Potwierdzenie włączenia trybu zawodów](../assets/model-telemetry-comp-only-confirm.png)

Włączenie trybu usuwa wszystkie czujniki poza RSSI i RxBatt. Aby ponownie wykryć czujniki po wyłączeniu opcji, uruchom aparaturę ponownie.

#### Przekazywanie telemetrii {: #telemetry-forwarding }

Telemetrię można przekazywać przez Bluetooth albo przez złącze S.Port w protokole FBUS.

##### Bluetooth {: #bluetooth }

![Opcja przekazywania telemetrii przez Bluetooth](../assets/model-telemetry-bt-option.png)

W trybie telemetrii Bluetooth aparatura może współpracować z aplikacją FrSky FreeLink, która wyświetla odczyty na telefonie. FreeLink może także służyć do konfiguracji urządzeń FrSky, np. odbiorników ze stabilizacją.

##### FBUS przez złącze S.Port {: #fbus-via-sport-connector }

![Ustawienie FBUS przez złącze S.Port](../assets/model-telemetry-fbus-via-sport.png)

Dane telemetryczne można również przekazywać w protokole FBUS przez złącze S.Port u góry aparatury.

#### Alarm RSSI osobno dla pasm {: #rssi-alert-setting }

![Alarm RSSI osobno dla pasm na karcie Ustawienia](../assets/model-telemetry-rssi-individual-alert.png)

Przy protokołach TD i TW możesz włączyć osobne komunikaty głosowe RSSI dla każdego pasma. Zobacz opis opcji [Alarm RSSI osobno dla pasm](#individual-rssi-alert-per-band).

