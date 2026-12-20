# Zmienne

![Kafelek Zmienne w menu Model](../assets/model-icon-vars.png)

Zmienne (*Vars*) służą do przechowywania nazwanych ustawień modelu. Możesz potem odwoływać się do jednej wartości w różnych miejscach konfiguracji aparatury, w tym w miksach.

Własne menu **Zmienne** oddziela dane modelu od warunków i działań, które z tych danych korzystają. Możesz zebrać ustawienia w jednym miejscu, nadać im czytelne nazwy i zmieniać je bez otwierania kolejnych miksów w poszukiwaniu konkretnego pola.

Zmienna może przechowywać stałą wartość albo wartość regulowaną. Ustaw granice regulacji, aby przypadkowa zmiana nie doprowadziła do utraty kontroli nad modelem. Każda zmienna może też mieć kilka wartości używanych zależnie od warunku, np. aktywnej fazy lotu. Do zmiany wartości możesz przypisać działania, np. regulację w locie trymerem lub dodawanie, odejmowanie, mnożenie albo dzielenie sterowane wejściami. ETHOS zachowuje wartości zmiennych między sesjami.

Zmienne przydają się, gdy ta sama nastawa ma obowiązywać w kilku miejscach. Na przykład szybowiec może mieć po dwie lotki na każdym skrzydle. Na podejściu wewnętrzne lotki mogą pełnić funkcję klap, a w zwykłym locie wszystkie cztery powierzchnie działają jako lotki. Jedna zmienna może wtedy ustawiać różnicowanie wszystkich lotek, aby ograniczyć niekorzystne odchylenie w zakręcie.

Zmienną możesz wstawić w miejsce wartości liczbowej w polach, które mają menu **Opcje** oznaczone ikoną trzech kresek. Zobacz [opcje pól edycji](../user-interface-and-navigation/editing-controls.md).

ETHOS obsługuje maksymalnie 64 zmienne.

![Przycisk dodawania pierwszej zmiennej](../assets/model-vars-add.png)

Po utworzeniu modelu lista zmiennych jest pusta. Aby dodać zmienną, naciśnij **+**.

![Menu zmiennej](../assets/model-vars-actions.png)

Po naciśnięciu zmiennej otwiera się menu, z którego możesz ją edytować, przenieść, skopiować i wkleić, sklonować lub usunąć.

## Dodawanie zmiennych {: #adding-vars }

![Ustawienia nowej zmiennej](../assets/model-vars-new_var.png)

### Wartość {: #value }

Pokazuje bieżącą wartość zmiennej.

### Nazwa {: #name }

Możesz nadać zmiennej własną nazwę.

### Komentarz {: #comment }

Możesz dodać komentarz wyjaśniający działanie lub zastosowanie zmiennej.

### Zakres {: #range }

Górną i dolną granicę możesz ustawić w przedziale ±500%, z dokładnością do jednego miejsca po przecinku. Zmienna nie wyjdzie poza ustawione granice.

### Wartości {: #values }

#### Wartość stała {: #fixed-values }

![Zmienna o jednej stałej wartości](../assets/model-vars-values.png)

Zmienna może przechowywać jedną stałą wartość z dokładnością do jednego miejsca po przecinku, jak na ilustracji.

#### Kilka wartości lub wartości regulowane {: #multiple-or-variable-values }

![Polecenie dodawania wartości do zmiennej](../assets/model-vars-add-value.png)

Wybierz **+ Dodaj wartość**, aby dopisać kolejną wartość do zmiennej.

![Wartości zmiennej w dwóch fazach lotu](../assets/model-vars-fm-dependent.png)

Każda zmienna może mieć kilka wartości wybieranych zależnie od spełnionego warunku, np. aktywnej fazy lotu. W przykładzie zmienna nr 12 ma wartość 9% w fazie termicznej FL4 oraz −3% w fazie szybkiej FL5.

Zakres od −10% do +15% zapobiega przekroczeniu żądanych granic.

ETHOS zachowuje wartości zmiennych między sesjami.

### Akcje {: #actions }

![Polecenie dodawania akcji zmiennej](../assets/model-vars-add-action.png)

Do zmiennej możesz dodać akcje, np. przypisać trymer do regulacji lub wykonać obliczenie.

#### Trymer przypisany do zmiennej {: #repurposed-trim }

![Wybór akcji przypisania trymera do zmiennej](../assets/model-vars-functions-repurpose-select.png)

Wybierz akcję **Zmień zastosowanie**, aby do zmiany wartości zmiennej przypisać jeden z trymerów.

![Regulacja zmiennej trymerem gazu w fazie lądowania](../assets/model-vars-functions-repurpose.png)

W przykładzie trymer gazu koryguje profil[^camber] tylko w fazie lądowania FL3. Zakres od 0% do 25% ogranicza wartości zmiennej. Krok trymera można ustawić z dokładnością do jednego miejsca po przecinku. Na ilustracji wynosi on 1,0%.

Trymer pełni nową funkcję tylko wtedy, gdy jest spełniony przypisany warunek. W pozostałych sytuacjach działa zgodnie ze zwykłym przeznaczeniem.

#### Działania matematyczne {: #arithmetic-actions }

![Menu działań matematycznych zmiennej](../assets/model-vars-functions.png)

Akcje mogą również przypisywać zmiennej wartość lub wykonywać na niej działania.

- Przypisanie wskazanej wartości
- Dodawanie (+)
- Odejmowanie (−)
- Mnożenie (×) przez parametr
- Dzielenie (/) przez parametr
- Przeliczenie procentowe
- Minimum
- Maksimum

Akcje są wyzwalane wejściami.

![Przykład zmiany wartości przyciskami funkcyjnymi](../assets/model-vars-calc-example.png)

W przykładzie zbocze przełącznika funkcyjnego PPR3 ustawia zmienną na 40%. Każde naciśnięcie PPR1 zwiększa ją o 2, aż osiągnie górną granicę zakresu. Każde naciśnięcie PPR2 zmniejsza ją o 2, aż osiągnie dolną granicę. Przytrzymaj przełącznik w polu i wybierz **Zbocze**, aby akcja wykonała się tylko po zmianie stanu przełącznika.

## Usuwanie zmiennych {: #removing-vars }

Po usunięciu zmiennej ETHOS zastępuje wszystkie odwołania do niej jej dotychczasową wartością.

[^camber]: Profil — ang. *Camber*.

