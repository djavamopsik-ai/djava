-- =========================================================
-- INK GAME EXPLOIT SCRIPT (DELTA / MOBILE OPTIMIZED)
-- =========================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- Кэширование позиции спавна (для возврата в начало)
local StartPosition = nil

-- ---------------------------------------------------------
-- 1. СОЗДАНИЕ ОПТИМИЗИРОВАННОГО ИНТЕРФЕЙСА (UI)
-- ---------------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InkGameMobileGUI"
ScreenGui.ResetOnSpawn = false

-- Защита от обнаружения через CoreGui
if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game:GetService("CoreGui")
else
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- Главная панель
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 200, 0, 220)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true -- Перетаскивание пальцем на телефоне
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(240, 40, 90) -- Стилистика Ink Game
Title.Text = "Ink Game Script"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

-- Функция для быстрого создания кнопок
local function CreateButton(text, positionY, color, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.9, 0, 0, 35)
    Btn.Position = UDim2.new(0.05, 0, 0, positionY)
    Btn.BackgroundColor3 = color
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.SourceSansSemibold
    Btn.TextSize = 13
    Btn.Parent = MainFrame

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = Btn

    Btn.MouseButton1Click:Connect(callback)
    return Btn
end

-- ---------------------------------------------------------
-- 2. ЛОГИКА ТЕЛЕПОРТАЦИИ И ФУНКЦИЙ
-- ---------------------------------------------------------

local function GetHRP()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- 1. ТП к Кукле (Финал первой игры)
CreateButton("ТП к Кукле (Финал)", 45, Color3.fromRGB(40, 160, 90), function()
    local hrp = GetHRP()
    if not hrp then return end
    
    -- Запоминаем старт перед ТП
    StartPosition = hrp.CFrame

    -- Поиск куклы или финишной линии на карте
    local doll = workspace:FindFirstChild("Doll", true) or workspace:FindFirstChild("DollHead", true)
    
    if doll then
        -- Плавная или прямая телепортация к кукле
        hrp.CFrame = doll.CFrame * CFrame.new(0, 0, 5)
    else
        -- Если имя объекта куклы скрыто, телепортируем вперед по оси поля
        hrp.CFrame = hrp.CFrame * CFrame.new(0, 0, -500)
    end
end)

-- 2. ТП Назад к Началу
CreateButton("ТП Назад в Старт", 90, Color3.fromRGB(200, 120, 30), function()
    local hrp = GetHRP()
    if hrp and StartPosition then
        hrp.CFrame = StartPosition
    end
end)

-- 3. Взлёт на 100 блоков вверх (Побег во время боя)
CreateButton("Взлёт на +100 блоков", 135, Color3.fromRGB(140, 50, 200), function()
    local hrp = GetHRP()
    if hrp then
        hrp.CFrame = hrp.CFrame * CFrame.new(0, 100, 0)
    end
end)

-- 4. Скрыть / Показать UI
CreateButton("Свернуть / Развернуть", 180, Color3.fromRGB(60, 60, 80), function()
    for _, child in ipairs(MainFrame:GetChildren()) do
        if child ~= Title and not child:IsA("UICorner") then
            child.Visible = not child.Visible
        end
    end
    if MainFrame.Size.Y.Offset > 50 then
        MainFrame.Size = UDim2.new(0, 200, 0, 40)
    else
        MainFrame.Size = UDim2.new(0, 200, 0, 220)
    end
end)

-- Сохранение стартовой позиции при появлении на карте
LocalPlayer.CharacterAdded:Connect(function(char)
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if hrp then
        task.wait(1)
        StartPosition = hrp.CFrame
    end
end)
