local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local evento = ReplicatedStorage:WaitForChild("SubirAtributo")

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BuildMenuGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Botón para abrir/cerrar el menú
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 120, 0, 40)
toggleBtn.Position = UDim2.new(0, 20, 0.5, -20)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Text = "Mi Build"
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 16
toggleBtn.Parent = screenGui

local cornerToggle = Instance.new("UICorner")
cornerToggle.CornerRadius = UDim.new(0, 8)
cornerToggle.Parent = toggleBtn

-- Panel Principal
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 300)
frame.Position = UDim2.new(0.5, -160, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
frame.Visible = false
frame.Parent = screenGui

local cornerFrame = Instance.new("UICorner")
cornerFrame.CornerRadius = UDim.new(0, 12)
cornerFrame.Parent = frame

-- Título y Puntos
local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, 0, 0, 45)
titulo.BackgroundTransparency = 1
titulo.Text = "MEJORAR BUILD"
titulo.TextColor3 = Color3.fromRGB(255, 170, 0)
titulo.Font = Enum.Font.GothamBold
titulo.TextSize = 20
titulo.Parent = frame

local puntosLabel = Instance.new("TextLabel")
puntosLabel.Size = UDim2.new(1, 0, 0, 25)
puntosLabel.Position = UDim2.new(0, 0, 0, 40)
puntosLabel.BackgroundTransparency = 1
puntosLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
puntosLabel.Font = Enum.Font.Gotham
puntosLabel.TextSize = 14
puntosLabel.Parent = frame

-- Función para actualizar el texto de puntos
local function actualizarPuntos()
	local pts = player:GetAttribute("PuntosDisponibles") or 0
	puntosLabel.Text = "Puntos disponibles: " .. tostring(pts)
end

actualizarPuntos()
player:GetAttributeChangedSignal("PuntosDisponibles"):Connect(actualizarPuntos)

-- Crear fila para cada atributo
local atributos = {"Velocidad", "Vertical", "Tiro", "Drive"}

for i, nombre in ipairs(atributos) do
	local yPos = 80 + (i - 1) * 50

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0, 180, 0, 35)
	label.Position = UDim2.new(0, 20, 0, yPos)
	label.BackgroundTransparency = 1
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.Font = Enum.Font.GothamSemibold
	label.TextSize = 16
	label.Parent = frame

	local function actualizarStat()
		local val = player:GetAttribute(nombre) or 60
		label.Text = nombre .. ": " .. tostring(val) .. " / 99"
	end

	actualizarStat()
	player:GetAttributeChangedSignal(nombre):Connect(actualizarStat)

	local btnMas = Instance.new("TextButton")
	btnMas.Size = UDim2.new(0, 45, 0, 35)
	btnMas.Position = UDim2.new(1, -65, 0, yPos)
	btnMas.BackgroundColor3 = Color3.fromRGB(0, 170, 90)
	btnMas.Text = "+"
	btnMas.TextColor3 = Color3.fromRGB(255, 255, 255)
	btnMas.Font = Enum.Font.GothamBold
	btnMas.TextSize = 20
	btnMas.Parent = frame

	local cornerBtn = Instance.new("UICorner")
	cornerBtn.CornerRadius = UDim.new(0, 6)
	cornerBtn.Parent = btnMas

	btnMas.MouseButton1Click:Connect(function()
		evento:FireServer(nombre)
	end)
end

-- Abrir y cerrar el menú
toggleBtn.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)