loadstring([[
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")
    local CoreGui = game:GetService("CoreGui")

    if CoreGui:FindFirstChild("AutoEggScreen") then
        CoreGui.AutoEggScreen:Destroy()
    end

    local targetRemote = nil
    local targetArgs = nil
    local running = false
    local speed = 0.32
    local removeAnimation = false
    local hatchedCount = 0

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoEggScreen"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 340, 0, 370)
    frame.Position = UDim2.new(0.5, -170, 0.5, -185)
    frame.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    frame.Active = true
    frame.Draggable = true
    frame.Parent = screenGui

    local corner = Instance.new("UICorner", frame)
    corner.CornerRadius = UDim.new(0, 16)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(55, 55, 55)
    stroke.Thickness = 2
    stroke.Parent = frame

    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 50)
    titleBar.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    titleBar.Parent = frame

    Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 16)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -20, 1, 0)
    title.Position = UDim2.new(0, 15, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "Auto Egg + Skip"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 20
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = titleBar

    -- TVOJ POTPIS (Garantovano vidljiv u naslovnoj liniji)
    local creditsLabel = Instance.new("TextLabel")
    creditsLabel.Size = UDim2.new(0.4, 0, 1, 0)
    creditsLabel.Position = UDim2.new(0.6, -15, 0, 0)
    creditsLabel.BackgroundTransparency = 1
    creditsLabel.Text = "made by esmir"
    creditsLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
    creditsLabel.TextSize = 13
    creditsLabel.Font = Enum.Font.GothamBoldItalic
    creditsLabel.TextXAlignment = Enum.TextXAlignment.Right
    creditsLabel.Parent = titleBar

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, -20, 0, 40)
    status.Position = UDim2.new(0, 10, 0, 55)
    status.BackgroundTransparency = 1
    status.Text = "Open any egg manually to capture the remote"
    status.TextColor3 = Color3.fromRGB(255, 200, 80)
    status.TextSize = 14
    status.Font = Enum.Font.Gotham
    status.TextWrapped = true
    status.Parent = frame

    local counterLabel = Instance.new("TextLabel")
    counterLabel.Size = UDim2.new(1, -20, 0, 25)
    counterLabel.Position = UDim2.new(0, 10, 0, 95)
    counterLabel.BackgroundTransparency = 1
    counterLabel.Text = "Total Hatched: 0"
    counterLabel.TextColor3 = Color3.fromRGB(0, 255, 120)
    counterLabel.TextSize = 16
    counterLabel.Font = Enum.Font.GothamBold
    counterLabel.Parent = frame

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0.85, 0, 0, 50)
    toggle.Position = UDim2.new(0.075, 0, 0, 130)
    toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.fromRGB(255, 80, 80)
    toggle.TextSize = 20
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = frame
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 12)

    local animToggle = Instance.new("TextButton")
    animToggle.Size = UDim2.new(0.85, 0, 0, 45)
    animToggle.Position = UDim2.new(0.075, 0, 0, 190)
    animToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    animToggle.Text = "Instant Skip Time: OFF"
    animToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
    animToggle.TextSize = 16
    animToggle.Font = Enum.Font.GothamSemibold
    animToggle.Parent = frame
    Instance.new("UICorner", animToggle).CornerRadius = UDim.new(0, 10)

    local resetBtn = Instance.new("TextButton")
    resetBtn.Size = UDim2.new(0.85, 0, 0, 40)
    resetBtn.Position = UDim2.new(0.075, 0, 0, 245)
    resetBtn.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
    resetBtn.Text = "Reset Detected Egg"
    resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    resetBtn.TextSize = 16
    resetBtn.Font = Enum.Font.GothamSemibold
    resetBtn.Parent = frame
    Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 10)

    local speedLabel = Instance.new("TextLabel")
    speedLabel.Size = UDim2.new(0.5, 0, 0, 25)
    speedLabel.Position = UDim2.new(0.075, 0, 0, 310)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Speed Delay:"
    speedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    speedLabel.TextSize = 14
    speedLabel.Font = Enum.Font.Gotham
    speedLabel.TextXAlignment = Enum.TextXAlignment.Left
    speedLabel.Parent = frame

    local speedSlider = Instance.new("TextBox")
    speedSlider.Size = UDim2.new(0.35, 0, 0, 30)
    speedSlider.Position = UDim2.new(0.575, 0, 0, 307)
    speedSlider.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    speedSlider.Text = "0.32"
    speedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
    speedSlider.TextSize = 14
    speedSlider.Font = Enum.Font.Gotham
    speedSlider.Parent = frame
    Instance.new("UICorner", speedSlider).CornerRadius = UDim.new(0, 8)

    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        local args = {...}
        
        if method == "InvokeServer" and typeof(args[1]) == "string" and not targetRemote then
            targetRemote = self
            targetArgs = {unpack(args)}
            status.Text = "Captured: " .. tostring(args[1])
            status.TextColor3 = Color3.fromRGB(0, 255, 120)
        end
        return oldNamecall(self, ...)
    end)

    task.spawn(function()
        while true do
            if removeAnimation then
                pcall(function()
                    for _, v in ipairs(playerGui:GetDescendants()) do
                        local name = v.Name:lower()
                        if (name:find("hatch") or name:find("opening") or name:find("result") or name:find("eggopen") or name:find("openanim")) 
                           and not name:find("shop") and not name:find("buy")
                           and (v:IsA("ScreenGui") or v:IsA("Frame") or v:IsA("ImageLabel") or v:IsA("CanvasGroup")) then
                            v.Enabled = false
                            v:Destroy()
                        end
                    end
                    for _, v in ipairs(workspace:GetDescendants()) do
                        local name = v.Name:lower()
                        if (name:find("hatchfx") or name:find("hatchanim") or name:find("eggopen") or name:find("effect")) 
                           and not name:find("egg") and (v:IsA("Model") or v:IsA("Part") or v:IsA("ParticleEmitter")) then
                            v:Destroy()
                        end
                    end
                end)
            end
            task.wait(0.01)
        end
    end)

    local function toggleAuto()
        if not targetRemote then
            status.Text = "Open any egg manually first"
            status.TextColor3 = Color3.fromRGB(255, 80, 80)
            return
        end

        running = not running
        
        if running then
            toggle.Text = "ON"
            toggle.BackgroundColor3 = Color3.fromRGB(0, 170, 80)
            toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
            status.Text = "Auto Running - " .. tostring(targetArgs[1])
            status.TextColor3 = Color3.fromRGB(0, 255, 120)
            
            task.spawn(function()
                while running and targetRemote do
                    local success = pcall(function()
                        targetRemote:InvokeServer(unpack(targetArgs))
                    end)
                    if success then
                        hatchedCount = hatchedCount + 1
                        counterLabel.Text = "Total Hatched: " .. tostring(hatchedCount)
                    end
                    task.wait(speed)
                end
            end)
        else
            toggle.Text = "OFF"
            toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            toggle.TextColor3 = Color3.fromRGB(255, 80, 80)
            status.Text = "Stopped"
            status.TextColor3 = Color3.fromRGB(255, 200, 80)
        end
    end

    local function toggleAnimation()
        removeAnimation = not removeAnimation
        if removeAnimation then
            animToggle.Text = "Instant Skip Time: ON"
            animToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 80)
            animToggle.TextColor3 = Color3.fromRGB(0, 255, 120)
        else
            animToggle.Text = "Instant Skip Time: OFF"
            animToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            animToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    end

    local function resetEgg()
        running = false
        removeAnimation = false
        
        toggle.Text = "OFF"
        toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        toggle.TextColor3 = Color3.fromRGB(255, 80, 80)
        
        animToggle.Text = "Instant Skip Time: OFF"
        animToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        animToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
        
        targetRemote = nil
        targetArgs = nil
        hatchedCount = 0
        counterLabel.Text = "Total Hatched: 0"
        
        status.Text = "Reset Complete\nOpen any egg manually again..."
        status.TextColor3 = Color3.fromRGB(255, 200, 80)
    end

    toggle.MouseButton1Click:Connect(toggleAuto)
    animToggle.MouseButton1Click:Connect(toggleAnimation)
    resetBtn.MouseButton1Click:Connect(resetEgg)

    speedSlider.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            local newSpeed = tonumber(speedSlider.Text)
            if newSpeed and newSpeed > 0 then
                speed = newSpeed
            else
                speedSlider.Text = tostring(speed)
            end
        end
    end)
]])()
