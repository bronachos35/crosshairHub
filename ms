local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Create the Window
local Window = Rayfield:CreateWindow({
   Name = "Mobile Crosshair Hub | Delta",
   LoadingTitle = "Loading Crosshair...",
   LoadingSubtitle = "by Gemini",
   ConfigurationSaving = {
      Enabled = false
   },
   Discord = {
      Enabled = false
   }
})

-- State Variables
local CrosshairEnabled = false
local HideGameCrosshair = false 
local StarOfDavidEnabled = false 
local SnowflakeEnabled = false 
local YinYangEnabled = false 
local CounterBloxEnabled = false
local CoolCrosshairEnabled = false 
local DaHoodEnabled = false 
local StrawHatsEnabled = false
local KittenEnabled = false
local Crosshair2Enabled = false
local Crosshair3Enabled = false
local DotEnabled = false
local RainbowEnabled = false
local SpinEnabled = false
local OutlineEnabled = true 
local SpinSpeed = 50 

local CrosshairColor = Color3.fromRGB(255, 0, 0) -- Used for generated Lines/Dots
local CrosshairSize = 40
local CrosshairThickness = 3
local CurrentRotation = 0

-- Safely get PlayerGui for rendering on Mobile
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TargetGuiParent = LocalPlayer:WaitForChild("PlayerGui")

-- Create the Crosshair Core GUI Elements
local CrosshairGui = Instance.new("ScreenGui")
CrosshairGui.Name = "DeltaMobileCrosshair_V20"
CrosshairGui.ResetOnSpawn = false
CrosshairGui.IgnoreGuiInset = true
CrosshairGui.DisplayOrder = 999999 
CrosshairGui.Enabled = false
CrosshairGui.Parent = TargetGuiParent

-- Master Rotation Frame
local RotationHolder = Instance.new("Frame")
RotationHolder.Name = "RotationHolder"
RotationHolder.AnchorPoint = Vector2.new(0.5, 0.5)
RotationHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
RotationHolder.Size = UDim2.new(0, 200, 0, 200)
RotationHolder.BackgroundTransparency = 1
RotationHolder.BorderSizePixel = 0
RotationHolder.Parent = CrosshairGui

-- Horizontal Core & Outline
local HorizontalOutline = Instance.new("Frame")
HorizontalOutline.Name = "HorizontalOutline"
HorizontalOutline.AnchorPoint = Vector2.new(0.5, 0.5)
HorizontalOutline.Position = UDim2.new(0.5, 0, 0.5, 0)
HorizontalOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
HorizontalOutline.BorderSizePixel = 0
HorizontalOutline.ZIndex = 9
HorizontalOutline.Parent = RotationHolder

local HorizontalLine = Instance.new("Frame")
HorizontalLine.Name = "Horizontal"
HorizontalLine.AnchorPoint = Vector2.new(0.5, 0.5)
HorizontalLine.Position = UDim2.new(0.5, 0, 0.5, 0)
HorizontalLine.BorderSizePixel = 0
HorizontalLine.ZIndex = 10
HorizontalLine.Parent = HorizontalOutline

-- Vertical Core & Outline
local VerticalOutline = Instance.new("Frame")
VerticalOutline.Name = "VerticalOutline"
VerticalOutline.AnchorPoint = Vector2.new(0.5, 0.5)
VerticalOutline.Position = UDim2.new(0.5, 0, 0.5, 0)
VerticalOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
VerticalOutline.BorderSizePixel = 0
VerticalOutline.ZIndex = 9
VerticalOutline.Parent = RotationHolder

local VerticalLine = Instance.new("Frame")
VerticalLine.Name = "Vertical"
VerticalLine.AnchorPoint = Vector2.new(0.5, 0.5)
VerticalLine.Position = UDim2.new(0.5, 0, 0.5, 0)
VerticalLine.BorderSizePixel = 0
VerticalLine.ZIndex = 10
VerticalLine.Parent = VerticalOutline

