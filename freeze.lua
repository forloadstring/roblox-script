-- All Humanoid Freeze (English UI)

local player = game.Players.LocalPlayer

-- Create GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 140)
frame.Position = UDim2.new(0.5, -110, 0.5, -70)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.1
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "🧊 Freeze All NPCs"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 0, 20)
statusLabel.Position = UDim2.new(0, 0, 0.25, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "🔴 Disabled"
statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
statusLabel.TextSize = 14
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = frame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.8, 0, 0, 35)
toggleBtn.Position = UDim2.new(0.1, 0, 0.5, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
toggleBtn.Text = "ON / OFF"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.Gotham
toggleBtn.TextSize = 16
toggleBtn.Parent = frame

local countLabel = Instance.new("TextLabel")
countLabel.Size = UDim2.new(1, 0, 0, 20)
countLabel.Position = UDim2.new(0, 0, 0.8, 0)
countLabel.BackgroundTransparency = 1
countLabel.Text = "NPCs: 0"
countLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
countLabel.TextSize = 12
countLabel.Font = Enum.Font.Gotham
countLabel.Parent = frame

local enabled = false
local loopConnection = nil
local npcCount = 0

-- Freeze all Humanoids in workspace
local function freezeAllHumanoids()
    local count = 0
    
    local humanoids = workspace:GetDescendants()
    for _, obj in ipairs(humanoids) do
        if obj:IsA("Humanoid") then
            local char = player.Character
            if char and obj.Parent == char then
                -- Skip self
            else
                obj.WalkSpeed = 0
                obj.PlatformStand = true
                obj.JumpPower = 0
                
                local model = obj.Parent
                if model and model:IsA("Model") then
                    for _, part in ipairs(model:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.Anchored = true
                            part.CanTouch = false
                            part.Velocity = Vector3.new(0, 0, 0)
                            part.RotVelocity = Vector3.new(0, 0, 0)
                        end
                    end
                end
                count = count + 1
            end
        end
    end
    
    npcCount = count
    countLabel.Text = "NPCs: " .. count
end

toggleBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggleBtn.BackgroundColor3 = enabled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 50, 50)
    statusLabel.Text = enabled and "🟢 Enabled" or "🔴 Disabled"
    statusLabel.TextColor3 = enabled and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
    
    if enabled then
        if loopConnection then loopConnection:Disconnect() end
        loopConnection = game:GetService("RunService").Heartbeat:Connect(freezeAllHumanoids)
        print("🔄 Freeze loop started!")
    else
        if loopConnection then
            loopConnection:Disconnect()
            loopConnection = nil
            print("⏹ Freeze loop stopped")
        end
    end
end)

print("🧊 GUI loaded!")
