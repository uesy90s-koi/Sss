-- COSMOSCRIPT MOBILE ULTRA-STABLE HUB v5 (FLAWLESS ESP & TEAM COLOR FIX)
-- 100% Совместимость с мобильными, Фикс лимита Highlight, Фикс TeamColor, Noclip

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- [ СИСТЕМА БЕЗОПАСНОСТИ И ИСКЛЮЧЕНИЯ V6 ENTRENCHED ]
local success, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
if success and type(info) == "table" and info.Name then
    if info.Name:match("Entrenched") and info.Name:match("V6") then
        return -- Защита от банов: код не запустится на V6 Entrenched
    end
end

-- [ ГЛОБАЛЬНЫЕ НАСТРОЙКИ ]
local Config = {
    Aimbot = { Enabled = false, FOV = 120, ShowFOV = false, TargetPart = "Head" },
    Visuals = { AllyESP = false, EnemyESP = false, NamesEnabled = false },
    Player = { Noclip = false },
    Language = "RU"
}

-- [ ЛОКАЛИЗАЦИЯ UI ]
local Translations = {
    RU = {
        Title = "COSMOSCRIPT MOBILE",
        AimTab = "АИМ", VisTab = "ВИЗУАЛЫ", SettingsTab = "НАСТРОЙКИ",
        SilentAim = "Включить Сайлент Аим", ShowFOV = "Показать FOV круг", FOVSize = "Размер FOV: ",
        TargetHead = "Цель: Голова", TargetTorso = "Цель: Тело",
        AllyESP = "ESP Союзников (Зеленый)", EnemyESP = "ESP Врагов (Красный)", Names = "Показывать ники игроков",
        Noclip = "Режим Noclip (Стены)", LangBtn = "Язык: RU"
    },
    EN = {
        Title = "COSMOSCRIPT MOBILE",
        AimTab = "AIM", VisTab = "VISUALS", SettingsTab = "SETTINGS",
        SilentAim = "Enable Silent Aim", ShowFOV = "Show FOV Circle", FOVSize = "FOV Size: ",
        TargetHead = "Target: Head", TargetTorso = "Target: Torso",
        AllyESP = "Ally ESP (Green)", EnemyESP = "Enemy ESP (Red)", Names = "Show Player Names",
        Noclip = "Enable Noclip (Walls)", LangBtn = "Language: EN"
    }
}

-- [ ПАПКА ДЛЯ БЕЗОПАСНОГО ESP (ОБХОД БАГОВ РЕНДЕРА) ]
local ESPFolder = CoreGui:FindFirstChild("CosmoESPFolder")
if ESPFolder then ESPFolder:Destroy() end
ESPFolder = Instance.new("Folder")
ESPFolder.Name = "CosmoESPFolder"
ESPFolder.Parent = CoreGui

-- [ СОЗДАНИЕ ИНТЕРФЕЙСА ]
local CosmosUI = Instance.new("ScreenGui")
CosmosUI.Name = "CosmoScriptMobile_v5"
CosmosUI.Parent = CoreGui
CosmosUI.ResetOnSpawn = false

-- FOV круг
local FOVFrame = Instance.new("Frame")
FOVFrame.Name = "FOVCircle"
FOVFrame.AnchorPoint = Vector2.new(0.5, 0.5)
FOVFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FOVFrame.BackgroundTransparency = 1
FOVFrame.Size = UDim2.new(0, Config.Aimbot.FOV * 2, 0, Config.Aimbot.FOV * 2)
FOVFrame.Visible = false
FOVFrame.Parent = CosmosUI

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = Color3.fromRGB(255, 80, 80)
FOVStroke.Thickness = 1.5
FOVStroke.Parent = FOVFrame

local FOVCorner = Instance.new("UICorner")
FOVCorner.CornerRadius = UDim.new(1, 0)
FOVCorner.Parent = FOVFrame

-- Плавающая кнопка меню
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "MobileToggle"
ToggleButton.Size = UDim2.new(0, 55, 0, 55)
ToggleButton.Position = UDim2.new(0.1, 0, 0.1, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
ToggleButton.Text = "COSMO"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 11
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Parent = CosmosUI

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleButton
local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(100, 100, 255)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleButton

-- Главное меню
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 280)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = CosmosUI

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(40, 40, 50)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

