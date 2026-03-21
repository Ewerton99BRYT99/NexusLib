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
Sec:AddButton({
    Label = "Heal", -- Title
    Icon = "heart", -- Icon (Lucide)
    Tooltip = "Heal the player", -- Description
    Callback = function()
        print("Hello World")
    end
})
```


## Creating a toggle
```lua
Sec:AddToggle({
    Label = "God Mode", -- Title
    Default = false, -- Default Toggle
    Callback = function(v)
        print("Toggled: "..tostring(v))
    end
})
```



## Creating a CheckBox
```lua
Sec:AddCheckbox({
    Label = "Auto Farm",
    Default = false,
    Callback = function(v)
        print(Toggled: "..tostring(v))
    end
})
```


## Creating a Color Picker
```lua
Sec:AddColorPicker({
    Label = "Color", -- Title
    Default = Color3.fromRGB(255,100,50), -- Default Color
    Callback = function(v)
        print("Color: "..tostring(v))
    end
})
```


## Creating a Slider
```lua
Sec:AddSlider({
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


## Creating a Paragraph
```lua
Sec:AddParagraph({
    Title = "Info", -- Title
    Body = "NexusUI v3.0 loaded." -- Description
})
```


## Creating an Adaptive Input
```lua
Sec:AddTextInput({
    Label = "Name", -- Title
    Placeholder = "Enter...", -- Placeholder
    Callback = function(v)
        print(v)
    end
})
```


## Creating a Keybind
```lua
Sec:AddKeybind({
    Label = "Sprint",
    Default = Enum.KeyCode.LeftShift,
    Callback = function(k)
        print(k)
    end
})
```

## Creating a Dropdown menu
```lua
Sec:AddDropdown({
    Label = "Team",
    Options = {"Red","Blue"},
    Callback = function(v)
        print("You're now in the Team: "..tostring(v))
    end
})
```


## Setting a Theme
```lua
Window:SetTheme("Midnight") -- There are 6 Themes: Dark, Light, Midnight, Ocean, Rose, Emerald
```
