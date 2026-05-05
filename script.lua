-- JAUZZ HUB V4 - SLIDERS CORRIGIDOS

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Gui = LP:WaitForChild("PlayerGui")

pcall(function()
    if Gui:FindFirstChild("JauzzHubV4") then Gui.JauzzHubV4:Destroy() end
    if Gui:FindFirstChild("CaveiraButton") then Gui.CaveiraButton:Destroy() end
end)

-- CONFIGURACOES
local Config = {
    AIM = false,
    FOV = 70,
    Smooth = 0.25,
    TEAMCHECK = false,
    USE_FOV_LIMIT = false,
    ShowFOV = true,
    WALLCHECK = false,
    MAX_DISTANCE = 1000,
    BIG_HEAD = false,
    HEAD_SIZE = 8,
    ESP = false,
    BOX = true,
    TRACER = true,
    NAMES = true,
}

-- TEMA
local Theme = {
    Main = Color3.fromRGB(18,18,18),
    Panel = Color3.fromRGB(28,28,28),
    Red = Color3.fromRGB(140,20,20),
    Red2 = Color3.fromRGB(90,10,10),
    Text = Color3.fromRGB(255,255,255),
    ESP_VISIBLE = Color3.fromRGB(139,0,0),
    ESP_HIDDEN = Color3.fromRGB(105,105,105)
}

-- ANTI-KICK
pcall(function() LP.Kick = function() end end)

local ESPDrawings = {}
local originalHeadSizes = {}

-- TELA PRINCIPAL
local Screen = Instance.new("ScreenGui")
Screen.Name = "JauzzHubV4"
Screen.ResetOnSpawn = false
Screen.Parent = Gui
Screen.DisplayOrder = 999

-- CAVEIRA
local CaveiraButton = Instance.new("TextButton")
CaveiraButton.Name = "CaveiraButton"
CaveiraButton.Size = UDim2.new(0, 65, 0, 65)
CaveiraButton.Position = UDim2.new(0, 20, 0.5, -32)
CaveiraButton.Text = "💀"
CaveiraButton.TextColor3 = Color3.fromRGB(255,255,255)
CaveiraButton.TextSize = 40
CaveiraButton.Font = Enum.Font.GothamBold
CaveiraButton.BackgroundColor3 = Theme.Red
CaveiraButton.BorderSizePixel = 0
CaveiraButton.Visible = true
CaveiraButton.Draggable = true
CaveiraButton.ZIndex = 10
CaveiraButton.Parent = Screen
Instance.new("UICorner", CaveiraButton).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", CaveiraButton).Color = Color3.fromRGB(255,255,255)

-- MENU PRINCIPAL
local Main = Instance.new("Frame")
Main.Parent = Screen
Main.Size = UDim2.new(0,430,0,520)
Main.Position = UDim2.new(0.5,-215,0.5,-260)
Main.BackgroundColor3 = Theme.Main
Main.Active = true
Main.Draggable = true
Main.Visible = false
Instance.new("UICorner",Main).CornerRadius = UDim.new(0,10)

local Top = Instance.new("Frame",Main)
Top.Size = UDim2.new(1,0,0,45)
Top.BackgroundColor3 = Theme.Red
Instance.new("UICorner",Top).CornerRadius = UDim.new(0,10)

local Title = Instance.new("TextLabel",Top)
Title.Size = UDim2.new(1,-50,1,0)
Title.Position = UDim2.new(0,10,0,0)
Title.BackgroundTransparency = 1
Title.Text = "JAUZZ HUB V4"
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Theme.Text
Title.TextSize = 19
Title.TextXAlignment = Enum.TextXAlignment.Left

local Close = Instance.new("TextButton",Top)
Close.Size = UDim2.new(0,35,0,35)
Close.Position = UDim2.new(1,-40,0,5)
Close.Text = "X"
Close.Font = Enum.Font.GothamBold
Close.TextColor3 = Theme.Text
Close.TextSize = 16
Close.BackgroundColor3 = Theme.Red2
Instance.new("UICorner",Close).CornerRadius = UDim.new(0,8)

local Side = Instance.new("Frame",Main)
Side.Size = UDim2.new(0,90,1,-55)
Side.Position = UDim2.new(0,8,0,50)
Side.BackgroundColor3 = Theme.Panel
Instance.new("UICorner",Side).CornerRadius = UDim.new(0,8)

