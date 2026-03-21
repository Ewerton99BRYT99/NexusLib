--[[
    ███╗   ██╗███████╗██╗  ██╗██╗   ██╗███████╗    ██╗   ██╗██╗
    ████╗  ██║██╔════╝╚██╗██╔╝██║   ██║██╔════╝    ██║   ██║██║
    ██╔██╗ ██║█████╗   ╚███╔╝ ██║   ██║███████╗    ██║   ██║██║
    ██║╚██╗██║██╔══╝   ██╔██╗ ██║   ██║╚════██║    ██║   ██║██║
    ██║ ╚████║███████╗██╔╝ ██╗╚██████╔╝███████║    ╚██████╔╝██║
    ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝     ╚═════╝ ╚═╝

    NexusUI  ·  Version 3.1.0
    Inspired by WindUI by Footagesus
    License: MIT

    CHANGELOG 3.1.0:
      ✦ Button:SetTitle()  Button:SetButtonText()  Button:Fire()
      ✦ Toggle:Set()  Toggle:SetSilent()  Toggle:Get()  Toggle:Toggle()
      ✦ Checkbox:Set()  Checkbox:SetSilent()  Checkbox:Get()  Checkbox:Toggle()
      ✦ Slider:Set()  Slider:SetSilent()  Slider:Get()
      ✦ Slider:Min()  Slider:Max()  Slider:SetStep()  Slider:SetRange()
      ✦ Dropdown:Select()  Dropdown:SelectSilent()  Dropdown:Get()
      ✦ Dropdown:Add()  Dropdown:Remove()  Dropdown:Refresh()
      ✦ Dropdown:Clear()  Dropdown:GetOptions()
      ✦ CanvasGroup window (GroupTransparency fixed)
      ✦ No ClipsDescendants on CanvasGroup
      ✦ Toggle/Checkbox callbacks pcall wrapped
      ✦ Title + subtitle UIListLayout (no overlap)
      ✦ Notification title/body UIListLayout (no overlap)
      ✦ Slider Step snapping
]]

-- ═══════════════════════════════════════════════════════════════
--  SERVICES
-- ═══════════════════════════════════════════════════════════════

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

-- ═══════════════════════════════════════════════════════════════
--  ICONS
-- ═══════════════════════════════════════════════════════════════

local IconLib = nil
local IconsOK = false

pcall(function()
    IconLib = loadstring(game:HttpGetAsync(
        "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
    ))()
    IconLib.SetIconsType("lucide")
    IconsOK = true
end)

local function GetIcon(name)
    if not IconsOK or not name or name == "" then return nil end
    local ok, res = pcall(function() return IconLib.GetIcon(name) end)
    return ok and res or nil
end

local function NewIcon(name, size, parent, color)
    local img = GetIcon(name)
    if not img then return nil end
    local lbl = Instance.new("ImageLabel")
    lbl.Size                   = UDim2.fromOffset(size or 16, size or 16)
    lbl.BackgroundTransparency = 1
    lbl.Image                  = img
    lbl.ImageColor3            = color or Color3.fromRGB(255, 255, 255)
    lbl.Parent                 = parent
    return lbl
end

-- ═══════════════════════════════════════════════════════════════
--  THEMES
-- ═══════════════════════════════════════════════════════════════

local ThemeDefs = {
    Dark = {
        Primary         = Color3.fromHex("#6366f1"),
        PrimaryHover    = Color3.fromHex("#818cf8"),
        PrimaryText     = Color3.fromHex("#ffffff"),
        Background      = Color3.fromHex("#0f0f13"),
        BackgroundDeep  = Color3.fromHex("#09090c"),
        Surface         = Color3.fromHex("#18181f"),
        SurfaceAlt      = Color3.fromHex("#222230"),
        SurfaceHover    = Color3.fromHex("#2a2a3a"),
        Border          = Color3.fromHex("#2e2e42"),
        BorderLight     = Color3.fromHex("#3a3a52"),
        Text            = Color3.fromHex("#e8e8f5"),
        TextSub         = Color3.fromHex("#8888a8"),
        TextMuted       = Color3.fromHex("#55556a"),
        Icon            = Color3.fromHex("#9090b8"),
        Close           = Color3.fromHex("#ef4444"),
        Minimize        = Color3.fromHex("#f59e0b"),
        ToggleOn        = Color3.fromHex("#6366f1"),
        ToggleOff       = Color3.fromHex("#2e2e42"),
        SliderFill      = Color3.fromHex("#6366f1"),
        SliderTrack     = Color3.fromHex("#2e2e42"),
        NotifBg         = Color3.fromHex("#1a1a24"),
        Sidebar         = Color3.fromHex("#111118"),
        SidebarActive   = Color3.fromHex("#6366f1"),
        SidebarInactive = Color3.fromHex("#18181f"),
    },
    Light = {
        Primary         = Color3.fromHex("#6366f1"),
        PrimaryHover    = Color3.fromHex("#4f46e5"),
        PrimaryText     = Color3.fromHex("#ffffff"),
        Background      = Color3.fromHex("#f4f4f8"),
        BackgroundDeep  = Color3.fromHex("#e8e8f0"),
        Surface         = Color3.fromHex("#ffffff"),
        SurfaceAlt      = Color3.fromHex("#f0f0f8"),
        SurfaceHover    = Color3.fromHex("#e4e4f0"),
        Border          = Color3.fromHex("#d4d4e4"),
        BorderLight     = Color3.fromHex("#e0e0f0"),
        Text            = Color3.fromHex("#111128"),
        TextSub         = Color3.fromHex("#6060a0"),
        TextMuted       = Color3.fromHex("#a0a0c8"),
        Icon            = Color3.fromHex("#8080b0"),
        Close           = Color3.fromHex("#ef4444"),
        Minimize        = Color3.fromHex("#f59e0b"),
        ToggleOn        = Color3.fromHex("#6366f1"),
        ToggleOff       = Color3.fromHex("#d4d4e4"),
        SliderFill      = Color3.fromHex("#6366f1"),
        SliderTrack     = Color3.fromHex("#d4d4e4"),
        NotifBg         = Color3.fromHex("#ffffff"),
        Sidebar         = Color3.fromHex("#eaeaf4"),
        SidebarActive   = Color3.fromHex("#6366f1"),
        SidebarInactive = Color3.fromHex("#ffffff"),
    },
    Midnight = {
        Primary         = Color3.fromHex("#a78bfa"),
        PrimaryHover    = Color3.fromHex("#c4b5fd"),
        PrimaryText     = Color3.fromHex("#ffffff"),
        Background      = Color3.fromHex("#08080e"),
        BackgroundDeep  = Color3.fromHex("#040408"),
        Surface         = Color3.fromHex("#0f0f1c"),
        SurfaceAlt      = Color3.fromHex("#16162a"),
        SurfaceHover    = Color3.fromHex("#1e1e38"),
        Border          = Color3.fromHex("#252545"),
        BorderLight     = Color3.fromHex("#303060"),
        Text            = Color3.fromHex("#dcdcff"),
        TextSub         = Color3.fromHex("#8888cc"),
        TextMuted       = Color3.fromHex("#505090"),
        Icon            = Color3.fromHex("#a0a0e0"),
        Close           = Color3.fromHex("#f87171"),
        Minimize        = Color3.fromHex("#fbbf24"),
        ToggleOn        = Color3.fromHex("#a78bfa"),
        ToggleOff       = Color3.fromHex("#252545"),
        SliderFill      = Color3.fromHex("#a78bfa"),
        SliderTrack     = Color3.fromHex("#252545"),
        NotifBg         = Color3.fromHex("#10101e"),
        Sidebar         = Color3.fromHex("#0a0a14"),
        SidebarActive   = Color3.fromHex("#a78bfa"),
        SidebarInactive = Color3.fromHex("#0f0f1c"),
    },
    Ocean = {
        Primary         = Color3.fromHex("#0ea5e9"),
        PrimaryHover    = Color3.fromHex("#38bdf8"),
        PrimaryText     = Color3.fromHex("#ffffff"),
        Background      = Color3.fromHex("#070d14"),
        BackgroundDeep  = Color3.fromHex("#04080d"),
        Surface         = Color3.fromHex("#0d1520"),
        SurfaceAlt      = Color3.fromHex("#121e2e"),
        SurfaceHover    = Color3.fromHex("#18263c"),
        Border          = Color3.fromHex("#1e3048"),
        BorderLight     = Color3.fromHex("#264060"),
        Text            = Color3.fromHex("#cce8ff"),
        TextSub         = Color3.fromHex("#6699cc"),
        TextMuted       = Color3.fromHex("#335577"),
        Icon            = Color3.fromHex("#7ab8e0"),
        Close           = Color3.fromHex("#f87171"),
        Minimize        = Color3.fromHex("#fbbf24"),
        ToggleOn        = Color3.fromHex("#0ea5e9"),
        ToggleOff       = Color3.fromHex("#1e3048"),
        SliderFill      = Color3.fromHex("#0ea5e9"),
        SliderTrack     = Color3.fromHex("#1e3048"),
        NotifBg         = Color3.fromHex("#0a1420"),
        Sidebar         = Color3.fromHex("#060c14"),
        SidebarActive   = Color3.fromHex("#0ea5e9"),
        SidebarInactive = Color3.fromHex("#0d1520"),
    },
    Rose = {
        Primary         = Color3.fromHex("#f43f5e"),
        PrimaryHover    = Color3.fromHex("#fb7185"),
        PrimaryText     = Color3.fromHex("#ffffff"),
        Background      = Color3.fromHex("#110810"),
        BackgroundDeep  = Color3.fromHex("#0a0508"),
        Surface         = Color3.fromHex("#1a0e18"),
        SurfaceAlt      = Color3.fromHex("#221420"),
        SurfaceHover    = Color3.fromHex("#2c1a28"),
        Border          = Color3.fromHex("#3a1e36"),
        BorderLight     = Color3.fromHex("#4a2848"),
        Text            = Color3.fromHex("#fce8f0"),
        TextSub         = Color3.fromHex("#c080a8"),
        TextMuted       = Color3.fromHex("#804060"),
        Icon            = Color3.fromHex("#d880b0"),
        Close           = Color3.fromHex("#f87171"),
        Minimize        = Color3.fromHex("#fbbf24"),
        ToggleOn        = Color3.fromHex("#f43f5e"),
        ToggleOff       = Color3.fromHex("#3a1e36"),
        SliderFill      = Color3.fromHex("#f43f5e"),
        SliderTrack     = Color3.fromHex("#3a1e36"),
        NotifBg         = Color3.fromHex("#160c14"),
        Sidebar         = Color3.fromHex("#0e060c"),
        SidebarActive   = Color3.fromHex("#f43f5e"),
        SidebarInactive = Color3.fromHex("#1a0e18"),
    },
    Emerald = {
        Primary         = Color3.fromHex("#10b981"),
        PrimaryHover    = Color3.fromHex("#34d399"),
        PrimaryText     = Color3.fromHex("#ffffff"),
        Background      = Color3.fromHex("#070f0c"),
        BackgroundDeep  = Color3.fromHex("#040a07"),
        Surface         = Color3.fromHex("#0d1812"),
        SurfaceAlt      = Color3.fromHex("#122018"),
        SurfaceHover    = Color3.fromHex("#182a20"),
        Border          = Color3.fromHex("#1c3428"),
        BorderLight     = Color3.fromHex("#244436"),
        Text            = Color3.fromHex("#d0f0e4"),
        TextSub         = Color3.fromHex("#60c090"),
        TextMuted       = Color3.fromHex("#306048"),
        Icon            = Color3.fromHex("#60d0a0"),
        Close           = Color3.fromHex("#f87171"),
        Minimize        = Color3.fromHex("#fbbf24"),
        ToggleOn        = Color3.fromHex("#10b981"),
        ToggleOff       = Color3.fromHex("#1c3428"),
        SliderFill      = Color3.fromHex("#10b981"),
        SliderTrack     = Color3.fromHex("#1c3428"),
        NotifBg         = Color3.fromHex("#0a140e"),
        Sidebar         = Color3.fromHex("#060c08"),
        SidebarActive   = Color3.fromHex("#10b981"),
        SidebarInactive = Color3.fromHex("#0d1812"),
    },
}

