# Informacje {: #info }

![Menu System z zaznaczoną pozycją Informacje](../assets/system-icon-info.png)

Na ekranie **Informacje** można sprawdzić oprogramowanie aparatury, typ zespołów drążków, wersję oprogramowania wewnętrznego modułu RF oraz dane oprogramowania odbiorników ACCESS, TD lub TW i modułu zewnętrznego.

## X18 i X20 {: #x18-and-x20 }

![Ekran Informacje w aparaturze X20](../assets/system-info.png)

### Numer seryjny {: #serial-number }

Numer seryjny aparatury.

### Firmware {: #firmware }

Oprogramowanie ETHOS i typ aparatury, np. X20.

### Wersja firmware {: #firmware-version }

Bieżąca wersja i wariant oprogramowania, np. FCC, LBT lub FLEX.

### Data {: #date }

Data i godzina kompilacji oprogramowania.

### Dostępna pamięć RAM {: #ram-available }

Wskazuje ilość dostępnej pamięci RAM. Przydaje się podczas sprawdzania skryptów Lua, które działają nieprawidłowo. Wartość jest również dostępna jako wartość systemowa, więc można ją wyświetlić np. w widżecie.

### Drążki {: #sticks }

Wersja zamontowanych czujników Halla w zespołach drążków. Symbol ADC oznacza wejście analogowe.

### Moduł wew. {: #internal-module }

Informacje o wewnętrznym module RF, w tym wersje sprzętu i oprogramowania.

### Odbiornik {: #receiver }

![Informacje o odbiorniku i łącznym czasie pracy aparatury](../assets/system-info-radio-runtime.png)

Informacje o powiązanych odbiornikach pojawiają się poniżej danych modułu wewnętrznego. Jeśli odbiornik zapasowy powiązano z tą samą pozycją co główny, aparatura pokazuje ich dane na przemian. W przykładzie powyżej pod pozycją odbiornika 1 widać Archer SR10 Pro i zapasowy R9MM-OTA.

### Czas pracy radia {: #radio-runtime }

Licznik zlicza całkowity czas pracy nadajnika. Przycisk **Reset** pozwala go wyzerować.

### Błędy {: #errors }

![Lista błędów ETHOS](../assets/Pictures/system_info_errors.png)

Gdy ETHOS wykryje błąd, na górnej belce widoku głównego pojawi się czerwony trójkąt. Szczegóły są dostępne w panelu **Błędy**.

Możliwe przyczyny opisano poniżej.

#### Błędy skryptów Lua {: #lua-script-errors }

Problemy ze skryptami Lua powodują wyświetlenie komunikatów o błędach.

#### Błąd kopii zapasowej w RAM {: #ram-backup-error }

Model może być tak duży, że nie zmieści się w pamięci przeznaczonej na kopię zapasową. W ETHOS zwiększono obszar RAM przeznaczony na kopię modelu z 4 KB do 32 KB, więc obecnie przekroczenie limitu jest mało prawdopodobne. To poważny błąd. W trybie awaryjnym model będzie wtedy wczytywany wolniej z karty SD zamiast z kopii zapasowej w pamięci RAM.

#### Błędy zapisu dziennika {: #write-log-errors }

Jeśli funkcja specjalna zapisywania dzienników napotka problem, aparatura zgłosi błąd zapisu. Prawdopodobną przyczyną jest błąd karty SD.

#### Uruchomienie nocnej kompilacji firmware {: #running-a-nightly-firmware-build }

Po zainstalowaniu nocnej kompilacji ikona ostrzega, że ta wersja oprogramowania nie jest przeznaczona do latania.

Przycisk **Reset** pozwala skasować błędy, np. podczas debugowania skryptów Lua.

### Moduł zew. {: #external-module }

Informacje o zamontowanym zewnętrznym module RF FrSky. W przypadku protokołu ACCESS obejmują wersje sprzętu i oprogramowania.

Informacje o modułach wieloprotokołowych nie są wyświetlane.

### Przywróć ustawienia fabryczne {: #reset-factory-settings }

![Opcja Przywróć ustawienia fabryczne](../assets/system-info-factory-reset.png)

Opcja przywraca ustawienia fabryczne aparatury. Cała operacja odbywa się w aparaturze i nie wymaga połączenia USB z komputerem.

![Potwierdzenie przywrócenia ustawień fabrycznych](../assets/system-info-factory-reset-confirm.png)

Po potwierdzeniu aparatura usuwa wszystkie modele, dzienniki, zrzuty ekranu, dokumenty, skrypty, bitmapy i ustawienia aparatury.

![Pasek postępu podczas usuwania danych](../assets/Pictures/system_info_factory_reset_progress.png)

Podczas usuwania danych aparatura pokazuje pasek postępu. Po zakończeniu odmontuje wszystkie dyski i uruchomi się ponownie.

## X20 Pro/R/RS {: #x20-prorrs }

![Ekran Informacje w X20 Pro](../assets/system-info-x20pro.png)

W X20 Pro/R/RS ekran wyświetla podobne informacje.