local Content = Instance.new("Frame",Main)
Content.Size = UDim2.new(1,-108,1,-55)
Content.Position = UDim2.new(0,100,0,50)
Content.BackgroundColor3 = Theme.Panel
Instance.new("UICorner",Content).CornerRadius = UDim.new(0,8)

local Scrolling = Instance.new("ScrollingFrame",Content)
Scrolling.Size = UDim2.new(1,0,1,0)
Scrolling.BackgroundTransparency = 1
Scrolling.CanvasSize = UDim2.new(0,0,0,750)
Scrolling.ScrollBarThickness = 4

local ListLayout = Instance.new("UIListLayout",Scrolling)
ListLayout.Padding = UDim.new(0,6)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- FUNCOES UI
local function ClearContent()
    for _, v in pairs(Scrolling:GetChildren()) do
        if v:IsA("Frame") or v:IsA("TextLabel") then v:Destroy() end
    end
end

local function MakeToggle(text, y, configKey, callback)
    local Frame = Instance.new("Frame",Scrolling)
    Frame.Size = UDim2.new(1,-10,0,40)
    Frame.BackgroundColor3 = Theme.Red2
    Frame.LayoutOrder = y
    Instance.new("UICorner",Frame).CornerRadius = UDim.new(0,6)
    
    local LabelT = Instance.new("TextLabel",Frame)
    LabelT.Size = UDim2.new(1,-80,1,0)
    LabelT.Position = UDim2.new(0,10,0,0)
    LabelT.BackgroundTransparency = 1
    LabelT.Text = text
    LabelT.Font = Enum.Font.Gotham
    LabelT.TextSize = 13
    LabelT.TextColor3 = Theme.Text
    LabelT.TextXAlignment = Enum.TextXAlignment.Left
    
    local ToggleBtn = Instance.new("TextButton",Frame)
    ToggleBtn.Size = UDim2.new(0,60,0,30)
    ToggleBtn.Position = UDim2.new(1,-70,0,5)
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.TextSize = 12
    ToggleBtn.BackgroundColor3 = Theme.Main
    Instance.new("UICorner",ToggleBtn).CornerRadius = UDim.new(0,6)
    
    local toggled = Config[configKey]
    ToggleBtn.Text = toggled and "ON" or "OFF"
    ToggleBtn.TextColor3 = toggled and Color3.fromRGB(0,255,0) or Theme.Text
    
    ToggleBtn.MouseButton1Click:Connect(function()
        toggled = not toggled
        Config[configKey] = toggled
        ToggleBtn.Text = toggled and "ON" or "OFF"
        ToggleBtn.TextColor3 = toggled and Color3.fromRGB(0,255,0) or Theme.Text
        if callback then callback(toggled) end
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "JAUZZ HUB",
                Text = text .. ": " .. (toggled and "ON" or "OFF"),
                Duration = 1
            })
        end)
    end)
    
    return Frame
end

