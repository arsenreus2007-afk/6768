local Player = game:GetService("Players").LocalPlayer
local Mouse = Player:GetMouse()

local Flying = false
local Speed = 50
local BV, BG

local function StartFly()
    local Character = Player.Character
    if not Character or not Character:FindFirstChild("HumanoidRootPart") then return end
    
    Flying = true
    local Root = Character.HumanoidRootPart
    
    BG = Instance.new("BodyGyro", Root)
    BG.P = 9e4
    BG.maxTorque = Vector3.new(9e5, 9e5, 9e5)
    BG.cframe = Root.CFrame
    
    BV = Instance.new("BodyVelocity", Root)
    BV.velocity = Vector3.new(0, 0.1, 0)
    BV.maxForce = Vector3.new(9e5, 9e5, 9e5)
    
    task.spawn(function()
        while Flying and task.wait() do
            if Character:FindFirstChild("Humanoid") then
                Character.Humanoid.PlatformStand = true
            end
            
            local Camera = workspace.CurrentCamera
            local MoveDirection = Vector3.new(0,0,0)
            
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                MoveDirection = MoveDirection + Camera.CFrame.LookVector
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                MoveDirection = MoveDirection - Camera.CFrame.LookVector
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
                MoveDirection = MoveDirection - Camera.CFrame.RightVector
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
                MoveDirection = MoveDirection + Camera.CFrame.RightVector
            end
            
            BG.cframe = Camera.CFrame
            BV.velocity = MoveDirection * Speed
        end
    end)
end

local function StopFly()
    Flying = false
    if BG then BG:Destroy() end
    if BV then BV:Destroy() end
    if Player.Character and Player.Character:FindFirstChild("Humanoid") then
        Player.Character.Humanoid.PlatformStand = false
    end
end

Mouse.KeyDown:Connect(function(Key)
    if Key:lower() == "e" then
        if Flying then StopFly() else StartFly() end
    end
end)
