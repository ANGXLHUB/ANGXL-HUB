
--========================================
--             ANGEL HUB 3.1
--========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ANGEL_HUB")
if old then old:Destroy() end

local BLUE = Color3.fromRGB(25,100,210)
local DARK = Color3.fromRGB(15,22,38)
local WHITE = Color3.new(1,1,1)
local GRAY = Color3.fromRGB(35,45,65)

local gui = Instance.new("ScreenGui")
gui.Name = "ANGEL_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- VENTANA PRINCIPAL

local main = Instance.new("Frame")
main.Name = "Main"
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
title.Text = "ANGEL HUB"
title.TextColor3 = WHITE
title.TextSize = 23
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
floating.Visible = true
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

local pages = {}
local states = {}
local savedStates = {}

-- CREAR PÁGINAS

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
    label.TextSize = 16
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = page
end

local function addToggle(page,name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,42)
    button.BackgroundColor3 = GRAY
    button.TextColor3 = WHITE
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Text = name.." [OFF]"
    button.Parent = page

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)

    states[name] = false

    button.MouseButton1Click:Connect(function()
        states[name] = not states[name]
        local enabled = states[name]

        button.Text = name..(enabled and " [ON]" or " [OFF]")
        button.BackgroundColor3 = enabled and BLUE or GRAY
    end)
end

local function addButton(page,name,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,42)
    button.BackgroundColor3 = BLUE
    button.TextColor3 = WHITE
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Text = name
    button.Parent = page

    Instance.new("UICorner",button).CornerRadius = UDim.new(0,7)
    button.MouseButton1Click:Connect(callback)
end

-- CUATRO APARTADOS

local home = createPage("Inicio")
local assistance = createPage("Asistencia")
local esp = createPage("ESP")
local config = createPage("Configuración")

-- INICIO

addLabel(home,"BIENVENIDO A ANGEL HUB")
addLabel(home,"Nombre: "..player.Name)
addLabel(home,"Jugador: "..player.DisplayName)
addLabel(home,"ID: "..player.UserId)
addLabel(home,"Versión: 3.1")

-- ASISTENCIA

addLabel(assistance,"ASISTENCIA")
addToggle(assistance,"Asistencia visual")

-- ESP

addLabel(esp,"ESP Y DETECCIÓN")
addToggle(esp,"ESP de jugadores")
addToggle(esp,"Detector de Goofys")
addLabel(esp,"Funciones pendientes de integración.")

-- CONFIGURACIÓN

addLabel(config,"CONFIGURACIÓN")

addButton(config,"GUARDAR CONFIGURACIÓN",function()
    savedStates = {}

    for name,value in pairs(states) do
        savedStates[name] = value
    end
end)

addButton(config,"CARGAR CONFIGURACIÓN",function()
    for name,value in pairs(savedStates) do
        states[name] = value

        for _,page in pairs(pages) do
            for _,button in ipairs(page:GetChildren()) do
                if button:IsA("TextButton")
                and button.Text:match("^(.-) %[") == name then
                    button.Text = name..(value and " [ON]" or " [OFF]")
                    button.BackgroundColor3 = value and BLUE or GRAY
                end
            end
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

print("ANGEL HUB 3.1 iniciado")