-- SLIDER CORRIGIDO (FUNCIONAL)
local function MakeSlider(text, min, max, configKey, y, callback)
    local default = Config[configKey]
    local Frame = Instance.new("Frame",Scrolling)
    Frame.Size = UDim2.new(1,-10,0,65)
    Frame.BackgroundColor3 = Theme.Red2
    Frame.LayoutOrder = y
    Instance.new("UICorner",Frame).CornerRadius = UDim.new(0,6)
    
    local LabelT = Instance.new("TextLabel",Frame)
    LabelT.Size = UDim2.new(1,0,0,20)
    LabelT.Position = UDim2.new(0,10,0,5)
    LabelT.BackgroundTransparency = 1
    LabelT.Text = text .. ": " .. tostring(default)
    LabelT.Font = Enum.Font.Gotham
    LabelT.TextSize = 12
    LabelT.TextColor3 = Theme.Text
    
    local SliderBar = Instance.new("Frame",Frame)
    SliderBar.Size = UDim2.new(1,-90,0,6)
    SliderBar.Position = UDim2.new(0,10,0,35)
    SliderBar.BackgroundColor3 = Theme.Main
    Instance.new("UICorner",SliderBar).CornerRadius = UDim.new(0,3)
    
    local Fill = Instance.new("Frame",SliderBar)
    Fill.Size = UDim2.new((default-min)/(max-min),0,1,0)
    Fill.BackgroundColor3 = Theme.Red
    Instance.new("UICorner",Fill).CornerRadius = UDim.new(0,3)
    
    local ValueBox = Instance.new("TextBox",Frame)
    ValueBox.Size = UDim2.new(0,60,0,25)
    ValueBox.Position = UDim2.new(1,-70,0,32)
    ValueBox.Text = tostring(default)
    ValueBox.Font = Enum.Font.GothamBold
    ValueBox.TextSize = 11
    ValueBox.TextColor3 = Theme.Text
    ValueBox.BackgroundColor3 = Theme.Main
    Instance.new("UICorner",ValueBox).CornerRadius = UDim.new(0,6)
    
    local value = default
    local dragging = false
    
    local function updateValue(newValue)
        value = math.clamp(newValue, min, max)
        if text == "FOV" or text == "DISTANCIA MAX" or text == "HEAD SIZE" then
            value = math.floor(value)
        else
            value = math.floor(value * 100) / 100
        end
        local percent = (value - min) / (max - min)
        Fill.Size = UDim2.new(percent,0,1,0)
        ValueBox.Text = tostring(value)
        LabelT.Text = text .. ": " .. tostring(value)
        Config[configKey] = value
        if callback then callback(value) end
        -- Notificação para mostrar que mudou
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = text,
                Text = tostring(value),
                Duration = 1
            })
        end)
    end
    
    SliderBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            local mousePos = UserInputService:GetMouseLocation()
            local barPos = SliderBar.AbsolutePosition.X
            local barSize = SliderBar.AbsoluteSize.X
            local percent = math.clamp((mousePos.X - barPos) / barSize, 0, 1)
            updateValue(min + (max - min) * percent)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging then
            local mousePos = UserInputService:GetMouseLocation()
            local barPos = SliderBar.AbsolutePosition.X
            local barSize = SliderBar.AbsoluteSize.X
            local percent = math.clamp((mousePos.X - barPos) / barSize, 0, 1)
            updateValue(min + (max - min) * percent)
        end
    end)
    
    ValueBox.FocusLost:Connect(function()
        local num = tonumber(ValueBox.Text)
        if num then
            updateValue(num)
        else
            ValueBox.Text = tostring(value)
        end
    end)
    
    return Frame
end

-- =========== WALLCHECK ===========
local function CanSee(targetPart, character)
    if not Config.WALLCHECK then return true end
    
    local distance = (targetPart.Position - Camera.CFrame.Position).Magnitude
    if distance < 5 then return true end
    
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    rayParams.FilterDescendantsInstances = {LP.Character, character}
    rayParams.IgnoreWater = true
    
    local origin = Camera.CFrame.Position
    local direction = (targetPart.Position - origin).Unit * distance
    
    local result = workspace:Raycast(origin, direction, rayParams)
    
    if not result then return true end
    if result.Instance:IsDescendantOf(character) then return true end
    
    return false
end

-- =========== BIG HEAD ===========
local function ShouldApplyBigHead(player)
    if player == LP then return false end
    if not Config.BIG_HEAD then return false end
    if Config.TEAMCHECK and LP.Team and player.Team and LP.Team == player.Team then return false end
    return true
end

local function ApplyBigHeadToPlayer(player)
    if not ShouldApplyBigHead(player) then
        local char = player.Character
        if char and char:FindFirstChild("Head") then
            local head = char.Head
            if originalHeadSizes[player] then
                head.Size = originalHeadSizes[player]
                head.CanCollide = true
                head.Massless = false
                head.Material = Enum.Material.Plastic
                head.Transparency = 0
            end
        end
        return
    end
    
    local char = player.Character
    if not char then return end
    
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end
    
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    if originalHeadSizes[player] == nil then
        originalHeadSizes[player] = head.Size
    end
    
    local size = Config.HEAD_SIZE
    head.Size = Vector3.new(size, size, size)
    head.CanCollide = false
    head.Massless = true
    pcall(function()
        head.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
    end)
    head.Material = Enum.Material.Neon
    head.Transparency = 0.3
    head.Color = Color3.fromRGB(255, 50, 50)
end

local function UpdateAllBigHeads()
    for _, player in pairs(Players:GetPlayers()) do
        ApplyBigHeadToPlayer(player)
    end
end

local function SetupPlayer(player)
    if player == LP then return end
    player.CharacterAdded:Connect(function()
        task.wait(0.2)
        ApplyBigHeadToPlayer(player)
    end)
    task.wait(0.2)
    ApplyBigHeadToPlayer(player)
end

for _, player in pairs(Players:GetPlayers()) do
    SetupPlayer(player)