-- Dot Crosshair Framework
local DotOutline = Instance.new("Frame")
DotOutline.Name = "DotOutline"
DotOutline.AnchorPoint = Vector2.new(0.5, 0.5)
DotOutline.Position = UDim2.new(0.5, 0, 0.5, 0)
DotOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
DotOutline.BorderSizePixel = 0
DotOutline.ZIndex = 11
DotOutline.Visible = false
DotOutline.Parent = CrosshairGui

local DotCore = Instance.new("Frame")
DotCore.Name = "DotCore"
DotCore.AnchorPoint = Vector2.new(0.5, 0.5)
DotCore.Position = UDim2.new(0.5, 0, 0.5, 0)
DotCore.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
DotCore.BorderSizePixel = 0
DotCore.ZIndex = 12
DotCore.Parent = DotOutline

-- Star of David Crosshair Decal
local StarOfDavidCrosshair = Instance.new("ImageLabel")
StarOfDavidCrosshair.Name = "StarOfDavidCrosshair"
StarOfDavidCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
StarOfDavidCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
StarOfDavidCrosshair.BackgroundTransparency = 1
StarOfDavidCrosshair.BorderSizePixel = 0
StarOfDavidCrosshair.Image = "rbxthumb://type=Asset&id=1407578508&w=420&h=420"
StarOfDavidCrosshair.Visible = false
StarOfDavidCrosshair.ZIndex = 10
StarOfDavidCrosshair.Parent = CrosshairGui

-- Snowflake Crosshair Decal
local SnowflakeCrosshair = Instance.new("ImageLabel")
SnowflakeCrosshair.Name = "SnowflakeCrosshair"
SnowflakeCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
SnowflakeCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
SnowflakeCrosshair.BackgroundTransparency = 1
SnowflakeCrosshair.BorderSizePixel = 0
SnowflakeCrosshair.Image = "rbxthumb://type=Asset&id=137831469&w=420&h=420"
SnowflakeCrosshair.Visible = false
SnowflakeCrosshair.ZIndex = 10
SnowflakeCrosshair.Parent = CrosshairGui

-- Yin-Yang Crosshair Decal
local YinYangCrosshair = Instance.new("ImageLabel")
YinYangCrosshair.Name = "YinYangCrosshair"
YinYangCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
YinYangCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
YinYangCrosshair.BackgroundTransparency = 1
YinYangCrosshair.BorderSizePixel = 0
YinYangCrosshair.Image = "rbxthumb://type=Asset&id=11183649956&w=420&h=420"
YinYangCrosshair.Visible = false
YinYangCrosshair.ZIndex = 10
YinYangCrosshair.Parent = CrosshairGui

-- Counter-Blox Crosshair Decal
local CounterBloxCrosshair = Instance.new("ImageLabel")
CounterBloxCrosshair.Name = "CounterBloxCrosshair"
CounterBloxCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
CounterBloxCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
CounterBloxCrosshair.BackgroundTransparency = 1
CounterBloxCrosshair.BorderSizePixel = 0
CounterBloxCrosshair.Image = "rbxthumb://type=Asset&id=2827093428&w=420&h=420"
CounterBloxCrosshair.Visible = false
CounterBloxCrosshair.ZIndex = 10
CounterBloxCrosshair.Parent = CrosshairGui

-- Cool Crosshair Decal
local CoolCrosshair = Instance.new("ImageLabel")
CoolCrosshair.Name = "CoolCrosshair"
CoolCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
CoolCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
CoolCrosshair.BackgroundTransparency = 1
CoolCrosshair.BorderSizePixel = 0
CoolCrosshair.Image = "rbxthumb://type=Asset&id=91597309862380&w=420&h=420"
CoolCrosshair.Visible = false
CoolCrosshair.ZIndex = 10
CoolCrosshair.Parent = CrosshairGui

-- Da Hood Crosshair Decal
local DaHoodCrosshair = Instance.new("ImageLabel")
DaHoodCrosshair.Name = "DaHoodCrosshair"
DaHoodCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
DaHoodCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
DaHoodCrosshair.BackgroundTransparency = 1
DaHoodCrosshair.BorderSizePixel = 0
DaHoodCrosshair.Image = "rbxthumb://type=Asset&id=11959258763&w=420&h=420"
DaHoodCrosshair.Visible = false
DaHoodCrosshair.ZIndex = 10
DaHoodCrosshair.Parent = CrosshairGui

