local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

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
local TextEnabled = false
local RainbowEnabled = false
local SpinEnabled = false
local OutlineEnabled = true 
local SpinSpeed = 50 

-- Symbol States
local StarToggleEnabled = false
local DiamondToggleEnabled = false
local SwastikaToggleEnabled = false

local CrosshairSize = 40
local CrosshairThickness = 3
local OutlineThickness = 2 
local CustomText = "★"
local CurrentRotation = 0
local SelectedConfigSlot = "Slot 1"

-- Safely get PlayerGui for rendering on Mobile
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TargetGuiParent = LocalPlayer:WaitForChild("PlayerGui")

-- Create the Crosshair Core GUI Elements
local CrosshairGui = Instance.new("ScreenGui")
CrosshairGui.Name = "DeltaMobileCrosshair_V28"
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

-- Procedural Swastika Container Framework
local SwastikaHolder = Instance.new("Frame")
SwastikaHolder.Name = "SwastikaHolder"
SwastikaHolder.AnchorPoint = Vector2.new(0.5, 0.5)
SwastikaHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
SwastikaHolder.BackgroundTransparency = 1
SwastikaHolder.BorderSizePixel = 0
SwastikaHolder.Visible = false
SwastikaHolder.Parent = CrosshairGui

local S_Lines = {}
local function createSwastikaPart(name)
    local out = Instance.new("Frame")
    out.BackgroundColor3 = Color3.fromRGB(0,0,0)
    out.BorderSizePixel = 0
    out.ZIndex = 14
    out.Parent = SwastikaHolder
    
    local core = Instance.new("Frame")
    core.BorderSizePixel = 0
    core.ZIndex = 15
    core.AnchorPoint = Vector2.new(0.5, 0.5)
    core.Position = UDim2.new(0.5, 0, 0.5, 0)
    core.Parent = out
    
    S_Lines[name] = {Out = out, Core = core}
end
createSwastikaPart("CenterV")
createSwastikaPart("CenterH")
createSwastikaPart("TopArm")
createSwastikaPart("BottomArm")
createSwastikaPart("LeftArm")
createSwastikaPart("RightArm")

-- Procedural Sparkle Diamond Framework
local DiamondHolder = Instance.new("Frame")
DiamondHolder.Name = "DiamondHolder"
DiamondHolder.AnchorPoint = Vector2.new(0.5, 0.5)
DiamondHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
DiamondHolder.BackgroundTransparency = 1
DiamondHolder.BorderSizePixel = 0
DiamondHolder.Visible = false
DiamondHolder.Parent = CrosshairGui

local D_Lines = {}
local function createDiamondPart(name)
    local out = Instance.new("Frame")
    out.BackgroundColor3 = Color3.fromRGB(0,0,0)
    out.BorderSizePixel = 0
    out.ZIndex = 14
    out.Parent = DiamondHolder
    
    local core = Instance.new("Frame")
    core.BorderSizePixel = 0
    core.ZIndex = 15
    core.AnchorPoint = Vector2.new(0.5, 0.5)
    core.Position = UDim2.new(0.5, 0, 0.5, 0)
    core.Parent = out
    
    D_Lines[name] = {Out = out, Core = core}
end
createDiamondPart("Vertical")
createDiamondPart("Horizontal")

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
DotCore.BorderSizePixel = 0
DotCore.ZIndex = 12
DotCore.Parent = DotOutline

-- Text Crosshair Object
local TextCrosshair = Instance.new("TextLabel")
TextCrosshair.Name = "TextCrosshair"
TextCrosshair.AnchorPoint = Vector2.new(0.5, 0.5)
TextCrosshair.Position = UDim2.new(0.5, 0, 0.5, 0)
TextCrosshair.BackgroundTransparency = 1
TextCrosshair.BorderSizePixel = 0
TextCrosshair.Font = Enum.Font.Roboto
TextCrosshair.Text = CustomText
TextCrosshair.TextColor3 = Color3.fromRGB(255, 255, 255)
TextCrosshair.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
TextCrosshair.Visible = false
TextCrosshair.ZIndex = 13
TextCrosshair.Parent = CrosshairGui

