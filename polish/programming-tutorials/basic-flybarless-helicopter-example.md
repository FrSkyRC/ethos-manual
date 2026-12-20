# Prosty śmigłowiec bez flybara {: #basic-flybarless-helicopter-example }

Przykład pokazuje konfigurację prostego śmigłowca z systemem bez flybara[^flybarless], wyposażonego w sterownik FBL, np. Spirit.

W odróżnieniu od samolotu ze wzniosem skrzydeł śmigłowiec jest z natury niestabilny. Do stabilnego lotu potrzebuje sterownika korzystającego z żyroskopów i akcelerometrów.

Żyroskopy mierzą prędkość obrotu wokół osi, a akcelerometry wykrywają ruch i pozwalają śledzić zmiany prędkości oraz orientację. Na podstawie tych pomiarów sterownik wyznacza odchylenie, pochylenie i przechylenie. Za stabilizację odpowiada algorytm regulatora proporcjonalno-całkująco-różniczkującego (PID). Regulator trzeba dostroić tak, by śmigłowiec zachował stabilność i szybko reagował na sterowanie przy możliwie małym przeregulowaniu. Parametry zależą od właściwości mechanicznych i elektrycznych śmigłowca.

Przykład obejmuje programowanie aparatury. Pozostałe ustawienia wykonaj zgodnie z instrukcją programu konfiguracyjnego FBL. Opis zakłada znajomość budowy i obsługi śmigłowców.

**Ostrzeżenie!** Przed rozpoczęciem zdejmij łopaty wirnika, aby bezpiecznie wykonać konfigurację i uniknąć obrażeń.

## Krok 1. Sprawdź ustawienia systemowe {: #step-1-confirm-system-settings }

Zacznij od [wstępnej konfiguracji aparatury](initial-radio-setup-example.md), która obejmuje ustawienia wspólne dla wszystkich modeli. Użyj kolejności **LWGK** (lotki, ster wysokości, gaz, ster kierunku, po angielsku AETR). Wyłącz opcję **Zachowaj kolejność kanałów 1-4**.

W menu [System RF](../model-setup/rf-system.md) zarejestruj odbiornik, jeśli korzysta z ACCESS, a następnie zbinduj go, aby przygotować się do konfiguracji modelu.

## Krok 2. Ustal, ile potrzeba serw i kanałów {: #step-2-identify-the-servoschannels-required }

**Mikser** pozwala łączyć sygnały z różnych źródeł i przypisywać je do dowolnych kanałów wyjściowych.

W tym przykładzie potrzebujemy po jednym kanale dla każdej z tych funkcji:

- przechylenie (lotki)
- pochylenie (ster wysokości)
- gaz
- odchylenie (ster kierunku)
- czułość żyroskopu
- skok ogólny
- bank ustawień
- ratunek

## Krok 3. Utwórz nowy model {: #step-3-create-a-new-model }

Skorzystaj z rozdziału **Ustawienia modelu** → [Modele](../model-setup/model-select.md). Rozdział [Interfejs użytkownika i nawigacja](../user-interface-and-navigation/index.md) pomoże Ci odszukać potrzebne funkcje.

W menu **System** → [Drążki](../system-setup/sticks.md) sprawdź, czy kolejność kanałów to LWGK (AETR) i czy opcja **Zachowaj kolejność kanałów 1-4** jest wyłączona. Kreator przypisze wtedy kanały w kolejności pokazanej w tym przykładzie. Po podłączeniu sterownika Spirit sprawdź przypisania w oknie **Channels** i reakcję poszczególnych funkcji w zakładce **Diagnostic**.

Dotknij zakładki **Model** z ikoną samolotu, a następnie wybierz **Modele**. Jeśli nie ma jeszcze kategorii śmigłowców, utwórz ją i wybierz. Dotknij przycisku **+**, aby otworzyć listę kreatorów: **Samolot**, **Szybowiec**, **Helikopter**, **Multikopter** i **Inny**. Na podstawie Twoich wyborów kreator doda potrzebne wiersze w mikserze.

