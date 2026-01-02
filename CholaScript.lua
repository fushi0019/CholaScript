-- ================= CONFIG =================
_G.HorstManager = true
_G.GUI = true

_G.Configs = {
    ["Kaitun"] = {
        ["Arcane Pickaxe"] = true,
        ["Magma Pickaxe"] = false,
        ["Demonic Pickaxe"] = true,
    },

    ["Change_Account_Setting"] = {
        ["Enable"] = true,
        ["Gold"] = 100000,

        ["Pickaxes"] = {
            ["Arcane Pickaxe"] = true,
            ["Magma Pickaxe"] = false,
            ["Demonic Pickaxe"] = true,
            ["Frost Pickaxe"] = false,
            ["Prismatic Pickaxe"] = false,
        }
    },

    ["Progress"] = {
        ["GameStatus"] = "Farming Kaitun",
        ["GoldCollected"] = 152340,
        ["PickaxeObtained"] = {
            ["Arcane Pickaxe"] = true,
            ["Demonic Pickaxe"] = true,
            ["Magma Pickaxe"] = false,
        },
        ["LastUpdate"] = os.date("%H:%M:%S")
    }
}

-- ================= UI =================
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "ProgressUI"
gui.Parent = player:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Parent = gui
label.Size = UDim2.new(0, 420, 0, 220)
label.Position = UDim2.new(0, 20, 0, 100)
label.BackgroundTransparency = 0.2
label.TextWrapped = true
label.TextScaled = true
label.Font = Enum.Font.SourceSansBold
label.TextColor3 = Color3.fromRGB(255,255,255)

-- ================= UPDATE UI =================
local function updateUI()
    local p = _G.Configs.Progress
    label.Text =
        "📊 PROGRESS GAME\n\n" ..
        "Status: " .. p.GameStatus .. "\n" ..
        "Gold: " .. p.GoldCollected .. "\n\n" ..
        "Pickaxe Didapat:\n" ..
        (p.PickaxeObtained["Arcane Pickaxe"] and "✔ Arcane Pickaxe\n" or "") ..
        (p.PickaxeObtained["Demonic Pickaxe"] and "✔ Demonic Pickaxe\n" or "") ..
        (not p.PickaxeObtained["Magma Pickaxe"] and "✖ Magma Pickaxe\n" or "") ..
        "\nUpdate: " .. p.LastUpdate
end

updateUI()