-- Decal Setup Helpers
local function createDecal(name, assetId)
    local decal = Instance.new("ImageLabel")
    decal.Name = name
    decal.AnchorPoint = Vector2.new(0.5, 0.5)
    decal.Position = UDim2.new(0.5, 0, 0.5, 0)
    decal.BackgroundTransparency = 1
    decal.BorderSizePixel = 0
    decal.Image = "rbxthumb://type=Asset&id=" .. tostring(assetId) .. "&w=420&h=420"
    decal.Visible = false
    decal.ZIndex = 10
    decal.Parent = CrosshairGui
    return decal
end

local StarOfDavidCrosshair = createDecal("StarOfDavidCrosshair", 1407578508)
local SnowflakeCrosshair = createDecal("SnowflakeCrosshair", 137831469)
local YinYangCrosshair = createDecal("YinYangCrosshair", 11183649956)
local CounterBloxCrosshair = createDecal("CounterBloxCrosshair", 2827093428)
local CoolCrosshair = createDecal("CoolCrosshair", 91597309862380)
local DaHoodCrosshair = createDecal("DaHoodCrosshair", 11959258763)
local StrawHatsCrosshair = createDecal("StrawHatsCrosshair", 9288778456)
local KittenCrosshair = createDecal("KittenCrosshair", 5998624788)
local Crosshair2Decal = createDecal("Crosshair2Decal", 10181263741)
local Crosshair3Decal = createDecal("Crosshair3Decal", 9524023226)

-- Track all toggles globally
local InterfaceToggles = {}

local function ClearOverrides(exception)
    local targets = {
        StarOfDavid = "StarOfDavidToggle", Snowflake = "SnowflakeToggle", YinYang = "YinYangToggle",
        CounterBlox = "CounterBloxToggle", Cool = "CoolCrosshairToggle", DaHood = "DaHoodToggle",
        StrawHats = "StrawHatsToggle", Kitten = "KittenToggle", Crosshair2 = "Crosshair2Toggle",
        Crosshair3 = "Crosshair3Toggle", Dot = "DotToggle", Text = "TextToggle",
        StarSymbol = "StarSymbolToggle", DiamondSymbol = "DiamondSymbolToggle", SwastikaSymbol = "SwastikaSymbolToggle"
    }
    
    for key, flag in pairs(targets) do
        if key ~= exception and InterfaceToggles[flag] then
            InterfaceToggles[flag]:Set(false)
        end
    end
