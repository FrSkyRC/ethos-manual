# Bateria {: #battery }

![Menu System z zaznaczoną pozycją Bateria](../assets/system-icon-battery.png)

![Ustawienia baterii aparatury](../assets/system-battery.png)

Sekcja **Bateria** służy do kalibracji wskazania napięcia baterii aparatury i ustawiania progów alarmowych.

## Bateria główna {: #main-voltage }

Pole **Bateria główna** wyświetla bieżące napięcie baterii i pozwala skalibrować jego wskazanie. Możesz tu wpisać rzeczywiste napięcie zmierzone multimetrem. Domyślna wartość dla naładowanej baterii litowej z dwoma ogniwami wynosi 8,4 V.

## Próg niskiego napięcia {: #low-voltage }

Jest to próg napięcia, poniżej którego włącza się alarm. Domyślnie wynosi 7,2 V. Ustawienie 7,4 V zapewnia dodatkowy margines bezpieczeństwa.

Jeśli w menu **System → Alarmy** jest włączona kontrola [Bateria główna](../system-setup/alerts.md), spadek napięcia poniżej ustawionego tu progu otworzy okno ostrzeżenia i włączy komunikat głosowy o niskim napięciu baterii aparatury. Komunikat powtarza się co minutę.

### Ostrzeżenie! {: #warning }

Po usłyszeniu alarmu najlepiej wylądować i naładować baterię aparatury. Alarm powtarza się co minutę, również wtedy, gdy okno ostrzeżenia jest otwarte.

Gdy napięcie baterii spadnie do 6,0 V, aparatura się wyłączy, aby chronić baterię litowo-jonową (2 × 3,0 V).

## Zakres wskazania napięcia {: #display-voltage-range }

Te ustawienia określają zakres graficznego wskaźnika baterii w prawym górnym rogu ekranu. Domyślne granice dla wbudowanej baterii litowo-jonowej to 6,4 i 8,4 V. Wielu pilotów podnosi dolną granicę wskazania, aby wcześniej uzyskać ostrzeżenie o niskim napięciu nadajnika i uniknąć zbyt głębokiego rozładowania baterii.

Przy wartości MIN gaśnie pierwszy segment wskaźnika, a przy wartości MAX zapala się czwarty segment.

Jeśli wymienisz baterię na inny typ, odpowiednio ustaw obie granice.

## Bateria zegara RTC {: #rtc-voltage }

To wskazanie napięcia baterii zegara czasu rzeczywistego (RTC) w aparaturze. Nowa bateria ma napięcie 3,0 V. Jeśli napięcie spadnie poniżej 2,7 V, wymień baterię wewnątrz aparatury, aby zegar działał prawidłowo. Poniżej 2,5 V pojawi się alarm. Zobacz ustawienie [Bateria zegara RTC](../system-setup/alerts.md) w menu **Alarmy**.
