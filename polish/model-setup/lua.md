# Lua

![Kafelek Lua w menu Model](../assets/model-icon-lua.png)

Menu **Lua** pojawia się po zainstalowaniu skryptu źródła lub zadania Lua w folderze `scripts` na karcie SD albo w pamięci eMMC.

Skrypt Lua może utworzyć własne źródło, np. czujnik, lub uruchomić zadanie wykonujące określone działanie, np. zapis danych do pliku po locie.

Zainstalowane źródła i zadania są dostępne we wszystkich modelach. W menu **Lua** możesz włączać i konfigurować wybrane skrypty źródeł i zadań dla bieżącego modelu.

Przykłady z repozytorium ETHOS-Feedback-Community znajdziesz w folderach `lua/examples/task` i `lua/examples/source`.

![Zadania i źródła Lua dostępne w bieżącym modelu](../assets/model-lua-config.png)

## Zadania Lua {: #lua-tasks }

Poniższe opcje dotyczą każdego zadania.

### Włączanie zadania {: #task-enable }

Lista pokazuje wszystkie dostępne zadania. Każde z nich możesz włączyć dla bieżącego modelu.

### Konfiguracja zadania {: #task-configuration }

Po włączeniu zadania ETHOS pokazuje powiązany z nim formularz konfiguracji, jeśli skrypt go udostępnia. Funkcje odczytu i zapisu skryptu pozwalają zachować ustawienia dla danego modelu.

W pokazanym przykładzie dla każdego modelu korzystającego z zadania można ustawić własny **Zakres**.

## Źródła Lua {: #lua-sources }

Poniższe opcje dotyczą każdego źródła.

### Włączanie źródła {: #source-enable }

Lista pokazuje wszystkie dostępne źródła. Każde z nich możesz włączyć dla bieżącego modelu.

### Konfiguracja źródła {: #source-configuration }

Po włączeniu źródła ETHOS pokazuje powiązany z nim formularz konfiguracji, jeśli skrypt go udostępnia. Formularz może zawierać np. pole **Zakres**, tak jak w przykładzie zadania. Funkcje odczytu i zapisu skryptu pozwalają zachować ustawienia.

## Funkcje skryptów Lua {: #lua-script-functions }

Do rejestracji źródeł i zadań służą następujące funkcje.

- `system.registerSource()`
- `system.registerTask()`

Szczegóły znajdziesz w [dokumentacji ETHOS Lua](https://ethos-lua-doc.frsky-rc.com/).

## Instalacja {: #installation }

Skrypty źródeł i zadań Lua umieść w folderze `scripts` na karcie SD albo w pamięci eMMC. Zobacz opis folderu [scripts/](../system-setup/file-manager.md#scripts) w rozdziale **Pliki**.

