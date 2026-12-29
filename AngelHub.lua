
--========================================
--             ANGEL HUB 5.0
--========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ANGEL_HUB")
if old then old:Destroy() end

-- COLORES
local BLUE = Color3.fromRGB(25,100,210)
local DARK = Color3.fromRGB(15,22,38)
local WHITE = Color3.new(1,1,1)
local GRAY = Color3.fromRGB(35,45,65)

local accentColors = {
    Color3.fromRGB(25,100,210),
    Color3.fromRGB(150,65,220),
    Color3.fromRGB(20,160,130),
    Color3.fromRGB(220,90,50),
    Color3.fromRGB(210,50,90)
}

local accentIndex = 1
local darkMode = true
local states = {}
local savedStates = {}
local toggleButtons = {}
local pages = {}
local soundConnections = {}

-- INTERFAZ
local gui = Instance.new("ScreenGui")
gui.Name = "ANGEL_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(560,390)
main.Position = UDim2.new(.5,-280,.5,-195)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui

Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local mainScale = Instance.new("UIScale")
mainScale.Scale = 0.85
mainScale.Parent = main

-- ENCABEZADO
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,48)
header.BackgroundColor3 = BLUE
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-55,1,0)
title.Position = UDim2.fromOffset(12,0)
title.BackgroundTransparency = 1
title.Text = "ANGEL HUB 5.0"
title.TextColor3 = WHITE
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(36,36)
closeButton.Position = UDim2.new(1,-42,0,6)
closeButton.BackgroundColor3 = Color3.fromRGB(190,45,55)
closeButton.Text = "X"
closeButton.TextColor3 = WHITE
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = header

Instance.new("UICorner",closeButton).CornerRadius = UDim.new(0,8)

-- BOTÓN FLOTANTE
local floating = Instance.new("TextButton")
floating.Size = UDim2.fromOffset(65,65)
floating.Position = UDim2.new(0,20,.5,-32)
floating.BackgroundColor3 = BLUE
floating.Text = "ANGEL"
floating.TextColor3 = WHITE
floating.TextSize = 12
floating.Font = Enum.Font.GothamBold
floating.Parent = gui

Instance.new("UICorner",floating).CornerRadius = UDim.new(1,0)

-- ANIMACIONES
local busy = false

local function openWindow()
    if busy or main.Visible then return end
    busy = true
    floating.Visible = false
    main.Visible = true
    mainScale.Scale = 0.85

    local tween = TweenService:Create(
        mainScale,
        TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),
        {Scale = 1}
    )
    tween:Play()
    tween.Completed:Wait()
    busy = false
end

local function closeWindow()
    if busy or not main.Visible then return end
    busy = true

    local tween = TweenService:Create(
        mainScale,
        TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.In),
        {Scale = 0.85}
    )
    tween:Play()
    tween.Completed:Wait()

    main.Visible = false
    floating.Visible = true
    mainScale.Scale = 1
    busy = false
end

closeButton.MouseButton1Click:Connect(closeWindow)
floating.MouseButton1Click:Connect(openWindow)

-- CONTENEDORES
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(0,48)
sidebar.Size = UDim2.new(0,150,1,-48)
sidebar.BackgroundColor3 = Color3.fromRGB(10,16,29)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(160,58)
content.Size = UDim2.new(1,-170,1,-68)
content.BackgroundTransparency = 1
content.Parent = main

-- PÁGINAS
local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1,1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new()
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,9)
    layout.Parent = page

    pages[name] = page
    return page
end

local function addLabel(page,text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-10,0,38)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 15
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
    return label
end

local function addButton(page,name,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,42)
    button.BackgroundColor3 = BLUE
    button.TextColor3 = WHITE
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name
    button.Parent = page

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)
    button.MouseButton1Click:Connect(callback)
    return button
end

local function addToggle(page,name,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,42)
    button.BackgroundColor3 = GRAY
    button.TextColor3 = WHITE
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name.." [OFF]"
    button.Parent = page

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    states[name] = false
    toggleButtons[name] = button

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        local enabled = states[name]

        button.Text = name..(enabled and " [ON]" or " [OFF]")
        button.BackgroundColor3 = enabled and accentColors[accentIndex] or GRAY

        if callback then
            callback(enabled)
        end
    end)

    return button
end

-- PÁGINAS
local home = createPage("Inicio")
local assistance = createPage("Asistencia")
local esp = createPage("ESP")
local config = createPage("Configuración")

-- INICIO
addLabel(home,"BIENVENIDO A ANGEL HUB")
addLabel(home,"Nombre: "..player.Name)
addLabel(home,"Jugador: "..player.DisplayName)
addLabel(home,"ID: "..player.UserId)
addLabel(home,"Versión: 5.0")

