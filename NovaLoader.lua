-- Nova Loader (drop-in rebrand of Nova Interface Suite)
-- Credits (UI): @noahpyne_
-- Note: Keep original LICENSE intact.

local Nova = loadstring(readfile("Source.lua"))()

-- Load example addon (optional)
local ok, addon = pcall(function()
    return loadstring(readfile("Examples/ExampleAddon.lua"))()
end)
if ok and type(addon) == "function" then
    addon(Nova)
end

return Nova
