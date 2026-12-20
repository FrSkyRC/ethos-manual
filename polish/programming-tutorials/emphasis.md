# Formatowanie i dalsze procedury {: #emphasis }

- Pogrubienie: &#42;&#42;ten tekst jest pogrubiony&#42;&#42;
- Kursywa: &#42;ten tekst jest zapisany kursywą&#42;

### Krok 2. Skopiuj listę kontrolną do aparatury {: #step-2-copy-the-checklist-file-to-the-radio }

Po utworzeniu pliku z listą kontrolną skopiuj go do folderu modeli w aparaturze, do tego samego miejsca, w którym znajduje się plik modelu.

Wysuń dyski aparatury z poziomu systemu na komputerze i odłącz aparaturę.

### Krok 3. Sprawdź listę kontrolną {: #step-3-review-the-checklist }

![Własna tekstowa lista kontrolna](../assets/model-checklist-user-checklist.png)

Wczytaj model. Nowa lista kontrolna powinna się pojawić podczas kontroli wykonywanej przy uruchomieniu. Tekst listy możesz przewijać.

## 10. Jak ustawić krzywą kompensacji klap regulowaną w locie {: #10-how-to-configure-an-in-flight-adjustable-flap-compensation-curve }

### Zasada działania {: #overview }

#### Dlaczego trzeba kompensować wpływ klap sterem wysokości {: #the-need-for-flap-to-elevator-compensation }

Wysunięcie klap zmienia profil skrzydła. Górnopłat może przy tym zadzierać, a dolnopłat może zacząć opadać. Potrzebna jest więc korekta sterem wysokości. Użyjemy krzywej, ponieważ wielkość potrzebnej korekty nie zmienia się liniowo.

#### Sposób regulacji {: #approach-taken }

W ETHOS można regulować punkty krzywej za pomocą zmiennych. Poszczególne punkty krzywej kompensacji można dzięki temu dostroić w locie, np. przy kompensowaniu klap sterem wysokości.

W tym przykładzie trymer gazu będzie regulował poszczególne punkty krzywej kompensacji steru wysokości. To, które punkty są regulowane, zależy od położenia drążka klap. W ten sposób można dostroić kompensację dla różnych wychyleń klap.

### Krok 1. Wybierz typ krzywej kompensacji {: #step-1-select-a-curve-type-for-the-compensation-curve }

Krzywa pięciopunktowa wystarczy do płynnej kompensacji i pozostaje prosta w regulacji.

![Pięć punktów krzywej kompensacji](../assets/how-to-butterfly-comp-curve-points.png)

Punkt widoczny po prawej stronie wykresu ma zawsze wartość 0. Przy drążku klap całkowicie wychylonym w górę (+100%) klapy są schowane i kompensacja nie działa.

Pozostałe cztery punkty krzywej będą regulowane za pomocą zmiennych.

Gdy drążek klap znajduje się między dwoma punktami krzywej, oba punkty warto regulować jednocześnie.

### Krok 2. Wyznacz nakładające się zakresy regulacji punktów krzywej {: #step-2-calculate-the-overlapping-ranges-for-the-compensation-curve-adjustment-points }

![Zakresy regulacji punktów krzywej](../assets/Pictures/tutorial_emphasis_curve_ranges.png)

Diagram pokazuje przyjęte zakresy regulacji punktów krzywej. Wyznaczył je Mike Shellim na potrzeby funkcji „Crow-aware adaptive elevator trim” w OpenTX (rc-soar.com). Za jego zgodą użyto ich również w tym przykładzie.

Autor przykładu rozszerzył zakres punktu 2 do +100%. Powód opisano w kroku 6.

Gdy drążek zaczyna się przesuwać w dół od +100%, pierwszy dostępny do regulacji jest punkt 2. Między +45% a +20% regulowane są jednocześnie punkty 2 i 3. Między +20% a −20% regulowany jest tylko punkt 3, a między −20% a −45% jednocześnie punkty 3 i 4. Między −45% a −90% regulowany jest punkt 4, a między −90% a −100% punkt 5.

### Krok 3. Ustaw przełączniki logiczne dla punktów krzywej {: #step-3-configure-logic-switches-for-the-comp-curve-adjustment-points }

Dla każdego z czterech punktów ustaw przełącznik logiczny, który działa, gdy drążek klap znajdzie się w odpowiednim zakresie.

![Przełączniki logiczne AdaptivePt2–AdaptivePt5](../assets/how-in-flight-comp-lsws.png)

