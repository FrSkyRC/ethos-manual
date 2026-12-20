# Standardowe widżety

### Mapa bitowa {: #bitmap }

Wyświetla wybraną grafikę.

![Ustawienia widżetu Mapa bitowa](../assets/display-widget-bitmap-config.png)

W przykładzie widżet pokazuje obraz modelu. Plik obrazu umieść w folderze /bitmaps/model.

![Wybór typu mapy bitowej](../assets/display-widget-bitmap-type.png)

Widżet może też pokazywać grafikę użytkownika. Plik umieść w folderze /bitmaps/user.

### Wartość {: #value }

![Ustawienia źródła widżetu Wartość](../assets/display-widget-value-config.png)

Widżet **Wartość** wyświetla odczyt wybranego źródła.

#### Wartość minimalna i maksymalna {: #minmax-value }

![Opcje wartości minimalnej i maksymalnej czujnika](../assets/display-widget-value-min.png)

Po wybraniu czujnika telemetrii przytrzymaj jego nazwę, aby wyświetlić opcje wartości minimalnej i maksymalnej.

![Minimalne RSSI jako źródło widżetu](../assets/display-widget-value-min-rssi.png)

W przykładzie widżet **Wartość** pokazuje najniższe zarejestrowane RSSI.

![Przykłady widżetów Wartość z odczytami telemetrii](../assets/display-widget-value-telemetry.png)

Ilustracja pokazuje przykładowe widżety **Wartość**, w tym minimum RSSI.

### Logi liczników {: #timer-logs }

![Wybór licznika do zapisu](../assets/display-widget-timer-logs-config.png)

Wybierz licznik, którego wartości mają być zapisywane. Opcja **Odwróć** pozwala wyświetlić najnowszy wpis na górze.

![Lista zapisanych odczytów licznika](../assets/display-widget-timer-log.png)

ETHOS dopisuje wartość licznika do logu przy jego zerowaniu.

![Menu widżetu Logi liczników](../assets/display-widget-timer-log-menu.png)

Przytrzymaj widżet, aby wyczyścić logi, edytować lub wyzerować wybrany licznik, zmienić ustawienia widżetu albo przejść do konfiguracji ekranów.

### Mapa GPS {: #gps-map }

![Ustawienia widżetu Mapa GPS](../assets/display-widget-gps-map-config.png)

Widżet wyświetla mapę GPS. Szczegóły znajdziesz w wątku o X20 i ETHOS na forum RCGroups, zwłaszcza we [wpisie nr 8854](https://www.rcgroups.com/forums/showpost.php?p=47392275&postcount=8854).

### LiPo {: #lipo }

![Ustawienia widżetu LiPo](../assets/display-widget-lipo-config.png)

Widżet **LiPo** pokazuje napięcie mierzone przez czujnik, np. FLVSS.

![Odczyty napięć pakietów LiPo i poszczególnych ogniw](../assets/display-widget-lipo.png)

Widżet pokazuje napięcie całego pakietu, liczbę ogniw i napięcie każdego ogniwa.

Jeśli najniższe napięcie ogniwa spadnie poniżej progu, odczyty są wyświetlane na czerwono. W drugim widżecie na ilustracji ustawiono próg 3,3 V.

### Kanały {: #channels }

![Ustawienia liczby i orientacji pasków kanałów](../assets/display-widget-channels-config.png)

Widżet **Kanały** pokazuje do ośmiu kanałów jako poziome lub pionowe paski.

![Cztery kanały pionowo i osiem kanałów poziomo](../assets/display-widget-channels.png)

Po lewej pokazano cztery kanały jako pionowe paski, a po prawej osiem kanałów jako poziome paski.

### Wykres liniowy {: #line-chart }

#### Konfiguracja {: #configuration }

![Ustawienia widżetu Wykres liniowy](../assets/display-widget-line-chart-config.png)

Widżet rysuje wykres wartości wybranego źródła.

Reset lotu usuwa dane z wykresu.

##### Źródło {: #source }

Wybierz źródło, którego wartości mają pojawiać się na wykresie.

##### Warunek pauzy {: #pause-condition }

Wybierz źródło sterujące wstrzymaniem wykresu. Jeśli nie masz wolnego źródła, możesz wstrzymać lub wznowić zapis przez dotknięcie działającego widżetu.

##### Interwał logowania {: #log-period }

Ustaw odstęp między próbkami. Przy 500 ms wykres obejmie ok. 6 minut, zanim najstarsze dane zaczną znikać z ekranu. Przy 1 s będzie to ok. 12 minut.

##### Odwrócony {: #inverted }

Możesz odwrócić wykres.

##### Zakres automatyczny {: #auto-range }

Po włączeniu **Zakresu automatycznego** skala osi pionowej dostosowuje się do odczytów źródła. Po wyłączeniu opcji granice osi wyznaczają ustawienia minimum i maksimum. Przykładowy zakres odczytów, do którego skala może się dopasować, to od −22% do +26%.

##### Minimum i maksimum {: #minmax }

Przy wyłączonym zakresie automatycznym możesz ustawić stały zakres, np. od −100% do +100%.

![Przebieg wartości gazu na wykresie liniowym](../assets/display-widget-line-chart.png)

#### Opcje podczas pracy {: #run-time-options }

![Menu działającego wykresu liniowego](../assets/display-widget-line-chart-options.png)

Dotknij działającego wykresu, aby otworzyć menu. Możesz w nim:

- wstrzymać lub wznowić zapis
- wyzerować wykres i rozpocząć od nowa
- zmienić ustawienia widżetu
- przejść do menu **Konfiguruj ekrany**

### Tekst {: #text }

![Wybór pliku dla widżetu Tekst](../assets/display-widget-text-config.png)

Widżet **Tekst** wyświetla zawartość pliku tekstowego. Obsługuje format Markdown.

Plik umieść w folderze documents/user.

![Widżet Tekst z zawartością wybranego pliku](../assets/display-widget-text.png)

Widżet wyświetli zawartość wybranego pliku.