![Wybór kreatora śmigłowca](../assets/tut-heli-eg-wiz-create-heli.png)

Dotknij ikony **Helikopter**, aby uruchomić kreator.

![Ustawienie typu wirnika](../assets/tut-heli-eg-wiz-fbl.png)

W polu **Tarcza sterująca** wybierz **Flybarless**.

![Nazwa i obraz śmigłowca w kreatorze](../assets/tut-heli-eg-wiz-name.png)

Nadaj modelowi nazwę i wybierz jego obraz.

## Krok 4. Sprawdź i skonfiguruj miksery {: #step-4-review-and-configure-the-mixes }

![Kafelek Mikser w menu Model](../assets/tut-heli-eg-mixes-icon.png)

Dotknij ikony **Mikser**, aby obejrzeć miksery utworzone przez kreator śmigłowca.

![Lista mikserów śmigłowca](../assets/Pictures/tutorial_fbl_mixes.png)

Kreator utworzył miksery lotek, steru wysokości, gazu i steru kierunku w kolejności LWGK (AETR). Dodał też skok ogólny na kanale 6 i bank FBL na kanale 7.

Skok ogólny zwykle przypisuje się do kanału 6. Sprawdź te dwa przypisania:

| Kanał | Funkcja |
| --- | --- |
| 6 | Skok ogólny |
| 7 | Bank FBL |

Dodaj również miksery czułości żyroskopu oraz ratunku i stabilizacji. Dotknij przycisku **+** obok nagłówków kolumn, aby dodać potrzebne kanały za pomocą dowolnych miksów.

| Kanał | Funkcja |
| --- | --- |
| 5 | Czułość żyroskopu |
| 8 | Ratunek / stabilizacja |

### Sprawdź miksery lotek, steru wysokości i steru kierunku {: #review-aileron-elevator-rudder }

Do tych kanałów nie trzeba nic dodawać. Zakresy wychyleń i expo ustawia się w sterowniku FBL. Aparatura przekazuje mu liniowe sygnały sterujące.

### Ustaw skok ogólny {: #configure-collective-pitch }

![Mikser skoku ogólnego](../assets/tut-heli-eg-mixes-pitch.png)

Skok ogólny ma liniową krzywą. Wystarczy sprawdzić kanał wyjściowy, zwykle kanał 6. Zakresy wychyleń i expo obsługuje sterownik FBL, a aparatura przekazuje sygnał bez takich korekt.

### Ustaw mikser banku FBL {: #configure-the-fbl-bank-mix }

![Mikser banku FBL](../assets/tut-heli-eg-mixes-bank.png)

Spirit FBL ma trzy banki ustawień. Możesz ich użyć do zmiany stylu lotu, wyboru różnych czułości czujników przy niskich i wysokich obrotach albo przełączania między ustawieniami dla początkujących, akrobacji i lotu 3D. Banki przydają się też podczas strojenia konfiguracji.

Przypisz do miksu trójpozycyjny przełącznik SE.

### Ustaw czułość żyroskopu {: #configure-gyro-gain }

![Dowolny miks czułości żyroskopu](../assets/tut-heli-eg-mixes-gyro-gain.png)

Na głównym ekranie **Mikser** dotknij przycisku **+** obok nagłówków kolumn, aby dodać miks.

Czułość żyroskopu zwykle ma stałą wartość, więc w polu **Źródło** wybierz wartość specjalną zero, a wymaganą czułość ustaw za pomocą **Przesunięcia**. Ustalenie ostatecznej wartości może wymagać prób w locie. Przewiń ekran w dół i przypisz wyjście do kanału 5, używanego zwykle do regulacji czułości żyroskopu.

### Ustaw fazy lotu {: #configure-flight-modes }

![Fazy Normal, Idle Up 1 i Idle Up 2](../assets/tut-heli-eg-flight-modes.png)

