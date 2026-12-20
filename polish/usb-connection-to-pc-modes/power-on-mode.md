# Przy włączonej aparaturze {: #power-on-mode }

- Jeśli podłączysz włączoną aparaturę do komputera przewodem USB do transmisji danych, pojawi się okno wyboru trybu.

![Okno Tryb USB z opcjami Joystick, Ethos Suite i Serial](../assets/usbmenu.png)

- W trybie **Joystick** możesz skonfigurować aparaturę do sterowania symulatorami modeli RC.
- Po wybraniu opcji **Ethos Suite** aparatura przejdzie w tryb ETHOS, w którym komunikuje się z Ethos Suite. Zobacz [Tryb ETHOS](../frsky-suite/overview.md#ethos) w rozdziale o Ethos Suite.
- W trybie **Serial** komunikaty diagnostyczne Lua trafiają do portu USB-Serial, jeśli jest dostępny. W zakładce Lua Development Tools w Ethos Suite znajduje się terminal, w którym można je wyświetlić. Szybkość transmisji wynosi 115 200 bit/s. Odpowiedni sterownik wirtualnego portu COM dla Windows można pobrać [ze strony STMicroelectronics](https://www.st.com/en/development-tools/stsw-stm32102.html).
