local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("TSUNAMI V18 - SEM COMENTARIOS", "Midnight")

local FlyStatus, FlySpeed = false, 60
local SuperGodMode, NoclipStatus, InfiniteJump = false, false, false
local SpeedEnabled, WalkSpeedValue = false, 16
local JumpEnabled, JumpPowerValue = false, 50
local AutoClicker = false
local AimbotEnabled, AimPart, AimFOV = false, "Head", 150 
local Smoothness, TeamCheck = 0.15, true
local lp = game.Players.LocalPlayer

local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness, FOVCircle.NumSides, FOVCircle.Radius = 1, 60, AimFOV
FOVCircle.Filled, FOVCircle.Visible, FOVCircle.Color = false, false, Color3.fromRGB(0, 255, 255)

spawn(function()
    while task.wait() do
        if AutoClicker then
            pcall(function()
                local char = lp.Character
                local tool = char and char:FindFirstChildOfClass("Tool")
                if tool then
                    tool:Activate()
                    local handle = tool:FindFirstChild("Handle")
                    if handle then
                        firetouchinterest(handle, handle, 0)
                        firetouchinterest(handle, handle, 1)
                    end
                end
            end)
        end
    end
end)

local function ActivateExtremeGod()
    if lp.Character then lp.Character:BreakJoints() end
    lp.CharacterAdded:Wait() 
    wait(0.5)
    local char = lp.Character
    local hum = char:WaitForChild("Humanoid")
    local newHum = hum:Clone()
    newHum.Parent = char
    newHum.Name = "Humanoid"
    hum:Destroy()
    workspace.CurrentCamera.CameraSubject = char
    newHum.MaxHealth = 9e9
    newHum.Health = 9e9
    newHum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    
    game:GetService("RunService").Stepped:Connect(function()
        if NoclipStatus then
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and (v.Name:lower():find("laser") or v.Name:lower():find("kill")) then
                    v.CanTouch = false
                end
            end
        end
    end)
end

game:GetService("RunService").Stepped:Connect(function()
    pcall(function()
        local char = lp.Character
        if char then
            if NoclipStatus then
                for _, v in pairs(char:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                if SpeedEnabled then hum.WalkSpeed = WalkSpeedValue end
                if JumpEnabled then hum.JumpPower = JumpPowerValue hum.UseJumpPower = true end
            end
        end
    end)
end)

game:GetService("RunService").RenderStepped:Connect(function()
    local cam = workspace.CurrentCamera
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    FOVCircle.Visible, FOVCircle.Radius, FOVCircle.Position = AimbotEnabled, AimFOV, center
    if AimbotEnabled then
        local target, dist = nil, AimFOV
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= lp and v.Character and v.Character:FindFirstChild(AimPart) then
                if not TeamCheck or v.Team ~= lp.Team then
                    local p = v.Character[AimPart]
                    local screenPoint, onScreen = cam:WorldToScreenPoint(p.Position)
                    if onScreen then
                        local mag = (Vector2.new(screenPoint.X, screenPoint.Y) - center).Magnitude
                        if mag < dist then target = p dist = mag end
                    end
                end
            end
        end
        if target then cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, target.Position), Smoothness) end
    end
end)

game:GetService("UserInputService").JumpRequest:Connect(function()
    if InfiniteJump then lp.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end
end)

local TabInv = Window:NewTab("God & Invasao")
TabInv:NewButton("ATIVAR GOD MODE (RESET)", "Mata e volta imortal", function() ActivateExtremeGod() end)
TabInv:NewToggle("NOCLIP POTENTE", "Invadir bases e lasers", function(state) NoclipStatus = state end)

local TabAim = Window:NewTab("Combate")
TabAim:NewToggle("AUTO CLICKER", "Ataca rapido sozinho", function(state) AutoClicker = state end)
TabAim:NewToggle("Ativar Aimbot", "Mira no centro", function(state) AimbotEnabled = state end)
TabAim:NewSlider("FOV da Mira", "Area", 800, 10, function(s) AimFOV = s end)

local TabMov = Window:NewTab("Movimento")
TabMov:NewToggle("Ativar Speed", "Velocidade", function(state) SpeedEnabled = state end)
TabMov:NewSlider("Velocidade", "Ajuste", 500, 16, function(s) WalkSpeedValue = s end)
TabMov:NewToggle("Pulo Infinito", "Fly Jump", function(state) InfiniteJump = state end)

local TabEx = Window:NewTab("Otimizacao")
TabEx:NewButton("FullBright", "Luz Total", function() game:GetService("Lighting").Brightness = 2 end)
TabEx:NewButton("FPS Boost", "Tirar Lag", function()
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
        if v:IsA("Decal") then v:Destroy() end
    end
end)
