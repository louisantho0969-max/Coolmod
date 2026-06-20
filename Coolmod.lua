-- Delta Roblox Script : Fly + Noclip + Invisible + Infinite Jump
-- Appuie sur F pour toggler Fly, N pour Noclip, I pour Invisible, J pour Infinite Jump

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")

local flying = false
local noclipping = false
local invisible = false
local infJump = false

local flySpeed = 50
local bv, bg

-- Services
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Fonction Fly
local function startFly()
    if flying then return end
    flying = true
    
    bv = Instance.new("BodyVelocity")
    bg = Instance.new("BodyGyro")
    
    bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    bg.P = 12500
    
    bv.Parent = root
    bg.Parent = root
    
    spawn(function()
        while flying and character and root do
            local cam = workspace.CurrentCamera
            local moveDir = Vector3.new(0,0,0)
            
            if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir - Vector3.new(0,1,0) end
            
            if moveDir.Magnitude > 0 then
                moveDir = moveDir.Unit * flySpeed
            end
            
            bv.Velocity = moveDir
            bg.CFrame = cam.CFrame
            RunService.RenderStepped:Wait()
        end
    end)
end

local function stopFly()
    flying = false
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
end

-- Noclip
local function toggleNoclip()
    noclipping = not noclipping
    if noclipping then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    else
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

-- Invisible
local function toggleInvisible()
    invisible = not invisible
    if character then
        for _, v in pairs(character:GetDescendants()) do
            if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
                v.Transparency = invisible and 1 or 0
            elseif v:IsA("Decal") then
                v.Transparency = invisible and 1 or 0
            end
        end
    end
end

-- Infinite Jump
local function toggleInfJump()
    infJump = not infJump
    if infJump then
        humanoid.JumpPower = 50
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end

-- Connexions
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    
    if input.KeyCode == Enum.KeyCode.F then
        if flying then stopFly() else startFly() end
    elseif input.KeyCode == Enum.KeyCode.N then
        toggleNoclip()
    elseif input.KeyCode == Enum.KeyCode.I then
        toggleInvisible()
    elseif input.KeyCode == Enum.KeyCode.J then
        toggleInfJump()
    end
end)

-- Anti-fall + refresh character
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = newChar:WaitForChild("Humanoid")
    root = newChar:WaitForChild("HumanoidRootPart")
end)

print("✅ Script chargé !")
print("Touches :")
print("   F = Fly (toggle)")
print("   N = Noclip")
print("   I = Invisible")
print("   J = Infinite Jump")
