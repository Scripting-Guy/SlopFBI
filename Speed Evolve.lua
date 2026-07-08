getgenv().autoFarm = false
getgenv().autoRebirth = false
getgenv().autoEvolve = false
getgenv().autoWin = false

local library = loadstring(game:HttpGet(('https://raw.githubusercontent.com/Scripting-Guy/UI-backup/refs/heads/main/wall%20v3')))()

local w = library:CreateWindow("+1 Speed Evolve")

local b = w:CreateFolder("Farming")

local c = w:CreateFolder("Evolving")

local d = w:CreateFolder("Worlds")

b:Toggle("Auto Walk",function(bool)
    getgenv().autoFarm = bool
    if bool then
        doWalk();
    end
end)

b:Toggle("Auto Win",function(bool)
    getgenv().autoWin = bool
    if bool then
        doWin();
    end
end)

c:Toggle("Auto Evolve",function(bool)
    getgenv().autoEvolve = bool
    if bool then
        doEvolve();
    end
end)

c:Toggle("Auto Rebirth",function(bool)
    getgenv().autoRebirth = bool
    if bool then
        doRebirth();
    end
end)

d:Button("World 1",function()
    game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.WorldsRemoteEvent:FireServer('World 1')
end)

d:Button("World 2",function()
    game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.WorldsRemoteEvent:FireServer('World 2')
end)

d:Button("World 3",function()
    game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.WorldsRemoteEvent:FireServer('World 3')
end)

-- Autowalk
function doWalk()
    spawn(function()
        while getgenv().autoFarm do
            game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.AddSpeedRemoteEvent:FireServer()
            task.wait()
        end
    end)
end

-- Tp
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local currentPlaceId = game.PlaceId

function doWin()
    spawn(function()
        while getgenv().autoWin do
            local character = player.Character or player.CharacterAdded:Wait()
            local rootPart = character:WaitForChild("HumanoidRootPart")
            if currentPlaceId == 83569851223739 then
                rootPart.CFrame = CFrame.new(7981, 213, 480)
            elseif currentPlaceId == 107654875426558 then
                rootPart.CFrame = CFrame.new(11910.2919921875, 186.40879821777344, 971.6669921875)
            elseif currentPlaceId == 140544451091543 then
                rootPart.CFrame = CFrame.new(15790.2919921875, -52.08287811279297, -62.8326416015625)
            end
            task.wait(3)
        end
    end)
end

-- AutoRebirth
function doRebirth()
    spawn(function()
        while getgenv().autoRebirth do
            game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.RebirthRemoteEvent:FireServer()
            task.wait(5)
        end
    end)
end

-- AutoEvolve
function doEvolve()
    spawn(function()
        while getgenv().autoEvolve do
            game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.EvolutionRemoteEvent:FireServer({Action = "Evolve"})
            task.wait(5)
        end
    end)
end

-- Anti-afk
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer

if getconnections then
    for _, connection in ipairs(getconnections(player.Idled)) do
        if connection.Disable then
            connection:Disable()
        elseif connection.Disconnect then
            connection:Disconnect()
        end
    end
else
    player.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end

-- Reload the script when you change worlds
if queue_on_teleport then
    task.wait(2)
    queue_on_teleport('loadstring(game:HttpGet("https://raw.githubusercontent.com/Scripting-Guy/SlopFBI/refs/heads/main/Speed%20Evolve.lua"))()')
end

-- Removes the gameplay paused notification
game:GetService("GuiService"):SetGameplayPausedNotificationEnabled(false)
