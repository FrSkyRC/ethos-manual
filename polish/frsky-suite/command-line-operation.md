# Obsługa z wiersza poleceń {: #command-line-operation }

FrSky Suite można uruchomić z poziomu terminala.

| Opcja | Działanie |
| --- | --- |
| --help | Wyświetla pomoc wiersza poleceń FrSky Suite. |
| --version | Wyświetla wersję zainstalowanego FrSky Suite. |
| --list-radios | Wyświetla listę obsługiwanych aparatur FrSky. |
| --radio-components<br>--radio {RADIO}<br>--radio auto | Wyświetla listę komponentów i ich ścieżki. Jeśli do komputera podłączono kilka aparatur, wskaż jedną przy użyciu --radio {RADIO}. W pozostałych przypadkach możesz pominąć opcję --radio lub użyć --radio auto, aby wykryć aparaturę automatycznie. |
| --get-path {COMPONENT} | Wyświetla ścieżkę podanego komponentu. Dostępne komponenty to BITMAPS, SCRIPTS, SCREENSHOTS, AUDIO i I18N. |
| --serial start&#124;stop | Włącza lub wyłącza debugowanie przez port szeregowy. |

FrSky Suite uruchomi się dopiero po rozpoznaniu polecenia.