-- Шапка
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Header.Parent = MainFrame
local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -90, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "COSMOSCRIPT MOBILE"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -17.5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = Header
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

-- Кнопка масштабирования меню
local ResizeBtn = Instance.new("TextButton")
ResizeBtn.Size = UDim2.new(0, 20, 0, 20)
ResizeBtn.Position = UDim2.new(1, -20, 1, -20)
ResizeBtn.BackgroundTransparency = 1
ResizeBtn.Text = "◢"
ResizeBtn.TextColor3 = Color3.fromRGB(120, 120, 120)
ResizeBtn.Parent = MainFrame

-- Контейнеры
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(0, 110, 1, -40)
TabContainer.Position = UDim2.new(0, 0, 0, 40)
TabContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
TabContainer.Parent = MainFrame
local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Padding = UDim.new(0, 5)
TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabListLayout.Parent = TabContainer

local ContentContainer = Instance.new("Frame")
ContentContainer.Size = UDim2.new(1, -120, 1, -50)
ContentContainer.Position = UDim2.new(0, 115, 0, 45)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame

local Pages = {}
local function CreatePage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.CanvasSize = UDim2.new(0, 0, 1.5, 0)
    Page.ScrollBarThickness = 2
    Page.Visible = false
    Page.Parent = ContentContainer
    local ListLayout = Instance.new("UIListLayout")
    ListLayout.Padding = UDim.new(0, 8)
    ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ListLayout.Parent = Page
    Pages[name] = Page
    return Page
end

local AimPage = CreatePage("Aim")
local VisPage = CreatePage("Visuals")
local SettPage = CreatePage("Settings")
AimPage.Visible = true

-- Функции создания UI
local function CreateToggleButton(parent, textKey, configTable, configKey, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.95, 0, 0, 35)
    Btn.BackgroundColor3 = configTable[configKey] and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(35, 35, 40)
    Btn.Text = Translations[Config.Language][textKey] or textKey
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.Gotham; Btn.TextSize = 12
    Btn.Parent = parent
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Btn
    Btn.MouseButton1Click:Connect(function()
        configTable[configKey] = not configTable[configKey]
        Btn.BackgroundColor3 = configTable[configKey] and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(35, 35, 40)
        if callback then callback(configTable[configKey]) end
    end)
    return Btn
end