end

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
    DiamondHolder.Visible = false
    SwastikaHolder.Visible = false
    DotOutline.Visible = false
    TextCrosshair.Visible = false
    
    if not SpinEnabled then
        CurrentRotation = 0
        RotationHolder.Rotation = 0
        SwastikaHolder.Rotation = 0
        DiamondHolder.Rotation = 0
        TextCrosshair.Rotation = 0
        local decals = {StarOfDavidCrosshair, SnowflakeCrosshair, YinYangCrosshair, CounterBloxCrosshair, CoolCrosshair, DaHoodCrosshair, StrawHatsCrosshair, KittenCrosshair, Crosshair2Decal, Crosshair3Decal}
        for _, d in ipairs(decals) do d.Rotation = 0 end
    end
    
    TextCrosshair.TextStrokeTransparency = OutlineEnabled and 0 or 1
    
    local pad = OutlineEnabled and (OutlineThickness * 2) or 0
    HorizontalOutline.BackgroundColor3 = Color3.fromRGB(0,0,0)
    VerticalOutline.BackgroundColor3 = Color3.fromRGB(0,0,0)
    DotOutline.BackgroundColor3 = Color3.fromRGB(0,0,0)
    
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
        DotOutline.Size = UDim2.new(0, CrosshairThickness + pad, 0, CrosshairThickness + pad)
        DotCore.Size = UDim2.new(0, CrosshairThickness, 0, CrosshairThickness)
        if not RainbowEnabled then DotCore.BackgroundColor3 = Color3.fromRGB(255, 255, 255) end
    elseif DiamondToggleEnabled then
        DiamondHolder.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        DiamondHolder.Visible = true
        
        local hSize = CrosshairSize
        local t = CrosshairThickness
        
        D_Lines.Vertical.Out.Size = UDim2.new(0, t + pad, 0, hSize + pad)
        D_Lines.Vertical.Out.Position = UDim2.new(0.5, -(t+pad)/2, 0, -pad/2)
        D_Lines.Vertical.Core.Size = UDim2.new(0, t, 0, hSize)
        
        D_Lines.Horizontal.Out.Size = UDim2.new(0, hSize + pad, 0, t + pad)
        D_Lines.Horizontal.Out.Position = UDim2.new(0, -pad/2, 0.5, -(t+pad)/2)
        D_Lines.Horizontal.Core.Size = UDim2.new(0, hSize, 0, t)
        
        for _, p in pairs(D_Lines) do
            p.Out.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            p.Out.BackgroundTransparency = OutlineEnabled and 0 or 1
            if not RainbowEnabled then p.Core.BackgroundColor3 = Color3.fromRGB(255, 255, 255) end
        end
    elseif SwastikaToggleEnabled then
        SwastikaHolder.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        SwastikaHolder.Visible = true
        
        local hSize = CrosshairSize
        local t = CrosshairThickness
        local half = hSize / 2
        
        S_Lines.CenterV.Out.Size = UDim2.new(0, t + pad, 0, hSize + pad)
        S_Lines.CenterV.Out.Position = UDim2.new(0.5, -(t+pad)/2, 0, -pad/2)
        S_Lines.CenterV.Core.Size = UDim2.new(0, t, 0, hSize)
        
        S_Lines.CenterH.Out.Size = UDim2.new(0, hSize + pad, 0, t + pad)
        S_Lines.CenterH.Out.Position = UDim2.new(0, -pad/2, 0.5, -(t+pad)/2)
        S_Lines.CenterH.Core.Size = UDim2.new(0, hSize, 0, t)
        
        S_Lines.TopArm.Out.Size = UDim2.new(0, half + pad/2, 0, t + pad)
        S_Lines.TopArm.Out.Position = UDim2.new(0.5, -t/2 - pad/2, 0, -pad/2)
        S_Lines.TopArm.Core.Size = UDim2.new(0, half, 0, t)
        
        S_Lines.BottomArm.Out.Size = UDim2.new(0, half + pad/2, 0, t + pad)
        S_Lines.BottomArm.Out.Position = UDim2.new(0, -pad/2, 1, -t - pad/2)
        S_Lines.BottomArm.Core.Size = UDim2.new(0, half, 0, t)
        
        S_Lines.LeftArm.Out.Size = UDim2.new(0, t + pad, 0, half + pad/2)
        S_Lines.LeftArm.Out.Position = UDim2.new(0, -pad/2, 0, -pad/2)
        S_Lines.LeftArm.Core.Size = UDim2.new(0, t, 0, half)
        
        S_Lines.RightArm.Out.Size = UDim2.new(0, t + pad, 0, half + pad/2)
        S_Lines.RightArm.Out.Position = UDim2.new(1, -t - pad/2, 0.5, -t/2 - pad/2)
        S_Lines.RightArm.Core.Size = UDim2.new(0, t, 0, half)
        
        for _, p in pairs(S_Lines) do
            p.Out.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            p.Out.BackgroundTransparency = OutlineEnabled and 0 or 1
            if not RainbowEnabled then p.Core.BackgroundColor3 = Color3.fromRGB(255, 255, 255) end
        end
    elseif TextEnabled or StarToggleEnabled then
        TextCrosshair.Visible = true
        TextCrosshair.Text = StarToggleEnabled and "★" or CustomText
        TextCrosshair.TextSize = CrosshairSize
        TextCrosshair.Size = UDim2.new(0, CrosshairSize * 4, 0, CrosshairSize * 4) 
        TextCrosshair.TextStrokeThickness = OutlineThickness
        if not RainbowEnabled then TextCrosshair.TextColor3 = Color3.fromRGB(255, 255, 255) end
    else
        HorizontalOutline.Visible = true
        VerticalOutline.Visible = true
        HorizontalOutline.Size = UDim2.new(0, CrosshairSize + pad, 0, CrosshairThickness + pad)
        VerticalOutline.Size = UDim2.new(0, CrosshairThickness + pad, 0, CrosshairSize + pad)
        HorizontalLine.Size = UDim2.new(0, CrosshairSize, 0, CrosshairThickness)
        VerticalLine.Size = UDim2.new(0, CrosshairThickness, 0, CrosshairSize)
        if not RainbowEnabled then
            HorizontalLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            VerticalLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        end
    end
