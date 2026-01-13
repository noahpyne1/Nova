--[[

Nova Interface Suite - Example Addon
Credits (UI): @noahpyne_

This file shows how to add your own buttons/toggles *without editing Nova core*.
Use it for legitimate in-game tools you own / have permission to run.

]]

return function(Nova)
    -- Example: Create a window
    local Window = Nova:CreateWindow({
        Title = "Nova",
        SubTitle = "@noahpyne_",
        TabWidth = 160,
        Size = UDim2.fromOffset(560, 420),
        Acrylic = true,
        Theme = "Dark",
        MinimizeKey = Enum.KeyCode.RightShift
    })

    local Tabs = {
        Main = Window:AddTab({ Title = "Main", Icon = "home" }),
    }

    local Main = Tabs.Main

    Main:AddButton({
        Title = "Example Button",
        Description = "Replace this with your own callback.",
        Callback = function()
            Nova:Notification({ Title = "Nova", Content = "Button pressed.", Duration = 2 })
        end
    })

    Main:AddToggle("ExampleToggle", {
        Title = "Example Toggle",
        Default = false,
        Callback = function(value)
            Nova:Notification({ Title = "Nova", Content = "Toggle: "..tostring(value), Duration = 2 })
        end
    })
end