| Przełącznik logiczny | Zakres |
| --- | --- |
| AdaptivePt2 | od +20% do +100% |
| AdaptivePt3 | od −45% do +45% |
| AdaptivePt4 | od −90% do −20% |
| AdaptivePt5 | od −100% do −90% |

![Zakres przełącznika AdaptivePt2](../assets/how-in-flight-comp-lsw-adaptivept2.png)

W przełączniku **AdaptivePt2** ustaw drążek klap, czyli drążek gazu, jako źródło i zakres od +20% do +100%. Górna granica +100% pozwala regulować punkt 2 przy schowanych klapach. Sposób regulacji opisano w kroku 6.

![Zakres przełącznika AdaptivePt3](../assets/how-in-flight-comp-lsw-adaptivept3.png)

W przełączniku **AdaptivePt3** ustaw drążek klap jako źródło i zakres od −45% do +45%.

![Zakres przełącznika AdaptivePt4](../assets/how-in-flight-comp-lsw-adaptivept4.png)

W przełączniku **AdaptivePt4** ustaw drążek klap jako źródło i zakres od −90% do −20%.

![Zakres przełącznika AdaptivePt5](../assets/how-in-flight-comp-lsw-adaptivept5.png)

W przełączniku **AdaptivePt5** ustaw drążek klap jako źródło i zakres od −100% do −90%.

### Krok 4. Zdefiniuj cztery zmienne przechowujące ustawienia punktów {: #step-4-define-the-four-vars-that-hold-the-curve-point-adjustment-values }

Utwórz cztery zmienne. Trymer gazu będzie regulował każdą z nich, gdy odpowiedni przełącznik logiczny jest aktywny. Przełączniki działają, gdy drążek klap przechodzi przez przypisane im zakresy.

![Zmienne VAdjPt2–VAdjPt5](../assets/how-in-flight-comp-vars.png)

Na ilustracji pokazano cztery zmienne **VAdjPt2**–**VAdjPt5**.

![Zakres zmiennej VAdjPt2](../assets/how-in-flight-comp-var-vadjpt2.png)

Dla **VAdjPt2** ustaw zakres 0–50%. Powinien wystarczyć do kompensacji, ale w razie potrzeby możesz go zwiększyć.

![Akcja zmiennej VAdjPt2](../assets/how-in-flight-comp-var-vadjpt2-2.png)

Dodaj akcję, w której trymer gazu zmienia wartość zmiennej z krokiem 1,0%, gdy aktywny jest **AdaptivePt2**.

![Zakres zmiennej VAdjPt3](../assets/how-in-flight-comp-var-vadjpt3.png)

Dla **VAdjPt3** ustaw zakres 0–50%. W razie potrzeby możesz go zwiększyć.

![Akcja zmiennej VAdjPt3](../assets/how-in-flight-comp-var-vadjpt3-2.png)

Dodaj akcję, w której trymer gazu zmienia wartość z krokiem 1,0%, gdy aktywny jest **AdaptivePt3**, czyli przy drążku klap w zakresie od −45% do +45%.

![Zakres zmiennej VAdjPt4](../assets/how-in-flight-comp-var-vadjpt4.png)

Dla **VAdjPt4** ustaw zakres 0–50%. W razie potrzeby możesz go zwiększyć.

![Akcja zmiennej VAdjPt4](../assets/how-in-flight-comp-var-vadjpt4-2.png)

Dodaj akcję, w której trymer gazu zmienia wartość z krokiem 1,0%, gdy aktywny jest **AdaptivePt4**, czyli przy drążku klap w zakresie od −90% do −20%.

![Zakres zmiennej VAdjPt5](../assets/how-in-flight-comp-var-vadjpt5.png)

Dla **VAdjPt5** ustaw zakres 0–50%. W razie potrzeby możesz go zwiększyć.

![Akcja zmiennej VAdjPt5](../assets/how-in-flight-comp-var-vadjpt5-2.png)

Dodaj akcję, w której trymer gazu zmienia wartość z krokiem 1,0%, gdy aktywny jest **AdaptivePt5**, czyli przy drążku klap w zakresie od −100% do −90%.

### Krok 5. Zdefiniuj krzywą kompensacji {: #step-5-define-the-compensation-curve }

![Pięciopunktowa krzywa kompensacji z wygładzeniem](../assets/how-in-flight-comp-var-comp-curve.png)

W kroku 1 wybraliśmy krzywą pięciopunktową.

