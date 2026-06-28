local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

-- Создание меню
local ScreenGui = Instance.new("ScreenGui", CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0.35, 0, 0.35, 0)
MainFrame.Position = UDim2.new(0.32, 0, 0.32, 0)
MainFrame.BackgroundColor3 = Color3.new(0, 0, 0)
MainFrame.BackgroundTransparency = 0.4
MainFrame.Active = true
MainFrame.Draggable = true

local Label = Instance.new("TextLabel", MainFrame)
Label.Size = UDim2.new(1, 0, 0.2, 0)
Label.Text = "SWILL SCANNER - TSUM BETA"
Label.TextColor3 = Color3.new(1, 1, 1)
Label.BackgroundTransparency = 1

local ScanBtn = Instance.new("TextButton", MainFrame)
ScanBtn.Size = UDim2.new(0.8, 0, 0.3, 0)
ScanBtn.Position = UDim2.new(0.1, 0, 0.4, 0)
ScanBtn.Text = "НАЖМИ ДЛЯ СКАНА"
ScanBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
ScanBtn.TextColor3 = Color3.new(1, 1, 1)

-- Функция поиска путей к одежде
ScanBtn.MouseButton1Click:Connect(function()
    print("--- НАЧИНАЮ СКАН WORKSPACE ---")
    for _, child in pairs(Workspace:GetChildren()) do
        if child:IsA("Folder") or child:IsA("Model") then
            print("Найдена папка/модель: " .. child.Name)
            -- Проверяем содержимое первого попавшегося объекта
            local sub = child:GetChildren()[1]
            if sub then
                print("Пример содержимого в " .. child.Name .. ": " .. sub.Name)
                for _, prop in pairs(sub:GetChildren()) do
                    print("  - Объект внутри: " .. prop.Name .. " (Тип: " .. prop.ClassName .. ")")
                end
            end
        end
    end
    ScanBtn.Text = "СКАН ЗАВЕРШЕН, ЧЕКАЙ КОНСОЛЬ"
end)
