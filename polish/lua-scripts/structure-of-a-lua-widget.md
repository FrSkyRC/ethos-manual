# Budowa widżetu Lua

Skrypty Lua, w tym widżety, korzystają z funkcji obsługi. Mogą one przetwarzać dane w tle, rysować na ekranie, konfigurować widżet, odczytywać i zapisywać ustawienia oraz obsługiwać zdarzenia.

## init (funkcja) {: #initfunction }

Funkcja `init()` rejestruje widżet podczas uruchamiania aparatury. Wywołuje `system.registerWidget()`, w którym deklaruje widżet i wskazuje pozostałe funkcje obsługi.

~~~lua
local function init()
    system.registerWidget({
        key = "unique",
        name = "Example",
        create = create,
        configure = configure,
        wakeup = wakeup,
        paint = paint,
        read = read,
        write = write,
    })
end
~~~

Pole `key` jest unikalnym identyfikatorem widżetu. Wskazane funkcje są wywoływane na kolejnych etapach jego działania.

## Metoda system.registerWidget() {: #systemregisterwidget-method }

Do `system.registerWidget()` można przekazać poniższe parametry.

### key (ciąg znaków) {: #key-string }

Unikalny identyfikator o długości do siedmiu znaków.

### name (ciąg znaków lub funkcja) {: #name-string-or-function }

Nazwę możesz podać jako ciąg znaków lub jako funkcję bez argumentów, która zwraca nazwę. Funkcja może np. dobierać nazwę do języka interfejsu.

### create (funkcja) {: #create-function }

ETHOS wywołuje ją podczas tworzenia widżetu. Funkcja nie przyjmuje argumentów i zwraca tabelę widżetu, którą otrzymują pozostałe funkcje. Zainicjuj w niej zmienne i zapisz stan widżetu w zwracanej tabeli.

### destroy (funkcja opcjonalna) {: #destroy-function-optional }

ETHOS wywołuje ją przy usuwaniu widżetu.

### configure (funkcja) {: #configure-function }

ETHOS wywołuje ją po otwarciu ustawień widżetu. Jej jedynym argumentem jest tabela zwrócona przez `create()`. Funkcja niczego nie zwraca. Możesz w niej zdefiniować formularz i za jego pomocą zmieniać wartości w tabeli widżetu.

### build (funkcja opcjonalna) {: #build-function-optional }

ETHOS wywołuje ją, gdy tworzy widżet w układzie ekranu głównego, po jego utworzeniu lub skonfigurowaniu oraz po każdej zmianie układu.

### wakeup (funkcja) {: #wakeup-function }

ETHOS wywołuje ją w każdym obiegu pętli, co 50 ms. Jedynym argumentem jest tabela widżetu. Funkcja niczego nie zwraca.

W `wakeup()` sprawdź, czy coś się zmieniło. Gdy widżet wymaga odświeżenia, wywołaj `lcd.invalidate()`, aby ETHOS uruchomił `paint()`. Zadbaj, aby `wakeup()` działała szybko i ograniczała pracę do potrzebnych aktualizacji.

### event (funkcja) {: #event-function }

ETHOS wywołuje ją po odebraniu zdarzenia. W tej funkcji możesz obsługiwać zdarzenia w widżecie.

### paint (funkcja) {: #paint-function }

Rysuje widżet. Jej jedynym argumentem jest tabela widżetu. Funkcja niczego nie zwraca. ETHOS wywołuje ją po zgłoszeniu odświeżenia przez `lcd.invalidate()`. Rysowanie może być kosztowne, dlatego odświeżaj widżet po zmianie jego zawartości.

### menu (funkcja opcjonalna) {: #menu-function-optional }

ETHOS wywołuje ją podczas tworzenia menu kontekstowego. Zwróć tabelę par {nazwa, funkcja}, aby dodać do menu własne pozycje.

### read (funkcja) {: #read-function }

Opcjonalna funkcja odczytu danych. Skrypt decyduje, jakie dane odczytuje z pamięci trwałej.

### write (funkcja) {: #write-function }

Opcjonalna funkcja zapisu danych. Skrypt decyduje, jakie dane zapisuje w pamięci trwałej.

### persistent (wartość logiczna, opcjonalna) {: #persistent-boolean-optional }

Opcja zachowywania danych widżetu.

### title (wartość logiczna, opcjonalna) {: #title-boolean-optional }

Wymusza wyświetlanie lub ukrycie tytułu widżetu.

Skrypty Lua umieść w folderze `scripts/` na karcie SD albo w pamięci eMMC. Najwygodniej przechowywać poszczególne skrypty w osobnych podfolderach.

Więcej informacji znajdziesz w wątku „FrSky ETHOS Lua Script Programming” na forum RCGroups oraz w [opisie system.registerWidget()](https://ethos-lua-doc.frsky-rc.com/api/system/registerWidget/).
