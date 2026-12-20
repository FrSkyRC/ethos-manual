-- ActiveLook Glasses

local function init()
    -- ETHOS 26.1.0 WASM does not expose this API on every radio.
    if system.registerGlasses then
        system.registerGlasses()
    end
end

return {init=init}
