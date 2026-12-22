# Drążki {: #sticks }

![Menu System z zaznaczoną pozycją Drążki](../assets/system-icon-sticks.png)

![Ustawienia drążków w trybie 1](../assets/system-sticks.png)

Wybierz odpowiadający Ci **Tryb drążków**. W trybie 1 prawy drążek steruje gazem i lotkami, a lewy sterem wysokości i sterem kierunku. W trybie 2 lewy drążek steruje gazem i sterem kierunku, a prawy lotkami i sterem wysokości.

Domyślne nazwy funkcji drążków wynikają ze standardowego przypisania w wybranym trybie. Możesz je zmienić.

## Kolejność kanałów {: #channel-order }

![Lista ustawień kolejności kanałów](../assets/system-sticks-rx-order.png)

Opcja **Kolejność kanałów** określa, w jakiej kolejności kreator przypisuje cztery wejścia drążków do kanałów miksera podczas tworzenia modelu. Domyślna kolejność to **LWGK**[^aetr]. Jeśli model ma więcej niż jedną powierzchnię sterową danego typu, odpowiadające im kanały zostaną zgrupowane, o ile nie włączono opcji zachowania kolejności kanałów 1–4. Na przykład przy dwóch lotkach kolejność to **LLWGK**.

## Zachowaj kolejność kanałów 1-4 {: #first-four-channels-fixed }

![Włączona opcja Zachowaj kolejność kanałów 1-4](../assets/system-sticks-4ch-fixed.png)

Po włączeniu tej opcji kanały tej samej funkcji nie są grupowane wśród pierwszych czterech kanałów. Przy kolejności **LWGK** kreator utworzy model odpowiedni dla odbiorników SRx ze stabilizacją. Na przykład dla modelu z dwiema lotkami, jednym sterem wysokości, jednym silnikiem, jednym sterem kierunku i dwiema klapami kolejność będzie następująca: **LWGKLFF**, gdzie **F** oznacza klapę. Przy wyłączonej opcji kolejność będzie następująca: **LLWGKFF**.

[^aetr]: W angielskim interfejsie kolejność LWGK jest oznaczona jako AETR (*Aileron, Elevator, Throttle, Rudder*).