-- Straw Hats Decal
local StrawHatsCrosshair = Instance.new("ImageLabel")
StrawHatsCrosshair.Name = "StrawHatsCrosshair"
StrawHatsCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
StrawHatsCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
StrawHatsCrosshair.BackgroundTransparency = 1
StrawHatsCrosshair.BorderSizePixel = 0
StrawHatsCrosshair.Image = "rbxthumb://type=Asset&id=9288778456&w=420&h=420"
StrawHatsCrosshair.Visible = false
StrawHatsCrosshair.ZIndex = 10
StrawHatsCrosshair.Parent = CrosshairGui

-- Kitten Decal
local KittenCrosshair = Instance.new("ImageLabel")
KittenCrosshair.Name = "KittenCrosshair"
KittenCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
KittenCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
KittenCrosshair.BackgroundTransparency = 1
KittenCrosshair.BorderSizePixel = 0
KittenCrosshair.Image = "rbxthumb://type=Asset&id=5998624788&w=420&h=420"
KittenCrosshair.Visible = false
KittenCrosshair.ZIndex = 10
KittenCrosshair.Parent = CrosshairGui

-- crosshair2 Decal
local Crosshair2Decal = Instance.new("ImageLabel")
Crosshair2Decal.Name = "Crosshair2Decal"
Crosshair2Decal.AnchorPoint = Vector2.new(0.5, 0.5)
Crosshair2Decal.Position = UDim2.new(0.5, 0, 0.5, 0)
Crosshair2Decal.BackgroundTransparency = 1
Crosshair2Decal.BorderSizePixel = 0
Crosshair2Decal.Image = "rbxthumb://type=Asset&id=10181263741&w=420&h=420"
Crosshair2Decal.Visible = false
Crosshair2Decal.ZIndex = 10
Crosshair2Decal.Parent = CrosshairGui

-- crosshair3 Decal
local Crosshair3Decal = Instance.new("ImageLabel")
Crosshair3Decal.Name = "Crosshair3Decal"
Crosshair3Decal.AnchorPoint = Vector2.new(0.5, 0.5)
Crosshair3Decal.Position = UDim2.new(0.5, 0, 0.5, 0)
Crosshair3Decal.BackgroundTransparency = 1
Crosshair3Decal.BorderSizePixel = 0
Crosshair3Decal.Image = "rbxthumb://type=Asset&id=9524023226&w=420&h=420"
Crosshair3Decal.Visible = false
Crosshair3Decal.ZIndex = 10
Crosshair3Decal.Parent = CrosshairGui

-- Helper to turn off alternative toggles cleanly
local function ClearOverrides(exception)
    if exception ~= "StarOfDavid" then StarOfDavidEnabled = false end
    if exception ~= "Snowflake" then SnowflakeEnabled = false end
    if exception ~= "YinYang" then YinYangEnabled = false end
    if exception ~= "CounterBlox" then CounterBloxEnabled = false end
    if exception ~= "Cool" then CoolCrosshairEnabled = false end
    if exception ~= "DaHood" then DaHoodEnabled = false end
    if exception ~= "StrawHats" then StrawHatsEnabled = false end
    if exception ~= "Kitten" then KittenEnabled = false end
    if exception ~= "Crosshair2" then Crosshair2Enabled = false end
    if exception ~= "Crosshair3" then Crosshair3Enabled = false end
    if exception ~= "Dot" then DotEnabled = false end
end

