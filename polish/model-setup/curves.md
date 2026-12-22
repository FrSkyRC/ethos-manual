# Krzywe

![Kafelek Krzywe w menu Model](../assets/model-icon-curves.png)

Krzywe pozwalają zmienić reakcję sterowania w menu **Mikser** i **Kanały**. Standardowa krzywa Expo jest dostępna bezpośrednio w obu menu. Pozostałe krzywe możesz zdefiniować w menu **Krzywe**. Funkcję dodawania krzywej możesz też otworzyć bezpośrednio przy edycji miksu lub kanału.

ETHOS obsługuje maksymalnie 50 krzywych.

![Przycisk dodawania pierwszej krzywej](../assets/model-curves-add.png)

Po utworzeniu modelu dostępna jest wbudowana krzywa Expo. Aby dodać własną krzywą, naciśnij **+**.

![Menu opcji krzywej](../assets/model-curves-edit-options.png)

Po naciśnięciu istniejącej krzywej otwiera się menu, z którego możesz ją edytować, przenieść, skopiować i wkleić, sklonować lub usunąć.

![Ustawienia nazwy i typu krzywej](../assets/model-curves-edit.png)

Na pierwszym ekranie możesz nadać krzywej nazwę i wybrać jej typ.

![Lista typów krzywych](../assets/model-curves-type.png)

Dostępne są następujące typy krzywych.

## Expo {: #expo }

Domyślna wartość krzywej wykładniczej to 40.

![Krzywa Expo o wartości 40](../assets/model-curves-expo.png)

Wartość dodatnia łagodzi reakcję w pobliżu zera, a ujemna ją wyostrza. Łagodniejsza reakcja w środkowym położeniu drążka pomaga uniknąć zbyt gwałtownych ruchów modelu, zwłaszcza początkującym.

## Funkcja {: #function }

![Lista funkcji matematycznych krzywej](../assets/model-curves-fn-types.png)

Dostępne są następujące funkcje matematyczne.

### x > 0 {: #positive-x }

![Wykres funkcji x > 0](../assets/model-curves-fn-xgt0.png)

Dla dodatniej wartości źródła wyjście krzywej przyjmuje wartość źródła.

Dla ujemnej wartości źródła wyjście wynosi 0.

#### Przesunięcie {: #offset }

![Przesunięcie krzywej funkcji x > 0](../assets/model-curves-fn-xgt0-offset.png)

Każdą krzywą możesz przesunąć w górę lub w dół osi Y, ustawiając dodatnie lub ujemne **Przesunięcie**. Przesunięcie i wartości Y można ustawić z dokładnością do jednego miejsca po przecinku.

### x < 0 {: #negative-x }

![Wykres funkcji x < 0](../assets/model-curves-fn-xlt0.png)

Dla ujemnej wartości źródła wyjście krzywej przyjmuje wartość źródła.

Dla dodatniej wartości źródła wyjście wynosi 0.

### |x| {: #absolute-x }

![Wykres wartości bezwzględnej x](../assets/model-curves-fn-barx.png)

Wyjście krzywej przyjmuje wartość bezwzględną źródła, czyli jego wartość bez znaku.

### f > 0 {: #positive-f }

![Wykres funkcji f > 0](../assets/model-curves-fn-fgt0.png)

Dla ujemnej wartości źródła wyjście krzywej wynosi 0.

Dla dodatniej wartości źródła wyjście wynosi 100%.

### f < 0 {: #negative-f }

![Wykres funkcji f < 0](../assets/model-curves-fn-flt0.png)

Dla ujemnej wartości źródła wyjście krzywej wynosi −100%.

Dla dodatniej wartości źródła wyjście wynosi 0.

### |f| {: #absolute-f }

![Wykres funkcji |f|](../assets/model-curves-fn-barf.png)

Dla ujemnej wartości źródła wyjście krzywej wynosi −100%.

Dla dodatniej wartości źródła wyjście wynosi +100%.

## Krzywa użytkownika {: #custom }

### Ilość punktów {: #points-count }

![Ustawienia krzywej użytkownika o pięciu punktach](../assets/model-curves-custom5.png)

Domyślna krzywa użytkownika ma pięć punktów. Możesz ustawić do 21 punktów.

##### Przyciski menu {: #menu-buttons }

![Wybór źródła X](../assets/Pictures/modelset_channels_auto_analog.png) Możesz użyć źródła skonfigurowanego w miksach korzystających z tej krzywej albo wybrać inne wejście analogowe. Gdy wybierzesz automatyczny wybór wejścia analogowego, źródłem X zostanie pierwszy poruszony drążek, suwak lub potencjometr.

Przycisk wyboru wejścia jest dostępny, gdy krzywa jest przypisana do miksu.

![Wybór najbliższego punktu](../assets/Pictures/modelset_channels_nearest_point.png) Po włączeniu tej opcji ETHOS zaznacza najbliższy punkt na osi X, aby można go było skorygować rolką.

Przed edycją ustaw źródło tak, aby wartość X pokrywała się z punktem krzywej.

![Blokada wejść podczas edycji](../assets/Pictures/modelset_channels_input_lock.png) Naciśnij tę ikonę lub klawisz [ENTER] w trybie edycji wykresu, aby włączyć albo wyłączyć blokadę. Po jej włączeniu wszystkie wejścia są zablokowane. Możesz wtedy puścić drążek i obserwować powierzchnie sterowe podczas korekty krzywej.

Pozycja kursora na wykresie pokazuje wartość wejścia sterującego krzywą.

![Dalsze ustawienia krzywej użytkownika](../assets/model-curves-custom5-2.png)

Przesunięcie i wartość Y można ustawić z dokładnością do jednego miejsca po przecinku.

### Wygładzenie {: #smooth }

![Krzywa z włączonym wygładzeniem](../assets/model-curves-custom5-2-smooth.png)

Po włączeniu ETHOS tworzy gładką krzywą przechodzącą przez wszystkie punkty.

### Tryb uproszczony włączony {: #easy-mode-on }

W trybie uproszczonym współrzędne X są stałe i równo rozmieszczone. Możesz zmieniać tylko współrzędne Y.

### Tryb uproszczony wyłączony {: #easy-mode-off }

![Edycja współrzędnych X i Y przy wyłączonym trybie uproszczonym](../assets/model-curves-custom-easy-off.png)

#### Punkty {: #points }

Po wyłączeniu **Trybu uproszczonego** możesz ustawiać zarówno współrzędne X, jak i Y. Krańcowe wartości osi X, −100% i +100%, są stałe, ponieważ krzywa musi obejmować pełny zakres sygnału.

## Zmiana przesunięcia krzywej funkcji podczas lotu {: #function-curve-offset-change-in-flight }

![Ustawienie zmiennej jako źródła przesunięcia krzywej](../assets/model-curves-fn-offset-var.png)

W przykładzie przesunięcie krzywej typu **Funkcja** zależy od zmiennej. W locie taką zmienną można regulować odpowiednio skonfigurowanym trymerem.

## Zmiana punktu krzywej podczas lotu {: #curve-point-change-in-flight }

![Zmienna sterująca środkowym punktem krzywej](../assets/model-curves-custom-with-var.png)

W tym przykładzie położenie środkowego punktu krzywej zależy od zmiennej. Ją również można regulować w locie odpowiednio skonfigurowanym trymerem. Zobacz [Zmienne](variables-vars.md).

