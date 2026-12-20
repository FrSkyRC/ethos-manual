# Limity pamięci dla Lua

- 2 MB na mapy bitowe. Jedna pełnoekranowa mapa bitowa na X20 zajmuje 768 KB.
- 2 MB na skrypty Lua.

Aby ograniczyć zużycie pamięci, wczytuj mapy bitowe dopiero wtedy, gdy są potrzebne. Następnie zachowuj je w pamięci na potrzeby kolejnych użyć, aby uniknąć ponownego odczytu z karty SD lub pamięci eMMC.