-- ═══════════════════════════════════════════════════════════════
--  THEME REGISTRY
-- ═══════════════════════════════════════════════════════════════

local ThemeObjects = {}
local CurrentTheme = ThemeDefs.Dark

local function RegisterTheme(obj, prop, colorKey)
    table.insert(ThemeObjects, { obj = obj, prop = prop, key = colorKey })
    local c = CurrentTheme[colorKey]
    if c then pcall(function() obj[prop] = c end) end
    return obj
end

local function ApplyTheme(newTheme, animate)
    CurrentTheme = newTheme
    for _, entry in ipairs(ThemeObjects) do
        local c = newTheme[entry.key]
        if c then
            if animate then
                TweenService:Create(entry.obj,
                    TweenInfo.new(0.25, Enum.EasingStyle.Quad),
                    { [entry.prop] = c }
                ):Play()
            else
                pcall(function() entry.obj[entry.prop] = c end)
            end
        end
    end
end

-- ═══════════════════════════════════════════════════════════════
--  UTILITIES
-- ═══════════════════════════════════════════════════════════════

local function Tween(obj, props, t, style)
    local tw = TweenService:Create(obj,
        TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        props)
    tw:Play()
    return tw
end

local function New(class, props)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then
            pcall(function() obj[k] = v end)
        end
    end
    if props and props.Parent then obj.Parent = props.Parent end
    return obj
end

local function Corner(parent, r)
    return New("UICorner", { CornerRadius = UDim.new(0, r or 8), Parent = parent })
end

local function Stroke(parent, color, thickness, trans)
    return New("UIStroke", {
        Color        = color or Color3.fromRGB(255, 255, 255),
        Thickness    = thickness or 1,
        Transparency = trans or 0,
        Parent       = parent,
    })
end

local function Pad(parent, top, right, bottom, left)
    return New("UIPadding", {
        PaddingTop    = UDim.new(0, top    or 8),
        PaddingRight  = UDim.new(0, right  or 8),
        PaddingBottom = UDim.new(0, bottom or 8),
        PaddingLeft   = UDim.new(0, left   or 8),
        Parent        = parent,
    })
end

local function List(parent, gap, dir)
    return New("UIListLayout", {
        Padding             = UDim.new(0, gap or 6),
        FillDirection       = dir or Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        SortOrder           = Enum.SortOrder.LayoutOrder,
        Parent              = parent,
    })
end

local function Draggable(handle, target)
    local drag, start, origin
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            drag = true; start = i.Position; origin = target.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then drag = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement
                  or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - start
            target.Position = UDim2.new(
                origin.X.Scale, origin.X.Offset + d.X,
                origin.Y.Scale, origin.Y.Offset + d.Y)
        end
    end)
end

-- ═══════════════════════════════════════════════════════════════
--  TOOLTIP
-- ═══════════════════════════════════════════════════════════════

local TooltipFrame = nil

local function InitTooltip(screenGui)
    TooltipFrame = New("Frame", {
        Size             = UDim2.fromOffset(0, 28),
        AutomaticSize    = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.fromHex("#1c1c2e"),
        BorderSizePixel  = 0,
        Visible          = false,
        ZIndex           = 999,
        Parent           = screenGui,
    })
    Corner(TooltipFrame, 6)
    Stroke(TooltipFrame, Color3.fromHex("#3a3a52"), 1)
    Pad(TooltipFrame, 0, 10, 0, 10)
    New("TextLabel", {
        Name                   = "Label",
        Size                   = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        TextColor3             = Color3.fromHex("#e8e8f5"),
        Font                   = Enum.Font.Gotham,
        TextSize               = 12,
        ZIndex                 = 1000,
        Parent                 = TooltipFrame,
    })
end

local function AttachTooltip(element, text)
    if not text or text == "" or not TooltipFrame then return end
    local lbl = TooltipFrame:FindFirstChild("Label")
    element.MouseEnter:Connect(function()
        if lbl then lbl.Text = text end
        TooltipFrame.Visible = true
    end)
    element.MouseLeave:Connect(function()
        TooltipFrame.Visible = false
    end)
    RunService.Heartbeat:Connect(function()
        if TooltipFrame.Visible then
            local mp = UserInputService:GetMouseLocation()
            TooltipFrame.Position = UDim2.fromOffset(mp.X + 14, mp.Y + 4)
        end
    end)
end

-- ═══════════════════════════════════════════════════════════════
--  SEARCH
-- ═══════════════════════════════════════════════════════════════

local SearchRegistry = {}

local function RegisterSearch(frame, labelText)
    table.insert(SearchRegistry, { frame = frame, label = labelText:lower() })
end

local function DoSearch(query)
    query = query:lower():gsub("%s+", "")
    for _, entry in ipairs(SearchRegistry) do
        if entry.frame and entry.frame.Parent then
            local match = query == "" or entry.label:find(query, 1, true)
            entry.frame.Visible = match ~= nil
        end
    end
end

-- ═══════════════════════════════════════════════════════════════
--  NEXUS UI
-- ═══════════════════════════════════════════════════════════════

local NexusUI = {}
NexusUI.__index = NexusUI