end
Players.PlayerAdded:Connect(SetupPlayer)

-- =========== FUNCOES AIMBOT ===========
local function IsEnemy(player)
    if not Config.TEAMCHECK then return true end
    if LP.Team and player.Team and LP.Team == player.Team then return false end
    return true
end

local function GetTarget()
    if not Config.AIM then return nil end
    local bestTarget = nil
    local bestScore = math.huge
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    local cameraPos = Camera.CFrame.Position
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LP and IsEnemy(player) then
            local char = player.Character
            if char and char:FindFirstChild("Head") and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
                local head = char.Head
                
                local distance = (head.Position - cameraPos).Magnitude
                if distance > Config.MAX_DISTANCE then continue end
                if Config.WALLCHECK and not CanSee(head, char) then continue end
                
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                    if Config.USE_FOV_LIMIT then
                        if dist < Config.FOV and dist < bestScore then
                            bestScore = dist
                            bestTarget = char
                        end
                    else
                        if dist < bestScore then
                            bestScore = dist
                            bestTarget = char
                        end
                    end
                end
            end
        end
    end
    return bestTarget
end

-- ESP
local function UpdateESP()
    if not Config.ESP then
        for _, drawings in pairs(ESPDrawings) do
            pcall(function() 
                drawings.Box.Visible = false
                drawings.Tracer.Visible = false
                drawings.Name.Visible = false
            end)
        end
        return
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LP and IsEnemy(player) then
            local char = player.Character
            if char and char:FindFirstChild("Head") then
                local head = char.Head
                local root = char:FindFirstChild("HumanoidRootPart")
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                
                local visible = not Config.WALLCHECK or CanSee(head, char)
                local espColor = visible and Theme.ESP_VISIBLE or Theme.ESP_HIDDEN
                
                if not ESPDrawings[player] then
                    ESPDrawings[player] = {
                        Box = Drawing.new("Square"),
                        Tracer = Drawing.new("Line"),
                        Name = Drawing.new("Text")
                    }
                    ESPDrawings[player].Box.Thickness = 2
                    ESPDrawings[player].Box.Filled = false
                    ESPDrawings[player].Name.Size = 14
                    ESPDrawings[player].Name.Center = true
                    ESPDrawings[player].Name.Outline = true
                    ESPDrawings[player].Tracer.Thickness = 1.5
                end
                
                if onScreen and root then
                    local rootPos = Camera:WorldToViewportPoint(root.Position)
                    local height = math.abs(screenPos.Y - rootPos.Y) * 1.5
                    local width = height * 0.6
                    local boxX = screenPos.X - width/2
                    local boxY = math.min(screenPos.Y, rootPos.Y) - height/4
                    
                    if Config.BOX then
                        ESPDrawings[player].Box.Size = Vector2.new(width, height)
                        ESPDrawings[player].Box.Position = Vector2.new(boxX, boxY)
                        ESPDrawings[player].Box.Color = espColor
                        ESPDrawings[player].Box.Visible = true
                    else
                        ESPDrawings[player].Box.Visible = false
                    end
                    
                    if Config.TRACER then
                        ESPDrawings[player].Tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
                        ESPDrawings[player].Tracer.To = Vector2.new(screenPos.X, rootPos.Y)
                        ESPDrawings[player].Tracer.Color = espColor
                        ESPDrawings[player].Tracer.Visible = true
                    else
                        ESPDrawings[player].Tracer.Visible = false
                    end
                    
                    if Config.NAMES then
                        ESPDrawings[player].Name.Text = player.Name
                        ESPDrawings[player].Name.Position = Vector2.new(screenPos.X, boxY - 18)
                        ESPDrawings[player].Name.Color = visible and Color3.new(1,1,1) or Color3.fromRGB(180,180,180)
                        ESPDrawings[player].Name.Visible = true
                    else
                        ESPDrawings[player].Name.Visible = false
                    end
                else
                    ESPDrawings[player].Box.Visible = false
                    ESPDrawings[player].Tracer.Visible = false
                    ESPDrawings[player].Name.Visible = false
                end
            end
        end
    end
end

-- FOV CIRCLE
local FOVCircle = Drawing.new("Circle")
FOVCircle.Color = Theme.Red
FOVCircle.Thickness = 2
FOVCircle.Transparency = 0.5
FOVCircle.Filled = false
FOVCircle.Visible = false
FOVCircle.Radius = Config.FOV

