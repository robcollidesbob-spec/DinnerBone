
-- DINNERBONE EFFECT
-- LocalScript inside StarterPlayerScripts

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function flipCharacter(character)
    local humanoid = character:WaitForChild("Humanoid")
    local root = character:WaitForChild("HumanoidRootPart")

    humanoid.HipHeight = 0

    local attachment = Instance.new("Attachment")
    attachment.Name = "DinnerboneAttachment"
    attachment.Parent = root

    local align = Instance.new("AlignOrientation")
    align.Name = "DinnerboneRotation"
    align.Mode = Enum.OrientationAlignmentMode.OneAttachment
    align.Attachment0 = attachment
    align.RigidityEnabled = true
    align.CFrame = CFrame.Angles(0, 0, math.pi)
    align.Parent = root
end

if player.Character then
    flipCharacter(player.Character)
end

player.CharacterAdded:Connect(flipCharacter)
