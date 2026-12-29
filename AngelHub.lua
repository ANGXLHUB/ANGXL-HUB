-- ANGEL HUB - interfaz base para Roblox
-- Este archivo crea un menú visual con interruptores ON/OFF.
-- Los interruptores solo cambian su estado visual; no alteran el juego.

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ANGEL_HUB")
if old then
    old:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ANGEL_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local openButton = Instance.new("TextButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, 48, 0, 48)
openButton.Position = UDim2.new(0, 18, 0.5, -24)
openButton.BackgroundColor3 = Color3.fromRGB(220, 45, 55)
openButton.Text = "A"
openButton.TextColor3 = Color3.new(1, 1, 1)
openButton.TextSize = 24
openButton.Font = Enum.Font.GothamBold
openButton.Parent = gui
Instance.new("UICorner", openButton).CornerRadius = UDim.new(1, 0)

local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.new(0, 270, 0, 380)
panel.Position = UDim2.new(0.5, -135, 0.5, -165)
panel.BackgroundColor3 = Color3.fromRGB(25, 55, 105)
panel.Visible = false
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 48)
title.Position = UDim2.new(0, 10, 0, 4)
title.BackgroundTransparency = 1
title.Text = "ANGEL HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = panel

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 32, 0, 32)
closeButton.Position = UDim2.new(1, -40, 0, 8)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 45, 55)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 16
closeButton.Parent = panel
Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0, 8)

local options = {
    "Detector de Guffys",
    "Ver objetos / escape",
    "ESP de códigos",
    "Stamina (visual)",
    "Velocidad (visual)",
    "Zoom",
    "traspasa paredes"
}

local states = {}
local camera = workspace.CurrentCamera
local normalZoom = player.CameraMaxZoomDistance

for index, optionName in ipairs(options) do
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -24, 0, 38)
    row.Position = UDim2.new(0, 12, 0, 58 + (index - 1) * 43)
    row.BackgroundColor3 = Color3.fromRGB(37, 75, 130)
    row.Parent = panel
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -76, 1, 0)
    label.Position = UDim2.new(0, 9, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = optionName
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 58, 0, 28)
    toggle.Position = UDim2.new(1, -66, 0.5, -14)
    toggle.BackgroundColor3 = Color3.fromRGB(170, 55, 55)
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.new(1, 1, 1)
    toggle.TextSize = 13
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = row
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 7)

    states[optionName] = false
    toggle.Activated:Connect(function(toggle.Activated:Connect(function())
        states[optionName] = not states[optionName]
if optionName == "Zoom" then
    if states[optionName] then
        player.CameraMaxZoomDistance = 30
    else
        player.CameraMaxZoomDistance = 12
    end
end
        toggle.Text = states[optionName] and "ON" or "OFF"
        toggle.BackgroundColor3 = states[optionName]
            and Color3.fromRGB(40, 160, 90)
            or Color3.fromRGB(170, 55, 55)
    end)
end

openButton.Activated:Connect(function()
    panel.Visible = not panel.Visible
end)

closeButton.Activated:Connect(function()
    panel.Visible = false
end)
