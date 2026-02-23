-- ⚽ pedrinjr hub | The Classic Soccer

-- SERVICES

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-- CONFIG

local CONFIG = {
    reach = 10,
    showReachSphere = true,
    autoSecondTouch = true,
    scanCooldown = 1.5,
    ballNames = { "TPS", "ESA", "MRS", "PRS", "MPS", "SSS", "AIFA" }
}

-- VARIABLES

local balls = {}
local lastRefresh = 0
local reachSphere = nil
local gui = nil
local reachLabel = nil

-- BALL NAME SET

local BALL_NAME_SET = {}
for _, name in ipairs(CONFIG.ballNames) do
    BALL_NAME_SET[name] = true
end

-- NOTIFY

local function notify(text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "pedrinjr hub",
            Text = text,
            Duration = duration or 2
        })
    end)
end

-- REFRESH BALLS

local function refreshBalls(force)
    if not force and tick() - lastRefresh < CONFIG.scanCooldown then return end
    lastRefresh = tick()
    table.clear(balls)

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and BALL_NAME_SET[obj.Name] then
            table.insert(balls, obj)
        end
    end
end

-- CHARACTER PARTS

local function getCharacterParts(char)
    local parts = {}
    for _, v in ipairs(char:GetChildren()) do
        if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
            table.insert(parts, v)
        end
    end
    return parts
end

-- REACH SPHERE

local function updateReachSphere()
    if not CONFIG.showReachSphere then
        if reachSphere then
            reachSphere:Destroy()
            reachSphere = nil
        end
        return
    end

    if not reachSphere then
        reachSphere = Instance.new("Part")
        reachSphere.Name = "pedrinjrReachSphere"
        reachSphere.Shape = Enum.PartType.Ball
        reachSphere.Anchored = true
        reachSphere.CanCollide = false
        reachSphere.Transparency = 0.8
        reachSphere.Material = Enum.Material.ForceField
        reachSphere.Color = Color3.fromRGB(0, 85, 255)
        reachSphere.Parent = Workspace
    end

    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        reachSphere.Position = hrp.Position
    end

    reachSphere.Size = Vector3.new(CONFIG.reach * 2, CONFIG.reach * 2, CONFIG.reach * 2)
end

-- GUI

local function buildGUI()
    if gui then return end

    gui = Instance.new("ScreenGui")
    gui.Name = "pedrinjrHubGUI"
    gui.ResetOnSpawn = false
    gui.Parent = player:WaitForChild("PlayerGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.24, 0, 0.18, 0)
    frame.Position = UDim2.new(0.02, 0, 0.05, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 0.35
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0.1, 0)
    corner.Parent = frame

    -- TITLE

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(0.75, 0, 0.25, 0)
    title.BackgroundTransparency = 1
    title.Text = "pedrinjr hub"
    title.TextScaled = true
    title.Font = Enum.Font.SourceSansBold
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Parent = frame

    -- SPHERE TOGGLE BUTTON

    local sphereToggle = Instance.new("TextButton")
    sphereToggle.Size = UDim2.new(0.22, 0, 0.22, 0)
    sphereToggle.Position = UDim2.new(0.77, 0, 0.02, 0)
    sphereToggle.Text = "ON"
    sphereToggle.TextScaled = true
    sphereToggle.Font = Enum.Font.SourceSansBold
    sphereToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    sphereToggle.TextColor3 = Color3.new(1, 1, 1)
    sphereToggle.Parent = frame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0.3, 0)
    btnCorner.Parent = sphereToggle

    sphereToggle.MouseButton1Click:Connect(function()
        CONFIG.showReachSphere = not CONFIG.showReachSphere
        if CONFIG.showReachSphere then
            sphereToggle.Text = "ON"
            sphereToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        else
            sphereToggle.Text = "OFF"
            sphereToggle.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
        end
    end)

    -- REACH LABEL

    reachLabel = Instance.new("TextLabel")
    reachLabel.Size = UDim2.new(1, 0, 0.25, 0)
    reachLabel.Position = UDim2.new(0, 0, 0.27, 0)
    reachLabel.BackgroundTransparency = 1
    reachLabel.Text = "Reach: " .. CONFIG.reach
    reachLabel.TextScaled = true
    reachLabel.Font = Enum.Font.SourceSans
    reachLabel.TextColor3 = Color3.new(1, 1, 1)
    reachLabel.Parent = frame

    -- BUTTONS

    local minus = Instance.new("TextButton")
    minus.Size = UDim2.new(0.4, 0, 0.3, 0)
    minus.Position = UDim2.new(0.05, 0, 0.6, 0)
    minus.Text = "-"
    minus.TextScaled = true
    minus.Font = Enum.Font.SourceSansBold
    minus.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    minus.TextColor3 = Color3.new(1, 1, 1)
    minus.Parent = frame

    local plus = Instance.new("TextButton")
    plus.Size = UDim2.new(0.4, 0, 0.3, 0)
    plus.Position = UDim2.new(0.55, 0, 0.6, 0)
    plus.Text = "+"
    plus.TextScaled = true
    plus.Font = Enum.Font.SourceSansBold
    plus.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    plus.TextColor3 = Color3.new(1, 1, 1)
    plus.Parent = frame

    minus.MouseButton1Click:Connect(function()
        CONFIG.reach = math.max(1, CONFIG.reach - 1)
        reachLabel.Text = "Reach: " .. CONFIG.reach
    end)

    plus.MouseButton1Click:Connect(function()
        CONFIG.reach += 1
        reachLabel.Text = "Reach: " .. CONFIG.reach
    end)
end

-- AUTO TOUCH

local function processTouch()
    local char = player.Character
    if not char then return end

    for _, part in ipairs(getCharacterParts(char)) do
        for _, ball in ipairs(balls) do
            if ball and ball.Parent then
                if (ball.Position - part.Position).Magnitude <= CONFIG.reach then
                    firetouchinterest(ball, part, 0)
                    firetouchinterest(ball, part, 1)
                end
            end
        end
    end
end

-- LOOPS

RunService.RenderStepped:Connect(function()
    updateReachSphere()
    if CONFIG.autoSecondTouch then
        processTouch()
    end
end)

task.spawn(function()
    while true do
        refreshBalls(false)
        task.wait(CONFIG.scanCooldown)
    end
end)

-- START

buildGUI()
refreshBalls(true)
notify("pedrinjr hub ONLINE", 3)
print("pedrinjr hub EXECUTADO COM SUCESSO")
