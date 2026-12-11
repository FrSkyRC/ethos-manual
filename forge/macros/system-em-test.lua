-- 2026-12-11 enable E.M. test example and add comments
--

dofile("common.lua")

local LUA_EM_SCRIPT = {
  "emergency-test",
}

for _, name in ipairs(LUA_EM_SCRIPT) do
  local ok, err = os.copy("RADIO:/macros/lua-em/" .. name, "RADIO:/scripts/" .. name)
end

simulator.reloadScripts() -- reload for the Lua menu

simulator.loadModel("rarebear.bin")

simulator.pressKey(KEY_ENTER) -- ack alert
simulator.pressKey(KEY_SYS) -- open model menu
simulator.pressKey(KEY_PAGE) -- 2nd page
simulator.turnRotaryEncoder(2) -- scroll to EM test
simulator.screenshot("/screenshots/system-icon-em-test.png")
simulator.pressKey(KEY_ENTER)
simulator.screenshot("/screenshots/system-em-test.png")
simulator.pressKey(KEY_RTN, 1)

for _, name in ipairs(LUA_FN_SCRIPTS) do
  os.rmtree("RADIO:/scripts/" .. name)
end

simulator.reloadScripts() -- reload for the Lua menu
