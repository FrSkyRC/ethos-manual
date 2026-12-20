# Sprzęt {: #hardware }

![Menu System z zaznaczoną pozycją Sprzęt](../assets/system-icon-hardware.png)

Sekcja **Sprzęt** służy do sprawdzania wszystkich wejść, kalibracji analogowej i kalibracji żyroskopu, ustawiania typów przełączników oraz przypisywania funkcji do przycisków.

![Ustawienia sprzętowe aparatury](../assets/system-hardware.png)

## Test sprzętowy {: #hardware-check }

![Test wejść aparatury X20S](../assets/system-hardware-check-x20s.png)

**Test sprzętowy** pozwala sprawdzić działanie wszystkich wejść.

### X20 Pro/R/RS {: #x20-prorrs }

![Test wejść aparatury X20 Pro](../assets/system-hardware-check-x20pro.png)

W X20 Pro/R/RS test obejmuje także dwa przyciski zatrzaskowe K i L w górnej tylnej części obudowy oraz dodatkowe trymery T5 i T6.

### X18 {: #x18 }

![Test wejść aparatury X18S](../assets/system-hardware-check-x18s.png)

Aparatury X18 mają również dodatkowe trymery T5 i T6.

## Kalibracja analogowa {: #analogs-calibration }

![Ekran kalibracji analogowej](../assets/system-hardware-analogs-calibration.png)

Kalibracja pozwala aparaturze dokładnie ustalić położenia środkowe i skrajne drążków, potencjometrów oraz suwaków. Aparatura uruchamia kalibrację automatycznie przy pierwszym włączeniu. Powtórz ją po wymianie zespołu drążka, potencjometru lub suwaka.

## Kalibracja żyroskopu {: #gyro-calibration }

![Ekran kalibracji żyroskopu](../assets/system-hardware-gyro-calibration.png)

Kalibracja zapewnia prawidłową reakcję wskazań żyroskopu na przechylanie aparatury. Aparatura uruchamia ją automatycznie przy pierwszym włączeniu. Za położenie poziome można na przykład przyjąć kąt, pod jakim zwykle trzymasz aparat.

## Filtr analogowy {: #analogs-filter }

Ta opcja włącza lub wyłącza filtr przetwornika analogowo-cyfrowego drążków. Domyślnie filtr jest włączony i może ograniczyć wahania odczytu w pobliżu położenia środkowego drążka. W sekcji **Sprzęt** jest to ustawienie wspólne dla wszystkich modeli. Opcję dla konkretnego modelu znajdziesz na ekranie **Edytuj model** w sekcji [Filtr analogowy](../model-setup/edit-model.md).

## Potencjometry i suwaki {: #potssliders-settings }

![Ustawienia potencjometrów i suwaków w X20S](../assets/system-hardware-pots-x20s.png)

Tutaj można nadać potencjometrom i suwakom własne nazwy.

### X20 Pro/R/RS {: #x20-prorrs_1 }

![Ustawienia potencjometrów i suwaków w X20 Pro](../assets/system-hardware-pots-x20pro.png)

W X20 Pro/R/RS można podłączyć dwa dodatkowe potencjometry, Ext1 i Ext2. Typowym zastosowaniem jest montaż trójosiowych zespołów drążków.

## Ustawienia przełączników {: #switches-settings }

![Lista ustawień przełączników](../assets/system-hardware-switches.png)

![Dalsza część listy ustawień przełączników](../assets/system-hardware-switches-2.png)

### Opóźnienie wykrycia środka {: #switch-middle-detect-delay }

To ustawienie pozwala pominąć środkowe położenie przełącznika trójpozycyjnego, gdy jednym ruchem przestawiasz go z górnego położenia w dolne lub odwrotnie. Środkowa pozycja powinna być wykrywana dopiero, gdy przełącznik się w niej zatrzyma. Domyślną wartość zmieniono na 0 ms, aby odbiorniki FrSky ze stabilizacją mogły wykrywać polecenie **Self check** na kanale CH12.

![Wybór typu przełącznika](../assets/system-hardware-switches-options.png)

Dla przełączników SA–SJ można wybrać jeden z następujących typów:

- **Brak**,
- **Chwilowy**,
- **2-pozycyjny**,
- **3-pozycyjny**.

Pozwala to zamieniać przełączniki miejscami, np. zamienić chwilowy SH z dwupozycyjnym SF. Jeśli okablowanie aparatury na to nie pozwala, wymiana przełącznika chwilowego lub dwupozycyjnego na trójpozycyjny może być niemożliwa.

Domyślne nazwy SA–SJ można zastąpić własnymi. Nowe nazwy obowiązują we wszystkich modelach.

### X20 Pro {: #x20-pro }

![Ustawienia przełączników w X20 Pro](../assets/system-hardware-switches-x20pro.png)

