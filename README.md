# Nexus Ui
This Ui Was Maded by An AI, so you may find Errors/Bugs

## Loading the Library
```lua
local Nexus = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ewerton99BRYT99/NexusLib/refs/heads/main/NexusLib.lua"))()
```


## Creating a Window
```lua
local Window = Nexus:CreateWindow({
    Title    = "My Script",
    SubTitle = "by you",
    Theme    = "Dark",
    Acrylic  = true,
    Icon     = "zap",
    ToggleKey = Enum.KeyCode.RightShift,
    Debug    = false,
})
```



## Creating a Tab
```lua
local Tab = Window:AddTab("Home", "house") -- Title , Icon (Lucide)
```
## Creating a Section
```lua
local Sec = Tab:AddSection("General") -- Title
```

## Notification
```lua
Window:Notify({
    Title = "Ready",
    Body = "Script loaded!",
    Type = "success", -- there are 4 types: info, warning, success, error
    Duration = 5
})
```


## Creating Tab Sections
```lua
local SubTabs = Sec:AddTabSection({
    Tabs = {"Players","Items","World"}
})
```

## Creating a Button
```lua
local Button = Sec:AddButton({
    Label = "Heal", -- Title
    Icon = "heart", -- Icon (Lucide)
    Tooltip = "Heal the player", -- Description
    Callback = function()
        print("Hello World")
    end
})
```


## Button SetTitle
```lua
Button:SetTitle("Heal Everyone")
```


## Button Fire
```lua
Button:Fire()
```


## Creating a toggle
```lua
local Toggle = Sec:AddToggle({
    Label = "God Mode", -- Title
    Default = false, -- Default Toggle
    Callback = function(v)
        print("Toggled: "..tostring(v))
    end
})
```


## Toggle Set Value
```lua
Toggle:Set(true)
```

## Toggle Set Silent Value
```lua
Toggle:SetSilent(true) -- Sets Toggled On/Off without firing callback
```


## Toggle Get Value
```lua
Toggle:Get()
--[[
    Example:

    print(Toggle:Get())
]]
```

## Creating a CheckBox
```lua
local Checkbox = Sec:AddCheckbox({
    Label = "Auto Farm",
    Default = false,
    Callback = function(v)
        print(Toggled: "..tostring(v))
    end
})
```


## Checkbox Set Value
```lua
Checkbox:Set(true)
```


## Checkbox Set Silent Value
```lua
Checkbox:SetSilent(false) -- Sets Toggled On/Off without firing callback
```

## Checkbox Get Value
```lua
Checkbox:Get()
--[[
    Example:
    print(Checkbox:Get())
]]
```

## Creating a Color Picker
```lua
local Colorpicker = Sec:AddColorPicker({
    Label = "Color", -- Title
    Default = Color3.fromRGB(255,100,50), -- Default Color
    Callback = function(v)
        print("Color: "..tostring(v))
    end
})
```


## Creating a Slider
```lua
local Slider = Sec:AddSlider({
    Label = "WalkSpeed", -- Title
    Min = 0, -- Min Value
    Max = 500, -- Max Value
    Default = 16, -- Default
    Step = 1, -- Step
    Suffix = "Speed", -- Suffix
    Callback = function(v)
        print(v)
    end
})
```

## Slider Set Value
```lua
Slider:Set(50)
```

## Slider Set Min Value
```lua
Slider:Min(20)
```


## Slider Set Max Value
```lua
Slider:Max(355)
```


## Slider Set Step Value
```lua
Slider:SetStep(0.5)
```


## Slider Set Range Value
```lua
Slider:SetRange(0, 500) -- Min, Max
```


## Slider Get Value
```lua
Slider:Get()
--[[
    Example:
    print(Slider:Get())
]]
```


## Creating a Paragraph
```lua
local Paragraph = Sec:AddParagraph({
    Title = "Info", -- Title
    Body = "NexusUI v3.0 loaded." -- Description
})
```


## Creating an Adaptive Input
```lua
local Input = Sec:AddTextInput({
    Label = "Name", -- Title
    Placeholder = "Enter...", -- Placeholder
    Callback = function(v)
        print(v)
    end
})
```


## Creating a Keybind
```lua
local Keybind = Sec:AddKeybind({
    Label = "Sprint",
    Default = Enum.KeyCode.LeftShift,
    Callback = function(k)
        print(k)
    end
})
```

## Creating a Dropdown menu
```lua
local Dropdown = Sec:AddDropdown({
    Label = "Team",
    Options = {"Red","Blue"},
    Callback = function(v)
        print("You're now in the Team: "..tostring(v))
    end
})
```


## Dropdown Select Value
```lua
Dropdown:Select("Grape")
```


## Dropdown Add Value
```lua
Dropdown:Add("Yellow")
```

## Dropdown Remove Value
```lua
Dropdown:Remove("Green")
```


## Dropdown Refresh Value
```lua
Dropdown:Refresh({ "Tomato", "Apple", "Banana" })
```

## Dropdown Clear Values
```lua
Dropdown:Clear()
```

## Dropdown Get Value
```lua
Dropdown:Get()
--[[
    Example:
    print(Dropdown:Get())
]]
```

## Dropdown Get Options
```lua
Dropdown:GetOptions()
--[[
    Example:
    print(Dropdown:GetOptions())
]]
```



## Setting a Theme
```lua
Window:SetTheme("Midnight") -- There are 6 Themes: Dark, Light, Midnight, Ocean, Rose, Emerald
```
