--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Toolkit = ReplicatedStorage:WaitForChild("RobloxDeveloperToolkit")

local Cleanup = require(Toolkit.Cleanup)
local PlayerSort = require(Toolkit.PlayerSort)
local ViewportScale = require(Toolkit.ViewportScale)

local cleaner = Cleanup.new()
local temporaryPart = Instance.new("Part")
temporaryPart.Name = "ToolkitExampleTemporaryPart"
temporaryPart.Parent = workspace
cleaner:Add(temporaryPart)

local sortedPlayers = PlayerSort.Sort(game:GetService("Players"):GetPlayers())
print("Players sorted:", #sortedPlayers)

local scale = ViewportScale.Calculate(Vector2.new(1280, 720), Vector2.new(1920, 1080))
print("Suggested UI scale:", scale)

cleaner:Destroy()