local function CreateSlider(parent, textKey, min, max, configTable, configKey, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(0.95, 0, 0, 45)
    SliderFrame.BackgroundTransparency = 1
    SliderFrame.Parent = parent

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 15)
    Label.BackgroundTransparency = 1
    Label.Text = (Translations[Config.Language][textKey] or textKey) .. tostring(configTable[configKey])
    Label.TextColor3 = Color3.fromRGB(200, 200, 200)
    Label.Font = Enum.Font.Gotham; Label.TextSize = 11
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = SliderFrame

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, 0, 0, 12)
    Bar.Position = UDim2.new(0, 0, 0, 20)
    Bar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Bar.Text = ""
    Bar.Parent = SliderFrame
    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((configTable[configKey] - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
    Fill.Parent = Bar

    local function UpdateSlider(input)
        local inputPosition = input.Position.X
        local barPosition = Bar.AbsolutePosition.X
        local barSize = Bar.AbsoluteSize.X
        local percentage = math.clamp((inputPosition - barPosition) / barSize, 0, 1)
        local value = math.round(min + (percentage * (max - min)))
        configTable[configKey] = value
        Fill.Size = UDim2.new(percentage, 0, 1, 0)
        Label.Text = (Translations[Config.Language][textKey] or textKey) .. tostring(value)
        if callback then callback(value) end
    end

    local dragging = false
    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; UpdateSlider(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateSlider(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Мобильное перетаскивание кнопки
local dragToggleActive = false; local dragStartPos, startGUIPos
ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragToggleActive = true; dragStartPos = input.Position; startGUIPos = ToggleButton.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragToggleActive and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStartPos
        ToggleButton.Position = UDim2.new(startGUIPos.X.Scale, startGUIPos.X.Offset + delta.X, startGUIPos.Y.Scale, startGUIPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then dragToggleActive = false end
end)
ToggleButton.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)
CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)

-- Изменение размеров меню (Деформация)
local resizing = false; local resStart, resStartSize
ResizeBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        resizing = true; resStart = input.Position; resStartSize = MainFrame.Size
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if resizing and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - resStart
        MainFrame.Size = UDim2.new(0, math.clamp(resStartSize.X.Offset + delta.X, 320, 800), 0, math.clamp(resStartSize.Y.Offset + delta.Y, 220, 600))
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then resizing = false end
end)

-- НАПОЛНЕНИЕ Вкладок
CreateToggleButton(AimPage, "SilentAim", Config.Aimbot, "Enabled")
CreateToggleButton(AimPage, "ShowFOV", Config.Aimbot, "ShowFOV", function(val) FOVFrame.Visible = val end)
CreateSlider(AimPage, "FOVSize", 30, 300, Config.Aimbot, "FOV", function(val) FOVFrame.Size = UDim2.new(0, val * 2, 0, val * 2) end)

local PartBtn = Instance.new("TextButton")
PartBtn.Size = UDim2.new(0.95, 0, 0, 35)
PartBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
PartBtn.Text = Translations[Config.Language].TargetHead
PartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PartBtn.Font = Enum.Font.Gotham; PartBtn.TextSize = 12
PartBtn.Parent = AimPage
PartBtn.MouseButton1Click:Connect(function()
    Config.Aimbot.TargetPart = Config.Aimbot.TargetPart == "Head" and "HumanoidRootPart" or "Head"
    PartBtn.Text = Config.Aimbot.TargetPart == "Head" and Translations[Config.Language].TargetHead or Translations[Config.Language].TargetTorso
end)

CreateToggleButton(VisPage, "AllyESP", Config.Visuals, "AllyESP")
CreateToggleButton(VisPage, "EnemyESP", Config.Visuals, "EnemyESP")
CreateToggleButton(VisPage, "Names", Config.Visuals, "NamesEnabled")

CreateToggleButton(SettPage, "Noclip", Config.Player, "Noclip")

local LangBtn = Instance.new("TextButton")
LangBtn.Size = UDim2.new(0.95, 0, 0, 35)
LangBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
LangBtn.Text = Translations[Config.Language].LangBtn
LangBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LangBtn.Font = Enum.Font.Gotham; LangBtn.TextSize = 12
LangBtn.Parent = SettPage
LangBtn.MouseButton1Click:Connect(function()
    Config.Language = Config.Language == "RU" and "EN" or "RU"
    LangBtn.Text = Translations[Config.Language].LangBtn
    PartBtn.Text = Config.Aimbot.TargetPart == "Head" and Translations[Config.Language].TargetHead or Translations[Config.Language].TargetTorso
end)

local function QuickTab(name, pageRef, layoutOrder)
    local Tab = Instance.new("TextButton")
    Tab.Size = UDim2.new(0.9, 0, 0, 40)
    Tab.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Tab.Text = name; Tab.TextColor3 = Color3.fromRGB(200, 200, 200)
    Tab.Font = Enum.Font.GothamBold; Tab.TextSize = 12; Tab.LayoutOrder = layoutOrder
    Tab.Parent = TabContainer
    Tab.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        pageRef.Visible = true
    end)
end
QuickTab("AIM", AimPage, 1); QuickTab("VISUALS", VisPage, 2); QuickTab("PLAYER", SettPage, 3)

-- [ УНИВЕРСАЛЬНАЯ ПРОВЕРКА КОМАНД (ФИКС ВСЕХ ИГР) ]
local function IsAlly(targetPlayer)
    if targetPlayer == LocalPlayer then return true end
    
    -- Проверка 1: По стандартному объекту Team
    if LocalPlayer.Team ~= nil and targetPlayer.Team ~= nil then
        return LocalPlayer.Team == targetPlayer.Team
    end
    
    -- Проверка 2: По TeamColor (Для старых игр и кастомных систем)
    if LocalPlayer.TeamColor ~= nil and targetPlayer.TeamColor ~= nil then
        return LocalPlayer.TeamColor == targetPlayer.TeamColor
    end
    
    -- Если команд нет вообще (FFA режимы), значит все враги
    return false