-- Function to Update Crosshair Look
local function UpdateCrosshair()
    CrosshairGui.Enabled = CrosshairEnabled
    
    HorizontalOutline.Visible = false
    VerticalOutline.Visible = false
    StarOfDavidCrosshair.Visible = false
    SnowflakeCrosshair.Visible = false
    YinYangCrosshair.Visible = false
    CounterBloxCrosshair.Visible = false
    CoolCrosshair.Visible = false
    DaHoodCrosshair.Visible = false
    StrawHatsCrosshair.Visible = false
    KittenCrosshair.Visible = false
    Crosshair2Decal.Visible = false
    Crosshair3Decal.Visible = false
    DotOutline.Visible = false
    
    if not SpinEnabled then
        CurrentRotation = 0
        RotationHolder.Rotation = 0
        StarOfDavidCrosshair.Rotation = 0
        SnowflakeCrosshair.Rotation = 0
        YinYangCrosshair.Rotation = 0
        CounterBloxCrosshair.Rotation = 0
        CoolCrosshair.Rotation = 0
        DaHoodCrosshair.Rotation = 0
        StrawHatsCrosshair.Rotation = 0
        KittenCrosshair.Rotation = 0
        Crosshair2Decal.Rotation = 0
        Crosshair3Decal.Rotation = 0
    end
    
    -- Images are set to pure white (255, 255, 255) when not rainbowed to keep original native colors
    if StarOfDavidEnabled then
        StarOfDavidCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        StarOfDavidCrosshair.Visible = true
        if not RainbowEnabled then StarOfDavidCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif SnowflakeEnabled then
        SnowflakeCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        SnowflakeCrosshair.Visible = true
        if not RainbowEnabled then SnowflakeCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif YinYangEnabled then
        YinYangCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        YinYangCrosshair.Visible = true
        if not RainbowEnabled then YinYangCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif CounterBloxEnabled then
        CounterBloxCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        CounterBloxCrosshair.Visible = true
        if not RainbowEnabled then CounterBloxCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif CoolCrosshairEnabled then
        CoolCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        CoolCrosshair.Visible = true
        if not RainbowEnabled then CoolCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif DaHoodEnabled then
        DaHoodCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        DaHoodCrosshair.Visible = true
        if not RainbowEnabled then DaHoodCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif StrawHatsEnabled then
        StrawHatsCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        StrawHatsCrosshair.Visible = true
        if not RainbowEnabled then StrawHatsCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif KittenEnabled then
        KittenCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        KittenCrosshair.Visible = true
        if not RainbowEnabled then KittenCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif Crosshair2Enabled then
        Crosshair2Decal.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        Crosshair2Decal.Visible = true
        if not RainbowEnabled then Crosshair2Decal.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif Crosshair3Enabled then
        Crosshair3Decal.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        Crosshair3Decal.Visible = true
        if not RainbowEnabled then Crosshair3Decal.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif DotEnabled then
        DotOutline.Visible = true
        local dotSize = CrosshairThickness * 2
        local padding = OutlineEnabled and 2 or 0
        
        DotOutline.Size = UDim2.new(0, dotSize + padding, 0, dotSize + padding)
        DotCore.Size = UDim2.new(0, dotSize, 0, dotSize)
        
        if RainbowEnabled then
            local hue = (tick() % 5) / 5
            DotCore.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
        else
            DotCore.BackgroundColor3 = CrosshairColor
        end
    else
        HorizontalOutline.Visible = true
        VerticalOutline.Visible = true
        
        local padding = OutlineEnabled and 2 or 0
        HorizontalOutline.Size = UDim2.new(0, CrosshairSize + padding, 0, CrosshairThickness + padding)
        VerticalOutline.Size = UDim2.new(0, CrosshairThickness + padding, 0, CrosshairSize + padding)
        
        HorizontalLine.Size = UDim2.new(0, CrosshairSize, 0, CrosshairThickness)
        VerticalLine.Size = UDim2.new(0, CrosshairThickness, 0, CrosshairSize)
        
        if not RainbowEnabled then
            HorizontalLine.BackgroundColor3 = CrosshairColor
            VerticalLine.BackgroundColor3 = CrosshairColor
        end
    end
end

