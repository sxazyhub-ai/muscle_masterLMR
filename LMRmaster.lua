-- Script desofuscated By Sherys Cherrys Your Assistan Personal Evelyn

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

if not game:IsLoaded() then
    repeat task.wait() until game:IsLoaded()
end

local LocalPlayer = Players.LocalPlayer
local RemotesEvent = ReplicatedStorage:WaitForChild("RemotesEvent")
local MachineActiveEvent = RemotesEvent:WaitForChild("MachineActiveEvent")
local MachineActiveFunction = RemotesEvent:WaitForChild("MachineActiveFunction")
local RebirthEvent = RemotesEvent:WaitForChild("RebirthEvent")

local MachinesFolder = workspace:WaitForChild("MachinesFolder")
local targetMachine = nil

for _, machine in ipairs(MachinesFolder:GetChildren()) do
    if machine.Name:find("LMR MASTER") then
        targetMachine = machine
        break
    end
end

local function teleportToMachine()
    if not targetMachine then return end
    local character = LocalPlayer.Character
    if not character then return end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    pcall(function()
        local pivot = targetMachine:GetPivot()
        hrp.CFrame = CFrame.new(pivot.Position + Vector3.new(0, 3, 0))
    end)
end

local function activateMachine()
    pcall(function()
        MachineActiveEvent:FireServer()
    end)
end

local function doRebirth()
    pcall(function()
        RebirthEvent:FireServer()
    end)
end

local autoTrainEnabled   = false
local autoRebirthEnabled = false

local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/memejames/elerium-v2-ui-library/main/Library"
))()

local window = Library:AddWindow("IND HUB | MUSCLE MASTER", {
    main_color = Color3.fromRGB(0, 0, 0),
    min_size   = Vector2.new(415, 250),
    can_resize = false,
})

local mainTab = window:AddTab("Main")

mainTab:AddSwitch("Auto Train", function(state)
    autoTrainEnabled = state
end)

mainTab:AddSwitch("Auto Rebirth", function(state)
    autoRebirthEnabled = state
end)

mainTab:AddLabel("Check other tab before using")

local infoTab = window:AddTab("Info")
infoTab:AddLabel("Credit :- MR_GAMING1141")
infoTab:AddLabel(" ")
infoTab:AddLabel("CAUTION :- Don't use other scripts along with it, may cause disconnect.")
infoTab:AddLabel("Sometimes may disconnect and overheat.")
infoTab:AddLabel("Don't use for long time on low-end devices.")
infoTab:AddLabel("(Low End = 4GB RAM)")
infoTab:AddLabel("Prefer to use in a Private server.")

local featuresTab = window:AddTab("Features")
featuresTab:AddLabel("Train and rebirth of this script is faster than other scripts.")
featuresTab:AddLabel("Auto teleport to Muscle Emperor pull-up machine.")

task.spawn(function()
    while true do
        task.wait(0.01)
        if autoTrainEnabled then
            teleportToMachine()
            activateMachine()
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if autoRebirthEnabled then
        pcall(doRebirth)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.2)
        if autoTrainEnabled or autoRebirthEnabled then
            if autoTrainEnabled then
                teleportToMachine()
                task.wait(0.3)
                activateMachine()
            end
            if autoRebirthEnabled then
                doRebirth()
            end
        end
    end
end)
