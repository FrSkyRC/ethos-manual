# Fazy lotu

![Kafelek Fazy lotu w menu Model](../assets/model-icon-fm.png)

Fazy lotu pozwalają przełącznikiem dobierać zestaw ustawień do zadania lub sposobu lotu. W szybowcu możesz przygotować fazy do startu, przelotu, szybkiego lotu i krążenia w termice. W samolocie z napędem przydają się fazy do precyzyjnego lotu, startu i lądowania z częściowo lub całkowicie wysuniętymi klapami. W śmigłowcu możesz użyć fazy **Normal** do rozkręcenia wirnika, startu i lądowania, **Idle Up 1** do akrobacji i np. **Idle Up 2** do lotu 3D.

Dzięki fazom lotu rzadziej trzeba osobno przełączać funkcje i przestawiać trymy podczas lotu.

Każda faza może korzystać z niezależnych trymów, a jej stan może sterować zmiennymi i miksami. Przykłady znajdziesz we [wprowadzeniu do faz lotu](../programming-tutorials/basic-fixed-wing-airplane-example.md).

![Lista faz lotu z fazą domyślną](../assets/model-fm.png)

Początkowo model ma tylko domyślną fazę **FL0**. Dotknij przycisku [+], aby dodać fazę lotu. Model może mieć do 20 faz łącznie z domyślną.

![Ustawienia nazwy, warunku i przejść fazy lotu](../assets/model-fm-form.png)

## Nazwa {: #name }

W tym polu możesz nadać fazie nazwę.

## Warunek aktyw. {: #active-condition }

Domyślnie nowa faza nie ma warunku aktywacji. Pole pokazuje **---**. Do aktywowania fazy możesz użyć położenia przełącznika lub przycisku, przełącznika funkcyjnego lub logicznego, zdarzenia systemowego, takiego jak odcięcie lub blokada gazu, albo położenia trymera.

Domyślna faza nie ma pola **Warunek aktyw.**, ponieważ działa zawsze, gdy żadna inna faza nie jest aktywna. Jeśli warunki są spełnione dla kilku faz, zostanie wybrana pierwsza z nich na liście. W każdej chwili może działać tylko jedna faza.

Aktywna faza jest wyróżniona pogrubieniem.

## Przejście aktywacji i dezaktywacji {: #fade-in-out }

Ustaw czasy płynnego przejścia przy włączaniu i wyłączaniu fazy. W przykładzie oba czasy wynoszą jedną sekundę. Przejścia wpływają tylko na miksy zależne od fazy lotu.

![Lista skonfigurowanych faz lotu](../assets/model-fm-0to3.png)

Utworzone fazy można wybierać w ustawieniach miksów. Nadawaj im nazwy opisujące zastosowanie, np. Przelot, Prędkość, Termika, Normalna, Start lub Lądowanie.

Po dodaniu fazy sprawdź działanie wszystkich miksów korzystających z faz lotu. Nowa faza jest domyślnie uwzględniana w każdym takim miksie. Ma to znaczenie np. wtedy, gdy miks blokuje kanał tylko w określonej fazie.

## Zarządzanie fazami lotu {: #flight-mode-management }

![Menu zarządzania fazą lotu](../assets/model-fm-move-select.png)

Dotknij fazy, aby otworzyć menu edycji, przenoszenia, klonowania lub usuwania. Nowe fazy dodasz przyciskiem [+] w nagłówku.

Klon dziedziczy po fazie źródłowej ustawienia jej użycia w miksach. Gdy klon jest aktywny, te same miksy działają tak samo jak w fazie źródłowej. Umieść klon na końcu listy, aby nie zmienić pierwszeństwa dotychczasowych faz.

![Faza gotowa do przeniesienia na liście](../assets/model-fm-move.png)

Użyj opcji **Przenieś**, aby zmienić priorytet fazy. Im wyżej faza jest na liście, tym wyższy ma priorytet. Aparatura aktywuje pierwszą fazę, której warunek jest spełniony.
