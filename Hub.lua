local player = game.Players.LocalPlayer

-- --- ARAYÜZ ---
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "YNS_GodV2"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 220, 0, 110)
mainFrame.Position = UDim2.new(0.5, -110, 0.1, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 0, 0) -- Koyu kırmızı tema
mainFrame.BorderSizePixel = 2
mainFrame.Draggable = true
mainFrame.Active = true
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Text = "🛡️ YNSKPTN GOD V2"
title.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.SourceSansBold
title.Parent = mainFrame

-- --- ÖLÜMSÜZLÜK V2 BUTONU ---
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0.9, 0, 0, 50)
btn.Position = UDim2.new(0.05, 0, 0.45, 0)
btn.Text = "GOD V2 [KAPALI]"
btn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.SourceSansBold
btn.Parent = mainFrame

local godActive = false
btn.MouseButton1Click:Connect(function()
    godActive = not godActive
    btn.Text = "GOD V2 " .. (godActive and "[AKTİF]" or "[KAPALI]")
    btn.BackgroundColor3 = godActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(100, 0, 0)
    
    -- GOD MODE V2 DÖNGÜSÜ
    task.spawn(function()
        while godActive do
            pcall(function()
                local char = player.Character
                if char and char:FindFirstChild("Humanoid") then
                    -- V2 Farkı: Sadece canı değil, ölmeyi tetikleyen durumları da kilitler
                    char.Humanoid.MaxHealth = math.huge
                    char.Humanoid.Health = math.huge
                    
                    -- Karakterin durumunu (State) kontrol eder
                    if char.Humanoid:GetState() == Enum.HumanoidStateType.Dead then
                        char.Humanoid:ChangeState(Enum.HumanoidStateType.Running)
                    end
                end
            end)
            task.wait(0.05) -- Çok daha hızlı yenileme (0.1 yerine 0.05)
        end
    end)
end)
