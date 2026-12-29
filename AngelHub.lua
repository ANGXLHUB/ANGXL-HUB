
--========================================
--              ANGEL HUB
--========================================

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ANGEL_HUB")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ANGEL_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local BLUE = Color3.fromRGB(25,100,210)
local DARK = Color3.fromRGB(15,22,38)
local WHITE = Color3.new(1,1,1)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(560,390)
main.Position = UDim2.new(.5,-280,.5,-195)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1,0,0,48)
header.BackgroundColor3 = BLUE
header.Text = "ANGEL HUB"
header.TextColor3 = WHITE
header.TextSize = 23
header.Font = Enum.Font.GothamBold
header.Parent = main

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(0,48)
sidebar.Size = UDim2.new(0,150,1,-48)
sidebar.BackgroundColor3 = Color3.fromRGB(10,16,29)
sidebar.Parent = main

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(160,58)
content.Size = UDim2.new(1,-170,1,-68)
content.BackgroundTransparency = 1
content.Parent = main

local pages = {}
local states = {}
local savedStates = {}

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
    button.BackgroundColor3 = Color3.fromRGB(35,45,65)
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
        button.BackgroundColor3 = enabled and BLUE
            or Color3.fromRGB(35,45,65)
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

-- PAGINAS

local home = createPage("Inicio")
local assistance = createPage("Asistencia")
local esp = createPage("ESP")
local config = createPage("Configuración")

-- INICIO

addLabel(home,"BIENVENIDO A ANGEL HUB")
addLabel(home,"Nombre: "..player.Name)
addLabel(home,"Jugador: "..player.DisplayName)
addLabel(home,"ID: "..player.UserId)
addLabel(home,"Versión: 3.0")

-- ASISTENCIA

addLabel(assistance,"ASISTENCIA")
addToggle(assistance,"Asistencia visual")

-- ESP

addLabel(esp,"ESP Y DETECCIÓN")
addToggle(esp,"ESP de jugadores")
addToggle(esp,"Detector de Goofys")
addLabel(esp,"Funciones visuales pendientes de integración.")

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
                    button.BackgroundColor3 = value and BLUE
                        or Color3.fromRGB(35,45,65)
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

print("ANGEL HUB iniciado correctamente")