W X20 Pro znajdują się dwa dodatkowe przyciski zatrzaskowe SK i SL w górnej tylnej części obudowy. Do płytki można też podłączyć przełączniki M i N. Zwykle wykorzystuje się je jako przełączniki na końcach drążków.

### Tylko seria XE {: #xe-series-only }

![Ustawienia przełączników w XERS](../assets/xers-hw-switches.png)

W serii XE przełączniki są oznaczone na obudowie jako S1–S14. W ETHOS domyślnie odpowiadają im pozycje SA–SN. Możesz nadać im nazwy z obudowy lub inne, według uznania.

Dodatkowa warstwa przypisań pozwala przyporządkować dowolny fizyczny przełącznik do dowolnej pozycji przełącznika w ETHOS.

## Mapowanie przycisków {: #home-keymap }

![Mapowanie przycisków SYS, MDL i DISP](../assets/system-hardware-shortcuts.png)

Możesz zmienić przypisania przycisków \[SYS\], \[MDL\] oraz \[DISP\] (TELE w starszych modelach).

### Przycisk \[DISP\] {: #disp-key }

![Lista funkcji dostępnych dla przycisku DISP](../assets/system-hardware-shortcuts-options.png)

Zarówno krótkiemu, jak i długiemu naciśnięciu \[DISP\] można przypisać dowolną stronę **Model** lub **System**, **Konfigurację ekranów**, widok główny albo rejestr danych lotu. Aby zachować sposób obsługi znany z serii X10, możesz przypisać długiemu naciśnięciu \[DISP\] **Konfigurację ekranów**.

### Przyciski \[SYS\] i \[MDL\] {: #sys-and-mdl-keys }

W przypadku \[SYS\] i \[MDL\] możesz zmienić tylko funkcję długiego naciśnięcia. Dostępne są strony **Model** i **System**, **Konfiguracja ekranów**, widok główny oraz rejestr danych lotu. Krótkie naciśnięcie otwiera odpowiednio **System** lub **Model**.

## Moduł audio Bluetooth (X20, X20R, X20RS) {: #bluetooth-audio-option-x20-x20r-x20rs }

![Opcja modułu audio Bluetooth](../assets/system-hardware-bt-audio-options.png)

W X20, X20R lub X20RS można dołożyć moduł audio Bluetooth, aby korzystać np. ze słuchawek Bluetooth. Po zamontowaniu modułu można go tu włączyć.

Moduł wymaga lutowania powierzchniowego.

## Włączanie wibracji drążków po modernizacji (X20 Pro i X20R) {: #enabling-haptic-gimbal-upgrades-x20-pro-and-x20r }

![Ustawienia silników wibracyjnych drążków](../assets/system-hardware-haptic-x20pro.png)

X20 Pro AW i X20RS mają zespoły drążków MC20R z silnikami wibracyjnymi. Jeśli zespoły MC20R zostały zamontowane jako opcja w X20 Pro lub X20R, w tym miejscu możesz włączyć ich silniki. Sposób konfiguracji opisano w sekcji [Wybór silników wibracyjnych](../model-setup/special-functions.md).

## Opcja pokrętła (X20 Pro AW i X20R/RS) {: #encoder-option-x20-pro-aw-and-x20rrs }

![Opcja czułości pokrętła](../assets/system-hardware-x20proaw-encoder-option.png)

Modele X20 Pro AW i X20R/RS mają ulepszone, czulsze pokrętło. Aby zmniejszyć jego czułość, można włączyć opcję **Półkroki enkodera**.

## Odczyty ADC {: #adc-value-inspector }

![Odczyty przetwornika ADC w X20S](../assets/system-hardware-adc-check-x20s.png)

Ekran pokazuje wartości z przetwornika analogowo-cyfrowego (ADC), które procesor odczytuje z wejść analogowych.

1. Lewy drążek w poziomie
2. Lewy drążek w pionie
3. Prawy drążek w pionie
4. Prawy drążek w poziomie
5. Potencjometr 1
6. Potencjometr 2
7. Suwak środkowy
8. Suwak lewy
9. Suwak prawy

### X20 Pro {: #x20-pro_1 }

![Odczyty przetwornika ADC w X20 Pro](../assets/system-hardware-adc-check-x20pro.png)

Kolejność pozycji ADC w X20 Pro:

1. Lewy drążek w poziomie
2. Lewy drążek w pionie
3. Prawy drążek w pionie
4. Prawy drążek w poziomie
5. Potencjometr 1
6. Potencjometr 2
7. Ext1 (potencjometr zewnętrzny, np. zamontowany na drążku)
8. Ext1 (potencjometr zewnętrzny, np. zamontowany na drążku)
9. Suwak środkowy
10. Suwak lewy
11. Suwak prawy