-- Runtime Loop
RunService.RenderStepped:Connect(function(deltaTime)
    if CrosshairEnabled then
        UserInputService.MouseIconEnabled = false
    elseif not CrosshairEnabled then
        UserInputService.MouseIconEnabled = true
    end

    if HideGameCrosshair then
        for _, gui in ipairs(TargetGuiParent:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Name ~= CrosshairGui.Name and gui.Name ~= "Rayfield" then
                local UIObjects = gui:GetDescendants()
                for _, obj in ipairs(UIObjects) do
                    if obj:IsA("ImageLabel") or obj:IsA("Frame") or obj:IsA("ImageButton") or obj:IsA("TextButton") then
                        local lowerName = string.lower(obj.Name)
                        if string.find(lowerName, "crosshair") or 
                           string.find(lowerName, "shiftlock") or 
                           string.find(lowerName, "centericon") or
                           string.find(lowerName, "ftap") then
                            obj.Visible = false
                        end
                    end
                end
            end
        end
    end

    if not CrosshairEnabled then return end
    
    if SpinEnabled then
        CurrentRotation = (CurrentRotation + (SpinSpeed * deltaTime)) % 360
        if StarOfDavidEnabled then
            StarOfDavidCrosshair.Rotation = CurrentRotation
        elseif SnowflakeEnabled then
            SnowflakeCrosshair.Rotation = CurrentRotation
        elseif YinYangEnabled then
            YinYangCrosshair.Rotation = CurrentRotation
        elseif CounterBloxEnabled then
            CounterBloxCrosshair.Rotation = CurrentRotation
        elseif CoolCrosshairEnabled then
            CoolCrosshair.Rotation = CurrentRotation
        elseif DaHoodEnabled then
            DaHoodCrosshair.Rotation = CurrentRotation
        elseif StrawHatsEnabled then
            StrawHatsCrosshair.Rotation = CurrentRotation
        elseif KittenEnabled then
            KittenCrosshair.Rotation = CurrentRotation
        elseif Crosshair2Enabled then
            Crosshair2Decal.Rotation = CurrentRotation
        elseif Crosshair3Enabled then
            Crosshair3Decal.Rotation = CurrentRotation
        else
            RotationHolder.Rotation = CurrentRotation
        end
    end
    
    if RainbowEnabled then
        local hue = (tick() % 5) / 5
        local rainbowColor = Color3.fromHSV(hue, 1, 1)
        
        if StarOfDavidEnabled then
            StarOfDavidCrosshair.ImageColor3 = rainbowColor
        elseif SnowflakeEnabled then
            SnowflakeCrosshair.ImageColor3 = rainbowColor
        elseif YinYangEnabled then
            YinYangCrosshair.ImageColor3 = rainbowColor
        elseif CounterBloxEnabled then
            CounterBloxCrosshair.ImageColor3 = rainbowColor
        elseif CoolCrosshairEnabled then
            CoolCrosshair.ImageColor3 = rainbowColor
        elseif DaHoodEnabled then
            DaHoodCrosshair.ImageColor3 = rainbowColor
        elseif StrawHatsEnabled then
            StrawHatsCrosshair.ImageColor3 = rainbowColor
        elseif KittenEnabled then
            KittenCrosshair.ImageColor3 = rainbowColor
        elseif Crosshair2Enabled then
            Crosshair2Decal.ImageColor3 = rainbowColor
        elseif Crosshair3Enabled then
            Crosshair3Decal.ImageColor3 = rainbowColor
        elseif DotEnabled then
            DotCore.BackgroundColor3 = rainbowColor
        else
            HorizontalLine.BackgroundColor3 = rainbowColor
            VerticalLine.BackgroundColor3 = rainbowColor
        end
    end
end)

-- Controls UI Tab
local MainTab = Window:CreateTab("Crosshair Controls", 4483362458)

MainTab:CreateToggle({
   Name = "Enable Crosshair",
   CurrentValue = false,
   Flag = "CrosshairToggle",
   Callback = function(Value)
      CrosshairEnabled = Value
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Force Hide Game UI & Ftap Crosshairs 🚫",
   CurrentValue = false,
   Flag = "HideGameCrosshairToggle",
   Callback = function(Value)
      HideGameCrosshair = Value
   end,
})

MainTab:CreateToggle({
   Name = "Crosshair Outline Black",
   CurrentValue = true,
   Flag = "OutlineToggle",
   Callback = function(Value)
      OutlineEnabled = Value
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Rainbow Mode 🌈",
   CurrentValue = false,
   Flag = "RainbowToggle",
   Callback = function(Value)
      RainbowEnabled = Value
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Spin Crosshair 🔄",
   CurrentValue = false,
   Flag = "SpinToggle",
   Callback = function(Value)
      SpinEnabled = Value
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Star of David Crosshair ✡️",
   CurrentValue = false,
   Flag = "StarOfDavidToggle",
   Callback = function(Value)
      StarOfDavidEnabled = Value
      if Value then ClearOverrides("StarOfDavid") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Snowflake Crosshair ❄️",
   CurrentValue = false,
   Flag = "SnowflakeToggle",
   Callback = function(Value)
      SnowflakeEnabled = Value
      if Value then ClearOverrides("Snowflake") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Yin-Yang Crosshair ☯️",
   CurrentValue = false,
   Flag = "YinYangToggle",
   Callback = function(Value)
      YinYangEnabled = Value
      if Value then ClearOverrides("YinYang") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Counter-Blox Crosshair 🎮",
   CurrentValue = false,
   Flag = "CounterBloxToggle",
   Callback = function(Value)
      CounterBloxEnabled = Value
      if Value then ClearOverrides("CounterBlox") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Cool Crosshair 🌟",
   CurrentValue = false,
   Flag = "CoolCrosshairToggle",
   Callback = function(Value)
      CoolCrosshairEnabled = Value
      if Value then ClearOverrides("Cool") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Da Hood Crosshair 🛠️",
   CurrentValue = false,
   Flag = "DaHoodToggle",
   Callback = function(Value)
      DaHoodEnabled = Value
      if Value then ClearOverrides("DaHood") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Dot Crosshair 🎯",
   CurrentValue = false,
   Flag = "DotToggle",
   Callback = function(Value)
      DotEnabled = Value
      if Value then ClearOverrides("Dot") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Straw Hats",
   CurrentValue = false,
   Flag = "StrawHatsToggle",
   Callback = function(Value)
      StrawHatsEnabled = Value
      if Value then ClearOverrides("StrawHats") end
      UpdateCrosshair()
   end,
})

MainTab:CreateToggle({
   Name = "Kitten Crosshair",
   CurrentValue = false,
   Flag = "KittenToggle",
   Callback = function(Value)
      KittenEnabled = Value
      if Value then ClearOverrides("Kitten") end
      UpdateCrosshair()
   end
})

MainTab:CreateToggle({
   Name = "crosshair2",
   CurrentValue = false,
   Flag = "Crosshair2Toggle",
   Callback = function(Value)
      Crosshair2Enabled = Value
      if Value then ClearOverrides("Crosshair2") end
      UpdateCrosshair()
   end
})

MainTab:CreateToggle({
   Name = "crosshair3",
   CurrentValue = false,
   Flag = "Crosshair3Toggle",
   Callback = function(Value)
      Crosshair3Enabled = Value
      if Value then ClearOverrides("Crosshair3") end
      UpdateCrosshair()
   end
})

---
-- Styling / Size Elements
---

MainTab:CreateSlider({
   Name = "Crosshair Size (All Images/Lines)",
   Range = {10, 250},
   Increment = 1,
   Suffix = "px",
   CurrentValue = 40,
   Flag = "MasterSizeSlider",
   Callback = function(Value)
      CrosshairSize = Value
      UpdateCrosshair()
   end,
})

MainTab:CreateSlider({
   Name = "Line & Dot Thickness",
   Range = {1, 20},
   Increment = 1,
   Suffix = "px",
   CurrentValue = 3,
   Flag = "CrosshairThickness",
   Callback = function(Value)
      CrosshairThickness = Value
      UpdateCrosshair()
   end,
})

MainTab:CreateSlider({
   Name = "Rotation Speed",
   Range = {10, 500},
   Increment = 10,
   Suffix = "°/s",
   CurrentValue = 50,
   Flag = "SpinSpeedSlider",
   Callback = function(Value)
      SpinSpeed = Value
   end,
})

MainTab:CreateColorPicker({
    Name = "Line & Dot Color (Custom)",
    CurrentColor = Color3.fromRGB(255, 0, 0),
    Flag = "CrosshairColor",
    Callback = function(Value)
        CrosshairColor = Value
        UpdateCrosshair()
    end
})