Utwórz krzywą typu **Użytkownika** z pięcioma punktami i nazwij ją np. **EleComp**. Włącz **Wygładzenie**, aby kompensacja zmieniała się płynnie.

![Zmienne przypisane do punktów krzywej](../assets/how-in-flight-comp-var-comp-curve-pts.png)

Przytrzymaj [ENT] na wartości każdego z punktów 1–4 i wybierz **Użyj źródła**. Przypisz kolejno zmienne **VAdjPt5**, **VAdjPt4**, **VAdjPt3** i **VAdjPt2**, jak na ilustracji.

### Krok 6. Zastosuj krzywą w modelu {: #step-6-apply-the-curve-in-your-application }

Możesz teraz zastosować krzywą kompensacji w swoim modelu.

Jeśli producent modelu lub modelarze na RCGroups podają potrzebne wychylenie steru wysokości dla danego wychylenia klap, wpisz te dane jako wartości początkowe krzywej. W razie braku zaleceń możesz zacząć od kilku milimetrów kompensacji przy pełnym wychyleniu klap.

Kompensację dobieraj ostrożnie. Zacznij od niewielkiego wychylenia klap i nieznacznej korekty trymerem. Punkt **AdaptivePt2** możesz regulować również przy schowanych klapach. Wysuń je trochę, następnie schowaj i dodaj niewielką kompensację. Dzięki temu możesz wprowadzić korektę bez pośpiechu podczas wznoszenia lub opadania modelu. Ponownie wysuń klapy i sprawdź, czy potrzebna jest dalsza korekta.

Po ustawieniu punktu 2 przejdź do następnego punktu, mniej więcej w połowie ruchu drążka. Jeśli punkt 2 wymagał dużej korekty, warto rozważyć lądowanie i ustawić pozostałe punkty tak, aby każdy miał wartość nieco wyższą od poprzedniego.

