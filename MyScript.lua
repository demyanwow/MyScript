-- [[ TOUCH FLING SCRIPT ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Функция для безопасного получения персонажа и ХRP
local function getRoot(char)
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- Переключатель активности флинга
local flingActive = true

print("Touch Fling активирован! Просто подойдите вплотную к игроку.")

-- Основной цикл физики
local connection
connection = RunService.Heartbeat:Connect(function()
    if not flingActive then 
        connection:Disconnect()
        return 
    end
    
    local char = LocalPlayer.Character
    local root = getRoot(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    
    -- Проверяем, жив ли наш персонаж
    if root and hum and hum.Health > 0 then
        -- Нам нужно убрать угловую скорость, чтобы персонаж не крутился бешено сам
        root.AngularVelocity = Vector3.new(0, 0, 0)
        
        -- Генерируем огромную линейную скорость. 
        -- Меняем вектор каждый кадр, чтобы Roblox не успевал её "сбросить"
        if math.random(1, 2) == 1 then
            root.Velocity = Vector3.new(0, 99999, 0)
        else
            root.Velocity = Vector3.new(99999, 99999, 99999)
        end
    end
end)

-- Удобная функция выключения (если захочешь добавить в свой GUI)
-- Чтобы выключить, просто раскомментируй строку ниже или вызови её в консоли:
-- flingActive = false
