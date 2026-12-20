# Skonfigurowany widok główny {: #configured-main-view }

![Skonfigurowany widok główny modelu Extra](../assets/mainview.png)

## Górna belka ekranu {: #the-top-bar }

Po lewej stronie górnej belki widać nazwę modelu oraz aktywną fazę lotu, jeśli została skonfigurowana. Po prawej znajdują się ikony informujące o:

- aktywnym zapisie danych,
- RSSI w paśmie 2,4 GHz,
- RSSI w paśmie 900 MHz,
- głośności głośnika,
- stanie baterii aparatury,
- blokadzie ekranu (zobacz górną belkę poniżej),
- podłączeniu USB (zobacz górną belkę poniżej),
- aktywnej roli aparatury w trybie trener–uczeń (zobacz górną belkę poniżej).

Dotknięcie ikony głośnika otwiera ustawienia **Ogólne** (m.in. ustawienia audio), a dotknięcie ikony baterii otwiera ustawienia **Bateria**.

### Sygnalizacja błędu {: #error-warning }

![Górna belka z czerwonym trójkątem sygnalizującym błąd](../assets/topbar.png)

Gdy ETHOS wykryje błąd, na górnej belce widoku głównego pojawi się ikona czerwonego trójkąta.

Przyczyną mogą być:

- błędy skryptów Lua,
- błąd zapisu kopii pamięci RAM,
- uruchomienie nocnej kompilacji oprogramowania.

Komunikaty związane z błędem są wyświetlane na ekranie **System → Informacje**. Zobacz sekcję [Błędy](../system-setup/info.md#errors).

## Dolna belka {: #the-bottom-bar }

![Dolna belka z ikoną modelu typu Samolot](../assets/bottombar.png)

Dolna belka ma cztery zakładki, które prowadzą do głównych funkcji. Od lewej są to widok główny, [Model](../model-setup/index.md), [Konfiguracja ekranów](../configure-screens/index.md) oraz [System](../system-setup/index.md). Po prawej stronie wyświetla się czas systemowy. Dotknięcie zegara otwiera ustawienia **Data i czas**.

Powyżej pokazano ikonę zakładki **Model** dla typu **Samolot**.

![Dolna belka z ikoną modelu typu Szybowiec](../assets/bottombar-glider.png)

Powyżej pokazano ikonę zakładki **Model** dla typu **Szybowiec**.

![Dolna belka z ikoną modelu typu Helikopter](../assets/bottombar-heli.png)

Powyżej pokazano ikonę zakładki **Model** dla typu **Helikopter**.

![Dolna belka z ikoną modelu typu Multikopter](../assets/bottombar-multirotor.png)

Powyżej pokazano ikonę zakładki **Model** dla typu **Multikopter**. Dodatkowe ikony są dostępne m.in. dla modeli poruszających się po powierzchni.

## Obszar widżetów {: #the-widgets-area }

Środkową część widoków głównych zajmują widżety. Można je skonfigurować tak, aby wyświetlały obrazy, liczniki, dane telemetryczne, wartości z aparatury i inne informacje. Na domyślnym ekranie głównym po lewej znajduje się widżet z obrazem modelu, obok są trzy widżety liczników, a ekran pokazuje również położenia trymerów i potencjometrów. Możesz ustawić widżety tak, aby wyświetlały inne informacje. Gdy skonfigurujesz kilka ekranów, możesz przełączać je gestem przesunięcia palcem albo przyciskiem PAGE.

Więcej informacji znajdziesz w rozdziale [Konfiguracja ekranów](../configure-screens/index.md).

Uwaga. Pokazany powyżej widżet „Throttle ACTIVE” to widżet Status dostępny w wątku FrSky – ETHOS Lua Script Programming na forum RC Groups.
