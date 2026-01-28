-- Serviços
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Variáveis
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera

-- Configurações
local settings = {
    Aimbot = {
        Enabled = false,
        FOV = 100,
        Smoothness = 0.1,
        Target = nil,
        TeamCheck = true,
        VisibleCheck = true
    },
    ESP = {
        Enabled = false,
        Box = true,
        Name = true,
        Health = true,
        Distance = true,
        TeamColor = true
    },
    Interface = {
        Open = true
    }
}

-- Interface
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PvPHub"
ScreenGui.Parent = player:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- Frame principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 400, 0, 450)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -225)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Barra de título
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "PvP Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

-- Botões da barra de título
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -60, 0, 0)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 14
MinimizeButton.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
CloseButton.BorderSizePixel = 0
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 14
CloseButton.Parent = TitleBar

-- Conteúdo
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, 0, 1, -30)
Content.Position = UDim2.new(0, 0, 0, 30)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

-- Abas
local Tabs = Instance.new("Frame")
Tabs.Name = "Tabs"
Tabs.Size = UDim2.new(1, 0, 0, 40)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Content

-- Função para criar abas
local function createTab(name, text)
    local tab = Instance.new("TextButton")
    tab.Name = name
    tab.Size = UDim2.new(0.5, 0, 1, 0)
    tab.Position = name == "AimbotTab" and UDim2.new(0, 0, 0, 0) or UDim2.new(0.5, 0, 0, 0)
    tab.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    tab.BorderSizePixel = 0
    tab.Text = text
    tab.TextColor3 = Color3.fromRGB(255, 255, 255)
    tab.Font = Enum.Font.Gotham
    tab.TextSize = 12
    tab.Parent = Tabs
    return tab
end

local AimbotTab = createTab("AimbotTab", "AIMBOT")
local ESPTab = createTab("ESPTab", "ESP")

-- Conteúdo das abas
local TabContent = Instance.new("Frame")
TabContent.Name = "TabContent"
TabContent.Size = UDim2.new(1, -20, 1, -60)
TabContent.Position = UDim2.new(0, 10, 0, 50)
TabContent.BackgroundTransparency = 1
TabContent.Parent = Content