Utwórz trzy fazy lotu: Normal, Idle Up 1 i Idle Up 2. W tym przykładzie domyślnej fazie nadano nazwę Normal, a dwie pozostałe przypisano do przełącznika SD.

### Ustaw mikser gazu {: #configure-the-throttle-mix }

Kanał gazu korzysta z trzech krzywych, po jednej dla każdej fazy lotu: Normal, Idle Up 1 i Idle Up 2.

#### Krzywa fazy Normal {: #normal-mode-curve }

![Krzywa gazu fazy Normal](../assets/tut-heli-eg-curves-normal.png)

Faza Normal służy do rozpędzenia wirnika i startu. Krzywa zaczyna się od −100% (silnik wyłączony), a następnie gładko rośnie. Ustalenie ostatecznych wartości może wymagać prób w locie.

![Siedmiopunktowa krzywa gazu z wygładzaniem](../assets/tut-heli-eg-curves-normal2.png)

W tym przykładzie użyto krzywej siedmiopunktowej z włączonym wygładzaniem.

#### Krzywa fazy Idle Up 1 {: #idle-up-1-curve }

![Stała krzywa gazu dla Idle Up 1](../assets/tut-heli-eg-curves-iup1-2.png)

Faza Idle Up 1 służy do większości lotów. Pozioma krzywa utrzymuje stałe ustawienie gazu, dzięki czemu wirnik obraca się z równą prędkością. Ustalenie ostatecznej wartości gazu może wymagać prób w locie. Ruchem śmigłowca sterujesz za pomocą skoku ogólnego, lotek (przechylenie) oraz steru wysokości (pochylenie).

Dla płynnego przejścia między fazami Normal i Idle Up 1 unikaj dużej różnicy wartości gazu w momencie przełączenia.

Większość sterowników FBL oferuje funkcję governora, która utrzymuje stałe obroty wirnika również podczas gwałtownych manewrów. Szczegóły znajdziesz w instrukcji Spirit FBL.

#### Krzywa fazy Idle Up 2 {: #idle-up-2-curve }

![Krzywa gazu dla Idle Up 2](../assets/tut-heli-eg-curves-iup2-2.png)

Faza Idle Up 2 służy do bardziej dynamicznego latania, np. akrobacji i lotu 3D. Ustalenie ostatecznej wartości gazu może wymagać prób w locie.

#### Konfiguracja miksera gazu {: #throttle-mix-setup }

##### Odcięcie gazu {: #throttle-cut }

![Odcięcie gazu w górnym położeniu SG](../assets/tut-heli-eg-mixes-thr-cut.png)

Przypisz **Odcięcie gazu** do górnego położenia przełącznika SG i włącz **Podtrzymanie**. Przestawienie przełącznika w górę natychmiast odetnie gaz. Dzięki zabezpieczeniu ponowne uzbrojenie będzie możliwe dopiero po opuszczeniu drążka gazu do położenia odpowiadającego wyłączonemu silnikowi.

##### Krzywe gazu {: #throttle-curves }

![Trzy krzywe gazu przypisane do faz lotu](../assets/tut-heli-eg-mixes-thr-curves.png)

Ustaw w mikserze gazu trzy krzywe, które będą wybierane zgodnie z aktywną fazą lotu.

### Ustaw miks ratunku i stabilizacji {: #configure-the-rescue-stabi-mix }

Podobnie możesz przypisać miks ratunku do kanału 8, używając np. przełącznika SA.

## Krok 5. Skonfiguruj sterownik FBL {: #step-5-fbl-setup }

### Zainstaluj narzędzie do konfiguracji FBL {: #install-the-fbl-configuration-tool }

Zainstaluj na komputerze program Spirit Settings.

### Podłącz odbiornik do sterownika FBL {: #connect-your-receiver-to-the-fbl-unit }

Podłącz odbiornik zgodnie z rozdziałem o okablowaniu w instrukcji FBL. Wyjście **SBUS Out** odbiornika połącz z portem **RUD** sterownika. Niektóre modele Spirit wymagają adaptera SBUS. Możesz też skorzystać z F.Port 1 lub FBUS.