local timerLabel = addLabel(home,"Tiempo de partida: 00:00")
local fpsLabel = addLabel(home,"FPS: calculando...")
local soundLabel = addLabel(home,"Alerta de sonido: desactivada")

-- CRONÓMETRO
local startTime = os.clock()

task.spawn(function()
    while gui.Parent do
        local elapsed = math.floor(os.clock() - startTime)
        local minutes = math.floor(elapsed / 60)
        local seconds = elapsed % 60

        timerLabel.Text = string.format(
            "Tiempo de partida: %02d:%02d",
            minutes, seconds
        )
        task.wait(1)
    end
end)

-- FPS
local frames = 0
local lastUpdate = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1
    local now = os.clock()

    if now - lastUpdate >= 1 then
        fpsLabel.Text = "FPS: "..frames
        frames = 0
        lastUpdate = now
    end
end)

-- ALERTA DE SONIDO
local function watchSound(sound)
    if not sound:IsA("Sound") or soundConnections[sound] then
        return
    end

    soundConnections[sound] = sound.Played:Connect(function()
        if states["Alerta de sonido"] then
            soundLabel.Text = "¡Sonido detectado: "..sound.Name
            task.delay(3,function()
                if soundLabel.Parent then
                    soundLabel.Text = "Alerta de sonido: activada"
                end
            end)
        end
    end)

    sound.Destroying:Connect(function()
        if soundConnections[sound] then
            soundConnections[sound]:Disconnect()
            soundConnections[sound] = nil
        end
    end)
end

for _,object in ipairs(Workspace:GetDescendants()) do
    watchSound(object)
end

Workspace.DescendantAdded:Connect(watchSound)

-- ASISTENCIA
addLabel(assistance,"ASISTENCIA")
addToggle(assistance,"Asistencia visual")
addToggle(assistance,"Alerta de sonido",function(enabled)
    soundLabel.Text = enabled and
        "Alerta de sonido: activada" or
        "Alerta de sonido: desactivada"
end)

-- ESP
addLabel(esp,"ESP Y DETECCIÓN")
addToggle(esp,"ESP de jugadores")
addToggle(esp,"Detector de Goofys")
addLabel(esp,"ESP y detector pendientes de integración.")

-- CONFIGURACIÓN
addLabel(config,"CONFIGURACIÓN")

addButton(config,"CAMBIAR COLOR DEL MENÚ",function()
    accentIndex = accentIndex % #accentColors + 1
    local color = accentColors[accentIndex]

    header.BackgroundColor3 = color
    floating.BackgroundColor3 = color

    for _,button in pairs(toggleButtons) do
        if button.Parent and states[button.Text:match("^(.-) %[") or ""] then
            button.BackgroundColor3 = color
        end
    end

    for _,page in pairs(pages) do
        for _,object in ipairs(page:GetChildren()) do
            if object:IsA("TextButton") and not object.Text:find("%[") then
                object.BackgroundColor3 = color
            end
        end
    end
end)

addButton(config,"MODO OSCURO / CLARO",function()
    darkMode = not darkMode

    main.BackgroundColor3 = darkMode and DARK or Color3.fromRGB(225,230,240)
    sidebar.BackgroundColor3 = darkMode and Color3.fromRGB(10,16,29)
        or Color3.fromRGB(195,205,220)

    for _,page in pairs(pages) do
        for _,object in ipairs(page:GetChildren()) do
            if object:IsA("TextLabel") then
                object.TextColor3 = darkMode and WHITE or Color3.fromRGB(20,25,35)
            end
        end
    end
end)

addButton(config,"GUARDAR CONFIGURACIÓN",function()
    savedStates = {}
    for name,value in pairs(states) do
        savedStates[name] = value
    end
end)

addButton(config,"CARGAR CONFIGURACIÓN",function()
    for name,value in pairs(savedStates) do
        states[name] = value
        local button = toggleButtons[name]

        if button then
            button.Text = name..(value and " [ON]" or " [OFF]")
            button.BackgroundColor3 = value and accentColors[accentIndex] or GRAY
        end

        if name == "Alerta de sonido" then
            soundLabel.Text = value and
                "Alerta de sonido: activada" or
                "Alerta de sonido: desactivada"
        end
    end
end)

-- NAVEGACIÓN
local names = {
    "Inicio",
    "Asistencia",
    "ESP",
    "Configuración"
}

local function showPage(name)
    for pageName,page in pairs(pages) do
        page.Visible = pageName == name
    end
end

for i,name in ipairs(names) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,45)
    button.Position = UDim2.new(0,5,0,10+(i-1)*55)
    button.BackgroundColor3 = BLUE
    button.TextColor3 = WHITE
    button.Text = name
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

showPage("Inicio")
openWindow()

print("ANGEL HUB 5.0 iniciado")