-- BOTOES MENU
local function MakeButton(txt, y)
    local B = Instance.new("TextButton",Side)
    B.Size = UDim2.new(1,-10,0,35)
    B.Position = UDim2.new(0,5,0,y)
    B.Text = txt
    B.Font = Enum.Font.GothamBold
    B.TextSize = 13
    B.TextColor3 = Theme.Text
    B.BackgroundColor3 = Theme.Red2
    Instance.new("UICorner",B).CornerRadius = UDim.new(0,8)
    return B
end

local AimBtn = MakeButton("🎯 AIM",10)
local EspBtn = MakeButton("👁️ ESP",50)
local HeadBtn = MakeButton("👤 BIG HEAD",90)
local LagBtn = MakeButton("🚀 LAG",130)
local SetBtn = MakeButton("⚙️ CFG",170)
local InfoBtn = MakeButton("ℹ️ INFO",210)

-- PAGINAS
AimBtn.MouseButton1Click:Connect(function()
    ClearContent()
    MakeToggle("AIMBOT ATIVADO", 1, "AIM", nil)
    MakeToggle("TEAMCHECK", 2, "TEAMCHECK", nil)
    MakeToggle("WALLCHECK", 3, "WALLCHECK", nil)
    MakeToggle("LIMITAR AO FOV", 4, "USE_FOV_LIMIT", nil)
    MakeSlider("FOV", 50, 500, "FOV", 5, function(v)
        Config.FOV = v
        FOVCircle.Radius = v
        print("FOV alterado para:", v)
    end)
    MakeSlider("SUAVIDADE", 0.05, 0.5, "Smooth", 6, function(v)
        Config.Smooth = v
        print("Suavidade alterada para:", v)
    end)
    MakeSlider("DISTANCIA MAX", 100, 5000, "MAX_DISTANCE", 7, function(v)
        Config.MAX_DISTANCE = v
        print("Distancia maxima alterada para:", v)
    end)
    MakeToggle("MOSTRAR FOV", 8, "ShowFOV", nil)
end)

EspBtn.MouseButton1Click:Connect(function()
    ClearContent()
    MakeToggle("ESP ATIVADO", 1, "ESP", nil)
    MakeToggle("TEAMCHECK", 2, "TEAMCHECK", nil)
    MakeToggle("WALLCHECK", 3, "WALLCHECK", nil)
    MakeToggle("BOX", 4, "BOX", nil)
    MakeToggle("TRACER", 5, "TRACER", nil)
    MakeToggle("NOMES", 6, "NAMES", nil)
end)

