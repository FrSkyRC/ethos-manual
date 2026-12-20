# Edytuj model

![Kafelek Edytuj model w menu Model](../assets/model-icon-editmodel.png)

W menu **Edytuj model** możesz zmienić podstawowe ustawienia nadane modelowi przez kreator.

![Ustawienia na ekranie Edytuj model](../assets/model-editmodel.png)

## Nazwa i obraz {: #name-picture }

Możesz zmienić nazwę modelu oraz przypisać lub zmienić jego obraz. Podczas wybierania pliku aparatura wyświetla miniaturę, która ułatwia znalezienie właściwego obrazu.

Bitmapy modeli umieść w folderze [bitmaps/models](../system-setup/file-manager.md#bitmapsmodels) na karcie SD lub w pamięci eMMC.

## Rodzaj modelu {: #model-type }

![Wybór rodzaju modelu](../assets/model-edit-modeltype.png)

Zmiana rodzaju modelu resetuje wszystkie miksy.

## Odbiornik {: #receiver }

![Wybór typu odbiornika](../assets/model-edit-receiver-type.png)

Na tym ekranie możesz sprawdzić i zmienić typ odbiornika.

## Przypisania kanałów {: #channel-assignments }

Zmiana rodzaju usterzenia lub tarczy sterującej śmigłowca resetuje wszystkie miksy. Dla pozostałych funkcji możesz zmienić liczbę przypisanych kanałów wyjściowych lub usunąć ich przypisanie.

## Martwa strefa gazu {: #throttle-dead-band }

![Pole Martwa strefa gazu](../assets/model-edit-thr-deadband.png)

W napędach dwukierunkowych możesz ustawić martwą strefę wokół neutralnego położenia drążka gazu. Zapobiega to przypadkowemu uruchomieniu silnika, gdy drążek jest pośrodku.

## Filtr analogowy {: #analogs-filter }

![Pole Filtr analogowy w ustawieniach modelu](../assets/model-edit-analog-filter.png)

![Opcje filtra analogowego dla modelu](../assets/model-edit-analog-filter-select.png)

Ogólne ustawienie [Filtr analogowy](../system-setup/hardware.md#analogs-filter) w menu **Sprzęt** pozwala ograniczyć drgania odczytu w pobliżu środka drążka. Możesz nadpisać to ustawienie dla danego modelu.

## Przełączniki funkcyjne {: #function-switches }

![Ustawienia przełączników funkcyjnych](../assets/model-edit-fn-switches.png)

Sześciu przełączników funkcyjnych możesz używać wszędzie tam, gdzie jest dostępne pole **Warunek aktyw.**. W odróżnieniu od przełączników fizycznych nie można ich wybrać jako źródła.

![Tryby przełączników funkcyjnych](../assets/model-edit-fn-switches-select.png)

### Konfiguracja {: #configuration }

Przełączniki mogą pracować w następujących trybach.

#### 6-poz z WYŁ {: #6-pos-with-off }

Naciśnięcie dowolnego przełącznika włącza go na stałe. Ponowne naciśnięcie włączonego przełącznika wyłącza go. Wszystkie sześć przełączników może wtedy pozostać wyłączonych.

#### 6-poz {: #6-pos }

Naciśnięcie przełącznika włącza go na stałe. Naciśnięcie innego przełącznika wyłącza poprzedni i włącza nowy.

#### 2 x 3-poz {: #2-x-3-pos }

Przełączniki są podzielone na dwie grupy po trzy. W każdej grupie może być włączony jeden przełącznik.

#### 6 x 2-poz {: #6-x-2-pos }

Każdy z sześciu przełączników działa niezależnie. Kolejne naciśnięcia na przemian włączają i wyłączają dany przełącznik.

#### Chwilowy {: #momentary }

Każdy z sześciu przełączników jest włączony tylko wtedy, gdy jest wciśnięty.

### Zapamiętuj stan {: #persistent }

Po włączeniu tej opcji aparatura odtworzy stan przełączników funkcyjnych po włączeniu zasilania lub ponownym wczytaniu modelu.

## Zasilanie S.Port (5 V) {: #sport-connector-power-5v }

![Wybór sposobu zasilania złącza S.Port](../assets/model-model-edit-sport-power-select.png)

Zasilanie na środkowym styku [+] złącza S.Port możesz ustawić na jeden z trzech sposobów.

- Wybierz **---**, aby wyłączyć zasilanie.
- Wybierz **Zawsze włączony**, aby zasilać urządzenie zewnętrzne napięciem +5 V.
- Wybierz przełącznik lub inne źródło, aby za jego pomocą sterować zasilaniem +5 V.

Zwróć uwagę, aby nie przeciążyć wyjścia.

## Czas pracy modelu {: #model-runtime }

Licznik **Czas pracy modelu** mierzy łączny czas pracy modelu. Aby go wyzerować, naciśnij przycisk resetowania przy liczniku.

## Resetowanie wszystkich miksów {: #reset-all-mixes }

Polecenie **Resetuj wszystkie linie miksera** resetuje wszystkie miksy.
