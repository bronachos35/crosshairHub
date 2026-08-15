local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")

-- Global Resolution Matrix Setup
getgenv().Resolution = { [".gg/scripters"] = 0.44 }
getgenv().gg_scripters = "Aori0001"

-- Audio Setup for MP3 Player & Font Engine
local sound = Instance.new("Sound", game:GetService("CoreGui"))
sound.Volume = 3

_G.SelectedFont = Enum.Font.SourceSans

local function forceFont(obj)
    if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
        if obj.Name ~= "Icon" and obj.Name ~= "TopBarFrame" then
            obj.Font = _G.SelectedFont
        end
    end
end

local function startUniversalListener()
    game:GetService("CoreGui").DescendantAdded:Connect(function(descendant)
        forceFont(descendant)
    end)

    game:GetService("Players").LocalPlayer.PlayerGui.DescendantAdded:Connect(function(descendant)
        forceFont(descendant)
    end)

    game:GetService("Workspace").DescendantAdded:Connect(function(descendant)
        forceFont(descendant)
    end)
end

startUniversalListener()

-- Create the Window
local Window = Rayfield:CreateWindow({
   Name = "voids visual script",
   LoadingTitle = "Loading Visuals & Auras...",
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
local GojoEnabled = false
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

-- Position & Offset Variables
local OffsetX = 0
local OffsetY = 0
local OffsetZ = 0

-- Visuals Variables
local MinecraftVisualEnabled = false
local OriginalMaterials = {}
local MinecraftConnection = nil

-- Forcefield & Avatar Options
local ForcefieldSkinEnabled = false
local RainbowForcefieldEnabled = false
local ForcefieldColor = Color3.fromRGB(0, 255, 255)
local RemoveHairEnabled = false
local RemoveAccessoriesEnabled = false
local StretchScreenEnabled = false
local CharacterOriginalProperties = {}
local OriginalHipHeight = nil

-- Aura VFX Asset IDs & Variables
local REZA_AURA_ID = "128310621064549"
local DARK_AURA_ID = "72031022600603"
local ANIMATED_AURA_ID = "15570869483"
local AURA_404_ID = "18380225083"
local NEW_MUI_AURA_ID = "13702941855"
local AURA_1201_ID = "12010147091"
local THE_AURA_ID = "80960525975597"

local LoadedAuraPackages = {}
local ActiveAuras = {}
local ActiveAuraAnimTracks = {}
local AuraScaleMultiplier = 1.0

local Aura1Enabled = false
local Aura2Enabled = false
local Aura3Enabled = false
local DarkAuraEnabled = false
local AnimatedAuraEnabled = false
local Aura404Enabled = false
local NewMuiAuraEnabled = false
local Aura1201Enabled = false
local TheAuraEnabled = false

-- Standard Dummy Rig Part List
local StandardRigParts = {
    ["humanoidrootpart"] = true, ["rootpart"] = true, ["torso"] = true,
    ["uppertorso"] = true, ["lowertorso"] = true, ["head"] = true,
    ["left arm"] = true, ["right arm"] = true, ["left leg"] = true, ["right leg"] = true,
    ["leftupperarm"] = true, ["rightupperarm"] = true, ["leftlowerarm"] = true, ["rightlowerarm"] = true,
    ["lefthand"] = true, ["righthand"] = true, ["leftfoot"] = true, ["rightfoot"] = true,
    ["leftupperleg"] = true, ["rightupperleg"] = true, ["leftlowerleg"] = true, ["rightlowerleg"] = true
}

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
RotationHolder.Position = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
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
SwastikaHolder.Position = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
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
DiamondHolder.Position = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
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
DotOutline.Position = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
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
TextCrosshair.Position = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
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
local DecalsList = {}
local function createDecal(name, assetId)
    local decal = Instance.new("ImageLabel")
    decal.Name = name
    decal.AnchorPoint = Vector2.new(0.5, 0.5)
    decal.Position = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
    decal.BackgroundTransparency = 1
    decal.BorderSizePixel = 0
    decal.Image = "rbxthumb://type=Asset&id=" .. tostring(assetId) .. "&w=420&h=420"
    decal.Visible = false
    decal.ZIndex = 10
    decal.Parent = CrosshairGui
    table.insert(DecalsList, decal)
    return decal
end

-- Decals
local GojoCrosshair = createDecal("GojoCrosshair", 10705933014)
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
        Gojo = "GojoToggle", StarOfDavid = "StarOfDavidToggle", Snowflake = "SnowflakeToggle", YinYang = "YinYangToggle",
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

local function UpdateOffsets()
    local pos = UDim2.new(0.5, OffsetX, 0.5, OffsetY)
    local baseZ = 10 + OffsetZ

    RotationHolder.Position = pos
    SwastikaHolder.Position = pos
    DiamondHolder.Position = pos
    DotOutline.Position = pos
    TextCrosshair.Position = pos

    TextCrosshair.ZIndex = baseZ + 3
    DotOutline.ZIndex = baseZ + 1
    DotCore.ZIndex = baseZ + 2

    for _, decal in ipairs(DecalsList) do
        decal.Position = pos
        decal.ZIndex = baseZ
    end
end

local function UpdateCrosshair()
    CrosshairGui.Enabled = CrosshairEnabled
    UpdateOffsets()
    
    HorizontalOutline.Visible = false
    VerticalOutline.Visible = false
    GojoCrosshair.Visible = false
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
        for _, d in ipairs(DecalsList) do d.Rotation = 0 end
    end
    
    TextCrosshair.TextStrokeTransparency = OutlineEnabled and 0 or 1
    
    local pad = OutlineEnabled and (OutlineThickness * 2) or 0
    HorizontalOutline.BackgroundColor3 = Color3.fromRGB(0,0,0)
    VerticalOutline.BackgroundColor3 = Color3.fromRGB(0,0,0)
    DotOutline.BackgroundColor3 = Color3.fromRGB(0,0,0)
    
    if GojoEnabled then
        GojoCrosshair.Size = UDim2.new(0, CrosshairSize, 0, CrosshairSize)
        GojoCrosshair.Visible = true
        if not RainbowEnabled then GojoCrosshair.ImageColor3 = Color3.fromRGB(255, 255, 255) end
    elseif StarOfDavidEnabled then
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

-- MINECRAFT TEXTURE VISUAL LOGIC
local function ApplyMinecraftTexture(part)
    if part:IsA("BasePart") and not (LocalPlayer.Character and part:IsDescendantOf(LocalPlayer.Character)) then
        if not OriginalMaterials[part] then
            OriginalMaterials[part] = part.Material
        end
        local col = part.Color
        if part.Name:lower():find("grass") or (col.G > col.R and col.G > col.B) then
            part.Material = Enum.Material.Grass
        elseif part.Name:lower():find("wood") or part.Name:lower():find("tree") then
            part.Material = Enum.Material.Wood
        elseif part.Name:lower():find("stone") or part.Name:lower():find("rock") or part.Name:lower():find("wall") then
            part.Material = Enum.Material.Cobblestone
        elseif part.Name:lower():find("brick") then
            part.Material = Enum.Material.Brick
        else
            part.Material = Enum.Material.Fabric
        end
    end
end

local function ToggleMinecraftVisual(state)
    MinecraftVisualEnabled = state
    if MinecraftVisualEnabled then
        for _, obj in ipairs(workspace:GetDescendants()) do
            ApplyMinecraftTexture(obj)
        end
        MinecraftConnection = workspace.DescendantAdded:Connect(function(obj)
            if MinecraftVisualEnabled then
                task.wait()
                ApplyMinecraftTexture(obj)
            end
        end)
    else
        if MinecraftConnection then
            MinecraftConnection:Disconnect()
            MinecraftConnection = nil
        end
        for part, originalMat in pairs(OriginalMaterials) do
            if part and part.Parent then
                part.Material = originalMat
            end
        end
        table.clear(OriginalMaterials)
    end
end

-- FORCEFIELD SKIN & AVATAR MODIFICATIONS
local function SaveCharacterOriginals(char)
    for _, desc in ipairs(char:GetDescendants()) do
        if desc:IsA("BasePart") and not CharacterOriginalProperties[desc] then
            CharacterOriginalProperties[desc] = {
                Material = desc.Material,
                Color = desc.Color
            }
        end
    end
end

local function UpdateCharacterSkin()
    local char = LocalPlayer.Character
    if not char then return end

    SaveCharacterOriginals(char)

    for _, desc in ipairs(char:GetDescendants()) do
        if desc:IsA("BasePart") then
            if ForcefieldSkinEnabled then
                desc.Material = Enum.Material.ForceField
                desc.Color = ForcefieldColor
            else
                if CharacterOriginalProperties[desc] then
                    desc.Material = CharacterOriginalProperties[desc].Material
                    desc.Color = CharacterOriginalProperties[desc].Color
                end
            end
        end

        if desc:IsA("Accessory") then
            local isHair = desc.AccessoryType == Enum.AccessoryType.Hair or desc.Name:lower():find("hair")
            if RemoveAccessoriesEnabled or (RemoveHairEnabled and isHair) then
                if desc:FindFirstChild("Handle") then desc.Handle.Transparency = 1 end
            else
                if desc:FindFirstChild("Handle") then desc.Handle.Transparency = 0 end
            end
        end
    end
end

-- OVERHAULED UNIVERSAL MODEL AURA ENGINE
local function GetAuraPackage(assetId)
    if LoadedAuraPackages[assetId] then return LoadedAuraPackages[assetId] end
    local success, objects = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)
    if success and objects and #objects > 0 then
        LoadedAuraPackages[assetId] = objects[1]
        return LoadedAuraPackages[assetId]
    end
    return nil
end

local function ApplyAuraScale()
    local character = LocalPlayer.Character
    if not character then return end
    
    for key, auraElements in pairs(ActiveAuras) do
        if auraElements then
            local elementList = typeof(auraElements) == "table" and auraElements or {auraElements}
            for _, inst in ipairs(elementList) do
                if inst and typeof(inst) == "Instance" then
                    for _, desc in ipairs(inst:GetDescendants()) do
                        if desc:IsA("ParticleEmitter") then
                            if not desc:GetAttribute("BaseSize") then
                                desc:SetAttribute("BaseSize", desc.Size)
                            end
                            local baseSeq = desc:GetAttribute("BaseSize")
                            if baseSeq then
                                local newKeypoints = {}
                                for _, kp in ipairs(baseSeq.Keypoints) do
                                    table.insert(newKeypoints, NumberSequenceKeypoint.new(kp.Time, kp.Value * AuraScaleMultiplier, kp.Envelope * AuraScaleMultiplier))
                                end
                                desc.Size = NumberSequence.new(newKeypoints)
                            end
                        elseif desc:IsA("BasePart") and desc.Transparency < 1 then
                            if not desc:GetAttribute("BasePartSize") then
                                desc:SetAttribute("BasePartSize", desc.Size)
                            end
                            local basePartSize = desc:GetAttribute("BasePartSize")
                            if basePartSize then
                                desc.Size = basePartSize * AuraScaleMultiplier
                            end
                        end
                    end
                end
            end
        end
    end
end

local function ApplyAura(key, state, assetId, itemIndex)
    if ActiveAuras[key] then
        if typeof(ActiveAuras[key]) == "Instance" then
            ActiveAuras[key]:Destroy()
        elseif typeof(ActiveAuras[key]) == "table" then
            for _, inst in ipairs(ActiveAuras[key]) do
                if inst and typeof(inst) == "Instance" and inst.Parent then inst:Destroy() end
            end
        end
        ActiveAuras[key] = nil
    end

    if ActiveAuraAnimTracks[key] then
        for _, trk in ipairs(ActiveAuraAnimTracks[key]) do
            pcall(function() trk:Stop() end)
        end
        ActiveAuraAnimTracks[key] = nil
    end

    if key == "Aura1201" then
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if OriginalHipHeight == nil then
                OriginalHipHeight = humanoid.HipHeight
            end
            if state then
                humanoid.HipHeight = -1
            else
                humanoid.HipHeight = OriginalHipHeight or 2
            end
        end
    end

    if not state then return end

    local character = LocalPlayer.Character
    if not character then return end
    local hrp = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso") or character.PrimaryPart
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not hrp or not humanoid then return end

    local pkg = GetAuraPackage(assetId)
    if not pkg then
        Rayfield:Notify({Title = "Aura Load Failed", Content = "Could not fetch aura asset " .. tostring(assetId), Duration = 3, Image = 4483362458})
        return
    end

    local items = pkg:GetChildren()
    if #items == 0 then items = {pkg} end

    local targetAura = itemIndex and items[itemIndex] or items[1]
    if not targetAura then targetAura = pkg end

    local clone = targetAura:Clone()

    for _, desc in ipairs(clone:GetDescendants()) do
        if desc:IsA("Humanoid") or desc:IsA("Clothing") or desc:IsA("ShirtGraphic") 
           or desc:IsA("BodyColors") or desc:IsA("Accessory") or desc:IsA("Accoutrement") 
           or desc:IsA("Hat") or desc:IsA("Script") or desc:IsA("LocalScript") 
           or desc:IsA("ModuleScript") or desc:IsA("TouchTransmitter") or desc:IsA("TouchInterest")
           or desc:IsA("Seat") or desc:IsA("VehicleSeat") then
            desc:Destroy()
        elseif desc:IsA("BodyVelocity") or desc:IsA("BodyPosition") or desc:IsA("BodyGyro") 
           or desc:IsA("BodyThrust") or desc:IsA("BodyForce") or desc:IsA("BodyAngularVelocity")
           or desc:IsA("LinearVelocity") or desc:IsA("AngularVelocity") or desc:IsA("VectorForce")
           or desc:IsA("AlignPosition") or desc:IsA("AlignOrientation") or desc:IsA("Torque") then
            desc:Destroy()
        end
    end

    for _, desc in ipairs(clone:GetDescendants()) do
        if desc:IsA("BasePart") then
            desc.Anchored = false
            desc.CanCollide = false
            desc.CanTouch = false
            desc.CanQuery = false
            desc.Massless = true
            desc.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
            desc.AssemblyLinearVelocity = Vector3.zero
            desc.AssemblyAngularVelocity = Vector3.zero
        elseif desc:IsA("JointInstance") or desc:IsA("Weld") or desc:IsA("Snap") or desc:IsA("ManualWeld") or desc:IsA("Motor6D") then
            if not desc.Part0 or not desc.Part1 or not desc.Part0:IsDescendantOf(clone) or not desc.Part1:IsDescendantOf(clone) then
                desc:Destroy()
            end
        end
    end

    if clone:IsA("BasePart") then
        clone.Anchored = false
        clone.CanCollide = false
        clone.CanTouch = false
        clone.CanQuery = false
        clone.Massless = true
        clone.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
        clone.AssemblyLinearVelocity = Vector3.zero
        clone.AssemblyAngularVelocity = Vector3.zero
    end

    local vfxKeywords = {"aura", "fx", "vfx", "effect", "glow", "beam", "energy", "particle", "fire", "ring", "blast", "slash", "element"}

    for _, desc in ipairs(clone:GetDescendants()) do
        if desc:IsA("BasePart") then
            local nameLower = desc.Name:lower()
            local isVFXPart = false
            for _, kw in ipairs(vfxKeywords) do
                if nameLower:find(kw) then
                    isVFXPart = true
                    break
                end
            end
            
            if not isVFXPart or StandardRigParts[nameLower] or nameLower:find("torso") or nameLower:find("head") or nameLower:find("arm") or nameLower:find("leg") or nameLower:find("root") or nameLower:find("dummy") or nameLower:find("humanoid") or nameLower:find("part") or nameLower:find("handle") then
                desc.Transparency = 1
                desc.CastShadow = false
            end
        elseif desc:IsA("Decal") or desc:IsA("Texture") then
            desc.Transparency = 1
        end
    end

    local isMui = (key == "NewMui" or assetId == NEW_MUI_AURA_ID)

    for _, desc in ipairs(clone:GetDescendants()) do
        if desc:IsA("ParticleEmitter") then
            desc.Enabled = true
            if desc.Rate == 0 then desc.Rate = 35 end
            
            if isMui then
                local currentSize = desc.Size
                local keypoints = currentSize.Keypoints
                local newKeypoints = {}
                for _, kp in ipairs(keypoints) do
                    table.insert(newKeypoints, NumberSequenceKeypoint.new(kp.Time, math.max(kp.Value * 3.5, 4), kp.Envelope * 2))
                end
                desc.Size = NumberSequence.new(newKeypoints)
            end
        end
    end

    clone.Parent = character
    ActiveAuras[key] = clone

    local primaryPart = clone:IsA("Model") and (clone.PrimaryPart or clone:FindFirstChild("HumanoidRootPart") or clone:FindFirstChild("Torso") or clone:FindFirstChildWhichIsA("BasePart")) or (clone:IsA("BasePart") and clone or nil)

    if primaryPart then
        primaryPart.CFrame = hrp.CFrame
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = hrp
        weld.Part1 = primaryPart
        weld.Parent = primaryPart
    else
        for _, child in ipairs(clone:GetChildren()) do
            if child:IsA("BasePart") then
                child.CFrame = hrp.CFrame
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = hrp
                weld.Part1 = child
                weld.Parent = child
            end
        end
    end

    ApplyAuraScale()
end

---------------------------------------------------------
-- RAYFIELD TABS
---------------------------------------------------------

-- 1. MAIN CROSSHAIR TAB
local CrosshairTab = Window:CreateTab("Crosshair", 4483362458)

CrosshairTab:CreateToggle({
   Name = "Enable Crosshair",
   CurrentValue = false,
   Callback = function(Value)
      CrosshairEnabled = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateToggle({
   Name = "Rainbow Mode",
   CurrentValue = false,
   Callback = function(Value)
      RainbowEnabled = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateToggle({
   Name = "Spinning",
   CurrentValue = false,
   Callback = function(Value)
      SpinEnabled = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateSlider({
   Name = "Spin Speed",
   Range = {1, 200},
   Increment = 1,
   CurrentValue = 50,
   Callback = function(Value)
      SpinSpeed = Value
   end,
})

CrosshairTab:CreateSlider({
   Name = "Size",
   Range = {5, 200},
   Increment = 1,
   CurrentValue = 40,
   Callback = function(Value)
      CrosshairSize = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateSlider({
   Name = "Thickness",
   Range = {1, 20},
   Increment = 1,
   CurrentValue = 3,
   Callback = function(Value)
      CrosshairThickness = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateToggle({
   Name = "Outline",
   CurrentValue = true,
   Callback = function(Value)
      OutlineEnabled = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateSlider({
   Name = "Outline Thickness",
   Range = {1, 10},
   Increment = 1,
   CurrentValue = 2,
   Callback = function(Value)
      OutlineThickness = Value
      UpdateCrosshair()
   end,
})

-- Position Adjustments
CrosshairTab:CreateSection("Position Offsets")
CrosshairTab:CreateSlider({
   Name = "Offset X",
   Range = {-500, 500},
   Increment = 1,
   CurrentValue = 0,
   Callback = function(Value)
      OffsetX = Value
      UpdateCrosshair()
   end,
})

CrosshairTab:CreateSlider({
   Name = "Offset Y",
   Range = {-500, 500},
   Increment = 1,
   CurrentValue = 0,
   Callback = function(Value)
      OffsetY = Value
      UpdateCrosshair()
   end,
})

-- Presets & Decal Crosshairs
CrosshairTab:CreateSection("Custom Decals & Shapes")

InterfaceToggles.DotToggle = CrosshairTab:CreateToggle({
   Name = "Dot Crosshair",
   CurrentValue = false,
   Callback = function(Value)
      DotEnabled = Value
      if Value then ClearOverrides("Dot") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.GojoToggle = CrosshairTab:CreateToggle({
   Name = "Gojo Eye",
   CurrentValue = false,
   Callback = function(Value)
      GojoEnabled = Value
      if Value then ClearOverrides("Gojo") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.StarOfDavidToggle = CrosshairTab:CreateToggle({
   Name = "Star of David",
   CurrentValue = false,
   Callback = function(Value)
      StarOfDavidEnabled = Value
      if Value then ClearOverrides("StarOfDavid") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.SnowflakeToggle = CrosshairTab:CreateToggle({
   Name = "Snowflake",
   CurrentValue = false,
   Callback = function(Value)
      SnowflakeEnabled = Value
      if Value then ClearOverrides("Snowflake") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.YinYangToggle = CrosshairTab:CreateToggle({
   Name = "Yin Yang",
   CurrentValue = false,
   Callback = function(Value)
      YinYangEnabled = Value
      if Value then ClearOverrides("YinYang") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.CounterBloxToggle = CrosshairTab:CreateToggle({
   Name = "Counter-Blox Style",
   CurrentValue = false,
   Callback = function(Value)
      CounterBloxEnabled = Value
      if Value then ClearOverrides("CounterBlox") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.CoolCrosshairToggle = CrosshairTab:CreateToggle({
   Name = "Cool Crosshair",
   CurrentValue = false,
   Callback = function(Value)
      CoolCrosshairEnabled = Value
      if Value then ClearOverrides("Cool") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.DaHoodToggle = CrosshairTab:CreateToggle({
   Name = "Da Hood Target",
   CurrentValue = false,
   Callback = function(Value)
      DaHoodEnabled = Value
      if Value then ClearOverrides("DaHood") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.StrawHatsToggle = CrosshairTab:CreateToggle({
   Name = "Straw Hats Logo",
   CurrentValue = false,
   Callback = function(Value)
      StrawHatsEnabled = Value
      if Value then ClearOverrides("StrawHats") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.KittenToggle = CrosshairTab:CreateToggle({
   Name = "Kitten Icon",
   CurrentValue = false,
   Callback = function(Value)
      KittenEnabled = Value
      if Value then ClearOverrides("Kitten") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.StarSymbolToggle = CrosshairTab:CreateToggle({
   Name = "Star Symbol (★)",
   CurrentValue = false,
   Callback = function(Value)
      StarToggleEnabled = Value
      if Value then ClearOverrides("StarSymbol") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.DiamondSymbolToggle = CrosshairTab:CreateToggle({
   Name = "Diamond Sparkle",
   CurrentValue = false,
   Callback = function(Value)
      DiamondToggleEnabled = Value
      if Value then ClearOverrides("DiamondSymbol") end
      UpdateCrosshair()
   end,
})

InterfaceToggles.SwastikaSymbolToggle = CrosshairTab:CreateToggle({
   Name = "Swastika Crosshair",
   CurrentValue = false,
   Callback = function(Value)
      SwastikaToggleEnabled = Value
      if Value then ClearOverrides("SwastikaSymbol") end
      UpdateCrosshair()
   end,
})

-- 2. VISUALS & WORLD TAB
local VisualsTab = Window:CreateTab("Visuals", 4483362458)

VisualsTab:CreateToggle({
   Name = "Minecraft Textures",
   CurrentValue = false,
   Callback = function(Value)
      ToggleMinecraftVisual(Value)
   end,
})

VisualsTab:CreateSection("Avatar & Character Modifications")

VisualsTab:CreateToggle({
   Name = "Forcefield Skin",
   CurrentValue = false,
   Callback = function(Value)
      ForcefieldSkinEnabled = Value
      UpdateCharacterSkin()
   end,
})

VisualsTab:CreateColorPicker({
    Name = "Forcefield Color",
    Color = Color3.fromRGB(0, 255, 255),
    Callback = function(Value)
        ForcefieldColor = Value
        if ForcefieldSkinEnabled then UpdateCharacterSkin() end
    end
})

VisualsTab:CreateToggle({
   Name = "Remove Hair",
   CurrentValue = false,
   Callback = function(Value)
      RemoveHairEnabled = Value
      UpdateCharacterSkin()
   end,
})

VisualsTab:CreateToggle({
   Name = "Remove All Accessories",
   CurrentValue = false,
   Callback = function(Value)
      RemoveAccessoriesEnabled = Value
      UpdateCharacterSkin()
   end,
})

-- 3. AURAS & VFX TAB
local AurasTab = Window:CreateTab("Auras VFX", 4483362458)

AurasTab:CreateSlider({
   Name = "Aura Size Multiplier",
   Range = {0.1, 5.0},
   Increment = 0.1,
   CurrentValue = 1.0,
   Callback = function(Value)
      AuraScaleMultiplier = Value
      ApplyAuraScale()
   end,
})

AurasTab:CreateToggle({
   Name = "Reza Aura",
   CurrentValue = false,
   Callback = function(Value)
      Aura1Enabled = Value
      ApplyAura("Reza", Value, REZA_AURA_ID)
   end,
})

AurasTab:CreateToggle({
   Name = "Dark Aura",
   CurrentValue = false,
   Callback = function(Value)
      DarkAuraEnabled = Value
      ApplyAura("Dark", Value, DARK_AURA_ID)
   end,
})

AurasTab:CreateToggle({
   Name = "Animated Particle Aura",
   CurrentValue = false,
   Callback = function(Value)
      AnimatedAuraEnabled = Value
      ApplyAura("Animated", Value, ANIMATED_AURA_ID)
   end,
})

AurasTab:CreateToggle({
   Name = "Error 404 Aura",
   CurrentValue = false,
   Callback = function(Value)
      Aura404Enabled = Value
      ApplyAura("404", Value, AURA_404_ID)
   end,
})

AurasTab:CreateToggle({
   Name = "New MUI Aura",
   CurrentValue = false,
   Callback = function(Value)
      NewMuiAuraEnabled = Value
      ApplyAura("NewMui", Value, NEW_MUI_AURA_ID)
   end,
})

AurasTab:CreateToggle({
   Name = "1201 Cosmic Aura",
   CurrentValue = false,
   Callback = function(Value)
      Aura1201Enabled = Value
      ApplyAura("Aura1201", Value, AURA_1201_ID)
   end,
})

AurasTab:CreateToggle({
   Name = "The Ultimate Aura",
   CurrentValue = false,
   Callback = function(Value)
      TheAuraEnabled = Value
      ApplyAura("TheAura", Value, THE_AURA_ID)
   end,
})

---------------------------------------------------------
-- 4. INTEGRATED MP3 PLAYER TAB
---------------------------------------------------------
local Mp3Tab = Window:CreateTab("mp3 Player", 4483362458)

Mp3Tab:CreateSection("Audio Controls")
Mp3Tab:CreateButton({
   Name = "⏹️ STOP SONG",
   Callback = function() sound:Stop() end,
})

Mp3Tab:CreateSlider({
   Name = "Volume",
   Range = {0, 10},
   Increment = 1,
   CurrentValue = 3,
   Callback = function(v) sound.Volume = v end,
})

Mp3Tab:CreateSection("Your Files")
local files = listfiles("")
for _, file in pairs(files) do
    if file:lower():sub(-4) == ".mp3" or file:lower():sub(-4) == ".m4a" then
        Mp3Tab:CreateButton({
           Name = "🔊 " .. file,
           Callback = function() 
               sound:Stop()
               sound.SoundId = getcustomasset(file)
               sound:Play() 
           end,
        })
    end
end

Mp3Tab:CreateSection("Global Font Override")
local fonts = {
    ["Amatic SC"] = Enum.Font.AmaticSC, ["Antique"] = Enum.Font.Antique,
    ["Arcade"] = Enum.Font.Arcade, ["Arial"] = Enum.Font.Arial,
    ["Arial Bold"] = Enum.Font.ArialBold, ["Bangers"] = Enum.Font.Bangers,
    ["Bodoni"] = Enum.Font.Bodoni, ["Cartoon"] = Enum.Font.Cartoon,
    ["Code"] = Enum.Font.Code, ["Creepster"] = Enum.Font.Creepster,
    ["Denk One"] = Enum.Font.DenkOne, ["Fondamento"] = Enum.Font.Fondamento,
    ["Fredoka One"] = Enum.Font.FredokaOne, ["Garamond"] = Enum.Font.Garamond,
    ["Gotham"] = Enum.Font.Gotham
}

for name, enum in pairs(fonts) do
    Mp3Tab:CreateButton({
        Name = name,
        Callback = function()
            _G.SelectedFont = enum
            for _, v in pairs(game:GetDescendants()) do forceFont(v) end
            for _, v in pairs(game:GetService("CoreGui"):GetDescendants()) do forceFont(v) end
            
            Rayfield:Notify({Title = "Font Locked", Content = "All current and future text set to " .. name, Duration = 2})
        end,
    })
end

Mp3Tab:CreateSection("Reset Font")
Mp3Tab:CreateButton({
    Name = "Reset All",
    Callback = function()
        _G.SelectedFont = Enum.Font.SourceSans
        for _, v in pairs(game:GetDescendants()) do forceFont(v) end
    end,
})

-- Render Loop for Rotation & Rainbow Effects
RunService.RenderStepped:Connect(function(deltaTime)
    if SpinEnabled then
        CurrentRotation = (CurrentRotation + (SpinSpeed * deltaTime * 10)) % 360
        RotationHolder.Rotation = CurrentRotation
        SwastikaHolder.Rotation = CurrentRotation
        DiamondHolder.Rotation = CurrentRotation
        TextCrosshair.Rotation = CurrentRotation
        for _, d in ipairs(DecalsList) do d.Rotation = CurrentRotation end
    end

    if RainbowEnabled then
        local hue = (tick() % 5) / 5
        local rainbowColor = Color3.fromHSV(hue, 1, 1)

        HorizontalLine.BackgroundColor3 = rainbowColor
        VerticalLine.BackgroundColor3 = rainbowColor
        DotCore.BackgroundColor3 = rainbowColor
        TextCrosshair.TextColor3 = rainbowColor

        for _, d in ipairs(DecalsList) do
            d.ImageColor3 = rainbowColor
        end

        for _, p in pairs(S_Lines) do
            p.Core.BackgroundColor3 = rainbowColor
        end

        for _, p in pairs(D_Lines) do
            p.Core.BackgroundColor3 = rainbowColor
        end
    end
end)

Rayfield:LoadConfiguration()