end

-- [ САЙЛЕНТ АИМ ]
local function GetClosestEnemyToCenter()
    local target = nil; local maxDist = Config.Aimbot.FOV
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and not IsAlly(player) and player.Character and player.Character:FindFirstChild(Config.Aimbot.TargetPart) then
            local root = player.Character[Config.Aimbot.TargetPart]
            local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
            if onScreen then
                local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                if dist < maxDist then target = player; maxDist = dist end
            end
        end
    end
    return target
end

local oldIndex
oldIndex = hookmetamethod(game, "__index", function(self, key)
    if not checkcaller() and Config.Aimbot.Enabled and key == "Hit" and self == LocalPlayer:GetMouse() then
        local target = GetClosestEnemyToCenter()
        if target and target.Character and target.Character:FindFirstChild(Config.Aimbot.TargetPart) then
            return target.Character[Config.Aimbot.TargetPart].CFrame
        end
    end
    return oldIndex(self, key)
end)

-- [ ОПТИМИЗИРОВАННЫЙ БЕЗОПАСНЫЙ РЕНДЕР ESP ]
local ESPObjects = {} -- Хранилище объектов для каждого игрока

local function ManageESP(player)
    if player == LocalPlayer then return end

    -- Создаем объекты один раз и храним их в ESPFolder
    local highlight = Instance.new("Highlight")
    highlight.Name = player.Name .. "_Highlight"
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = false
    highlight.Parent = ESPFolder

    local billboard = Instance.new("BillboardGui")
    billboard.Name = player.Name .. "_Billboard"
    billboard.AlwaysOnTop = true
    billboard.Size = UDim2.new(0, 100, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.Enabled = false
    billboard.Parent = ESPFolder

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 1, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextStrokeTransparency = 0.5
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 12
    nameLabel.Parent = billboard

    ESPObjects[player] = { Highlight = highlight, Billboard = billboard }
end

for _, p in pairs(Players:GetPlayers()) do ManageESP(p) end
Players.PlayerAdded:Connect(ManageESP)
Players.PlayerRemoving:Connect(function(player)
    if ESPObjects[player] then
        ESPObjects[player].Highlight:Destroy()
        ESPObjects[player].Billboard:Destroy()
        ESPObjects[player] = nil
    end
end)

-- [ ГЛАВНЫЙ ЦИКЛ ОБНОВЛЕНИЙ ]
RunService.RenderStepped:Connect(function()
    if Config.Aimbot.ShowFOV then
        FOVFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        FOVFrame.Visible = true
    else
        FOVFrame.Visible = false
    end

    for player, objs in pairs(ESPObjects) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local isAlly = IsAlly(player)
            local shouldShow = false
            local fColor = Color3.fromRGB(255, 50, 50)
            local oColor = Color3.fromRGB(150, 20, 20)

            if isAlly and Config.Visuals.AllyESP then
                shouldShow = true
                fColor = Color3.fromRGB(50, 255, 50)
                oColor = Color3.fromRGB(20, 150, 20)
            elseif not isAlly and Config.Visuals.EnemyESP then
                shouldShow = true
                fColor = Color3.fromRGB(255, 50, 50)
                oColor = Color3.fromRGB(150, 20, 20)
            end

            -- Привязываем объекты к персонажу динамически
            objs.Highlight.Adornee = player.Character
            objs.Billboard.Adornee = player.Character:FindFirstChild("Head") or player.Character:FindFirstChild("HumanoidRootPart")
            
            objs.Highlight.Enabled = shouldShow
            objs.Highlight.FillColor = fColor
            objs.Highlight.OutlineColor = oColor
            
            objs.Billboard.Enabled = (shouldShow and Config.Visuals.NamesEnabled)
        else
            -- Прячем ESP, если персонаж умер или не прогружен
            objs.Highlight.Adornee = nil
            objs.Billboard.Adornee = nil
            objs.Highlight.Enabled = false
            objs.Billboard.Enabled = false
        end
    end
end)

-- NOCLIP ЦИКЛ
RunService.Stepped:Connect(function()
    if Config.Player.Noclip and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)