function NexusUI:CreateWindow(cfg)
    cfg = cfg or {}

    local themeName = cfg.Theme or "Dark"
    CurrentTheme    = ThemeDefs[themeName] or ThemeDefs.Dark
    local T         = CurrentTheme

    local title     = cfg.Title    or "NexusUI"
    local subtitle  = cfg.SubTitle or ""
    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightShift
    local debugMode = cfg.Debug or false

    -- ── ScreenGui ──────────────────────────────────────────
    local ScreenGui = New("ScreenGui", {
        Name           = "NexusUI",
        ResetOnSpawn   = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        IgnoreGuiInset = true,
    })
    pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
    if not ScreenGui.Parent then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    InitTooltip(ScreenGui)

    -- ── Notification holder ────────────────────────────────
    local NotifHolder = New("Frame", {
        Size                   = UDim2.fromOffset(320, 0),
        Position               = UDim2.new(1, -330, 1, -10),
        AnchorPoint            = Vector2.new(0, 1),
        BackgroundTransparency = 1,
        ZIndex                 = 500,
        Parent                 = ScreenGui,
    })
    New("UIListLayout", {
        Padding           = UDim.new(0, 8),
        FillDirection     = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        SortOrder         = Enum.SortOrder.LayoutOrder,
        Parent            = NotifHolder,
    })

    -- ── Window ─────────────────────────────────────────────
    local Win = New("CanvasGroup", {
        Name              = "Window",
        Size              = UDim2.fromOffset(660, 490),
        Position          = UDim2.new(0.5, -330, 0.5, -245),
        BackgroundColor3  = T.Background,
        BorderSizePixel   = 0,
        GroupTransparency = 0,
        Parent            = ScreenGui,
    })
    RegisterTheme(Win, "BackgroundColor3", "Background")
    Corner(Win, 14)
    local WinStroke = Stroke(Win, T.Border, 1)
    RegisterTheme(WinStroke, "Color", "Border")

    New("ImageLabel", {
        Size                   = UDim2.new(1, 40, 1, 40),
        Position               = UDim2.fromOffset(-20, -20),
        BackgroundTransparency = 1,
        Image                  = "rbxassetid://1316045217",
        ImageColor3            = Color3.fromRGB(0, 0, 0),
        ImageTransparency      = 0.5,
        ScaleType              = Enum.ScaleType.Slice,
        SliceCenter            = Rect.new(10, 10, 118, 118),
        ZIndex                 = -1,
        Parent                 = Win,
    })

    if cfg.Acrylic then
        New("ImageLabel", {
            Size                   = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Image                  = "rbxassetid://9968344105",
            ImageTransparency      = 0.97,
            ScaleType              = Enum.ScaleType.Tile,
            TileSize               = UDim2.fromOffset(64, 64),
            ZIndex                 = 0,
            Parent                 = Win,
        })
    end

    -- ── Topbar ─────────────────────────────────────────────
    local Topbar = New("Frame", {
        Name             = "Topbar",
        Size             = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = T.BackgroundDeep,
        BorderSizePixel  = 0,
        ZIndex           = 5,
        Parent           = Win,
    })
    RegisterTheme(Topbar, "BackgroundColor3", "BackgroundDeep")
    Corner(Topbar, 14)

    local TopFill = New("Frame", {
        Size             = UDim2.new(1, 0, 0.5, 0),
        Position         = UDim2.new(0, 0, 0.5, 0),
        BackgroundColor3 = T.BackgroundDeep,
        BorderSizePixel  = 0,
        ZIndex           = 5,
        Parent           = Topbar,
    })
    RegisterTheme(TopFill, "BackgroundColor3", "BackgroundDeep")

    local TopLine = New("Frame", {
        Size             = UDim2.new(1, 0, 0, 1),
        Position         = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
        ZIndex           = 6,
        Parent           = Topbar,
    })
    RegisterTheme(TopLine, "BackgroundColor3", "Border")

    local topX = 16
    if cfg.Icon and cfg.Icon ~= "" then
        local ico = NewIcon(cfg.Icon, 18, Topbar, T.Icon)
        if ico then
            ico.Position = UDim2.fromOffset(16, 16)
            ico.ZIndex   = 6
            RegisterTheme(ico, "ImageColor3", "Icon")
            topX = 42
        end
    end

    -- Title + subtitle vertical stack
    local TitleBlock = New("Frame", {
        Size                   = UDim2.fromOffset(260, 50),
        Position               = UDim2.fromOffset(topX, 0),
        BackgroundTransparency = 1,
        ZIndex                 = 6,
        Parent                 = Topbar,
    })
    New("UIListLayout", {
        Padding           = UDim.new(0, 1),
        FillDirection     = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder         = Enum.SortOrder.LayoutOrder,
        Parent            = TitleBlock,
    })

    local TitleLbl = New("TextLabel", {
        Size                   = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text                   = title,
        TextColor3             = T.Text,
        Font                   = Enum.Font.GothamBold,
        TextSize               = 15,
        TextXAlignment         = Enum.TextXAlignment.Left,
        LayoutOrder            = 1,
        ZIndex                 = 6,
        Parent                 = TitleBlock,
    })
    RegisterTheme(TitleLbl, "TextColor3", "Text")

    if subtitle ~= "" then
        local SubLbl = New("TextLabel", {
            Size                   = UDim2.new(1, 0, 0, 14),
            BackgroundTransparency = 1,
            Text                   = subtitle,
            TextColor3             = T.TextSub,
            Font                   = Enum.Font.Gotham,
            TextSize               = 11,
            TextXAlignment         = Enum.TextXAlignment.Left,
            LayoutOrder            = 2,
            ZIndex                 = 6,
            Parent                 = TitleBlock,
        })
        RegisterTheme(SubLbl, "TextColor3", "TextSub")
    end

    -- Search bar
    local SearchBar = New("Frame", {
        Size             = UDim2.new(0.38, 0, 0, 28),
        Position         = UDim2.new(0.31, 0, 0.5, -14),
        BackgroundColor3 = T.SurfaceAlt,
        BorderSizePixel  = 0,
        ZIndex           = 6,
        Parent           = Topbar,
    })
    RegisterTheme(SearchBar, "BackgroundColor3", "SurfaceAlt")
    Corner(SearchBar, 7)
    local SBStroke = Stroke(SearchBar, T.Border, 1)
    RegisterTheme(SBStroke, "Color", "Border")

    local SearchBox = New("TextBox", {
        Size                   = UDim2.new(1, -10, 1, 0),
        Position               = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text                   = "",
        PlaceholderText        = "Search elements...",
        TextColor3             = T.Text,
        PlaceholderColor3      = T.TextMuted,
        Font                   = Enum.Font.Gotham,
        TextSize               = 12,
        ClearTextOnFocus       = false,
        ZIndex                 = 7,
        Parent                 = SearchBar,
    })
    RegisterTheme(SearchBox, "TextColor3", "Text")
    SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        DoSearch(SearchBox.Text)
    end)

    -- Window control dots
    local function MkBtn(xOff, colorKey)
        local b = New("TextButton", {
            Size             = UDim2.fromOffset(13, 13),
            Position         = UDim2.new(1, xOff, 0.5, -6),
            BackgroundColor3 = T[colorKey],
            Text             = "",
            AutoButtonColor  = false,
            BorderSizePixel  = 0,
            ZIndex           = 7,
            Parent           = Topbar,
        })
        Corner(b, 7)
        RegisterTheme(b, "BackgroundColor3", colorKey)
        b.MouseEnter:Connect(function() Tween(b, { Size = UDim2.fromOffset(15,15) }, 0.1) end)
        b.MouseLeave:Connect(function() Tween(b, { Size = UDim2.fromOffset(13,13) }, 0.1) end)
        return b
    end

    local CloseBtn = MkBtn(-28, "Close")
    local MinBtn   = MkBtn(-50, "Minimize")
    local HideBtn  = MkBtn(-72, "ToggleOn")

    Draggable(Topbar, Win)

    -- ── Body ───────────────────────────────────────────────
    local Body = New("Frame", {
        Size                   = UDim2.new(1, 0, 1, -50),
        Position               = UDim2.fromOffset(0, 50),
        BackgroundTransparency = 1,
        ClipsDescendants       = true,
        Parent                 = Win,
    })

    -- ── Sidebar ────────────────────────────────────────────
    local Sidebar = New("Frame", {
        Size             = UDim2.new(0, 200, 1, 0),
        BackgroundColor3 = T.Sidebar,
        BorderSizePixel  = 0,
        ZIndex           = 4,
        Parent           = Body,
    })
    RegisterTheme(Sidebar, "BackgroundColor3", "Sidebar")

    local SidebarBorder = New("Frame", {
        Size             = UDim2.new(0, 1, 1, 0),
        Position         = UDim2.new(1, -1, 0, 0),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
        ZIndex           = 5,
        Parent           = Sidebar,
    })
    RegisterTheme(SidebarBorder, "BackgroundColor3", "Border")

    local SidebarScroll = New("ScrollingFrame", {
        Size                 = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel      = 0,
        ScrollBarThickness   = 2,
        ScrollBarImageColor3 = T.Primary,
        CanvasSize           = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize  = Enum.AutomaticSize.Y,
        Parent               = Sidebar,
    })
    RegisterTheme(SidebarScroll, "ScrollBarImageColor3", "Primary")
    Pad(SidebarScroll, 8, 6, 8, 6)
    List(SidebarScroll, 4)

    -- ── Content pane ───────────────────────────────────────
    local ContentPane = New("Frame", {
        Size                   = UDim2.new(1, -200, 1, 0),
        Position               = UDim2.fromOffset(200, 0),
        BackgroundTransparency = 1,
        ClipsDescendants       = true,
        Parent                 = Body,
    })

    local ContentScroll = New("ScrollingFrame", {
        Size                 = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel      = 0,
        ScrollBarThickness   = 3,
        ScrollBarImageColor3 = T.Primary,
        CanvasSize           = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize  = Enum.AutomaticSize.Y,
        Parent               = ContentPane,
    })
    RegisterTheme(ContentScroll, "ScrollBarImageColor3", "Primary")
    Pad(ContentScroll, 10, 12, 12, 12)
    List(ContentScroll, 10)

    -- ── Mobile button ──────────────────────────────────────
    local MobileBtn = New("TextButton", {
        Name             = "MobileToggle",
        Size             = UDim2.fromOffset(46, 46),
        Position         = UDim2.new(0, 12, 1, -58),
        BackgroundColor3 = T.Primary,
        Text             = "☰",
        TextColor3       = T.PrimaryText,
        Font             = Enum.Font.GothamBold,
        TextSize         = 20,
        AutoButtonColor  = false,
        ZIndex           = 200,
        Parent           = ScreenGui,
    })
    RegisterTheme(MobileBtn, "BackgroundColor3", "Primary")
    Corner(MobileBtn, 23)

    -- ── State ──────────────────────────────────────────────
    local Window     = {}
    local ActivePage = nil
    local TabBtns    = {}
    local TabPages   = {}
    local Minimized  = false
    local Visible    = true

    local function SetVisible(v)
        Visible = v
        Win.Visible = true
        Tween(Win, { GroupTransparency = v and 0 or 1 }, 0.2)
        if not v then
            task.delay(0.22, function()
                if not Visible then Win.Visible = false end
            end)
        end
    end

    local function ToggleVis() SetVisible(not Visible) end

    local function SetMinimized(m)
        Minimized = m
        Tween(Win, {
            Size = m and UDim2.fromOffset(660, 50) or UDim2.fromOffset(660, 490)
        }, 0.28, Enum.EasingStyle.Quart)
    end

    CloseBtn.MouseButton1Click:Connect(function()
        Tween(Win, { GroupTransparency = 1 }, 0.18)
        task.delay(0.2, function() ScreenGui:Destroy() end)
    end)
    MinBtn.MouseButton1Click:Connect(function() SetMinimized(not Minimized) end)
    HideBtn.MouseButton1Click:Connect(ToggleVis)
    MobileBtn.MouseButton1Click:Connect(ToggleVis)

    UserInputService.InputBegan:Connect(function(inp, gp)
        if gp then return end
        if inp.KeyCode == toggleKey then ToggleVis() end
    end)

    local function SafeCall(fn, ...)
        if not fn then return end
        local args = { ... }
        if debugMode then
            local ok, err = pcall(fn, table.unpack(args))
            if not ok then
                Window:Notify({
                    Title    = "Debug Error",
                    Body     = tostring(err),
                    Type     = "error",
                    Duration = 8,
                })
            end
        else
            pcall(fn, table.unpack(args))
        end
    end

    -- ── SetActivePage ──────────────────────────────────────
    local function SetActivePage(name)
        ActivePage = name
        for n, btn in pairs(TabBtns) do
            local active = n == name
            Tween(btn, {
                BackgroundColor3 = active and T.SidebarActive or T.SidebarInactive
            }, 0.15)
            local lbl = btn:FindFirstChildWhichIsA("TextLabel")
            if lbl then Tween(lbl, { TextColor3 = active and T.PrimaryText or T.TextSub }, 0.15) end
            local ico = btn:FindFirstChildWhichIsA("ImageLabel")
            if ico then Tween(ico, { ImageColor3 = active and T.PrimaryText or T.Icon }, 0.15) end
        end
        for n, page in pairs(TabPages) do
            page.Visible = n == name
        end
    end

    -- ══════════════════════════════════════════════════════
    --  AddTab
    -- ══════════════════════════════════════════════════════
    function Window:AddTab(name, iconName)
        local TabBtn = New("TextButton", {
            Name             = "Tab_" .. name,
            Size             = UDim2.new(1, 0, 0, 38),
            BackgroundColor3 = T.SidebarInactive,
            Text             = "",
            AutoButtonColor  = false,
            BorderSizePixel  = 0,
            ZIndex           = 5,
            Parent           = SidebarScroll,
        })
        RegisterTheme(TabBtn, "BackgroundColor3", "SidebarInactive")
        Corner(TabBtn, 8)
        New("UIListLayout", {
            Padding           = UDim.new(0, 8),
            FillDirection     = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder         = Enum.SortOrder.LayoutOrder,
            Parent            = TabBtn,
        })
        Pad(TabBtn, 0, 10, 0, 10)

        if iconName and iconName ~= "" then
            local ico = NewIcon(iconName, 15, TabBtn, T.Icon)
            if ico then
                ico.LayoutOrder = 0
                ico.ZIndex      = 6
                RegisterTheme(ico, "ImageColor3", "Icon")
            end
        end

        local TabLbl = New("TextLabel", {
            BackgroundTransparency = 1,
            Text          = name,
            TextColor3    = T.TextSub,
            Font          = Enum.Font.GothamSemibold,
            TextSize      = 13,
            AutomaticSize = Enum.AutomaticSize.X,
            Size          = UDim2.fromOffset(0, 38),
            LayoutOrder   = 1,
            ZIndex        = 6,
            Parent        = TabBtn,
        })
        RegisterTheme(TabLbl, "TextColor3", "TextSub")

        local Page = New("Frame", {
            Name                   = "Page_" .. name,
            Size                   = UDim2.new(1, 0, 0, 0),
            AutomaticSize          = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Visible                = false,
            Parent                 = ContentScroll,
        })
        List(Page, 10)

        TabBtns[name]  = TabBtn
        TabPages[name] = Page

        TabBtn.MouseButton1Click:Connect(function() SetActivePage(name) end)
        if not ActivePage then SetActivePage(name) end

        local Tab = {}

        -- ════════════════════════════════════════════════
        --  AddSection
        -- ════════════════════════════════════════════════
        function Tab:AddSection(secName, collapsible)
            local SectionOuter = New("Frame", {
                Size                   = UDim2.new(1, 0, 0, 0),
                AutomaticSize          = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent                 = Page,
            })
            List(SectionOuter, 0)

            local HeaderBtn = New("TextButton", {
                Size             = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = T.SurfaceAlt,
                Text             = "",
                AutoButtonColor  = false,
                BorderSizePixel  = 0,
                ZIndex           = 3,
                Parent           = SectionOuter,
            })
            RegisterTheme(HeaderBtn, "BackgroundColor3", "SurfaceAlt")
            Corner(HeaderBtn, 8)
            New("UIListLayout", {
                Padding           = UDim.new(0, 6),
                FillDirection     = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder         = Enum.SortOrder.LayoutOrder,
                Parent            = HeaderBtn,
            })
            Pad(HeaderBtn, 0, 10, 0, 10)

            local SecLbl = New("TextLabel", {
                BackgroundTransparency = 1,
                Text          = (secName or ""):upper(),
                TextColor3    = T.TextMuted,
                Font          = Enum.Font.GothamBold,
                TextSize      = 10,
                AutomaticSize = Enum.AutomaticSize.X,
                Size          = UDim2.fromOffset(0, 30),
                LayoutOrder   = 1,
                ZIndex        = 4,
                Parent        = HeaderBtn,
            })
            RegisterTheme(SecLbl, "TextColor3", "TextMuted")

            local ChevronLbl = nil
            if collapsible then
                ChevronLbl = New("TextLabel", {
                    Size                   = UDim2.fromOffset(16, 30),
                    BackgroundTransparency = 1,
                    Text                   = "▾",
                    TextColor3             = T.TextMuted,
                    Font                   = Enum.Font.GothamBold,
                    TextSize               = 12,
                    LayoutOrder            = 0,
                    ZIndex                 = 4,
                    Parent                 = HeaderBtn,
                })
                RegisterTheme(ChevronLbl, "TextColor3", "TextMuted")
            end

            local Items = New("Frame", {
                Size             = UDim2.new(1, 0, 0, 0),
                AutomaticSize    = Enum.AutomaticSize.Y,
                BackgroundColor3 = T.Surface,
                BorderSizePixel  = 0,
                ZIndex           = 2,
                Parent           = SectionOuter,
            })
            RegisterTheme(Items, "BackgroundColor3", "Surface")
            Corner(Items, 8)
            local ItemsStroke = Stroke(Items, T.Border, 1)
            RegisterTheme(ItemsStroke, "Color", "Border")
            Pad(Items, 6, 8, 8, 8)
            List(Items, 5)

            local collapsed = false
            if collapsible then
                HeaderBtn.MouseButton1Click:Connect(function()
                    collapsed = not collapsed
                    Items.Visible = not collapsed
                    if ChevronLbl then
                        ChevronLbl.Text = collapsed and "▸" or "▾"
                    end
                end)
            end

            local order = 0
            local function NextOrder() order += 1; return order end

            local function ElemFrame(height)
                local f = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, height or 38),
                    BackgroundColor3 = T.SurfaceAlt,
                    BorderSizePixel  = 0,
                    LayoutOrder      = NextOrder(),
                    ZIndex           = 3,
                    Parent           = Items,
                })
                RegisterTheme(f, "BackgroundColor3", "SurfaceAlt")
                Corner(f, 7)
                return f
            end

            local function ElemLabel(parent, text, x)
                local lbl = New("TextLabel", {
                    Size                   = UDim2.new(0.6, 0, 1, 0),
                    Position               = UDim2.fromOffset(x or 10, 0),
                    BackgroundTransparency = 1,
                    Text                   = text or "",
                    TextColor3             = T.Text,
                    Font                   = Enum.Font.Gotham,
                    TextSize               = 13,
                    TextXAlignment         = Enum.TextXAlignment.Left,
                    ZIndex                 = 4,
                    Parent                 = parent,
                })
                RegisterTheme(lbl, "TextColor3", "Text")
                return lbl
            end

            local Section = {}

            -- ──────────────────────────────────────────
            --  BUTTON
            -- ──────────────────────────────────────────
            function Section:AddButton(c)
                c = c or {}
                local frame = ElemFrame(38)
                RegisterSearch(frame, c.Label or "button")

                local btn = New("TextButton", {
                    Size                   = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                   = "",
                    AutoButtonColor        = false,
                    ZIndex                 = 5,
                    Parent                 = frame,
                })

                local lx = 10
                if c.Icon and c.Icon ~= "" then
                    local ico = NewIcon(c.Icon, 15, frame, T.Icon)
                    if ico then
                        ico.Position = UDim2.fromOffset(10, 11)
                        ico.ZIndex   = 5
                        RegisterTheme(ico, "ImageColor3", "Icon")
                        lx = 32
                    end
                end

                local TitleLbl = New("TextLabel", {
                    Size                   = UDim2.new(0.6, 0, 1, 0),
                    Position               = UDim2.fromOffset(lx, 0),
                    BackgroundTransparency = 1,
                    Text                   = c.Label or "Button",
                    TextColor3             = T.Text,
                    Font                   = Enum.Font.Gotham,
                    TextSize               = 13,
                    TextXAlignment         = Enum.TextXAlignment.Left,
                    ZIndex                 = 4,
                    Parent                 = frame,
                })
                RegisterTheme(TitleLbl, "TextColor3", "Text")

                local ExecBtn = New("TextLabel", {
                    Size             = UDim2.fromOffset(72, 26),
                    Position         = UDim2.new(1, -80, 0.5, -13),
                    BackgroundColor3 = T.Primary,
                    Text             = c.ButtonText or "Execute",
                    TextColor3       = T.PrimaryText,
                    Font             = Enum.Font.GothamSemibold,
                    TextSize         = 11,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = frame,
                })
                RegisterTheme(ExecBtn, "BackgroundColor3", "Primary")
                RegisterTheme(ExecBtn, "TextColor3", "PrimaryText")
                Corner(ExecBtn, 5)

                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                btn.MouseEnter:Connect(function()
                    Tween(frame, { BackgroundColor3 = T.SurfaceHover }, 0.1)
                end)
                btn.MouseLeave:Connect(function()
                    Tween(frame, { BackgroundColor3 = T.SurfaceAlt }, 0.1)
                end)
                btn.MouseButton1Click:Connect(function()
                    Tween(ExecBtn, { BackgroundColor3 = T.PrimaryHover }, 0.08)
                    task.delay(0.16, function()
                        Tween(ExecBtn, { BackgroundColor3 = T.Primary }, 0.15)
                    end)
                    SafeCall(c.Callback)
                end)

                return {
                    SetTitle = function(v)
                        TitleLbl.Text = tostring(v)
                    end,
                    SetButtonText = function(v)
                        ExecBtn.Text = tostring(v)
                    end,
                    Fire = function()
                        SafeCall(c.Callback)
                    end,
                }
            end

            -- ──────────────────────────────────────────
            --  TOGGLE
            -- ──────────────────────────────────────────
            function Section:AddToggle(c)
                c = c or {}
                local frame = ElemFrame(38)
                RegisterSearch(frame, c.Label or "toggle")
                local state = c.Default == true

                ElemLabel(frame, c.Label or "Toggle", 10)

                local Track = New("Frame", {
                    Size             = UDim2.fromOffset(44, 24),
                    Position         = UDim2.new(1, -52, 0.5, -12),
                    BackgroundColor3 = state and T.ToggleOn or T.ToggleOff,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = frame,
                })
                Corner(Track, 12)

                local Thumb = New("Frame", {
                    Size             = UDim2.fromOffset(18, 18),
                    Position         = UDim2.fromOffset(state and 23 or 3, 3),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel  = 0,
                    ZIndex           = 6,
                    Parent           = Track,
                })
                Corner(Thumb, 9)

                local function SetState(v, skipCallback)
                    state = v == true
                    Tween(Track, { BackgroundColor3 = state and T.ToggleOn or T.ToggleOff }, 0.15)
                    Tween(Thumb, { Position = UDim2.fromOffset(state and 23 or 3, 3) }, 0.15)
                    if not skipCallback and c.Callback then
                        local ok, err = pcall(c.Callback, state)
                        if not ok then
                            warn("[NexusUI] Toggle '" .. tostring(c.Label) .. "' error: " .. tostring(err))
                        end
                    end
                end

                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                New("TextButton", {
                    Size                   = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                   = "",
                    AutoButtonColor        = false,
                    ZIndex                 = 7,
                    Parent                 = frame,
                }).MouseButton1Click:Connect(function() SetState(not state) end)

                local ctrl = {
                    Set = function(v)
                        SetState(v, false)
                    end,
                    SetSilent = function(v)
                        SetState(v, true)
                    end,
                    Get = function()
                        return state
                    end,
                    Toggle = function()
                        SetState(not state)
                    end,
                }

                if c.Flag then
                    Window._Flags = Window._Flags or {}
                    Window._Flags[c.Flag] = ctrl
                end
                return ctrl
            end

            -- ──────────────────────────────────────────
            --  CHECKBOX
            -- ──────────────────────────────────────────
            function Section:AddCheckbox(c)
                c = c or {}
                local frame = ElemFrame(38)
                RegisterSearch(frame, c.Label or "checkbox")
                local state = c.Default == true

                ElemLabel(frame, c.Label or "Checkbox", 40)

                local Box = New("Frame", {
                    Size             = UDim2.fromOffset(20, 20),
                    Position         = UDim2.fromOffset(10, 9),
                    BackgroundColor3 = state and T.Primary or T.ToggleOff,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = frame,
                })
                Corner(Box, 5)
                local BoxStroke = Stroke(Box, state and T.Primary or T.Border, 1.5)

                local Check = New("TextLabel", {
                    Size                   = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                   = "✓",
                    TextColor3             = Color3.fromRGB(255, 255, 255),
                    Font                   = Enum.Font.GothamBold,
                    TextSize               = 13,
                    Visible                = state,
                    ZIndex                 = 6,
                    Parent                 = Box,
                })

                local function SetState(v, skipCallback)
                    state = v == true
                    Tween(Box, { BackgroundColor3 = state and T.Primary or T.ToggleOff }, 0.15)
                    BoxStroke.Color = state and T.Primary or T.Border
                    Check.Visible   = state
                    if not skipCallback and c.Callback then
                        local ok, err = pcall(c.Callback, state)
                        if not ok then
                            warn("[NexusUI] Checkbox '" .. tostring(c.Label) .. "' error: " .. tostring(err))
                        end
                    end
                end

                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                New("TextButton", {
                    Size                   = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                   = "",
                    AutoButtonColor        = false,
                    ZIndex                 = 7,
                    Parent                 = frame,
                }).MouseButton1Click:Connect(function() SetState(not state) end)

                return {
                    Set = function(v)
                        SetState(v, false)
                    end,
                    SetSilent = function(v)
                        SetState(v, true)
                    end,
                    Get = function()
                        return state
                    end,
                    Toggle = function()
                        SetState(not state)
                    end,
                }
            end

            -- ──────────────────────────────────────────
            --  SLIDER
            -- ──────────────────────────────────────────
            function Section:AddSlider(c)
                c = c or {}
                local frame  = ElemFrame(54)
                RegisterSearch(frame, c.Label or "slider")
                local minVal = c.Min    or 0
                local maxVal = c.Max    or 100
                local step   = c.Step   or 1
                local suffix = c.Suffix or ""

                local function SnapToStep(v)
                    if step <= 0 then return v end
                    local snapped  = math.floor((v - minVal) / step + 0.5) * step + minVal
                    snapped        = math.clamp(snapped, minVal, maxVal)
                    local decimals = math.max(0, math.ceil(-math.log10(step)))
                    local factor   = 10 ^ decimals
                    return math.floor(snapped * factor + 0.5) / factor
                end

                local value = SnapToStep(math.clamp(c.Default or minVal, minVal, maxVal))

                local TopRow = New("Frame", {
                    Size                   = UDim2.new(1, -20, 0, 20),
                    Position               = UDim2.fromOffset(10, 7),
                    BackgroundTransparency = 1,
                    ZIndex                 = 4,
                    Parent                 = frame,
                })

                New("TextLabel", {
                    Size                   = UDim2.new(0.7, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                   = c.Label or "Slider",
                    TextColor3             = T.Text,
                    Font                   = Enum.Font.Gotham,
                    TextSize               = 13,
                    TextXAlignment         = Enum.TextXAlignment.Left,
                    ZIndex                 = 4,
                    Parent                 = TopRow,
                })

                local ValLbl = New("TextLabel", {
                    Size                   = UDim2.new(0.3, 0, 1, 0),
                    Position               = UDim2.new(0.7, 0, 0, 0),
                    BackgroundTransparency = 1,
                    Text                   = tostring(value) .. suffix,
                    TextColor3             = T.Primary,
                    Font                   = Enum.Font.GothamBold,
                    TextSize               = 12,
                    TextXAlignment         = Enum.TextXAlignment.Right,
                    ZIndex                 = 4,
                    Parent                 = TopRow,
                })
                RegisterTheme(ValLbl, "TextColor3", "Primary")

                local Fill, Handle
                local editActive = false

                local function UpdateVisuals(v, skipCallback)
                    value = SnapToStep(math.clamp(v, minVal, maxVal))
                    local fpct = (value - minVal) / (maxVal - minVal)
                    if Fill   then Fill.Size       = UDim2.new(fpct, 0, 1, 0) end
                    if Handle then Handle.Position = UDim2.new(fpct, -7, 0.5, -7) end
                    ValLbl.Text = tostring(value) .. suffix
                    if not skipCallback then
                        SafeCall(c.Callback, value)
                    end
                end

                local ValBtn = New("TextButton", {
                    Size                   = UDim2.new(0.3, 0, 1, 0),
                    Position               = UDim2.new(0.7, 0, 0, 0),
                    BackgroundTransparency = 1,
                    Text                   = "",
                    AutoButtonColor        = false,
                    ZIndex                 = 6,
                    Parent                 = TopRow,
                })

                ValBtn.MouseButton1Click:Connect(function()
                    if editActive then return end
                    editActive = true
                    ValLbl.Visible = false

                    local EditBox = New("TextBox", {
                        Size             = UDim2.new(0.3, 0, 1, -2),
                        Position         = UDim2.new(0.7, 0, 0, 1),
                        BackgroundColor3 = T.BackgroundDeep,
                        Text             = tostring(value),
                        TextColor3       = T.Primary,
                        Font             = Enum.Font.GothamBold,
                        TextSize         = 12,
                        TextXAlignment   = Enum.TextXAlignment.Center,
                        BorderSizePixel  = 0,
                        ClearTextOnFocus = true,
                        ZIndex           = 10,
                        Parent           = TopRow,
                    })
                    Corner(EditBox, 4)
                    local ES = Stroke(EditBox, T.Primary, 1.5)

                    local function Commit()
                        local n = tonumber(EditBox.Text)
                        if n then
                            UpdateVisuals(n, false)
                        else
                            Tween(ES, { Color = Color3.fromHex("#ef4444") }, 0.08)
                            task.delay(0.3, function() Tween(ES, { Color = T.Primary }, 0.15) end)
                            return
                        end
                        EditBox:Destroy()
                        ValLbl.Visible = true
                        editActive = false
                    end

                    EditBox.FocusLost:Connect(Commit)
                    EditBox:CaptureFocus()
                end)

                local Track = New("Frame", {
                    Size             = UDim2.new(1, -20, 0, 5),
                    Position         = UDim2.fromOffset(10, 37),
                    BackgroundColor3 = T.SliderTrack,
                    BorderSizePixel  = 0,
                    ZIndex           = 4,
                    Parent           = frame,
                })
                RegisterTheme(Track, "BackgroundColor3", "SliderTrack")
                Corner(Track, 3)

                Fill = New("Frame", {
                    Size             = UDim2.new((value - minVal) / (maxVal - minVal), 0, 1, 0),
                    BackgroundColor3 = T.SliderFill,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = Track,
                })
                RegisterTheme(Fill, "BackgroundColor3", "SliderFill")
                Corner(Fill, 3)

                Handle = New("Frame", {
                    Size             = UDim2.fromOffset(15, 15),
                    Position         = UDim2.new((value - minVal) / (maxVal - minVal), -7, 0.5, -7),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel  = 0,
                    ZIndex           = 6,
                    Parent           = Track,
                })
                Corner(Handle, 8)
                Stroke(Handle, T.Primary, 2)

                local dragging = false

                local function UpdateSlider(x)
                    local pct = math.clamp((x - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
                    UpdateVisuals(minVal + (maxVal - minVal) * pct, false)
                end

                Track.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1
                    or i.UserInputType == Enum.UserInputType.Touch then
                        dragging = true; UpdateSlider(i.Position.X)
                    end
                end)
                Handle.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1
                    or i.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                    end
                end)
                UserInputService.InputChanged:Connect(function(i)
                    if not dragging then return end
                    if i.UserInputType == Enum.UserInputType.MouseMovement
                    or i.UserInputType == Enum.UserInputType.Touch then
                        UpdateSlider(i.Position.X)
                    end
                end)
                UserInputService.InputEnded:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1
                    or i.UserInputType == Enum.UserInputType.Touch then
                        dragging = false
                    end
                end)

                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                return {
                    Set = function(v)
                        UpdateVisuals(v, false)
                    end,
                    SetSilent = function(v)
                        UpdateVisuals(v, true)
                    end,
                    Get = function()
                        return value
                    end,
                    Min = function(newMin)
                        minVal = newMin
                        UpdateVisuals(math.clamp(value, minVal, maxVal), true)
                    end,
                    Max = function(newMax)
                        maxVal = newMax
                        UpdateVisuals(math.clamp(value, minVal, maxVal), true)
                    end,
                    SetStep = function(newStep)
                        step = newStep
                        UpdateVisuals(value, true)
                    end,
                    SetRange = function(newMin, newMax)
                        minVal = newMin
                        maxVal = newMax
                        UpdateVisuals(math.clamp(value, minVal, maxVal), true)
                    end,
                }
            end

            -- ──────────────────────────────────────────
            --  DROPDOWN
            -- ──────────────────────────────────────────
            function Section:AddDropdown(c)
                c = c or {}
                local frame    = ElemFrame(38)
                RegisterSearch(frame, c.Label or "dropdown")
                local opts     = {}
                for _, v in ipairs(c.Options or {}) do
                    table.insert(opts, v)
                end
                local selected = c.Default or opts[1] or "Select..."
                local open     = false

                ElemLabel(frame, c.Label or "Dropdown", 10)

                local SelBtn = New("TextButton", {
                    Size             = UDim2.fromOffset(138, 27),
                    Position         = UDim2.new(1, -146, 0.5, -13),
                    BackgroundColor3 = T.BackgroundDeep,
                    Text             = tostring(selected) .. " ▾",
                    TextColor3       = T.Text,
                    Font             = Enum.Font.Gotham,
                    TextSize         = 12,
                    AutoButtonColor  = false,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = frame,
                })
                RegisterTheme(SelBtn, "BackgroundColor3", "BackgroundDeep")
                RegisterTheme(SelBtn, "TextColor3", "Text")
                Corner(SelBtn, 6)
                Stroke(SelBtn, T.Border, 1)

                local DropList = New("Frame", {
                    Size             = UDim2.fromOffset(138, 0),
                    Position         = UDim2.new(1, -146, 1, 4),
                    BackgroundColor3 = T.Surface,
                    BorderSizePixel  = 0,
                    ZIndex           = 60,
                    ClipsDescendants = true,
                    Visible          = false,
                    Parent           = frame,
                })
                RegisterTheme(DropList, "BackgroundColor3", "Surface")
                Corner(DropList, 7)
                Stroke(DropList, T.Border, 1)
                New("UIListLayout", {
                    Padding   = UDim.new(0, 2),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Parent    = DropList,
                })
                New("UIPadding", {
                    PaddingTop    = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingLeft   = UDim.new(0, 4),
                    PaddingRight  = UDim.new(0, 4),
                    Parent        = DropList,
                })

                local optionBtns = {}

                local function Close()
                    open = false
                    Tween(DropList, { Size = UDim2.fromOffset(138, 0) }, 0.15)
                    task.delay(0.16, function() DropList.Visible = false end)
                end

                local function Open()
                    open = true
                    DropList.Visible = true
                    Tween(DropList, { Size = UDim2.fromOffset(138, #opts * 29 + 8) }, 0.15)
                end

                local function RefreshColors()
                    for _, btn in ipairs(optionBtns) do
                        if btn and btn.Parent then
                            btn.TextColor3 = btn.Text == tostring(selected) and T.Primary or T.Text
                        end
                    end
                end

                local function AddOption(optName)
                    local ob = New("TextButton", {
                        Size             = UDim2.new(1, 0, 0, 27),
                        BackgroundColor3 = T.SurfaceAlt,
                        Text             = tostring(optName),
                        TextColor3       = optName == selected and T.Primary or T.Text,
                        Font             = Enum.Font.Gotham,
                        TextSize         = 12,
                        AutoButtonColor  = false,
                        ZIndex           = 61,
                        Parent           = DropList,
                    })
                    RegisterTheme(ob, "BackgroundColor3", "SurfaceAlt")
                    Corner(ob, 5)
                    ob.MouseButton1Click:Connect(function()
                        selected = optName
                        SelBtn.Text = tostring(selected) .. " ▾"
                        RefreshColors()
                        Close()
                        SafeCall(c.Callback, selected)
                    end)
                    ob.MouseEnter:Connect(function() Tween(ob, { BackgroundColor3 = T.SurfaceHover }, 0.1) end)
                    ob.MouseLeave:Connect(function() Tween(ob, { BackgroundColor3 = T.SurfaceAlt  }, 0.1) end)
                    table.insert(optionBtns, ob)
                    return ob
                end

                for _, opt in ipairs(opts) do
                    AddOption(opt)
                end

                SelBtn.MouseButton1Click:Connect(function()
                    if open then Close() else Open() end
                end)

                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                return {
                    Select = function(v)
                        local found = false
                        for _, opt in ipairs(opts) do
                            if opt == v then found = true; break end
                        end
                        if not found then
                            warn("[NexusUI] Dropdown: option '" .. tostring(v) .. "' not found")
                            return
                        end
                        selected = v
                        SelBtn.Text = tostring(selected) .. " ▾"
                        RefreshColors()
                        SafeCall(c.Callback, selected)
                    end,
                    SelectSilent = function(v)
                        selected = v
                        SelBtn.Text = tostring(selected) .. " ▾"
                        RefreshColors()
                    end,
                    Add = function(v)
                        v = tostring(v)
                        for _, opt in ipairs(opts) do
                            if opt == v then return end
                        end
                        table.insert(opts, v)
                        AddOption(v)
                        if open then
                            Tween(DropList, { Size = UDim2.fromOffset(138, #opts * 29 + 8) }, 0.1)
                        end
                    end,
                    Remove = function(v)
                        v = tostring(v)
                        for i, opt in ipairs(opts) do
                            if opt == v then table.remove(opts, i); break end
                        end
                        for _, btn in ipairs(optionBtns) do
                            if btn and btn.Parent and btn.Text == v then
                                btn:Destroy(); break
                            end
                        end
                        local newBtns = {}
                        for _, btn in ipairs(optionBtns) do
                            if btn and btn.Parent then
                                table.insert(newBtns, btn)
                            end
                        end
                        optionBtns = newBtns
                        if selected == v then
                            selected = opts[1] or "Select..."
                            SelBtn.Text = tostring(selected) .. " ▾"
                        end
                        if open then
                            Tween(DropList, { Size = UDim2.fromOffset(138, #opts * 29 + 8) }, 0.1)
                        end
                    end,
                    Refresh = function(newOpts)
                        for _, btn in ipairs(optionBtns) do
                            if btn and btn.Parent then btn:Destroy() end
                        end
                        optionBtns = {}
                        opts = {}
                        for _, v in ipairs(newOpts or {}) do
                            table.insert(opts, v)
                            AddOption(v)
                        end
                        selected = opts[1] or "Select..."
                        SelBtn.Text = tostring(selected) .. " ▾"
                        if open then
                            Tween(DropList, { Size = UDim2.fromOffset(138, #opts * 29 + 8) }, 0.1)
                        end
                    end,
                    Clear = function()
                        for _, btn in ipairs(optionBtns) do
                            if btn and btn.Parent then btn:Destroy() end
                        end
                        optionBtns = {}
                        opts = {}
                        selected = "Select..."
                        SelBtn.Text = "Select... ▾"
                        if open then Close() end
                    end,
                    Get = function()
                        return selected
                    end,
                    GetOptions = function()
                        local copy = {}
                        for _, v in ipairs(opts) do table.insert(copy, v) end
                        return copy
                    end,
                }
            end

            -- ──────────────────────────────────────────
            --  TEXT INPUT
            -- ──────────────────────────────────────────
            function Section:AddTextInput(c)
                c = c or {}
                local frame = ElemFrame(38)
                RegisterSearch(frame, c.Label or "input")
                ElemLabel(frame, c.Label or "Input", 10)

                local Box = New("TextBox", {
                    Size              = UDim2.fromOffset(155, 27),
                    Position          = UDim2.new(1, -163, 0.5, -13),
                    BackgroundColor3  = T.BackgroundDeep,
                    Text              = c.Default or "",
                    PlaceholderText   = c.Placeholder or "...",
                    TextColor3        = T.Text,
                    PlaceholderColor3 = T.TextMuted,
                    Font              = Enum.Font.Gotham,
                    TextSize          = 12,
                    BorderSizePixel   = 0,
                    ClearTextOnFocus  = c.ClearOnFocus ~= false,
                    ZIndex            = 5,
                    Parent            = frame,
                })
                RegisterTheme(Box, "BackgroundColor3", "BackgroundDeep")
                RegisterTheme(Box, "TextColor3", "Text")
                Corner(Box, 6)
                local BS = Stroke(Box, T.Border, 1)

                Box.Focused:Connect(function() Tween(BS, { Color = T.Primary }, 0.15) end)
                Box.FocusLost:Connect(function()
                    Tween(BS, { Color = T.Border }, 0.15)
                    SafeCall(c.Callback, Box.Text)
                end)
                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                return {
                    SetValue = function(v) Box.Text = tostring(v) end,
                    GetValue = function() return Box.Text end,
                    Set      = function(v) Box.Text = tostring(v) end,
                    Get      = function() return Box.Text end,
                }
            end

            -- ──────────────────────────────────────────
            --  KEYBIND
            -- ──────────────────────────────────────────
            function Section:AddKeybind(c)
                c = c or {}
                local frame     = ElemFrame(38)
                RegisterSearch(frame, c.Label or "keybind")
                local current   = c.Default or Enum.KeyCode.Unknown
                local listening = false

                ElemLabel(frame, c.Label or "Keybind", 10)

                local KBtn = New("TextButton", {
                    Size             = UDim2.fromOffset(95, 27),
                    Position         = UDim2.new(1, -103, 0.5, -13),
                    BackgroundColor3 = T.BackgroundDeep,
                    Text             = current.Name,
                    TextColor3       = T.Primary,
                    Font             = Enum.Font.GothamBold,
                    TextSize         = 11,
                    AutoButtonColor  = false,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = frame,
                })
                RegisterTheme(KBtn, "BackgroundColor3", "BackgroundDeep")
                Corner(KBtn, 6)
                Stroke(KBtn, T.Primary, 1)

                KBtn.MouseButton1Click:Connect(function()
                    listening = true
                    KBtn.Text       = "..."
                    KBtn.TextColor3 = T.TextSub
                end)
                UserInputService.InputBegan:Connect(function(i, gp)
                    if listening and i.UserInputType == Enum.UserInputType.Keyboard then
                        listening = false
                        current   = i.KeyCode
                        KBtn.Text       = current.Name
                        KBtn.TextColor3 = T.Primary
                        SafeCall(c.Callback, current)
                    end
                end)
                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                return {
                    Get      = function() return current end,
                    GetValue = function() return current end,
                    Set      = function(k) current = k; KBtn.Text = k.Name end,
                    SetValue = function(k) current = k; KBtn.Text = k.Name end,
                }
            end

            -- ──────────────────────────────────────────
            --  COLOR PICKER
            -- ──────────────────────────────────────────
            function Section:AddColorPicker(c)
                c = c or {}
                local frame    = ElemFrame(38)
                RegisterSearch(frame, c.Label or "color")
                local color    = c.Default or Color3.fromRGB(255, 0, 0)
                local hue, sat, val = color:ToHSV()
                local expanded = false

                ElemLabel(frame, c.Label or "Color", 10)

                local Swatch = New("TextButton", {
                    Size             = UDim2.fromOffset(58, 24),
                    Position         = UDim2.new(1, -68, 0.5, -12),
                    BackgroundColor3 = color,
                    Text             = "",
                    AutoButtonColor  = false,
                    BorderSizePixel  = 0,
                    ZIndex           = 5,
                    Parent           = frame,
                })
                Corner(Swatch, 5)
                Stroke(Swatch, T.Border, 1)

                local Panel = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, 0),
                    Position         = UDim2.fromOffset(0, 44),
                    BackgroundColor3 = T.Surface,
                    BorderSizePixel  = 0,
                    ZIndex           = 30,
                    Visible          = false,
                    Parent           = frame,
                })
                RegisterTheme(Panel, "BackgroundColor3", "Surface")
                Corner(Panel, 8)
                Stroke(Panel, T.Border, 1)
                Pad(Panel, 8, 8, 10, 8)

                local SVO = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, 105),
                    BackgroundColor3 = Color3.fromHSV(hue, 1, 1),
                    BorderSizePixel  = 0,
                    ZIndex           = 31,
                    ClipsDescendants = true,
                    Parent           = Panel,
                })
                Corner(SVO, 6)

                local WO = New("Frame", { Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0, ZIndex=32, Parent=SVO })
                New("UIGradient", { Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(255,255,255)), Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}), Parent=WO })
                local BO = New("Frame", { Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromRGB(0,0,0), BorderSizePixel=0, ZIndex=33, Parent=SVO })
                New("UIGradient", { Color=ColorSequence.new(Color3.fromRGB(0,0,0),Color3.fromRGB(0,0,0)), Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}), Rotation=90, Parent=BO })

                local SVC = New("Frame", { Size=UDim2.fromOffset(14,14), Position=UDim2.new(sat,-7,1-val,-7), BackgroundColor3=color, BorderSizePixel=0, ZIndex=35, Parent=SVO })
                Corner(SVC, 7)
                Stroke(SVC, Color3.fromRGB(255,255,255), 2)
                local SVHIT = New("TextButton", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=37, Parent=SVO })

                local HB = New("Frame", { Size=UDim2.new(1,0,0,12), Position=UDim2.fromOffset(0,113), BorderSizePixel=0, ZIndex=31, ClipsDescendants=true, Parent=Panel })
                Corner(HB, 6)
                New("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0,    Color3.fromHSV(0,    1,1)),
                        ColorSequenceKeypoint.new(0.167,Color3.fromHSV(0.167,1,1)),
                        ColorSequenceKeypoint.new(0.333,Color3.fromHSV(0.333,1,1)),
                        ColorSequenceKeypoint.new(0.5,  Color3.fromHSV(0.5,  1,1)),
                        ColorSequenceKeypoint.new(0.667,Color3.fromHSV(0.667,1,1)),
                        ColorSequenceKeypoint.new(0.833,Color3.fromHSV(0.833,1,1)),
                        ColorSequenceKeypoint.new(1,    Color3.fromHSV(1,    1,1)),
                    }),
                    Parent = HB,
                })

                local HT = New("Frame", { Size=UDim2.fromOffset(14,18), Position=UDim2.new(hue,-7,0.5,-9), BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0, ZIndex=33, Parent=HB })
                Corner(HT, 4)
                Stroke(HT, Color3.fromRGB(180,180,200), 1.5)
                local HBHIT = New("TextButton", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=35, Parent=HB })

                local BR = New("Frame", { Size=UDim2.new(1,0,0,26), Position=UDim2.fromOffset(0,133), BackgroundTransparency=1, ZIndex=31, Parent=Panel })
                local PS = New("Frame", { Size=UDim2.fromOffset(26,26), BackgroundColor3=color, BorderSizePixel=0, ZIndex=32, Parent=BR })
                Corner(PS, 5)
                Stroke(PS, T.Border, 1)

                local HL = New("TextLabel", {
                    Size             = UDim2.new(1,-34,1,0),
                    Position         = UDim2.fromOffset(34,0),
                    BackgroundColor3 = T.BackgroundDeep,
                    Text             = string.format("#%02X%02X%02X", math.floor(color.R*255), math.floor(color.G*255), math.floor(color.B*255)),
                    TextColor3       = T.Primary,
                    Font             = Enum.Font.GothamBold,
                    TextSize         = 12,
                    TextXAlignment   = Enum.TextXAlignment.Center,
                    BorderSizePixel  = 0,
                    ZIndex           = 32,
                    Parent           = BR,
                })
                RegisterTheme(HL, "BackgroundColor3", "BackgroundDeep")
                RegisterTheme(HL, "TextColor3", "Primary")
                Corner(HL, 5)
                Stroke(HL, T.Border, 1)

                Panel.Size = UDim2.new(1, 0, 0, 167)

                local function Rebuild()
                    color = Color3.fromHSV(hue, sat, val)
                    SVO.BackgroundColor3       = Color3.fromHSV(hue, 1, 1)
                    SVC.Position               = UDim2.new(sat, -7, 1-val, -7)
                    SVC.BackgroundColor3       = color
                    HT.Position                = UDim2.new(hue, -7, 0.5, -9)
                    Swatch.BackgroundColor3    = color
                    PS.BackgroundColor3        = color
                    HL.Text = string.format("#%02X%02X%02X", math.floor(color.R*255), math.floor(color.G*255), math.floor(color.B*255))
                    SafeCall(c.Callback, color)
                end

                local svDrag, hueDrag = false, false

                local function USV(p)
                    sat = math.clamp((p.X - SVO.AbsolutePosition.X) / SVO.AbsoluteSize.X, 0, 1)
                    val = math.clamp(1 - (p.Y - SVO.AbsolutePosition.Y) / SVO.AbsoluteSize.Y, 0, 1)
                    Rebuild()
                end
                local function UHue(p)
                    hue = math.clamp((p.X - HB.AbsolutePosition.X) / HB.AbsoluteSize.X, 0, 1)
                    Rebuild()
                end

                SVHIT.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        svDrag = true; USV(i.Position)
                    end
                end)
                HBHIT.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        hueDrag = true; UHue(i.Position)
                    end
                end)
                UserInputService.InputChanged:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
                        if svDrag  then USV(i.Position)  end
                        if hueDrag then UHue(i.Position) end
                    end
                end)
                UserInputService.InputEnded:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        svDrag = false; hueDrag = false
                    end
                end)

                Swatch.MouseButton1Click:Connect(function()
                    expanded = not expanded
                    Panel.Visible = expanded
                    if expanded then
                        Tween(Panel, { Size = UDim2.new(1,0,0,167) }, 0.2, Enum.EasingStyle.Quart)
                    else
                        Tween(Panel, { Size = UDim2.new(1,0,0,0) }, 0.15)
                        task.delay(0.16, function() Panel.Visible = false end)
                    end
                end)
                if c.Tooltip then AttachTooltip(frame, c.Tooltip) end

                return {
                    Set = function(col)
                        color = col
                        hue, sat, val = col:ToHSV()
                        Rebuild()
                    end,
                    SetValue = function(col)
                        color = col
                        hue, sat, val = col:ToHSV()
                        Rebuild()
                    end,
                    Get      = function() return color end,
                    GetValue = function() return color end,
                }
            end

            -- ──────────────────────────────────────────
            --  PARAGRAPH
            -- ──────────────────────────────────────────
            function Section:AddParagraph(c)
                c = c or {}
                local frame = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, 0),
                    AutomaticSize    = Enum.AutomaticSize.Y,
                    BackgroundColor3 = T.SurfaceAlt,
                    BorderSizePixel  = 0,
                    LayoutOrder      = NextOrder(),
                    ZIndex           = 3,
                    Parent           = Items,
                })
                RegisterTheme(frame, "BackgroundColor3", "SurfaceAlt")
                Corner(frame, 7)
                Pad(frame, 10, 12, 10, 12)
                List(frame, 4)
                RegisterSearch(frame, (c.Title or "") .. " " .. (c.Body or ""))

                local titleLbl = nil
                if c.Title and c.Title ~= "" then
                    titleLbl = New("TextLabel", {
                        Size                   = UDim2.new(1,0,0,0),
                        AutomaticSize          = Enum.AutomaticSize.Y,
                        BackgroundTransparency = 1,
                        Text                   = c.Title,
                        TextColor3             = T.Text,
                        Font                   = Enum.Font.GothamBold,
                        TextSize               = 13,
                        TextXAlignment         = Enum.TextXAlignment.Left,
                        TextWrapped            = true,
                        ZIndex                 = 4,
                        Parent                 = frame,
                    })
                    RegisterTheme(titleLbl, "TextColor3", "Text")
                end

                local bodyLbl = New("TextLabel", {
                    Size                   = UDim2.new(1,0,0,0),
                    AutomaticSize          = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Text                   = c.Body or "",
                    TextColor3             = T.TextSub,
                    Font                   = Enum.Font.Gotham,
                    TextSize               = 12,
                    TextXAlignment         = Enum.TextXAlignment.Left,
                    TextWrapped            = true,
                    ZIndex                 = 4,
                    Parent                 = frame,
                })
                RegisterTheme(bodyLbl, "TextColor3", "TextSub")

                return {
                    SetTitle = function(v)
                        if titleLbl then titleLbl.Text = tostring(v) end
                    end,
                    SetBody = function(v)
                        bodyLbl.Text = tostring(v)
                    end,
                }
            end

            -- ──────────────────────────────────────────
            --  TAB SECTION
            -- ──────────────────────────────────────────
            function Section:AddTabSection(c)
                c = c or {}
                local tabs = c.Tabs or {}
                local ctr = New("Frame", { Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, LayoutOrder=NextOrder(), Parent=Items })
                List(ctr, 4)

                local bar = New("Frame", { Size=UDim2.new(1,0,0,30), BackgroundColor3=T.BackgroundDeep, BorderSizePixel=0, Parent=ctr })
                RegisterTheme(bar, "BackgroundColor3", "BackgroundDeep")
                Corner(bar, 7)
                New("UIListLayout", { Padding=UDim.new(0,3), FillDirection=Enum.FillDirection.Horizontal, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Parent=bar })
                Pad(bar, 4, 4, 4, 4)

                local pc = New("Frame", { Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Parent=ctr })
                local pages, btns, active = {}, {}, nil

                local function SA(n)
                    active = n
                    for k, b in pairs(btns) do
                        local a = k == n
                        Tween(b, { BackgroundColor3 = a and T.Primary or T.SurfaceAlt }, 0.12)
                        local lb = b:FindFirstChildWhichIsA("TextLabel")
                        if lb then Tween(lb, { TextColor3 = a and T.PrimaryText or T.TextSub }, 0.12) end
                    end
                    for k, p in pairs(pages) do p.Visible = k == n end
                end

                local result = {}
                for _, n in ipairs(tabs) do
                    local sb = New("TextButton", { Size=UDim2.new(0,0,1,0), AutomaticSize=Enum.AutomaticSize.X, BackgroundColor3=T.SurfaceAlt, Text=n, TextColor3=T.TextSub, Font=Enum.Font.GothamSemibold, TextSize=11, AutoButtonColor=false, BorderSizePixel=0, ZIndex=5, Parent=bar })
                    RegisterTheme(sb, "BackgroundColor3", "SurfaceAlt")
                    Corner(sb, 5); Pad(sb, 0, 8, 0, 8)
                    btns[n] = sb
                    local sp = New("Frame", { Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, Visible=false, Parent=pc })
                    List(sp, 5)
                    pages[n] = sp; result[n] = sp
                    sb.MouseButton1Click:Connect(function() SA(n) end)
                end
                if #tabs > 0 then SA(tabs[1]) end
                return result
            end

            return Section
        end -- AddSection

        return Tab
    end -- AddTab

    -- ════════════════════════════════════════════════════════
    --  NOTIFY
    -- ════════════════════════════════════════════════════════

    local notifIcons = {
        info    = "info",
        success = "circle-check",
        warning = "triangle-alert",
        error   = "circle-x",
    }
    local notifColors = {
        info    = Color3.fromHex("#6366f1"),
        success = Color3.fromHex("#22c55e"),
        warning = Color3.fromHex("#f59e0b"),
        error   = Color3.fromHex("#ef4444"),
    }

    function Window:Notify(c)
        c = c or {}
        local dur   = c.Duration or 4
        local nType = c.Type or "info"
        local nc    = notifColors[nType] or T.Primary

        local NF = New("Frame", {
            Size                   = UDim2.fromOffset(300, 72),
            BackgroundColor3       = T.NotifBg,
            BorderSizePixel        = 0,
            BackgroundTransparency = 1,
            ZIndex                 = 501,
            Parent                 = NotifHolder,
        })
        Corner(NF, 10)
        Stroke(NF, nc, 1, 0.5)

        New("Frame", {
            Size             = UDim2.new(0, 3, 1, -16),
            Position         = UDim2.fromOffset(0, 8),
            BackgroundColor3 = nc,
            BorderSizePixel  = 0,
            ZIndex           = 502,
            Parent           = NF,
        })

        local nIco = NewIcon(notifIcons[nType] or "info", 16, NF, nc)
        if nIco then
            nIco.Position = UDim2.fromOffset(14, 12)
            nIco.ZIndex   = 503
        end

        -- Title + body vertical stack
        local NTextBlock = New("Frame", {
            Size                   = UDim2.new(1, -22, 1, -18),
            Position               = UDim2.fromOffset(14, 9),
            BackgroundTransparency = 1,
            ZIndex                 = 503,
            Parent                 = NF,
        })
        New("UIListLayout", {
            Padding           = UDim.new(0, 2),
            FillDirection     = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder         = Enum.SortOrder.LayoutOrder,
            Parent            = NTextBlock,
        })

        New("TextLabel", {
            Size                   = UDim2.new(1, 0, 0, 18),
            BackgroundTransparency = 1,
            Text                   = c.Title or "Notification",
            TextColor3             = T.Text,
            Font                   = Enum.Font.GothamBold,
            TextSize               = 13,
            TextXAlignment         = Enum.TextXAlignment.Left,
            LayoutOrder            = 1,
            ZIndex                 = 504,
            Parent                 = NTextBlock,
        })

        New("TextLabel", {
            Size                   = UDim2.new(1, 0, 0, 0),
            AutomaticSize          = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Text                   = c.Body or "",
            TextColor3             = T.TextSub,
            Font                   = Enum.Font.Gotham,
            TextSize               = 12,
            TextXAlignment         = Enum.TextXAlignment.Left,
            TextWrapped            = true,
            LayoutOrder            = 2,
            ZIndex                 = 504,
            Parent                 = NTextBlock,
        })

        local PT = New("Frame", { Size=UDim2.new(1,-16,0,2), Position=UDim2.new(0,14,1,-8), BackgroundColor3=T.SurfaceHover, BorderSizePixel=0, ZIndex=503, Parent=NF })
        Corner(PT, 1)
        local PF = New("Frame", { Size=UDim2.new(1,0,1,0), BackgroundColor3=nc, BorderSizePixel=0, ZIndex=504, Parent=PT })
        Corner(PF, 1)

        Tween(NF, { BackgroundTransparency = 0 }, 0.25)
        Tween(PF, { Size = UDim2.new(0,0,1,0) }, dur, Enum.EasingStyle.Linear)

        task.delay(dur, function()
            Tween(NF, { BackgroundTransparency = 1, Position = NF.Position + UDim2.fromOffset(20,0) }, 0.3)
            task.delay(0.31, function() NF:Destroy() end)
        end)

        return NF
    end

    -- ════════════════════════════════════════════════════════
    --  SetTheme
    -- ════════════════════════════════════════════════════════
    function Window:SetTheme(name)
        local newT = ThemeDefs[name]
        if not newT then
            warn("[NexusUI] Unknown theme: " .. tostring(name))
            return
        end
        T = newT
        ApplyTheme(newT, true)
    end

    function Window:GetThemes()
        local list = {}
        for k in pairs(ThemeDefs) do table.insert(list, k) end
        return list
    end

    function Window:AddTheme(name, def)
        ThemeDefs[name] = def
    end

    Window._ScreenGui = ScreenGui
    Window._MainFrame = Win
    Window._Flags     = {}

    Win.GroupTransparency = 1
    Tween(Win, { GroupTransparency = 0 }, 0.35, Enum.EasingStyle.Quart)

    return Window
end

return NexusUI