end

-- HIGH-PERFORMANCE BACKGROUND HIDING SYSTEM (Replaces RenderStepped loop)
task.spawn(function()
    while true do
        task.wait(2.0) -- Scans every 2 seconds instead of 60 times a second
        if HideGameCrosshair then
            for _, gui in ipairs(TargetGuiParent:GetChildren()) do
                if gui:IsA("ScreenGui") and gui.Name ~= CrosshairGui.Name and gui.Name ~= "Rayfield" then
                    for _, obj in ipairs(gui:GetDescendants()) do
                        if obj:IsA("ImageLabel") or obj:IsA("Frame") or obj:IsA("ImageButton") or obj:IsA("TextButton") then
                            local lowerName = string.lower(obj.Name)
                            if string.find(lowerName, "crosshair") or string.find(lowerName, "shiftlock") or string.find(lowerName, "centericon") or string.find(lowerName, "ftap") then
                                obj.Visible = false
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- Runtime Animation Loop (Highly streamlined)
RunService.RenderStepped:Connect(function(deltaTime)
    UserInputService.MouseIconEnabled = not CrosshairEnabled
    
    if not CrosshairEnabled then return end
    
    if SpinEnabled then
        CurrentRotation = (CurrentRotation + (SpinSpeed * deltaTime)) % 360
        if StarOfDavidEnabled then StarOfDavidCrosshair.Rotation = CurrentRotation
        elseif SnowflakeEnabled then SnowflakeCrosshair.Rotation = CurrentRotation
        elseif YinYangEnabled then YinYangCrosshair.Rotation = CurrentRotation
        elseif CounterBloxEnabled then CounterBloxCrosshair.Rotation = CurrentRotation
        elseif CoolCrosshairEnabled then CoolCrosshair.Rotation = CurrentRotation
        elseif DaHoodEnabled then DaHoodCrosshair.Rotation = CurrentRotation
        elseif StrawHatsEnabled then StrawHatsCrosshair.Rotation = CurrentRotation
        elseif KittenEnabled then KittenCrosshair.Rotation = CurrentRotation
        elseif Crosshair2Enabled then Crosshair2Decal.Rotation = CurrentRotation
        elseif Crosshair3Enabled then Crosshair3Decal.Rotation = CurrentRotation
        elseif DiamondToggleEnabled then DiamondHolder.Rotation = CurrentRotation
        elseif SwastikaToggleEnabled then SwastikaHolder.Rotation = CurrentRotation
        elseif TextEnabled or StarToggleEnabled then TextCrosshair.Rotation = CurrentRotation
        else RotationHolder.Rotation = CurrentRotation end
    end
    
    if RainbowEnabled then
        local hue = (tick() % 5) / 5
        local rainbowColor = Color3.fromHSV(hue, 1, 1)
        
        if StarOfDavidEnabled then StarOfDavidCrosshair.ImageColor3 = rainbowColor
        elseif SnowflakeEnabled then SnowflakeCrosshair.ImageColor3 = rainbowColor
        elseif YinYangEnabled then YinYangCrosshair.ImageColor3 = rainbowColor
        elseif CounterBloxEnabled then CounterBloxCrosshair.ImageColor3 = rainbowColor
        elseif CoolCrosshairEnabled then CoolCrosshair.ImageColor3 = rainbowColor
        elseif DaHoodEnabled then DaHoodCrosshair.ImageColor3 = rainbowColor
        elseif StrawHatsEnabled then StrawHatsCrosshair.ImageColor3 = rainbowColor
        elseif KittenEnabled then KittenCrosshair.ImageColor3 = rainbowColor
        elseif Crosshair2Enabled then Crosshair2Decal.ImageColor3 = rainbowColor
        elseif Crosshair3Enabled then Crosshair3Decal.ImageColor3 = rainbowColor
        elseif DotEnabled then DotCore.BackgroundColor3 = rainbowColor
        elseif DiamondToggleEnabled then
            for _, p in pairs(D_Lines) do p.Core.BackgroundColor3 = rainbowColor end
        elseif SwastikaToggleEnabled then
            for _, p in pairs(S_Lines) do p.Core.BackgroundColor3 = rainbowColor end
        elseif TextEnabled or StarToggleEnabled then TextCrosshair.TextColor3 = rainbowColor
        else
            HorizontalLine.BackgroundColor3 = rainbowColor
            VerticalLine.BackgroundColor3 = rainbowColor
        end
    end
end)

-- Configurations Architecture
local function getConfigFile(slot)
    return "CrosshairConfig_" .. tostring(slot):gsub(" ", "_") .. ".txt"
end

local function SaveConfiguration(slot)
    local configData = {
        CrosshairEnabled = CrosshairEnabled,
        HideGameCrosshair = HideGameCrosshair,
        StarOfDavidEnabled = StarOfDavidEnabled,
        SnowflakeEnabled = SnowflakeEnabled,
        YinYangEnabled = YinYangEnabled,
        CounterBloxEnabled = CounterBloxEnabled,
        CoolCrosshairEnabled = CoolCrosshairEnabled,
        DaHoodEnabled = DaHoodEnabled,
        StrawHatsEnabled = StrawHatsEnabled,
        KittenEnabled = KittenEnabled,
        Crosshair2Enabled = Crosshair2Enabled,
        Crosshair3Enabled = Crosshair3Enabled,
        DotEnabled = DotEnabled,
        TextEnabled = TextEnabled,
        RainbowEnabled = RainbowEnabled,
        SpinEnabled = SpinEnabled,
        OutlineEnabled = OutlineEnabled,
        SpinSpeed = SpinSpeed,
        CrosshairSize = CrosshairSize,
        CrosshairThickness = CrosshairThickness,
        OutlineThickness = OutlineThickness,
        CustomText = CustomText,
        StarToggleEnabled = StarToggleEnabled,
        DiamondToggleEnabled = DiamondToggleEnabled,
        SwastikaToggleEnabled = SwastikaToggleEnabled
    }
    
    local success, encoded = pcall(function() return HttpService:JSONEncode(configData) end)
    if success and encoded then
        writefile(getConfigFile(slot), encoded)
        Rayfield:Notify({Title = "Config Saved", Content = "Successfully saved settings to " .. slot, Duration = 3, Image = 4483362458})
    end
end

local function LoadConfiguration(slot)
    local fileName = getConfigFile(slot)
    if not isfile(fileName) then
        Rayfield:Notify({Title = "Load Error", Content = "No configuration found in " .. slot, Duration = 3, Image = 4483362458})
        return
    end
    
    local fileContent = readfile(fileName)
    local success, decoded = pcall(function() return HttpService:JSONDecode(fileContent) end)
    if not success or not decoded then return end
    
    if InterfaceToggles["CrosshairToggle"] then InterfaceToggles["CrosshairToggle"]:Set(decoded.CrosshairEnabled or false) end
    if InterfaceToggles["HideGameCrosshairToggle"] then InterfaceToggles["HideGameCrosshairToggle"]:Set(decoded.HideGameCrosshair or false) end
    if InterfaceToggles["OutlineToggle"] then InterfaceToggles["OutlineToggle"]:Set(decoded.OutlineEnabled or false) end
    if InterfaceToggles["RainbowToggle"] then InterfaceToggles["RainbowToggle"]:Set(decoded.RainbowEnabled or false) end
    if InterfaceToggles["SpinToggle"] then InterfaceToggles["SpinToggle"]:Set(decoded.SpinEnabled or false) end
    
    if decoded.StarOfDavidEnabled and InterfaceToggles["StarOfDavidToggle"] then InterfaceToggles["StarOfDavidToggle"]:Set(true)
    elseif decoded.SnowflakeEnabled and InterfaceToggles["SnowflakeToggle"] then InterfaceToggles["SnowflakeToggle"]:Set(true)
    elseif decoded.YinYangEnabled and InterfaceToggles["YinYangToggle"] then InterfaceToggles["YinYangToggle"]:Set(true)
    elseif decoded.CounterBloxEnabled and InterfaceToggles["CounterBloxToggle"] then InterfaceToggles["CounterBloxToggle"]:Set(true)
    elseif decoded.CoolCrosshairEnabled and InterfaceToggles["CoolCrosshairToggle"] then InterfaceToggles["CoolCrosshairToggle"]:Set(true)
    elseif decoded.DaHoodEnabled and InterfaceToggles["DaHoodToggle"] then InterfaceToggles["DaHoodToggle"]:Set(true)
    elseif decoded.DotEnabled and InterfaceToggles["DotToggle"] then InterfaceToggles["DotToggle"]:Set(true)
    elseif decoded.TextEnabled and InterfaceToggles["TextToggle"] then InterfaceToggles["TextToggle"]:Set(true)
    elseif decoded.StrawHatsEnabled and InterfaceToggles["StrawHatsToggle"] then InterfaceToggles["StrawHatsToggle"]:Set(true)
    elseif decoded.KittenEnabled and InterfaceToggles["KittenToggle"] then InterfaceToggles["KittenToggle"]:Set(true)
    elseif decoded.Crosshair2Enabled and InterfaceToggles["Crosshair2Toggle"] then InterfaceToggles["Crosshair2Toggle"]:Set(true)
    elseif decoded.Crosshair3Enabled and InterfaceToggles["Crosshair3Toggle"] then InterfaceToggles["Crosshair3Toggle"]:Set(true)
    elseif decoded.StarToggleEnabled and InterfaceToggles["StarSymbolToggle"] then InterfaceToggles["StarSymbolToggle"]:Set(true)
    elseif decoded.DiamondToggleEnabled and InterfaceToggles["DiamondSymbolToggle"] then InterfaceToggles["DiamondSymbolToggle"]:Set(true)
    elseif decoded.SwastikaToggleEnabled and InterfaceToggles["SwastikaSymbolToggle"] then InterfaceToggles["SwastikaSymbolToggle"]:Set(true)
    else ClearOverrides("None") end
    
    if decoded.SpinSpeed then SpinSpeed = decoded.SpinSpeed end
    if decoded.CrosshairSize then CrosshairSize = decoded.CrosshairSize end
    if decoded.CrosshairThickness then CrosshairThickness = decoded.CrosshairThickness end
    if decoded.OutlineThickness then OutlineThickness = decoded.OutlineThickness end
    if decoded.CustomText then CustomText = decoded.CustomText end
    
    UpdateCrosshair()
    Rayfield:Notify({Title = "Config Loaded", Content = "Loaded configurations for " .. slot, Duration = 3, Image = 4483362458})
end

-- Controls UI Tab
local MainTab = Window:CreateTab("Crosshair Controls", 4483362458)

InterfaceToggles["CrosshairToggle"] = MainTab:CreateToggle({
   Name = "Enable Crosshair",
   CurrentValue = false,
   Flag = "CrosshairToggle",
   Callback = function(Value) CrosshairEnabled = Value UpdateCrosshair() end,
})

InterfaceToggles["HideGameCrosshairToggle"] = MainTab:CreateToggle({
   Name = "Force Hide Game UI & Ftap Crosshairs 🚫",
   CurrentValue = false,
   Flag = "HideGameCrosshairToggle",
   Callback = function(Value) HideGameCrosshair = Value end,
})

InterfaceToggles["OutlineToggle"] = MainTab:CreateToggle({
   Name = "Crosshair Outline Black",
   CurrentValue = true,
   Flag = "OutlineToggle",
   Callback = function(Value) OutlineEnabled = Value UpdateCrosshair() end,
})

InterfaceToggles["Rainbow Mode 🌈"] = MainTab:CreateToggle({
   Name = "Rainbow Mode 🌈",
   CurrentValue = false,
   Flag = "RainbowToggle",
   Callback = function(Value) RainbowEnabled = Value UpdateCrosshair() end,
})

InterfaceToggles["SpinToggle"] = MainTab:CreateToggle({
   Name = "Spin Crosshair 🔄",
   CurrentValue = false,
   Flag = "SpinToggle",
   Callback = function(Value) SpinEnabled = Value UpdateCrosshair() end,
})

-- Custom Procedural UI Toggles
InterfaceToggles["StarSymbolToggle"] = MainTab:CreateToggle({
   Name = "Star Symbol Crosshair ★",
   CurrentValue = false,
   Flag = "StarSymbolToggle",
   Callback = function(Value) StarToggleEnabled = Value if Value then ClearOverrides("StarSymbol") end UpdateCrosshair() end,
})

InterfaceToggles["DiamondSymbolToggle"] = MainTab:CreateToggle({
   Name = "Sparkle Diamond Crosshair ✦ (Procedural)",
   CurrentValue = false,
   Flag = "DiamondSymbolToggle",
   Callback = function(Value) DiamondToggleEnabled = Value if Value then ClearOverrides("DiamondSymbol") end UpdateCrosshair() end,
})

InterfaceToggles["SwastikaSymbolToggle"] = MainTab:CreateToggle({
   Name = "Swastika Crosshair 卐 (Procedural Wireframe)",
   CurrentValue = false,
   Flag = "SwastikaSymbolToggle",
   Callback = function(Value) SwastikaToggleEnabled = Value if Value then ClearOverrides("SwastikaSymbol") end UpdateCrosshair() end,
})

-- Crosshair Subtypes Toggles
InterfaceToggles["StarOfDavidToggle"] = MainTab:CreateToggle({
   Name = "Star of David Crosshair ✡️",
   CurrentValue = false,
   Flag = "StarOfDavidToggle",
   Callback = function(Value) StarOfDavidEnabled = Value if Value then ClearOverrides("StarOfDavid") end UpdateCrosshair() end,
})

InterfaceToggles["SnowflakeToggle"] = MainTab:CreateToggle({
   Name = "Snowflake Crosshair ❄️",
   CurrentValue = false,
   Flag = "SnowflakeToggle",
   Callback = function(Value) SnowflakeEnabled = Value if Value then ClearOverrides("Snowflake") end UpdateCrosshair() end,
})

InterfaceToggles["YinYangToggle"] = MainTab:CreateToggle({
   Name = "Yin-Yang Crosshair ☯️",
   CurrentValue = false,
   Flag = "YinYangToggle",
   Callback = function(Value) YinYangEnabled = Value if Value then ClearOverrides("YinYang") end UpdateCrosshair() end,
})

InterfaceToggles["CounterBloxToggle"] = MainTab:CreateToggle({
   Name = "Counter-Blox Crosshair 🎮",
   CurrentValue = false,
   Flag = "CounterBloxToggle",
   Callback = function(Value) CounterBloxEnabled = Value if Value then ClearOverrides("CounterBlox") end UpdateCrosshair() end,
})

InterfaceToggles["CoolCrosshairToggle"] = MainTab:CreateToggle({
   Name = "Cool Crosshair 🌟",
   CurrentValue = false,
   Flag = "CoolCrosshairToggle",
   Callback = function(Value) CoolCrosshairEnabled = Value if Value then ClearOverrides("Cool") end UpdateCrosshair() end,
})

InterfaceToggles["DaHoodToggle"] = MainTab:CreateToggle({
   Name = "Da Hood Crosshair 🛠️",
   CurrentValue = false,
   Flag = "DaHoodToggle",
   Callback = function(Value) DaHoodEnabled = Value if Value then ClearOverrides("DaHood") end UpdateCrosshair() end,
})

InterfaceToggles["DotToggle"] = MainTab:CreateToggle({
   Name = "Dot Crosshair 🎯",
   CurrentValue = false,
   Flag = "DotToggle",
   Callback = function(Value) DotEnabled = Value if Value then ClearOverrides("Dot") end UpdateCrosshair() end,
})

InterfaceToggles["TextToggle"] = MainTab:CreateToggle({
   Name = "Text Crosshair 📝",
   CurrentValue = false,
   Flag = "TextToggle",
   Callback = function(Value) TextEnabled = Value if Value then ClearOverrides("Text") end UpdateCrosshair() end,
})

InterfaceToggles["StrawHatsToggle"] = MainTab:CreateToggle({
   Name = "Straw Hats",
   CurrentValue = false,
   Flag = "StrawHatsToggle",
   Callback = function(Value) StrawHatsEnabled = Value if Value then ClearOverrides("StrawHats") end UpdateCrosshair() end,
})

InterfaceToggles["KittenToggle"] = MainTab:CreateToggle({
   Name = "Kitten Crosshair",
   CurrentValue = false,
   Flag = "KittenToggle",
   Callback = function(Value) KittenEnabled = Value if Value then ClearOverrides("Kitten") end UpdateCrosshair() end
})

InterfaceToggles["Crosshair2Toggle"] = MainTab:CreateToggle({
   Name = "crosshair2",
   CurrentValue = false,
   Flag = "Crosshair2Toggle",
   Callback = function(Value) Crosshair2Enabled = Value if Value then ClearOverrides("Crosshair2") end UpdateCrosshair() end
})

InterfaceToggles["Crosshair3Toggle"] = MainTab:CreateToggle({
   Name = "crosshair3",
   CurrentValue = false,
   Flag = "Crosshair3Toggle",
   Callback = function(Value) Crosshair3Enabled = Value if Value then ClearOverrides("Crosshair3") end UpdateCrosshair() end
})

MainTab:CreateInput({
   Name = "Custom Crosshair Text",
   PlaceholderText = "Type text here (e.g. X, +, 💀, ⚡)",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      CustomText = Text
      if TextEnabled then UpdateCrosshair() end
   end,
})

MainTab:CreateSlider({
   Name = "Crosshair Size (All Images/Lines/Text)",
   Range = {10, 250},
   Increment = 1,
   Suffix = "px",
   CurrentValue = 40,
   Flag = "MasterSizeSlider",
   Callback = function(Value) CrosshairSize = Value UpdateCrosshair() end,
})

MainTab:CreateSlider({
   Name = "Line & Dot Thickness",
   Range = {1, 20},
   Increment = 1,
   Suffix = "px",
   CurrentValue = 3,
   Flag = "CrosshairThickness",
   Callback = function(Value) CrosshairThickness = Value UpdateCrosshair() end,
})

MainTab:CreateSlider({
   Name = "Outline Border Thickness",
   Range = {1, 10},
   Increment = 1,
   Suffix = "px",
   CurrentValue = 2,
   Flag = "OutlineThicknessSlider",
   Callback = function(Value) OutlineThickness = Value UpdateCrosshair() end,
})

MainTab:CreateSlider({
   Name = "Rotation Speed",
   Range = {10, 500},
   Increment = 10,
   Suffix = "°/s",
   CurrentValue = 50,
   Flag = "SpinSpeedSlider",
   Callback = function(Value) SpinSpeed = Value end,
})

local ConfigTab = Window:CreateTab("Configs 💾", 4483362458)

ConfigTab:CreateDropdown({
   Name = "Select Configuration Slot",
   Options = {"Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5"},
   CurrentOption = "Slot 1",
   Flag = "ConfigSlotDropdown",
   Callback = function(Option) SelectedConfigSlot = Option end,
})

ConfigTab:CreateButton({
   Name = "Save Configuration",
   Callback = function() SaveConfiguration(SelectedConfigSlot) end,
})

ConfigTab:CreateButton({
   Name = "Load Configuration",
   Callback = function() LoadConfiguration(SelectedConfigSlot) end,
})
