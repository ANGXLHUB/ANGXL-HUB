
--========================================
--              ANGXXL-HUB
--                 VERSION 2.0
--========================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Evitar interfaces duplicadas
local OldGui = PlayerGui:FindFirstChild("ANGXXL-HUB")
if OldGui then
    OldGui:Destroy()
end

-- CONFIGURACION
local Speed = 16
local MinSpeed = 16
local MaxSpeed = 50

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANGXXL-HUB"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 240, 0, 175)
Frame.Position = UDim2.new(0.5, -120, 0.5, -87)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(120, 0, 180)
Title.Text = "ANGXXL-HUB V2.0"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1, 0, 0, 35)
SpeedLabel.Position = UDim2.new(0, 0, 0, 48)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.TextColor3 = Color3.new(1, 1, 1)
SpeedLabel.TextSize = 17
SpeedLabel.Parent = Frame

local function UpdateSpeed()
    SpeedLabel.Text = "Velocidad: " .. Speed
end

local function CreateButton(name, position, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 95, 0, 38)
    Button.Position = position
    Button.BackgroundColor3 = Color3.fromRGB(90, 30, 130)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 14
    Button.Font = Enum.Font.GothamBold
    Button.Text = name
    Button.Parent = Frame

    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 7)
    ButtonCorner.Parent = Button

    Button.MouseButton1Click:Connect(callback)
end

CreateButton("+ SPEED", UDim2.new(0, 15, 0, 95), function()
    Speed = math.min(MaxSpeed, Speed + 2)
    UpdateSpeed()
end)

CreateButton("- SPEED", UDim2.new(0, 130, 0, 95), function()
    Speed = math.max(MinSpeed, Speed - 2)
    UpdateSpeed()
end)

-- TECLADO
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.X then
        Speed = math.min(MaxSpeed, Speed + 2)
        UpdateSpeed()
    elseif input.KeyCode == Enum.KeyCode.Z then
        Speed = math.max(MinSpeed, Speed - 2)
        UpdateSpeed()
    end
end)

UpdateSpeed()

print("ANGXXL-HUB V2.0 cargado")
