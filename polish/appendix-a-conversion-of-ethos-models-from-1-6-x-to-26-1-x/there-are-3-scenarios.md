# Trzy przypadki konwersji {: #there-are-3-scenarios }

- Gdy istniejący model korzysta z domyślnej kolejności ETHOS 1.6.x, liczonej od prawej strony, ETHOS przestawi wyjścia miksu lotek tak, aby różnicowanie nadal działało prawidłowo. Przypisania na ekranie **Kanały** zostaną zachowane. Model będzie działał bez zmiany okablowania. Zobacz [przypadek A](#a-models-with-default-channel-usage-ie-ch1-is-ail-right).
- Gdy kolejność kanałów istniejącego modelu została już zamieniona na liczoną od lewej, ETHOS przestawi wyjścia miksu lotek tak, aby zachować działanie różnicowania. Na ekranie **Kanały** przypisania są już liczone od lewej, więc model będzie działał prawidłowo. Zobacz [przypadek B](#b-models-with-opposite-channel-usage-ie-ch1-is-used-as-ail-left-by-swapping-mix-output-channels).
- Gdy w istniejącym modelu odwrócono miks lotek i zmieniono nazwy kanałów wyjściowych, model po aktualizacji będzie działał, ale nazwy kanałów będą niespójne. ETHOS nie uwzględnia zmienionych nazw i zakłada kolejność liczoną od prawej. Sposób usunięcia rozbieżności opisano w [przypadku C](#c-models-with-opposite-channel-usage-ie-ch1-is-used-as-ail-left-by-inverting-the-mix-and-renaming-the-output-channels).

## A. Ustawienie domyślne z prawą lotką na KN1 {: #a-models-with-default-channel-usage-ie-ch1-is-ail-right }

Domyślnie w ETHOS 1.6.x kanał 1 obsługuje prawą lotkę.

![Kanały 1 i 5 w mikserze lotek przed konwersją](../assets/Pictures/appendix_conv_a_mix_before.png)

1. Przed konwersją ekran **Mikser** w ETHOS 1.6.x pokazuje lotki na kanałach 1 i 5.

![Przypisania wyjść przed konwersją](../assets/Pictures/appendix_conv_a_outputs_before.png)

2. Przed konwersją wyjście 1 miksu lotek prowadzi do KN1 (Aileron1), czyli prawej lotki, a wyjście 2 do KN5 (Aileron2), czyli lewej lotki. Na potrzeby przykładów na ekranie **Wyjścia** zmieniono nazwy KN1 na Aileron1R i KN5 na Aileron2L, aby strony były czytelne. Drążek lotek jest wychylony w prawo.

W modelu do KN1 podłączono serwo prawej lotki.

![Wyjścia kanałów 1 i 5 przed konwersją](../assets/Pictures/appendix_conv_a_channels_before.png)

3. Przed konwersją ekran **Wyjścia** pokazuje KN1 (Aileron1R), czyli prawą lotkę, oraz KN5 (Aileron2L), czyli lewą lotkę. Drążek lotek jest wychylony w prawo.

![Kolejność 5, 1 w mikserze po konwersji](../assets/Pictures/appendix_conv_a_mix_after.png)

4. Po konwersji do 26.1.x ekran **Mikser** pokazuje lotki w kolejności 5, 1.

Czerwony trójkąt na zrzutach z symulatora sygnalizuje [błąd skryptu](../system-setup/info.md#errors) Okulary.

![Wyjście lewe na KN5, a prawe na KN1](../assets/Pictures/appendix_conv_a_outputs_after.png)

5. Po konwersji **Wyjście Lewo** miksu lotek prowadzi do KN5 (Aileron2L), czyli lewej lotki. **Wyjście Prawo** prowadzi do KN1 (Aileron1R), czyli prawej lotki.

Drążek lotek jest wychylony w prawo. Przy różnicowaniu +50% wartość miksera na KN1 (Aileron1R) wynosi +100%, a na KN5 (Aileron2L) −50%.

Podczas konwersji ETHOS zmienił kolejność wyjść miksu i zachował ich powiązania z kanałami.

![Kanały zachowane po konwersji](../assets/Pictures/appendix_conv_a_channels_after.png)

6. Po konwersji ekran **Kanały** nadal pokazuje prawą lotkę na KN1 (Aileron1R), a lewą na KN5 (Aileron2L), tak jak w kroku 3. Drążek lotek jest wychylony w prawo.

KN1 nadal steruje podłączonym do niego serwem prawej lotki. Konwersja przebiegła prawidłowo. Okablowanie modelu nie wymaga zmian.

## B. Lewa lotka na KN1 po zamianie kanałów {: #b-models-with-opposite-channel-usage-ie-ch1-is-used-as-ail-left-by-swapping-mix-output-channels }

Domyślnie w ETHOS 1.6.x kanał 1 obsługuje prawą lotkę. Część użytkowników zmieniła przypisania tak, aby do KN1 podłączyć lewą lotkę. Można to zrobić poleceniem **Zamień kanały** na ekranie **Wyjścia**, obecnie **Kanały**.

![Mikser lotek z zamienionymi kanałami przed konwersją](../assets/Pictures/appendix_conv_b_mix_before.png)

1. Przed konwersją w modelu zamieniono kanały lotek na ekranie **Wyjścia**. KN1 obsługuje lewą lotkę, a KN5 prawą. Ekran **Mikser** pokazuje lotki w kolejności 5, 1.

![Prawa lotka na KN5, lewa na KN1 przed konwersją](../assets/Pictures/appendix_conv_b_outputs_before.png)

2. Przed konwersją wyjście 1 miksu lotek prowadzi do KN5 (Aileron1R), czyli prawej lotki, a wyjście 2 do KN1 (Aileron2L), czyli lewej lotki. Na ekranie **Wyjścia** zmieniono nazwy KN5 na Aileron1R, a KN1 na Aileron2L, aby strony były czytelne. Drążek lotek jest wychylony w prawo.

![Widok kanałów przed konwersją po zamianie lotek](../assets/Pictures/appendix_conv_b_channels_before.png)

3. Przed konwersją ekran **Wyjścia** pokazuje lewą lotkę na KN1 (Aileron2L), a prawą na KN5 (Aileron1R). Drążek lotek jest wychylony w prawo.

![Kolejność 1, 5 w mikserze po konwersji](../assets/Pictures/appendix_conv_b_mix_after.png)

4. Po konwersji do 26.1.x ekran **Mikser** pokazuje lotki w kolejności 1, 5.

![Przypisania wyjść lotek i różnicowanie po konwersji](../assets/Pictures/appendix_conv_b_outputs_after.png)

5. Po konwersji **Wyjście Lewo** nadal prowadzi do KN1 (Aileron2L), a **Wyjście Prawo** do KN5 (Aileron1R). Zmieniono kolejność wyjść w miksie, aby zachować prawidłowe działanie różnicowania lotek.

Przy różnicowaniu +50% wartość miksera na KN5 (Aileron1R) wynosi +100%, a na KN1 (Aileron2L) −50%.

![Kanały lewej i prawej lotki zachowane po konwersji](../assets/Pictures/appendix_conv_b_channels_after.png)

6. Po konwersji ekran **Kanały** nadal pokazuje lewą lotkę na KN1 (Aileron2L), a prawą na KN5 (Aileron1R), tak jak w kroku 3. Drążek lotek jest wychylony w prawo.

## C. Lewa lotka na KN1 po odwróceniu miksu i zmianie nazw kanałów {: #c-models-with-opposite-channel-usage-ie-ch1-is-used-as-ail-left-by-inverting-the-mix-and-renaming-the-output-channels }

Domyślnie w ETHOS 1.6.x kanał 1 obsługuje prawą lotkę. Niektórzy użytkownicy przypisali do niego lewą lotkę za pomocą ujemnej wartości **Waga** w miksie lotek. Taki model wymagał również ujemnego różnicowania.

Konwersja nie uwzględnia nazw wprowadzonych przez użytkownika, więc ETHOS nadal uznaje kanał 1 za wyjście prawej lotki.

Model po konwersji do 26.1.x będzie działał prawidłowo. Warto jednak usunąć rozbieżności w nazwach opisane poniżej.

![Kanały lotek w mikserze przed konwersją odwróconego miksu](../assets/Pictures/appendix_conv_c_mix_before.png)

1. Przed konwersją ekran **Mikser** w ETHOS 1.6.x pokazuje lotki na kanałach 1 i 5.

![Ujemna waga i różnicowanie przed konwersją](../assets/Pictures/appendix_conv_c_negative_diff.png)

2. Przed konwersją miks lotek odwrócono przez zmianę wagi na ujemną. Na ujemne zmieniono także różnicowanie. Wyjście 1 prowadzi do KN1 (Aileron1L). Na ekranie **Wyjścia** kanałowi KN1 nadano nazwę Aileron1L, a KN5 nazwę Aileron2R. Drążek lotek jest wychylony w prawo.

![Wyjścia lewej i prawej lotki przed konwersją](../assets/Pictures/appendix_conv_c_outputs_before.png)

3. Przed konwersją **Wyjścia** pokazują lewą lotkę na KN1 (Aileron1L), a prawą na KN5 (Aileron2R). Drążek lotek jest wychylony w prawo.

![Kolejność 5, 1 w mikserze po konwersji odwróconego miksu](../assets/Pictures/appendix_conv_scenario_c_converted_mixes.png)

4. W pokazanym modelu, po konwersji w ETHOS 26.1.0, ekran **Mikser** pokazuje lotki w kolejności 5, 1.

![Niezgodność nazw wyjść i kanałów po konwersji](../assets/Pictures/appendix_conv_c_channel_mismatch.png)

5. Po konwersji ETHOS umieścił kanał, który uznał za prawą lotkę, w polu **Wyjście Prawo**. Pole to wskazuje więc KN1 (Aileron1L), a **Wyjście Lewo** wskazuje KN5 (Aileron2R). W modelu do KN1 jest podłączona lewa lotka.

Przy drążku wychylonym w prawo **Wyjście Prawo** pokazuje −50%, a **Wyjście Lewo** około +100%. Wskazania są przypisane do przeciwnych nazw stron.

Aby to poprawić, cofnij odwrócenie miksu wykonane w ETHOS 1.6.x.

![Miks po przywróceniu dodatniej wagi i różnicowania oraz zamianie kanałów](../assets/Pictures/appendix_conv_c_mix_corrected.png)

6. Zmień wagę i różnicowanie na wartości dodatnie. Następnie w menu **Kanały** użyj polecenia **Zamień kanały**, aby zamienić KN1 i KN5.

Przy drążku wychylonym w prawo **Wyjście Prawo** pokazuje teraz +100%, a **Wyjście Lewo** −50%.

Pozostaje zmienić nazwy kanałów wyjściowych.

![Nazwy kanałów po usunięciu rozbieżności](../assets/Pictures/appendix_conv_c_channel_names.png)

7. Na ekranie **Kanały** zmień nazwę KN1 na AileronL, a KN5 na AileronR.

Przy drążku wychylonym w prawo możesz sprawdzić, czy wyjścia lewej i prawej lotki są poprawne.

![Sprawdzone wyjście lewe i prawe w miksie lotek](../assets/Pictures/appendix_conv_c_outputs_corrected.png)

8. Wróć do miksu lotek i sprawdź oba wyjścia.

Po zmianach model stosuje konwencję ETHOS 26.1.x. Kanały są liczone od lewej strony, na przemian z zewnątrz do środka, a nazwy odpowiadają wyjściom. Okablowanie modelu pozostaje bez zmian.