HeadBtn.MouseButton1Click:Connect(function()
    ClearContent()
    
    local titleFrame = Instance.new("Frame",Scrolling)
    titleFrame.Size = UDim2.new(1,-20,0,40)
    titleFrame.BackgroundColor3 = Theme.Red
    titleFrame.LayoutOrder = 1
    Instance.new("UICorner",titleFrame).CornerRadius = UDim.new(0,6)
    
    local titleLabel = Instance.new("TextLabel",titleFrame)
    titleLabel.Size = UDim2.new(1,0,1,0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "👤 BIG HEAD"
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 14
    titleLabel.TextColor3 = Theme.Text
    titleLabel.TextXAlignment = Enum.TextXAlignment.Center
    
    MakeToggle("ATIVAR BIG HEAD", 2, "BIG_HEAD", function(state)
        UpdateAllBigHeads()
    end)
    
    MakeToggle("TEAMCHECK", 3, "TEAMCHECK", function(state)
        UpdateAllBigHeads()
    end)
    
    MakeSlider("TAMANHO DA CABEÇA", 1, 20, "HEAD_SIZE", 4, function(v)
        Config.HEAD_SIZE = v
        UpdateAllBigHeads()
        print("Big Head tamanho alterado para:", v)
    end)
    
    local infoFrame = Instance.new("Frame",Scrolling)
    infoFrame.Size = UDim2.new(1,-20,0,140)
    infoFrame.BackgroundColor3 = Theme.Red2
    infoFrame.LayoutOrder = 5
    Instance.new("UICorner",infoFrame).CornerRadius = UDim.new(0,6)
    
    local infoText = Instance.new("TextLabel",infoFrame)
    infoText.Size = UDim2.new(1,-10,1,-10)
    infoText.Position = UDim2.new(0,5,0,5)
    infoText.BackgroundTransparency = 1
    infoText.Text = "👤 BIG HEAD\n\nAplica cabeca grande nos inimigos!\n\nTamanho 10 = cabeca enorme!\nTeamCheck = nao afeta aliados"
    infoText.Font = Enum.Font.Gotham
    infoText.TextSize = 11
    infoText.TextColor3 = Theme.Text
    infoText.TextWrapped = true
    infoText.TextXAlignment = Enum.TextXAlignment.Left
end)

LagBtn.MouseButton1Click:Connect(function()
    ClearContent()
    local msg = Instance.new("TextLabel",Scrolling)
    msg.Size = UDim2.new(1,-20,0,100)
    msg.BackgroundTransparency = 1
    msg.Text = "🚫 NO LAG\nFUNCAO DESATIVADA"
    msg.Font = Enum.Font.GothamBold
    msg.TextSize = 16
    msg.TextColor3 = Theme.Red
    msg.TextWrapped = true
    msg.TextXAlignment = Enum.TextXAlignment.Center
    msg.LayoutOrder = 1
end)

SetBtn.MouseButton1Click:Connect(function()
    ClearContent()
    local info = Instance.new("TextLabel",Scrolling)
    info.Size = UDim2.new(1,-20,0,200)
    info.BackgroundTransparency = 1
    info.Text = "⚙️ CONFIGURACOES ATUAIS\n\nBIG HEAD: " .. (Config.BIG_HEAD and "✅" or "❌") .. "\nTamanho: " .. Config.HEAD_SIZE .. "\nAimbot: " .. (Config.AIM and "✅" or "❌") .. "\nFOV: " .. Config.FOV .. "\nTeamCheck: " .. (Config.TEAMCHECK and "✅" or "❌") .. "\nWallCheck: " .. (Config.WALLCHECK and "✅" or "❌") .. "\nESP: " .. (Config.ESP and "✅" or "❌")
    info.Font = Enum.Font.Gotham
    info.TextSize = 13
    info.TextColor3 = Theme.Text
    info.TextWrapped = true
    info.TextXAlignment = Enum.TextXAlignment.Center
    info.LayoutOrder = 1
end)

InfoBtn.MouseButton1Click:Connect(function()
    ClearContent()
    local info = Instance.new("TextLabel",Scrolling)
    info.Size = UDim2.new(1,-20,0,250)
    info.BackgroundTransparency = 1
    info.Text = "JAUZZ HUB V4\nPREMIUM EDITION\n\n🎯 AIMBOT\n👁️ ESP\n👤 BIG HEAD\n✅ TEAMCHECK\n✅ WALLCHECK\n🛡️ ANTI-KICK\n💀 CAVEIRA\n\nFeito por Jauzz"
    info.Font = Enum.Font.GothamBold
    info.TextSize = 13
    info.TextColor3 = Theme.Text
    info.TextWrapped = true
    info.TextXAlignment = Enum.TextXAlignment.Center
    info.LayoutOrder = 1
end)

-- ABRIR/FECHAR
local function FecharMenu()
    Main.Visible = false
    CaveiraButton.Visible = true
end

local function AbrirMenu()
    Main.Visible = true
    CaveiraButton.Visible = false
end

CaveiraButton.MouseButton1Click:Connect(function() AbrirMenu() end)
Close.MouseButton1Click:Connect(function() FecharMenu() end)

-- LOOP PRINCIPAL
RunService.RenderStepped:Connect(function()
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    
    if Config.AIM and Config.ShowFOV then
        FOVCircle.Visible = true
        FOVCircle.Radius = Config.FOV
        FOVCircle.Position = center
    else
        FOVCircle.Visible = false
    end
    
    if Config.AIM then
        local target = GetTarget()
        if target and target:FindFirstChild("Head") then
            local head = target.Head
            if Config.WALLCHECK and not CanSee(head, target) then return end
            local direction = (head.Position - Camera.CFrame.Position).Unit
            local targetCFrame = CFrame.new(Camera.CFrame.Position, Camera.CFrame.Position + direction)
            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, Config.Smooth)
        end
    end
    
    UpdateESP()
    
    if Config.BIG_HEAD then
        UpdateAllBigHeads()
    end
end)

print("========================================")
print("JAUZZ HUB V4 - SLIDERS CORRIGIDOS")
print("✅ FOV agora muda de tamanho")
print("✅ BIG HEAD tamanho agora muda")
print("💀 Caveira no canto esquerdo")
print("========================================")