### Podłącz sterownik FBL do komputera {: #connect-the-fbl-unit-to-your-pc }

Połącz komputer ze sterownikiem zgodnie z rozdziałem dotyczącym konfiguracji w instrukcji Spirit FBL. Użyj dołączonego przewodu lub połączenia Bluetooth.

Po nawiązaniu połączenia możesz przejść do ustawień związanych z programowaniem aparatury. Pozostałą konfigurację wykonaj zgodnie z instrukcją Spirit FBL.

**Ostrzeżenie!** Na tym etapie nie podłączaj jeszcze serw.

### Sprawdź wersję firmware sterownika FBL {: #check-the-fbl-firmware-version }

W razie potrzeby zaktualizuj firmware FBL do najnowszej wersji. Skorzystaj z zakładki **Update** w programie Spirit Settings.

### Ustawienia ogólne {: #general-setup }

Przejdź do zakładki **General** w programie Spirit Settings.

1. Wybierz typ odbiornika **Futaba SBUS** lub **FrSky F.Port**, zależnie od połączenia, i uruchom system ponownie.
2. Kliknij **Channels**, aby otworzyć okno przypisania kanałów odbiornika. Poniższa tabela pokazuje przypisania z przykładu Spirit w oryginalnej instrukcji FrSky.

| Funkcja | Oznaczenie kanału w Spirit Settings |
| --- | --- |
| Gaz | ch1 |
| Lotki | ch2 |
| Ster wysokości | ch3 |
| Ster kierunku | ch4 |
| Żyroskop | ch5 |
| Skok ogólny | ch6 |
| Bank ustawień | ch7 |
| Ratunek / stabilizacja | ch8 |

**Ważne.** W pokazanym wcześniej Mikserze ETHOS lotki są na kanale 1, ster wysokości na 2, a gaz na 3. Tabela Spirit podaje inną kolejność tych trzech funkcji. Przed podłączeniem serw sprawdź w zakładce **Diagnostic**, czy każdy element sterujący porusza wskaźnik swojej funkcji. W razie potrzeby popraw przypisania w oknie **Channels** zgodnie z odczytem w Spirit Settings. Szczegóły opisuje [instrukcja konfiguracji Spirit](https://manual.spirit-system.com/index.php/Configuration#5.3_GENERAL).

### Granice kanałów {: #channel-limits }

W programie Spirit Settings przejdź do zakładki **Diagnostic**.

Aby sterownik FBL działał prawidłowo, skalibruj granice kanałów aparatury i sprawdź ich położenia środkowe.

Wyzeruj wszystkie trymy i subtrymy w aparaturze. Ustaw drążek skoku ogólnego w środku, tak aby ekran **Kanały** pokazał 1500 µs. Włącz sterownik FBL i sprawdź, czy w zakładce **Diagnostic** kanały lotek, steru wysokości, skoku ogólnego i steru kierunku pokazują w położeniu środkowym 0%. Sterownik FBL sam wykrywa położenie neutralne przy każdym uruchomieniu.

Wychyl elementy sterujące do położeń krańcowych. W menu **Kanały** ustaw odpowiednie wartości minimalne i maksymalne, tak aby w zakładce **Diagnostic** odczyty wynosiły +100% i −100%. Kierunek ruchu wskaźników musi odpowiadać kierunkowi ruchu drążków. Nie używaj dla tych kanałów trymów ani subtrymów aparatury, ponieważ Spirit FBL odczyta je jako polecenia sterujące.

Dostosuj **Przesunięcie** w miksie czułości żyroskopu, aż sterownik przejdzie w tryb **Heading Lock**.

Po tych czynnościach ustawienia aparatury powinny być gotowe. Dalszą konfigurację sterownika wykonaj zgodnie z instrukcją Spirit FBL.

[^flybarless]: W angielskich instrukcjach system bez flybara występuje jako *flybarless* (FBL).
