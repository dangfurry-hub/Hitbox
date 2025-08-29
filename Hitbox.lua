--// Hitbox Enlarger (không đổi tên nhân vật)
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Tùy chỉnh kích thước hitbox
local HITBOX_SIZE = Vector3.new(8,8,8) -- mặc định 8x8x8

local HITBOX_NAME = "ExtraHitbox"

-- Hàm tạo hitbox
local function addHitbox(char)
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if not hrp then return end

    -- Xóa hitbox cũ nếu có
    local old = char:FindFirstChild(HITBOX_NAME)
    if old then old:Destroy() end

    -- Tạo part vô hình làm hitbox
    local box = Instance.new("Part")
    box.Name = HITBOX_NAME
    box.Size = HITBOX_SIZE
    box.Transparency = 1
    box.CanCollide = false
    box.Anchored = false
    box.Massless = true
    box.CanTouch = true
    box.CanQuery = false
    box.Parent = char

    -- Weld dính vào HumanoidRootPart
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = box
    weld.Part1 = hrp
    weld.Parent = box

    -- Căn cho trùng vị trí với hrp
    box.CFrame = hrp.CFrame
end

-- Khi nhân vật spawn lại -> tự thêm hitbox
player.CharacterAdded:Connect(function(char)
    char:WaitForChild("HumanoidRootPart")
    addHitbox(char)
end)

-- Nếu đang có nhân vật thì thêm ngay
if player.Character then
    addHitbox(player.Character)
end
