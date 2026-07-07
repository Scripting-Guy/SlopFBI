getgenv().autoFarm = false
getgenv().autoRebirth = false
getgenv().autoEvolve = false
getgenv().autoWin = false

local library = loadstring(game:HttpGet(('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wall%20v3')))()

local w = library:CreateWindow("+1 Speed Evolve")

local b = w:CreateFolder("Farming")

local c = w:CreateFolder("Evolving")

local d = w:CreateFolder("Worlds")

local e = w:CreateFolder("Misc")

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

e:DestroyGui()

-- Autowalk
function doWalk()
    spawn(function()
        while getgenv().autoFarm do
            local Event = game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.AddSpeedRemoteEvent
            Event:FireServer()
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
                rootPart.CFrame = CFrame.new(7981, 203, 480)
            elseif currentPlaceId == 107654875426558 then
                rootPart.CFrame = CFrame.new(11910.2919921875, 186.40879821777344, 971.6669921875)
            elseif currentPlaceId == 140544451091543 then
                print("World 3")
            end
            task.wait(3)
        end
    end)
end

-- AutoRebirth
function doRebirth()
    spawn(function()
        while getgenv().autoRebirth do
            local Event = game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.RebirthRemoteEvent
            Event:FireServer()
            task.wait(5)
        end
    end)    
end

-- AutoEvolve
function doEvolve()
    spawn(function()
        while getgenv().autoEvolve do
            local Event = game:GetService("ReplicatedStorage").Modules.Shared.RemoteEventService.EvolutionRemoteEvent
            Event:FireServer({Action = "Evolve"})
            task.wait(5)
        end
    end)    
end

--[[
if queue_on_teleport then
    queue_on_teleport('loadstring(game:HttpGet("https://raw.githubusercontent.com/IcantAffordSynapse/BrainrotPolice/refs/heads/main/src/init.lua"))()')
end
]]