-- Função para criar toggles
local function createToggle(name, text, defaultValue, callback)
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = UDim2.new(1, 0, 0, 30)
    frame.BackgroundTransparency = 1
    
    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.new(1, -40, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggle = Instance.new("TextButton")
    toggle.Name = "Toggle"
    toggle.Size = UDim2.new(0, 30, 0, 30)
    toggle.Position = UDim2.new(1, -30, 0, 0)
    toggle.BackgroundColor3 = defaultValue and Color3.fromRGB(60, 180, 60) or Color3.fromRGB(180, 60, 60)
    toggle.BorderSizePixel = 0
    toggle.Text = ""
    toggle.Parent = frame
    
    toggle.MouseButton1Click:Connect(function()
        defaultValue = not defaultValue
        toggle.BackgroundColor3 = defaultValue and Color3.fromRGB(60, 180, 60) or Color3.fromRGB(180, 60, 60)
        if callback then callback(defaultValue) end
    end)
    
    return frame
end

-- Função para criar slider
local function createSlider(name, text, min, max, defaultValue, callback)
    local frame = Instance.new("Frame")
    frame.Name = name
    frame.Size = UDim2.new(1, 0, 0, 50)
    frame.BackgroundTransparency = 1
    
    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.new(1, 0, 0, 20)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. defaultValue
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local slider = Instance.new("Frame")
    slider.Name = "Slider"
    slider.Size = UDim2.new(1, 0, 0, 10)
    slider.Position = UDim2.new(0, 0, 0, 25)
    slider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    slider.BorderSizePixel = 0
    slider.Parent = frame
    
    local fill = Instance.new("Frame")
    fill.Name = "Fill"
    fill.Size = UDim2.new((defaultValue - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(60, 180, 60)
    fill.BorderSizePixel = 0
    fill.Parent = slider
    
    local button = Instance.new("TextButton")
    button.Name = "Button"
    button.Size = UDim2.new(0, 20, 0, 20)
    button.Position = UDim2.new((defaultValue - min) / (max - min), -10, 0.5, -10)
    button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    button.BorderSizePixel = 0
    button.Text = ""
    button.ZIndex = 2
    button.Parent = slider
    
    local dragging = false
    
    local function update(value)
        local newValue = math.clamp(value, min, max)
        label.Text = text .. ": " .. math.floor(newValue)
        fill.Size = UDim2.new((newValue - min) / (max - min), 0, 1, 0)
        button.Position = UDim2.new((newValue - min) / (max - min), -10, 0.5, -10)
        if callback then callback(newValue) end
    end
    
    button.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    slider.MouseButton1Down:Connect(function(x, y)
        local percent = (x - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
        update(min + (max - min) * percent)
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mousePos = UserInputService:GetMouseLocation()
            local percent = (mousePos.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
            update(min + (max - min) * percent)
        end
    end)
    
    return frame
end

-- Conteúdo Aimbot
local AimbotContent = Instance.new("Frame")
AimbotContent.Name = "AimbotContent"
AimbotContent.Size = UDim2.new(1, 0, 1, 0)
AimbotContent.BackgroundTransparency = 1
AimbotContent.Visible = true
AimbotContent.Parent = TabContent

-- Conteúdo ESP
local ESPContent = Instance.new("Frame")
ESPContent.Name = "ESPContent"
ESPContent.Size = UDim2.new(1, 0, 1, 0)
ESPContent.BackgroundTransparency = 1
ESPContent.Visible = false
ESPContent.Parent = TabContent

-- Adicionar controles Aimbot
local aimbotToggle = createToggle("AimbotToggle", "Aimbot Ativado", settings.Aimbot.Enabled, function(value)
    settings.Aimbot.Enabled = value
end)
aimbotToggle.Parent = AimbotContent

local aimbotFOV = createSlider("AimbotFOV", "FOV", 1, 500, settings.Aimbot.FOV, function(value)
    settings.Aimbot.FOV = value
end)
aimbotFOV.Position = UDim2.new(0, 0, 0, 40)
aimbotFOV.Parent = AimbotContent

local aimbotSmoothness = createSlider("AimbotSmoothness", "Suavidade", 0, 1, settings.Aimbot.Smoothness, function(value)
    settings.Aimbot.Smoothness = value
end)
aimbotSmoothness.Position = UDim2.new(0, 0, 0, 100)
aimbotSmoothness.Parent = AimbotContent

-- Adicionar controles ESP
local espToggle = createToggle("ESPToggle", "ESP Ativado", settings.ESP.Enabled, function(value)
    settings.ESP.Enabled = value
end)
espToggle.Parent = ESPContent

local espBoxToggle = createToggle("ESPBoxToggle", "Mostrar Caixa", settings.ESP.Box, function(value)
    settings.ESP.Box = value
end)
espBoxToggle.Position = UDim2.new(0, 0, 0, 40)
espBoxToggle.Parent = ESPContent

local espNameToggle = createToggle("ESPNameToggle", "Mostrar Nome", settings.ESP.Name, function(value)
    settings.ESP.Name = value
end)
espNameToggle.Position = UDim2.new(0, 0, 0, 80)
espNameToggle.Parent = ESPContent

-- Função de troca de abas
local function switchTab(tab)
    AimbotContent.Visible = (tab == AimbotTab)
    ESPContent.Visible = (tab == ESPTab)
    AimbotTab.BackgroundColor3 = (tab == AimbotTab) and Color3.fromRGB(60, 60, 60) or Color3.fromRGB(40, 40, 40)
    ESPTab.BackgroundColor3 = (tab == ESPTab) and Color3.fromRGB(60, 60, 60) or Color3.fromRGB(40, 40, 40)
end

AimbotTab.MouseButton1Click:Connect(function() switchTab(AimbotTab) end)
ESPTab.MouseButton1Click:Connect(function() switchTab(ESPTab) end)

-- Funções dos botões
MinimizeButton.MouseButton1Click:Connect(function()
    local tween = TweenService:Create(
        MainFrame,
        TweenInfo.new(0.3),
        {Size = UDim2.new(0, 400, 0, 30)}
    )
    tween:Play()
    
    tween.Completed:Connect(function()
        Content.Visible = false
        MinimizeButton.Text = "^"
        
        MinimizeButton.MouseButton1Click:Connect(function()
            local tween2 = TweenService:Create(
                MainFrame,
                TweenInfo.new(0.3),
                {Size = UDim2.new(0, 400, 0, 450)}
            )
            tween2:Play()
            
            tween2.Completed:Connect(function()
                Content.Visible = true
                MinimizeButton.Text = "_"
            end)
        end)
    end)
end)

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- FOV Circle
local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false
FOVCircle.Thickness = 1
FOVCircle.Color = Color3.fromRGB(255, 255, 255)
FOVCircle.Transparency = 1
FOVCircle.Filled = false

-- ESP Storage
local ESPObjects = {}

-- Função para obter o jogador mais próximo dentro do FOV
local function getClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = settings.Aimbot.FOV
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
            -- Verificar time
            if settings.Aimbot.TeamCheck and otherPlayer.Team == player.Team then
                continue
            end
            
            -- Verificar visibilidade
            if settings.Aimbot.VisibleCheck then
                local ray = Ray.new(camera.CFrame.Position, (otherPlayer.Character.HumanoidRootPart.Position - camera.CFrame.Position).Unit * 1000)
                local part, _ = workspace:FindPartOnRayWithIgnoreList(ray, {player.Character, otherPlayer.Character})
                if part and not part:IsDescendantOf(otherPlayer.Character) then
                    continue
                end
            end
            
            local screenPosition, onScreen = camera:WorldToViewportPoint(otherPlayer.Character.HumanoidRootPart.Position)
            
            if onScreen then
                local mousePosition = Vector2.new(mouse.X, mouse.Y)
                local targetPosition = Vector2.new(screenPosition.X, screenPosition.Y)
                local distance = (mousePosition - targetPosition).Magnitude
                
                if distance < shortestDistance then
                    shortestDistance = distance
                    closestPlayer = otherPlayer
                end
            end
        end
    end
    
    return closestPlayer
end

-- Aimbot
RunService.RenderStepped:Connect(function()
    -- Atualizar FOV Circle
    FOVCircle.Visible = settings.Aimbot.Enabled
    FOVCircle.Radius = settings.Aimbot.FOV
    FOVCircle.Position = Vector2.new(mouse.X, mouse.Y)
    
    if settings.Aimbot.Enabled then
        settings.Aimbot.Target = getClosestPlayer()
        
        if settings.Aimbot.Target and settings.Aimbot.Target.Character and settings.Aimbot.Target.Character:FindFirstChild("HumanoidRootPart") then
            local targetPosition = settings.Aimbot.Target.Character.HumanoidRootPart.Position
            local cameraPosition = camera.CFrame.Position
            local direction = (targetPosition - cameraPosition).Unit
            
            local currentCFrame = camera.CFrame
            local goalCFrame = CFrame.lookAt(cameraPosition, cameraPosition + direction)
            
            camera.CFrame = currentCFrame:Lerp(goalCFrame, settings.Aimbot.Smoothness)
        end
    end
end)

-- Função para criar ESP
local function createESP(player)
    if ESPObjects[player] then return end
    
    local esp = {
        Box = Drawing.new("Square"),
        Name = Drawing.new("Text"),
        Health = Drawing.new("Text"),
        Distance = Drawing.new("Text")
    }
    
    -- Configurar Box
    esp.Box.Thickness = 1
    esp.Box.Filled = false
    
    -- Configurar Name
    esp.Name.Size = 13
    esp.Name.Center = true
    
    -- Configurar Health
    esp.Health.Size = 13
    esp.Health.Center = true
    
    -- Configurar Distance
    esp.Distance.Size = 13
    esp.Distance.Center = true
    
    ESPObjects[player] = esp
end

-- Função para atualizar ESP
local function updateESP()
    for player, esp in pairs(ESPObjects) do
        if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") then
            local position, onScreen = camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
            
            if onScreen and settings.ESP.Enabled then
                local color = settings.ESP.TeamColor and player.TeamColor.Color or Color3.fromRGB(255, 255, 255)
                local size = Vector2.new(2000 / position.Z, 3000 / position.Z)
                local boxPosition = Vector2.new(position.X - size.X / 2, position.Y - size.Y / 2)
                
                -- Box
                if settings.ESP.Box then
                    esp.Box.Visible = true
                    esp.Box.Size = size
                    esp.Box.Position = boxPosition
                    esp.Box.Color = color
                else
                    esp.Box.Visible = false
                end
                
                -- Name
                if settings.ESP.Name then
                    esp.Name.Visible = true
                    esp.Name.Text = player.Name
                    esp.Name.Position = Vector2.new(position.X, boxPosition.Y - 15)
                    esp.Name.Color = color
                else
                    esp.Name.Visible = false
                end
                
                -- Health
                if settings.ESP.Health then
                    local humanoid = player.Character.Humanoid
                    esp.Health.Visible = true
                    esp.Health.Text = "HP: " .. math.floor(humanoid.Health) .. "/" .. humanoid.MaxHealth
                    esp.Health.Position = Vector2.new(position.X, boxPosition.Y + size.Y + 5)
                    esp.Health.Color = Color3.fromRGB(0, 255, 0):Lerp(Color3.fromRGB(255, 0, 0), 1 - (humanoid.Health / humanoid.MaxHealth))
                else
                    esp.Health.Visible = false
                end
                
                -- Distance
                if settings.ESP.Distance then
                    local distance = (player.Character.HumanoidRootPart.Position - camera.CFrame.Position).Magnitude
                    esp.Distance.Visible = true
                    esp.Distance.Text = math.floor(distance) .. " studs"
                    esp.Distance.Position = Vector2.new(position.X, boxPosition.Y - 30)
                    esp.Distance.Color = color
                else
                    esp.Distance.Visible = false
                end
            else
                for _, drawing in pairs(esp) do
                    drawing.Visible = false
                end
            end
        else
            for _, drawing in pairs(esp) do
                drawing.Visible = false
            end
        end
    end
end

-- Gerenciar ESP
Players.PlayerAdded:Connect(function(player)
    createESP(player)
end)

Players.PlayerRemoving:Connect(function(player)
    if ESPObjects[player] then
        for _, drawing in pairs(ESPObjects[player]) do
            drawing:Remove()
        end
        ESPObjects[player] = nil
    end
end)

-- Inicializar ESP para jogadores existentes
for _, otherPlayer in pairs(Players:GetPlayers()) do
    if otherPlayer ~= player then
        createESP(otherPlayer)
    end
end

-- Loop de atualização do ESP
RunService.RenderStepped:Connect(updateESP)

-- Hotkeys (opcional)
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightControl then
        settings.Aimbot.Enabled = not settings.Aimbot.Enabled
        aimbotToggle:FindFirstChild("Toggle").BackgroundColor3 = settings.Aimbot.Enabled and Color3.fromRGB(60, 180, 60) or Color3.fromRGB(180, 60, 60)
    elseif input.KeyCode == Enum.KeyCode.RightAlt then
        settings.ESP.Enabled = not settings.ESP.Enabled
        espToggle:FindFirstChild("Toggle").BackgroundColor3 = settings.ESP.Enabled and Color3.fromRGB(60, 180, 60) or Color3.fromRGB(180, 60, 60)
    elseif input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Limpar ao sair
player.CharacterRemoving:Connect(function()
    FOVCircle:Remove()
    for _, esp in pairs(ESPObjects) do
        for _, drawing in pairs(esp) do
            drawing:Remove()
        end
    end
end)
