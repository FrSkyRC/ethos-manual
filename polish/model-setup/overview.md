# Przegląd

![Kafelki pierwszej strony menu Model](../assets/model-menu.png)

W menu **Model** dotknij kafelka, aby otworzyć wybraną sekcję. Możesz również zaznaczyć kafelek enkoderem i nacisnąć [ENT]. Aby przejść na drugą stronę, przesuń palcem w lewo, przewiń enkoderem lub naciśnij [PAGE].

## Modele {: #model-select }

W menu **Modele** możesz tworzyć, wybierać, dodawać, klonować i usuwać modele. Tutaj tworzysz też własne foldery kategorii modeli i zarządzasz nimi.

## Edytuj model {: #edit-model }

W menu **Edytuj model** zmienisz podstawowe parametry nadane przez kreator, przede wszystkim nazwę i obraz modelu. Skonfigurujesz tu również przełączniki funkcyjne. Ich ustawienia są przypisane do modelu.

## Fazy lotu {: #flight-modes }

Fazy lotu pozwalają przełącznikiem dobierać ustawienia odpowiednie do zadania lub sposobu lotu. W szybowcu możesz przygotować fazy np. do startu, przelotu, szybkiego lotu i krążenia w termice. W samolocie z napędem przydają się fazy do normalnego lotu, startu i lądowania. W śmigłowcu możesz użyć fazy **Normal** do rozkręcenia wirnika, startu i lądowania, **Idle Up 1** do akrobacji i np. **Idle Up 2** do lotu 3D.

## Mikser {: #mixes }

W mikserze konfigurujesz funkcje sterujące modelem. Możesz łączyć ze sobą różne źródła i kierować wynik na wybrane kanały wyjściowe.

Charakterystykę źródła możesz zmienić przez ustawienie wagi i przesunięcia lub przez dodanie krzywej, np. Expo. Miks może zależeć od położenia przełącznika, aktywnej fazy lotu lub obu tych warunków. Możesz też spowolnić jego działanie.

## Kanały {: #channels }

W menu **Kanały** dopasowujesz sposób działania ustawionych miksów do mechaniki modelu, np. serw, popychaczy i powierzchni sterowych. Możesz ustawić minimalne i maksymalne wychylenia, odwrócić kierunek pracy serwa lub kanału, wyregulować środek impulsem PPM albo wprowadzić przesunięcie subtrymem. Możesz również zdefiniować krzywą, aby skorygować ruch mechanizmu. W ten sposób da się np. wyrównać pracę lewej i prawej klapy.

## Liczniki {: #timers }

W menu **Liczniki** skonfigurujesz osiem dostępnych liczników.

## Trymy {: #trims }

Możesz ustawić zakres, krok lub indywidualny sposób działania trymera każdego z czterech drążków. Możesz też skonfigurować trymy krzyżowe lub trymowanie natychmiastowe. Niektóre aparatury mają dwa dodatkowe trymery, T5 i T6, przydatne do regulacji w locie. W razie potrzeby możesz skonfigurować dodatkowe trymy.

## System RF {: #rf-system }

Tutaj ustawisz **ID rejestracyjne właściciela** oraz skonfigurujesz wewnętrzny i zewnętrzny moduł RF. W tym menu bindujesz też odbiorniki i ustawiasz ich opcje.

**ID rejestracyjne właściciela** to losowo wygenerowany, unikalny kod złożony z ośmiu znaków, który możesz zmienić. Podczas rejestracji odbiornika kod staje się jego identyfikatorem rejestracyjnym. Jeśli chcesz korzystać z funkcji **Smart Share** na innych aparaturach, wpisz w nich ten sam kod, zanim utworzysz model, który chcesz w ten sposób udostępnić.

## Telemetria {: #telemetry }

Telemetria przekazuje pilotowi dane z modelu. Mogą to być m.in. RSSI (siła sygnału odbieranego przez odbiornik), VFR (odsetek poprawnych ramek), wartości napięcia i prądu, pozycja GPS lub wysokość.

Ekrany telemetrii ustawiasz jako widoki główne w sekcji [Konfiguracja ekranów](../configure-screens/index.md).

## Lista kontrolna {: #checklist }

Na liście kontrolnej ustawiasz ostrzeżenia wyświetlane przy uruchomieniu, np. dotyczące położenia drążka gazu, ustawienia **Failsafe** oraz pozycji pokręteł, suwaków i przełączników.

## Przełączniki logiczne {: #logic-switches }

Przełączniki logiczne są wirtualne i możesz ich używać do wyzwalania funkcji tak samo jak przełączników fizycznych. Włączają się i wyłączają zależnie od zaprogramowanych warunków. Warunki mogą korzystać z przełączników fizycznych, innych przełączników logicznych, danych telemetrycznych, wartości z miksera, liczników lub zmiennych. Można wykorzystać także wartości zwracane przez skrypt Lua modelu.

## Funkcje specjalne {: #special-functions }

Przełączniki mogą uruchamiać funkcje takie jak tryb trenera, odtwarzanie dźwięku, odczyt głosowy wartości czy zapisywanie logów. Funkcje specjalne konfigurujesz dla każdego modelu osobno.

## Krzywe {: #curves }

Własnych krzywych możesz używać do kształtowania sygnałów wejściowych, w miksach lub na wyjściach kanałów. Do dyspozycji masz 50 krzywych różnych typów, od 2 do 21 punktów, ze stałymi lub ustawianymi przez użytkownika współrzędnymi osi X.

W mikserze typowym zastosowaniem jest krzywa Expo, która zmniejsza czułość sterowania w pobliżu środka drążka. Krzywą można również wygładzić miks kompensujący zmianę pochylenia sterem wysokości po wysunięciu klap, aby model nie zadzierał nosa.

W menu **Kanały** krzywa może służyć do wyrównania pracy lewej i prawej klapy.

## Zmienne {: #vars }

Zmienne pozwalają nazwać i zapisać ustawienia modelu. Możesz używać ich wartości w różnych miejscach w aparaturze, m.in. w miksach.

## Trener {: #trainer }

W menu **Trener** ustawiasz aparaturę jako aparaturę instruktora lub ucznia. Możesz połączyć obie aparatury przez Bluetooth lub przewodem.

## Lua {: #lua }

Tutaj zarządzasz źródłami i zadaniami Lua dla danego modelu.
