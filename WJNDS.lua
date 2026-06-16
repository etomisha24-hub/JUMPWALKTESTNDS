-- Локальный скрипт с GUI-кнопками управления прыжком и скоростью
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Значения по умолчанию (стандарт Roblox)
local DEFAULT_JUMP = 50
local DEFAULT_SPEED = 16

-- Переменная для текущего Humanoid
local humanoid = nil

-- Функция поиска Humanoid у персонажа
local function getHumanoid()
	local char = player.Character
	if char then
		return char:FindFirstChild("Humanoid")
	end
	return nil
end

-- Применить настройки
local function applySettings(jumpPower, walkSpeed)
	local hum = humanoid or getHumanoid()
	if hum then
		hum.JumpPower = jumpPower
		hum.WalkSpeed = walkSpeed
	end
end

-- Создание GUI (один раз)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "JumpSpeedControl"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Рамка для элементов
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 140)
frame.Position = UDim2.new(0, 10, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 25)
title.BackgroundTransparency = 1
title.Text = "Прыжок и скорость"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.SourceSansBold
title.Parent = frame

-- Поле ввода для прыжка
local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(0.4, 0, 0, 20)
jumpLabel.Position = UDim2.new(0.02, 0, 0, 30)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "Прыжок:"
jumpLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
jumpLabel.Font = Enum.Font.SourceSans
jumpLabel.TextScaled = true
jumpLabel.Parent = frame

local jumpBox = Instance.new("TextBox")
jumpBox.Size = UDim2.new(0.5, 0, 0, 22)
jumpBox.Position = UDim2.new(0.45, 0, 0, 30)
jumpBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
jumpBox.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpBox.Font = Enum.Font.SourceSans
jumpBox.Text = tostring(DEFAULT_JUMP)
jumpBox.ClearTextOnFocus = false
jumpBox.Parent = frame

-- Поле ввода для скорости
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.4, 0, 0, 20)
speedLabel.Position = UDim2.new(0.02, 0, 0, 60)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость:"
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
speedLabel.Font = Enum.Font.SourceSans
speedLabel.TextScaled = true
speedLabel.Parent = frame

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0.5, 0, 0, 22)
speedBox.Position = UDim2.new(0.45, 0, 0, 60)
speedBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
speedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
speedBox.Font = Enum.Font.SourceSans
speedBox.Text = tostring(DEFAULT_SPEED)
speedBox.ClearTextOnFocus = false
speedBox.Parent = frame

-- Кнопка "Применить"
local applyButton = Instance.new("TextButton")
applyButton.Size = UDim2.new(0.45, 0, 0, 25)
applyButton.Position = UDim2.new(0.02, 0, 0, 95)
applyButton.BackgroundColor3 = Color3.fromRGB(70, 130, 70)
applyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
applyButton.Text = "Применить"
applyButton.Font = Enum.Font.SourceSans
applyButton.TextScaled = true
applyButton.Parent = frame

-- Кнопка "Сброс"
local resetButton = Instance.new("TextButton")
resetButton.Size = UDim2.new(0.45, 0, 0, 25)
resetButton.Position = UDim2.new(0.5, 0, 0, 95)
resetButton.BackgroundColor3 = Color3.fromRGB(130, 70, 70)
resetButton.TextColor3 = Color3.fromRGB(255, 255, 255)
resetButton.Text = "Сброс"
resetButton.Font = Enum.Font.SourceSans
resetButton.TextScaled = true
resetButton.Parent = frame

-- Логика кнопок
applyButton.MouseButton1Click:Connect(function()
	local jumpValue = tonumber(jumpBox.Text)
	local speedValue = tonumber(speedBox.Text)
	if jumpValue and jumpValue > 0 then
		applySettings(jumpValue, speedValue)
	else
		print("Некорректное значение прыжка")
	end
	if speedValue and speedValue > 0 then
		applySettings(jumpValue or humanoid.JumpPower, speedValue)
	else
		print("Некорректное значение скорости")
	end
end)

resetButton.MouseButton1Click:Connect(function()
	jumpBox.Text = tostring(DEFAULT_JUMP)
	speedBox.Text = tostring(DEFAULT_SPEED)
	applySettings(DEFAULT_JUMP, DEFAULT_SPEED)
end)

-- При возрождении персонажа перепривязываем humanoid
player.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid")
	humanoid = hum
	-- При возрождении подставляем текущие значения из полей (опционально)
	local jumpVal = tonumber(jumpBox.Text)
	local speedVal = tonumber(speedBox.Text)
	if jumpVal and speedVal then
		hum.JumpPower = jumpVal
		hum.WalkSpeed = speedVal
	end
end)

-- На старте инициализируем humanoid
if player.Character then
	humanoid = player.Character:WaitForChild("Humanoid")
end

print("GUI управления прыжком/скоростью загружен.")
