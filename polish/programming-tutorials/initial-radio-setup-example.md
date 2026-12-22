# Wstępna konfiguracja aparatury {: #initial-radio-setup-example }

Wykonaj te czynności przed rozpoczęciem konfiguracji konkretnego modelu. Następnie możesz przejść do dowolnego przykładu z dalszej części rozdziału.

Przykłady zakładają znajomość podstawowego słownictwa modelarstwa RC oraz nawigacji po menu ETHOS. Jeśli potrzebujesz przypomnienia, wróć do wcześniejszych rozdziałów instrukcji. Rozdział [Interfejs użytkownika i nawigacja](../user-interface-and-navigation/index.md) pomoże Ci odszukać potrzebne ustawienia.

## Krok 1. Naładuj baterię aparatury i akumulatory modelu {: #step-1-charge-the-radio-and-flight-batteries }

Naładuj baterię aparatury zgodnie z dołączoną do niej instrukcją. Naładuj również akumulatory, których będziesz używać w modelu. Dobierz ładowarkę odpowiednią do rodzaju każdego akumulatora i przestrzegaj wszystkich zasad bezpieczeństwa, zwłaszcza w przypadku akumulatorów litowych.

## Krok 2. Skalibruj elementy sterujące {: #step-2-calibrate-the-hardware }

Upewnij się, że podczas pierwszego uruchomienia aparatury została przeprowadzona kalibracja. Aparatura musi znać środki i położenia krańcowe drążków, potencjometrów i suwaków. Kalibrację możesz powtórzyć, postępując zgodnie z instrukcją w rozdziale **System** → **Sprzęt** → [Kalibracja analogowa](../system-setup/hardware.md#analogs-calibration).

## Krok 3. Skonfiguruj ustawienia systemowe aparatury {: #step-3-perform-the-radio-system-setup }

Ustawienia systemowe obejmują elementy aparatury wspólne dla wszystkich modeli. W menu [Ustawienia modelu](../model-setup/index.md) konfigurujesz poszczególne modele.

Zapoznaj się z rozdziałem [Ustawienia systemowe](../system-setup/index.md). Wiele ustawień możesz przynajmniej początkowo pozostawić z wartościami domyślnymi. Sprawdź poniższe pozycje.

### Data i czas {: #date-time }

Ustaw bieżącą godzinę i datę.

### Audio {: #audio }

Skonfiguruj pakiety głosowe do komunikatów aparatury, w tym własne pliki dźwiękowe. Zobacz **Ogólne** → **Ustawienia audio** → [Wybór pakietów głosowych](../system-setup/general.md#choice-of-voices).

### Drążki {: #sticks }

#### Tryb drążków {: #sticks-mode }

Wybierz odpowiadający Ci **Tryb drążków**. W trybie 1 prawy drążek steruje gazem i lotkami, a lewy sterem wysokości i sterem kierunku. W trybie 2 lewy drążek steruje gazem i sterem kierunku, a prawy lotkami i sterem wysokości.

Domyślnie ustawiony jest tryb 2.

**Ostrzeżenie!** Jeżeli model jest skonfigurowany dla trybu 2, a aparatura działa w trybie 1, silnik modelu elektrycznego może ruszyć po włączeniu odbiornika.

#### Kolejność kanałów {: #channel-order }

Domyślna kolejność w ETHOS to **LWGK**[^aetr] (lotki, ster wysokości, gaz, ster kierunku). Możesz ustawić kolejność, do której jesteś przyzwyczajony. W aparaturach Spektrum i JR domyślna kolejność to **TAER** (gaz, lotki, ster wysokości, ster kierunku), a w Futaba i Hitec **AETR**. To ustawienie określa, w jakiej kolejności kreator przypisuje cztery wejścia drążków podczas tworzenia modelu. Kolejność możesz zmienić później.

##### Odbiorniki FrSky ze stabilizacją {: #frsky-stabilized-receivers }

Odbiorniki FrSky ze stabilizacją wymagają kolejności LWGK. Jeśli model ma więcej niż jedną powierzchnię sterową danego typu, na przykład dwie lotki, kreator zwykle grupuje ich kanały. W tym przykładzie otrzymasz kolejność LLWGK (AAETR).

Odbiorniki SRx oczekują kolejności AETRA lub AETRAE. Aby uzyskać taką kolejność, w menu **System** → **Drążki** włącz opcję **Zachowaj kolejność kanałów 1-4**.

### Bateria {: #battery }

Sprawdź dane baterii aparatury i skonfiguruj pola **Bateria główna**, **Próg niskiego napięcia** oraz **Zakres wskazania napięcia** zgodnie z rozdziałem **System** → [Bateria](../system-setup/battery.md).

### ID rejestracyjne właściciela {: #owner-registration-id }

System ACCESS korzysta z **ID rejestracyjnego właściciela**. Podczas rejestracji odbiornika kod staje się jego **ID rejestracyjnym**. Wpisz ten sam kod w pozostałych aparaturach, na których chcesz korzystać z funkcji Smart Share. Zobacz **Ustawienia modelu** → [System RF](../model-setup/rf-system.md#owner-registration-id). Choć kod ustawiasz w menu modelu, aparatura używa go dla każdego nowego modelu, więc można go traktować jako ustawienie systemowe. Podczas rejestracji danego odbiornika możesz użyć innego kodu.

### Jednostki {: #units }

W ETHOS jednostki telemetrii ustawia się osobno dla każdego czujnika. Aparatura nie ma globalnego przełącznika między jednostkami metrycznymi a imperialnymi.

[^aetr]: W angielskim interfejsie kolejność LWGK jest oznaczona jako AETR (*Aileron, Elevator, Throttle, Rudder*).