W przykładzie [miksu Motyl](how-to-section.md#step-7-add-the-elevator-compensation-curve-and-mix) możesz zastąpić krzywą kompensacji z kroku 7 właśnie utworzoną krzywą.

## 11. Jak ustawić natychmiastowe przejęcie sterowania przez instruktora {: #11-how-to-configure-instant-take-back-for-the-trainer-function }

Funkcję trenera można uzupełnić o natychmiastowe przejęcie sterowania. Instruktor odzyskuje wtedy kontrolę od ucznia, gdy poruszy swoim drążkiem lotek lub steru wysokości.

Funkcją trenera nadal steruje przełącznik. Ruch drążka instruktora może ją dodatkowo wyłączyć.

Użyjemy przełącznika logicznego z podtrzymaniem, załączanego wskazanym przełącznikiem trenera. Dwa kolejne przełączniki logiczne wykryją ruch drążków instruktora, a ostatni zakończy podtrzymanie po wykryciu ruchu lub po wyłączeniu przełącznika trenera.

### Krok 1. Ustaw wykrywanie ruchu drążka lotek {: #step-1-configure-the-aileron-detect-logic-switch }

![Przełącznik logiczny wykrywający ruch drążka lotek](../assets/trainer-take-back-ailinput.png)

Przełącznik logiczny ma zadziałać, gdy drążek lotek wychyli się o ponad 10% od środka w dowolnym kierunku.

![Opcja ignorowania wejścia trenera dla lotek](../assets/trainer-take-back-ailinput-ignore.png)

Przytrzymaj pole źródła **Lotki** i wybierz **Ignoruj wejście trenera**. Ruch drążka lotek ucznia nie wyzwoli wtedy przełącznika logicznego.

![Wejście lotek z ignorowaniem sygnału ucznia](../assets/trainer-take-back-ailinput-ignore-enabled.png)

Ikona przekreślonego kółka wskazuje, że źródło lotek ignoruje sygnały z aparatury ucznia.

### Krok 2. Ustaw wykrywanie ruchu drążka steru wysokości {: #step-2-configure-the-elevator-detect-logic-switch }

![Przełącznik logiczny wykrywający ruch drążka steru wysokości](../assets/trainer-take-back-eleinput.png)

Powtórz czynności dla przełącznika wykrywającego ruch drążka steru wysokości.

![Wejście steru wysokości z ignorowaniem sygnału ucznia](../assets/trainer-take-back-elevator-ignore-enabled.png)

Przekreślone kółko wskazuje, że również to źródło ignoruje sygnały z aparatury ucznia.

### Krok 3. Ustaw przełącznik logiczny wyłączający funkcję trenera {: #step-3configure-the-cancellation-logic-switch }

![Warunki wyłączenia trybu trenera](../assets/trainer-take-back-disable-trainer.png)

Skonfiguruj przełącznik logiczny z funkcją **OR** (lub). Ma zadziałać po poruszeniu drążkiem lotek lub steru wysokości albo po wyłączeniu przełącznika trenera, czyli przestawieniu SD z położenia dolnego.

### Krok 4. Ustaw podtrzymanie funkcji trenera {: #step-4-configure-the-trainer-function-enable-sticky-logic-switch }

![Przełącznik TrainerActive z ustawionym podtrzymaniem](../assets/trainer-take-back-trainer-active.png)

Skonfiguruj przełącznik logiczny z funkcją **Podtrzymanie**. Dolne położenie SD ma go włączać, a wykrycie ruchu drążka lub przestawienie SD z dolnego położenia ma go resetować.

Użyj przełącznika logicznego **TrainerActive** do sterowania funkcją trenera.

Możesz też dodać funkcje specjalne **Odtwórz plik**, które odtworzą komunikat o włączeniu i wyłączeniu trenera.

## 12. Jak znaleźć aktualny bootloader lub inny komponent aparatury {: #12-how-to-find-the-latest-bootloader-or-other-component-for-your-radio }

1. Pobierz plik components.json z najnowszego wydania.
2. Otwórz go w edytorze tekstu, np. Visual Studio Code lub Notatniku.
3. Znajdź wpis dotyczący Twojej aparatury, np. X20.

~~~json
{
  "targets": ["X20", "X20S", "X18", "X18S", "XE", "XE-S", "X20 Pro"],
  "components": [
    {
      "name": "bootloader",
      "version": "1.4.15"
    },
    {
      "name": "firmware",
      "version": "1.6.1"
    },
    {
      "name": "audio",
      "version": "1.6.1"
    },
    {
      "name": "system_files",
      "version": "1.6.1"
    }
  ]
}
~~~

To przykład z okresu powstawania instrukcji. Sprawdź dane w najnowszym wydaniu.

4. W powyższym przykładzie wersja bootloadera dla X20 to 1.4.15.

## 13. Jak skonfigurować sekwencer klap podwozia i chowanego podwozia {: #13-how-to-configure-a-gear-door-and-landing-gear-sequencer }

Miks **Sekwencer** steruje kilkoma kanałami w przód i wstecz według ustawionych czasów i krzywych. Pozwala w ten sposób zaprogramować np. kolejność ruchu chowanego podwozia i jego klap. Dostępne ustawienia umożliwiają dobranie przebiegu sekwencji do modelu.

Przed rozpoczęciem zaplanuj działanie sekwencera. Możesz zmierzyć stoperem czas ruchu podwozia i klap. Jeśli klapy mają otwierać się i zamykać jak w pełnowymiarowym samolocie, zaplanuj płynny ruch zamiast natychmiastowego przejścia. Jeśli mechanizm podwozia wymaga tylko sygnału przełączenia, ustaw w krzywej przebieg skokowy.

### Krok 1. Skonfiguruj kanały klap podwozia i chowanego podwozia {: #step-1-configure-the-gear-door-and-retracts-channels }

Najpierw przypisz kanały do klap podwozia i mechanizmu podwozia. Przy przypisywaniu wyjść sekwencera kanały będą już nazwane.

![Kanał 7 do sterowania klapami podwozia](../assets/how-to-seq-gear-ch7.png)

W przykładzie kanał 7 steruje klapami podwozia.

![Kanał 8 do sterowania mechanizmem podwozia](../assets/how-to-seq-gear-ch8.png)

Kanał 8 steruje chowanym podwoziem.

### Krok 2. Dodaj miks Sekwencer {: #step-2-add-a-sequencer-mix }

![Sekwencer w bibliotece mikserów](../assets/model-mixes-library-seq.png)

- Na głównym ekranie **Mikser** dotknij **+** obok nagłówków kolumn, aby dodać miks.
- Wybierz **Sekwencer** i dodaj go za ostatnim miksem.

### Krok 3. Skonfiguruj sekwencer {: #step-3-configure-the-sequencer }

![Ustawienia sekwencera podwozia](../assets/how-to-seq-gear-name.png)

#### Nazwa {: #name }

W przykładzie miks ma nazwę **Sekw. podw.**.

##### Warunek aktywacji {: #active-condition }

Domyślna wartość to **Zawsze włączony**. Jako warunek możesz wybrać położenie przełącznika lub przycisku, przełącznik funkcyjny, fazę lotu, przełącznik logiczny, zdarzenie systemowe, np. odcięcie lub blokadę gazu, albo położenie trymera.

##### Fazy lotu {: #flight-modes }

Jeśli skonfigurowano fazy lotu, pojawia się dodatkowe ustawienie. Dotknij **Edytuj** i zaznacz fazy, w których miks ma działać.

##### Tryb pętli {: #loop-mode }

Pozostaw tryb pętli wyłączony.

##### Warunek pracy w przód {: #forward-condition }

W przykładzie sekwencję w przód uruchamia dolne położenie przełącznika SF.

##### Warunek pracy wstecz {: #backward-condition }

Sekwencję wstecz uruchamia górne położenie przełącznika SF.

##### Warunek wstrzymania {: #pause-condition }

Pozostaw domyślny, wyłączony warunek wstrzymania.

##### Czas pracy w przód {: #forward-duration }

Ustaw czas pracy w przód na 6 sekund. Podział czasu opisano poniżej przy konfiguracji krzywych.

##### Czas pracy wstecz {: #backward-duration }

Ustaw czas pracy wstecz również na 6 sekund. Podział czasu opisano poniżej przy konfiguracji krzywych.

##### Wyjścia {: #outputs }

![Przypisanie dwóch wyjść sekwencera](../assets/how-to-seq-gear-op1-menu-button.png)

Wyjście 1 przypisz do KN7 (klapy podwozia), a wyjście 2 do KN8 (chowane podwozie).

##### Menu wyjścia 1 {: #output1-menu }

Dotknij trzech kropek, aby otworzyć menu krzywej.

##### Opcje krzywej {: #curve-options }

![Menu krzywej wyjścia klap podwozia](../assets/how-to-seq-gear-op1-edit-fwd-curve.png)

##### Edycja krzywej {: #edit-curve }

![Krzywa otwierania i zamykania klap podwozia](../assets/how-to-seq-gear-op1-fwd-curve.png)

Domyślnie krzywa ma pięć punktów, maksymalnie może ich mieć 21. Możesz ustawiać współrzędne X i Y.

Między punktami 1 i 2 krzywa klap podwozia rośnie od −100% do +100% w ciągu 1,5 sekundy, dzięki czemu klapy otwierają się płynnie. W punkcie 2 można uruchomić podwozie. Mechanizm w tym przykładzie potrzebuje 2 sekund, więc do punktu 4 zostaje jeszcze 1 sekunda zapasu. Między punktami 4 i 5 krzywa spada od +100% do −100%, zamykając klapy w 1,5 sekundy. Całość trwa 6 sekund.

Taki rozkład czasu pozwala wykorzystać tę samą krzywą klap podwozia w obu kierunkach.

##### Menu wyjścia 2 {: #output2-menu }

![Przycisk menu krzywej mechanizmu podwozia](../assets/how-to-seq-gear-op2-menu-button.png)

Dotknij trzech kropek, aby otworzyć menu krzywej.

##### Opcje krzywej {: #curve-options_1 }

![Menu krzywej wyjścia chowanego podwozia](../assets/how-to-seq-gear-op2-edit-fwd-curve.png)

##### Edycja krzywej w przód {: #edit-forward-curve }

![Krzywa wysuwania podwozia](../assets/how-to-seq-gear-op2-fwd-curve.png)

Domyślnie krzywa ma pięć punktów, maksymalnie może ich mieć 21. Możesz ustawiać współrzędne X i Y.

Krzywa podwozia powinna mieć skok, ponieważ mechanizm z przykładu oczekuje sygnału przełączenia. Aby uzyskać skok, ustaw dla punktu 3 tę samą współrzędną X co dla punktu 2.

##### Dodaj krzywą wstecz {: #add-a-backward-curve }

![Polecenie dodawania krzywej wstecz](../assets/how-to-seq-gear-op2-add-bkwd-curve.png)

W menu krzywej wyjścia 2 wybierz **Dodaj krzywą powrotu**.

##### Edycja krzywej wstecz {: #edit-backward-curve }

![Krzywa chowania podwozia](../assets/how-to-seq-gear-op2-bkwd-curve.png)

Ekran edycji krzywej wstecz pokazuje strzałkę kierunku ułatwiającą odróżnienie obu krzywych.

W krzywej wstecz skok ustawiono przy punkcie 4. Dzięki temu podwozie zaczyna się chować, gdy klapy są już otwarte.
