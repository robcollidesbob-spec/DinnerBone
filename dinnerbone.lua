
-- DINNERBONE WALKING EFFECT

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function applyDinnerbone(character)
    local humanoid = character:WaitForChild("Humanoid")
    local root = character:WaitForChild("HumanoidRootPart")

    local attachment = Instance.new("Attachment")
    attachment.Name = "DinnerboneAttachment"
    attachment.Parent = root

    local align = Instance.new("AlignOrientation")
    align.Name = "DinnerboneRotation"
    align.Mode = Enum.OrientationAlignmentMode.OneAttachment
    align.Attachment0 = attachment
    align.RigidityEnabled = false
    align.Responsiveness = 15
    align.MaxTorque = 100000
    align.CFrame = CFrame.Angles(math.pi, 0, 0)
    align.Parent = root
end

if player.Character then
    applyDinnerbone(player.Character)
end

player.CharacterAdded:Connect(applyDinnerbone)
