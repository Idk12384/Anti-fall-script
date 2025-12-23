local plr = game.Players.LocalPlayer
local chr = plr.Character or plr.CharacterAdded:Wait()
local hrp = chr:WaitForChild("HumanoidRootPart")
local oldPos = hrp.CFrame

local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude

while true do
    local currentCharacters = {}
    for _, v in pairs(game.Players:GetPlayers()) do
        if v.Character then table.insert(currentCharacters, v.Character) end
    end
    params.FilterDescendantsInstances = currentCharacters

    local ray = workspace:Raycast(hrp.Position, Vector3.new(0, -50, 0), params)

    if ray then
        oldPos = CFrame.new(ray.Position + Vector3.new(0, 3, 0))
    else
        if hrp.Position.Y < -20 then 
            hrp.AssemblyLinearVelocity = Vector3.zero -- Stop momentum
            hrp.CFrame = oldPos
        end
    end
end
