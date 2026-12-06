-- Script Path: game:GetService("Players").ConnectEyes.PlayerScripts.Client.Frozen
-- Took 0.59s to decompile.

local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("Lighting")
local v_u_6 = game:GetService("ContextActionService")
local v_u_7 = game:GetService("ProximityPromptService")
local v_u_8 = game:GetService("UserInputService")
local v_u_9 = require(v_u_2.Shared.Config)
local v_u_10 = require(v_u_2.Shared.Format)
local v_u_11 = require(v_u_2:WaitForChild("Sfx"))
local v_u_12 = require(v_u_2:WaitForChild("UIMotion"))
local v_u_13 = require(script.Parent.Net)
local v_u_14 = require(script.Parent.Style)
local v_u_15 = require(script.Parent.UI)
local v_u_16 = require(script.Parent.Widgets)
local v_u_17 = require(script.Parent.Pens)
local v_u_18 = require(script.Parent.Ride)
local v_u_19 = require(script.Parent.DayNight)
local v_u_20 = require(script.Parent.Events)
require(script.Parent.Cast)
local v_u_21 = require(script.Parent.Input)
local v_u_22 = v1.LocalPlayer
local v23 = {}
local v_u_24 = v_u_9.Frozen
local v_u_25 = Color3.new(1, 1, 1)
local function v_u_29(p26, p27, p28) -- name: rgb
    return Color3.fromRGB(p26, p27, p28)
end
local v_u_30 = { Color3.fromRGB(240, 252, 255), v_u_29(130, 205, 255) }
local v_u_31 = { Color3.fromRGB(255, 238, 140), v_u_29(255, 170, 30) }
local v_u_32 = Color3.fromRGB(10, 26, 54)
local v_u_33 = Color3.fromRGB(22, 52, 98)
local v_u_34 = Color3.fromRGB(150, 222, 255)
local v_u_35 = Color3.fromRGB(218, 64, 52)
local v_u_36 = {
    ["Coins"] = 0,
    ["Drill"] = 1,
    ["Bag"] = nil,
    ["Got"] = nil,
    ["Relics"] = nil,
    ["Placed"] = nil,
    ["Open"] = false,
    ["Nets"] = 0,
    ["Bag"] = {
        ["Value"] = 0
    },
    ["Got"] = {},
    ["Relics"] = {},
    ["Placed"] = {}
}
local v_u_37 = false
local v_u_38 = nil
local v_u_39 = false
local v_u_40 = false
local v_u_41 = 0
local v_u_42 = {}
local v_u_43 = {}
local function v_u_47() -- name: body
    -- upvalues: (copy) v_u_22
    local v44 = v_u_22.Character
    local v45
    if v44 then
        v45 = v44:FindFirstChildOfClass("Humanoid")
    else
        v45 = v44
    end
    local v46
    if v44 then
        v46 = v44:FindFirstChild("HumanoidRootPart")
    else
        v46 = v44
    end
    if v45 and (v46 and v45.Health > 0) then
        return v44, v45, v46
    else
        return nil
    end
end
local function v_u_50() -- name: bagCount
    -- upvalues: (copy) v_u_24, (ref) v_u_36
    local v48 = 0
    for _, v49 in ipairs(v_u_24.Fish) do
        v48 = v48 + (v_u_36.Bag and v_u_36.Bag[v49.Id] or 0)
    end
    return v48
end
local v_u_51 = {
    ["Intensity"] = 0.12,
    ["Threshold"] = 2.2
}
local v_u_52 = {
    ["Brightness"] = 1.2,
    ["ExposureCompensation"] = -0.6,
    ["Ambient"] = nil,
    ["OutdoorAmbient"] = nil,
    ["ColorShift_Top"] = nil,
    ["Ambient"] = Color3.fromRGB(80, 100, 145),
    ["OutdoorAmbient"] = Color3.fromRGB(100, 125, 175),
    ["ColorShift_Top"] = Color3.fromRGB(175, 215, 255)
}
local v_u_53 = {
    ["Density"] = 0.1,
    ["Offset"] = 0.1,
    ["Color"] = nil,
    ["Decay"] = nil,
    ["Glare"] = 0,
    ["Haze"] = 0.05,
    ["Color"] = Color3.fromRGB(160, 200, 255),
    ["Decay"] = Color3.fromRGB(95, 135, 205)
}
local v_u_54 = {
    ["TintColor"] = nil,
    ["Saturation"] = 0.28,
    ["Contrast"] = 0.22,
    ["Brightness"] = -0.02,
    ["TintColor"] = Color3.fromRGB(228, 242, 255)
}
local v_u_55 = {}
local function v_u_70() -- name: lookOn
    -- upvalues: (copy) v_u_55, (copy) v_u_19, (copy) v_u_20, (copy) v_u_52, (copy) v_u_5, (copy) v_u_53, (copy) v_u_54, (copy) v_u_51
    if not v_u_55.on then
        v_u_55.on = true
        v_u_19.paused = true
        v_u_20.hushed = true
        local v56 = v_u_55
        local v57 = v_u_55
        v_u_55.light = {}
        v56.air = {}
        v57.grade = {}
        for v58, v59 in pairs(v_u_52) do
            v_u_55.light[v58] = v_u_5[v58]
            v_u_5[v58] = v59
        end
        local v60 = v_u_5:FindFirstChildOfClass("Atmosphere")
        if v60 then
            v_u_55.atm = v60
            for v61, v62 in pairs(v_u_53) do
                v_u_55.air[v61] = v60[v61]
                v60[v61] = v62
            end
        end
        local v63 = v_u_5:FindFirstChild("ColorGrade")
        if v63 and v63:IsA("ColorCorrectionEffect") then
            v_u_55.gradeFx = v63
            for v64, v65 in pairs(v_u_54) do
                v_u_55.grade[v64] = v63[v64]
                v63[v64] = v65
            end
        end
        local v66 = v_u_5:FindFirstChildOfClass("BloomEffect")
        if v66 then
            local v67 = v_u_55
            v_u_55.bloomFx = v66
            v67.bloom = {}
            for v68, v69 in pairs(v_u_51) do
                v_u_55.bloom[v68] = v66[v68]
                v66[v68] = v69
            end
        end
    end
end
local function v_u_85() -- name: lookOff
    -- upvalues: (copy) v_u_55, (copy) v_u_5, (copy) v_u_19, (copy) v_u_20
    if v_u_55.on then
        v_u_55.on = false
        for v71, v72 in pairs(v_u_55.light or {}) do
            v_u_5[v71] = v72
        end
        if v_u_55.atm then
            for v73, v74 in pairs(v_u_55.air or {}) do
                v_u_55.atm[v73] = v74
            end
        end
        if v_u_55.gradeFx then
            for v75, v76 in pairs(v_u_55.grade or {}) do
                v_u_55.gradeFx[v75] = v76
            end
        end
        if v_u_55.bloomFx then
            for v77, v78 in pairs(v_u_55.bloom or {}) do
                v_u_55.bloomFx[v77] = v78
            end
        end
        local v79 = v_u_55
        local v80 = v_u_55
        local v81 = v_u_55
        local v82 = v_u_55
        local v83 = v_u_55
        local v84 = v_u_55
        v_u_55.light = nil
        v79.air = nil
        v80.grade = nil
        v81.atm = nil
        v82.gradeFx = nil
        v83.bloomFx = nil
        v84.bloom = nil
        v_u_19.paused = false
        v_u_20.hushed = false
        v_u_19.refresh()
    end
end
local v_u_86 = {
    ["rows"] = {},
    ["signs"] = {}
}
local function v_u_98(p87) -- name: hushHud
    -- upvalues: (copy) v_u_86, (copy) v_u_22
    if p87 then
        local v88 = v_u_22:FindFirstChild("PlayerGui")
        if v88 then
            v88 = v88:FindFirstChild("HUD")
        end
        if v88 then
            v88 = v88:FindFirstChild("Hud")
        end
        if v88 then
            local v89 = v88:FindFirstChild("Left")
            if v89 then
                v89 = v89:FindFirstChild("Misc")
            end
            if v89 then
                v89 = v89:FindFirstChild("DisplaysBottom")
            end
            local v90 = v88:FindFirstChild("Top")
            local v91 = ipairs
            local v92 = {}
            local v93
            if v89 then
                v93 = v89:FindFirstChild("Power") or false
            else
                v93 = false
            end
            local v94
            if v89 then
                v94 = v89:FindFirstChild("Cash") or false
            else
                v94 = false
            end
            __set_list(v92, 1, {v93, v94, v89 and v89:FindFirstChild("LegendCoins") or false, v90 and v90:FindFirstChild("Boosts") or false})
            for _, v95 in v91(v92) do
                if not (v95 and v95:IsA("GuiObject")) then
                    continue
                end
                if v_u_86.rows[v95] == nil then
                    v_u_86.rows[v95] = v95.Visible
                end
                if not v95.Visible then
                    continue
                end
                v95.Visible = false
            end
        end
    else
        for v96, v97 in pairs(v_u_86.rows) do
            if not v96.Parent then
                continue
            end
            v96.Visible = v97
        end
        v_u_86.rows = {}
        return
    end
end
local function v_u_103(p99) -- name: hushSign
    -- upvalues: (copy) v_u_86, (ref) v_u_38, (copy) v_u_24
    if p99:IsA("BillboardGui") and (p99.AlwaysOnTop and (v_u_86.signs[p99] == nil and not (v_u_38 and p99:IsDescendantOf(v_u_38)))) then
        local v100 = p99.Adornee or p99.Parent
        local v101 = nil
        if v100 and v100:IsA("BasePart") then
            v101 = v100.Position
        elseif v100 and v100:IsA("Attachment") then
            v101 = v100.WorldPosition
        elseif v100 and v100:IsA("PVInstance") then
            v101 = v100:GetPivot().Position
        end
        local v102 = v101 and (v101 - v_u_24.Center).Magnitude or 0
        if v102 > 600 and p99.MaxDistance > v102 - 120 then
            v_u_86.signs[p99] = p99.MaxDistance
            p99.MaxDistance = 1
        end
    end
end
local function v_u_112(p104) -- name: hushSigns
    -- upvalues: (copy) v_u_86, (copy) v_u_22, (ref) v_u_37, (copy) v_u_103
    if p104 then
        local v105 = workspace:GetDescendants()
        local v106 = v_u_22:FindFirstChild("PlayerGui")
        if v106 then
            for _, v107 in ipairs(v106:GetDescendants()) do
                table.insert(v105, v107)
            end
        end
        for v108, v109 in ipairs(v105) do
            if not v_u_37 then
                return
            end
            v_u_103(v109)
            if v108 % 4000 ~= 0 then
                continue
            end
            task.wait()
        end
    else
        for v110, v111 in pairs(v_u_86.signs) do
            if not v110.Parent or v110.MaxDistance ~= 1 then
                continue
            end
            v110.MaxDistance = v111
        end
        v_u_86.signs = {}
    end
end
local v_u_113 = nil
local v_u_114 = 0
local function v_u_123(p115, p116, p117, p118) -- name: snowflake
    -- upvalues: (copy) v_u_14, (copy) v_u_32, (copy) v_u_25
    local v119 = Instance.new("Frame")
    v119.Name = "Snowflake"
    v119.BackgroundTransparency = 1
    v119.AnchorPoint = Vector2.new(0.5, 0.5)
    v119.Position = UDim2.fromScale(0.5, 0.5)
    v119.Size = UDim2.fromScale(p116, p116)
    v119.ZIndex = p118 or 3
    Instance.new("UIAspectRatioConstraint").Parent = v119
    v119.Parent = p115
    for v120 = 0, 2 do
        local v121 = Instance.new("Frame")
        v121.BorderSizePixel = 0
        v121.AnchorPoint = Vector2.new(0.5, 0.5)
        v121.Position = UDim2.fromScale(0.5, 0.5)
        v121.Size = UDim2.fromScale(1, 0.16)
        v121.Rotation = v120 * 60 + 90
        v121.BackgroundColor3 = p117
        v121.ZIndex = v119.ZIndex
        v_u_14.stroke(v121, 1.5, v_u_32, true).LineJoinMode = Enum.LineJoinMode.Miter
        v121.Parent = v119
    end
    local v122 = Instance.new("Frame")
    v122.BorderSizePixel = 0
    v122.AnchorPoint = Vector2.new(0.5, 0.5)
    v122.Position = UDim2.fromScale(0.5, 0.5)
    v122.Size = UDim2.fromScale(0.34, 0.34)
    v122.Rotation = 45
    v122.BackgroundColor3 = v_u_25
    v122.ZIndex = v119.ZIndex + 1
    v122.Parent = v119
    return v119
end
local function v_u_129() -- name: buildRow
    -- upvalues: (copy) v_u_22, (ref) v_u_113, (copy) v_u_123, (copy) v_u_34, (copy) v_u_30
    local v124 = v_u_22:WaitForChild("PlayerGui"):WaitForChild("HUD", 20)
    if v124 then
        v124 = v124:WaitForChild("Hud", 10)
    end
    if v124 then
        v124 = v124:FindFirstChild("Left")
    end
    if v124 then
        v124 = v124:FindFirstChild("Misc")
    end
    if v124 then
        v124 = v124:FindFirstChild("DisplaysBottom")
    end
    local v125
    if v124 then
        v125 = v124:FindFirstChild("Cash")
    else
        v125 = v124
    end
    if v125 then
        v_u_113 = v125:Clone()
        v_u_113.Name = "FrostCoins"
        v_u_113.LayoutOrder = 1
        v_u_113.Visible = false
        local v126 = v_u_113:FindFirstChild("Plus")
        if v126 then
            v126.Visible = false
        end
        local v127 = v_u_113:FindFirstChild("Icon")
        if v127 and v127:IsA("ImageLabel") then
            v127.ImageTransparency = 1
            v_u_123(v127, 0.9, v_u_34, v127.ZIndex + 1)
        end
        local v128 = v_u_113:FindFirstChild("Header")
        if v128 then
            v128 = v128:FindFirstChildOfClass("UIGradient")
        end
        if v128 then
            v128.Color = ColorSequence.new(v_u_30[1], v_u_30[2])
        end
        v_u_113.Parent = v124
    end
end
local v_u_130 = 0
local function v_u_137(p131) -- name: paintRow
    -- upvalues: (ref) v_u_113, (ref) v_u_36, (ref) v_u_130, (ref) v_u_114, (copy) v_u_12, (copy) v_u_10
    local v_u_132 = v_u_113
    if v_u_132 then
        v_u_132 = v_u_113:FindFirstChild("Header")
    end
    local v133 = v_u_36.Coins or 0
    local v134 = math.floor(v133)
    if v_u_132 then
        v_u_130 = v_u_130 + 1
        local v_u_135 = v_u_130
        if p131 and v_u_114 < v134 then
            v_u_12.CountTo(v_u_132, v_u_114, v134, function(p136)
                -- upvalues: (ref) v_u_130, (copy) v_u_135, (copy) v_u_132, (ref) v_u_10
                if v_u_130 == v_u_135 then
                    return v_u_10.commas((math.floor(p136)))
                else
                    return v_u_132.Text
                end
            end, 0.5)
        elseif v_u_132.Text ~= v_u_10.commas(v134) then
            v_u_132.Text = v_u_10.commas(v134)
        end
    end
    v_u_114 = v134
end
local function v_u_143(p138, p139) -- name: frame
    local v140 = Instance.new("Frame")
    v140.BorderSizePixel = 0
    for v141, v142 in pairs(p139) do
        v140[v141] = v142
    end
    v140.Parent = p138
    return v140
end
local function v_u_158(p144) -- name: fitPanel
    -- upvalues: (copy) v_u_42
    local v145 = workspace.CurrentCamera.ViewportSize.Y
    local v146 = game:GetService("GuiService"):GetGuiInset().Y
    local v147 = v_u_42.scale and v_u_42.scale.Scale or 1
    local v148 = math.max(0.01, v147)
    if v_u_42.dock and (v_u_42.dock.Visible and (v_u_42.bag and v_u_42.gui)) then
        local v149 = v146 + 120
        local v150 = v_u_42.bag.AbsolutePosition.Y - v_u_42.gui.AbsolutePosition.Y - 6
        local v151 = math.min(v145, v150)
        v145 = math.max(v149, v151)
    end
    local v152 = p144:FindFirstChild("Fit") or Instance.new("UIScale")
    v152.Name = "Fit"
    local v153 = v145 - v146 - 12
    local v154 = p144.Size.Y.Offset * v148
    local v155 = v153 / math.max(1, v154)
    v152.Scale = math.clamp(v155, 0.5, 1)
    v152.Parent = p144
    local v156 = UDim2.new
    local v157 = (v146 + v145) / 2 / v148
    p144.Position = v156(0.5, 0, 0, (math.floor(v157)))
end
local function v_u_163(p159, p160, p161) -- name: edge
    -- upvalues: (copy) v_u_14
    local v162 = v_u_14.stroke(p159, p160, p161 or v_u_14.Edge, true)
    v162.LineJoinMode = Enum.LineJoinMode.Miter
    return v162
end
local function v_u_217() -- name: buildGui
    -- upvalues: (copy) v_u_22, (copy) v_u_42, (copy) v_u_14, (copy) v_u_30, (copy) v_u_21, (copy) v_u_8, (copy) v_u_25, (copy) v_u_24, (copy) v_u_32, (copy) v_u_2, (copy) v_u_16, (copy) v_u_34
    local v164 = Instance.new("ScreenGui")
    v164.Name = "FrozenGui"
    v164.ResetOnSpawn = false
    v164.IgnoreGuiInset = true
    v164.DisplayOrder = 14
    v164.Enabled = false
    v164.Parent = v_u_22:WaitForChild("PlayerGui")
    local v_u_165 = Instance.new("UIScale")
    v_u_165.Parent = v164
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- name: fit
        -- upvalues: (copy) v_u_165
        local v166 = workspace.CurrentCamera.ViewportSize
        local v167 = v_u_165
        local v168 = v166.X / 1280
        local v169 = v166.Y / 720
        local v170 = math.min(v168, v169)
        v167.Scale = math.clamp(v170, 0.6, 1.25)
    end)
    local v171 = workspace.CurrentCamera.ViewportSize
    local v172 = v171.X / 1280
    local v173 = v171.Y / 720
    local v174 = math.min(v172, v173)
    v_u_165.Scale = math.clamp(v174, 0.6, 1.25)
    v_u_42.gui = v164
    v_u_42.scale = v_u_165
    local v175 = {
        ["Name"] = "Dock",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.new(0.5, 0, 1, -26),
        ["Size"] = UDim2.fromOffset(470, 132)
    }
    local v176 = Instance.new("Frame")
    v176.BorderSizePixel = 0
    for v177, v178 in pairs(v175) do
        v176[v177] = v178
    end
    v176.Parent = v164
    v_u_42.dock = v176
    v_u_42.bag = v_u_14.text(v176, "", {
        ["Name"] = "Bag",
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 3,
        ["ZIndex"] = 4,
        ["Size"] = UDim2.fromOffset(470, 30),
        ["Position"] = UDim2.fromOffset(0, 0)
    })
    v_u_14.gradient(v_u_42.bag, v_u_30, 90)
    local v179, v180 = v_u_14.button(v176, "NET", v_u_14.Blue, {
        ["Name"] = "Net",
        ["Square"] = true,
        ["Size"] = nil,
        ["Position"] = nil,
        ["EdgeSize"] = 4,
        ["Size"] = UDim2.fromOffset(230, 80),
        ["Position"] = UDim2.fromOffset(120, 40)
    })
    v180.Size = UDim2.fromScale(0.74, 0.5)
    v180.Position = UDim2.fromScale(0.13, 0.08)
    local v181 = v_u_42
    v_u_42.net = v179
    v181.netLabel = v180
    v_u_42.netSub = v_u_14.text(v179, "", {
        ["Name"] = "Sub",
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 2,
        ["ZIndex"] = 5,
        ["Font"] = nil,
        ["Size"] = UDim2.fromScale(0.9, 0.28),
        ["Position"] = UDim2.fromScale(0.05, 0.62),
        ["Font"] = v_u_14.FontBold
    })
    v_u_42.netKey = v_u_14.text(v179, "F", {
        ["Name"] = "Key",
        ["AnchorPoint"] = nil,
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 2,
        ["ZIndex"] = 5,
        ["Color"] = nil,
        ["AnchorPoint"] = Vector2.new(1, 0),
        ["Size"] = UDim2.fromOffset(26, 24),
        ["Position"] = UDim2.new(1, -6, 0, 4),
        ["Color"] = Color3.fromRGB(200, 236, 255)
    })
    v_u_21.glyph(v179, Enum.KeyCode.ButtonR2)
    v_u_21.onChanged(function(p182)
        -- upvalues: (ref) v_u_42, (ref) v_u_8
        local v183 = v_u_42.netKey
        local v184 = v_u_8.KeyboardEnabled
        if v184 then
            v184 = p182 == "Mouse"
        end
        v183.Visible = v184
    end)
    local v185 = v_u_42
    local v186 = {
        ["Name"] = "Fill",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BackgroundTransparency"] = 0.15,
        ["ZIndex"] = 6,
        ["Visible"] = false,
        ["AnchorPoint"] = Vector2.new(0, 1),
        ["Position"] = UDim2.fromScale(0, 1),
        ["Size"] = UDim2.fromScale(0, 0.1),
        ["BackgroundColor3"] = v_u_25
    }
    local v187 = Instance.new("Frame")
    v187.BorderSizePixel = 0
    for v188, v189 in pairs(v186) do
        v187[v188] = v189
    end
    v187.Parent = v179
    v185.netFill = v187
    local v190, v191 = v_u_14.button(v176, "FISHER", v_u_14.Gold, {
        ["Name"] = "Auto",
        ["Square"] = true,
        ["Size"] = nil,
        ["Position"] = nil,
        ["EdgeSize"] = 3.5,
        ["Size"] = UDim2.fromOffset(118, 56),
        ["Position"] = UDim2.fromOffset(360, 52)
    })
    v190.Visible = false
    local v192 = v_u_42
    v_u_42.auto = v190
    v192.autoLabel = v191
    v_u_21.glyph(v190, Enum.KeyCode.ButtonY)
    v_u_42.float = v_u_14.text(v164, "", {
        ["Name"] = "Haul",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Stroke"] = 3,
        ["ZIndex"] = 6,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.new(0.5, 0, 1, -170),
        ["Size"] = UDim2.fromOffset(520, 36)
    })
    v_u_42.float.Visible = false
    v_u_42.hint = v_u_14.text(v164, "", {
        ["Name"] = "Hint",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Stroke"] = 3,
        ["ZIndex"] = 4,
        ["AnchorPoint"] = Vector2.new(0.5, 0),
        ["Position"] = UDim2.new(0.5, 0, 0, 84),
        ["Size"] = UDim2.fromOffset(760, 34)
    })
    v_u_14.gradient(v_u_42.hint, v_u_30, 90)
    local v193 = {
        ["Name"] = "Relics",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["AnchorPoint"] = Vector2.new(1, 0),
        ["Position"] = UDim2.new(1, -16, 0, 96),
        ["Size"] = UDim2.fromOffset(222, 64)
    }
    local v194 = Instance.new("Frame")
    v194.BorderSizePixel = 0
    for v195, v196 in pairs(v193) do
        v194[v195] = v196
    end
    v194.Parent = v164
    v_u_42.relics = v194
    v_u_42.relicTitle = v_u_14.text(v194, "RELICS 0/6", {
        ["Name"] = "Title",
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 2.5,
        ["ZIndex"] = 4,
        ["XAlign"] = nil,
        ["Size"] = UDim2.fromOffset(222, 22),
        ["Position"] = UDim2.fromOffset(0, 0),
        ["XAlign"] = Enum.TextXAlignment.Right
    })
    v_u_42.relicSlots = {}
    for v197, v198 in ipairs(v_u_24.Relics) do
        local v199 = {
            ["Name"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["BackgroundColor3"] = nil,
            ["BackgroundTransparency"] = 0.15,
            ["ZIndex"] = 3,
            ["Name"] = v198.Id,
            ["Position"] = UDim2.fromOffset((v197 - 1) * 37, 24),
            ["Size"] = UDim2.fromOffset(34, 38),
            ["BackgroundColor3"] = v_u_32
        }
        local v200 = Instance.new("Frame")
        v200.BorderSizePixel = 0
        for v201, v202 in pairs(v199) do
            v200[v201] = v202
        end
        v200.Parent = v194
        local v203 = v_u_14.stroke(v200, 2.5, v_u_14.Edge, true)
        v203.LineJoinMode = Enum.LineJoinMode.Miter
        local v204 = v_u_2:FindFirstChild("FrozenAssets")
        if v204 then
            v204 = v_u_2.FrozenAssets.Relics:FindFirstChild(v198.Id)
        end
        local v205 = {
            ["cell"] = v200,
            ["stroke"] = v203,
            ["vp"] = v_u_16.viewport(v200, v204 and v204:Clone() or nil, {
                ["Size"] = nil,
                ["Zoom"] = 0.72,
                ["Dir"] = Vector3.new(-0.2, 0.25, -1),
                ["ZIndex"] = 4,
                ["Size"] = UDim2.fromScale(1, 1)
            })
        }
        v_u_42.relicSlots[v198.Id] = v205
    end
    local v206 = {
        ["Name"] = "Banner",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["Visible"] = false,
        ["ZIndex"] = 20,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.27),
        ["Size"] = UDim2.fromOffset(940, 150)
    }
    local v207 = Instance.new("Frame")
    v207.BorderSizePixel = 0
    for v208, v209 in pairs(v206) do
        v207[v208] = v209
    end
    v207.Parent = v164
    v_u_42.banner = v207
    v_u_42.bannerScale = Instance.new("UIScale")
    v_u_42.bannerScale.Parent = v207
    v_u_42.top = v_u_14.text(v207, "", {
        ["Name"] = "Top",
        ["Size"] = nil,
        ["Stroke"] = 4.5,
        ["ZIndex"] = 21,
        ["Size"] = UDim2.fromOffset(940, 82)
    })
    v_u_42.topGrad = v_u_14.gradient(v_u_42.top, v_u_30, 90)
    v_u_42.sub = v_u_14.text(v207, "", {
        ["Name"] = "Sub",
        ["Position"] = nil,
        ["Size"] = nil,
        ["Stroke"] = 3,
        ["ZIndex"] = 21,
        ["Position"] = UDim2.fromOffset(110, 86),
        ["Size"] = UDim2.fromOffset(720, 44)
    })
    local v210 = Instance.new("BillboardGui")
    v210.Name = "FrozenYourHole"
    v210.Size = UDim2.fromOffset(170, 84)
    v210.StudsOffset = Vector3.new(0, 12.5, 0)
    v210.AlwaysOnTop = true
    v210.MaxDistance = 400
    v210.Enabled = false
    v210.ResetOnSpawn = false
    v210.Parent = v_u_22:WaitForChild("PlayerGui")
    local v211 = v_u_14.text(v210, "YOUR HOLE", {
        ["Size"] = nil,
        ["Stroke"] = 3,
        ["Size"] = UDim2.fromOffset(170, 34)
    })
    v_u_14.gradient(v211, v_u_30, 90)
    local v212 = {
        ["Name"] = "Arrow",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Rotation"] = 45,
        ["BackgroundColor3"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromOffset(85, 56),
        ["Size"] = UDim2.fromOffset(26, 26),
        ["BackgroundColor3"] = v_u_34
    }
    local v213 = Instance.new("Frame")
    v213.BorderSizePixel = 0
    for v214, v215 in pairs(v212) do
        v213[v214] = v215
    end
    v213.Parent = v210
    local v216 = v_u_32
    v_u_14.stroke(v213, 3, v216 or v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    v_u_42.mark = v210
end
local function v_u_227(p218, p219) -- name: showFloat
    -- upvalues: (copy) v_u_42, (copy) v_u_25, (copy) v_u_3
    local v_u_220 = v_u_42.float
    v_u_220.Text = p218
    v_u_220.TextColor3 = p219 or v_u_25
    v_u_220.Position = UDim2.new(0.5, 0, 1, -170)
    v_u_220.TextTransparency = 0
    v_u_220.Visible = true
    local v_u_221 = v_u_220:FindFirstChildOfClass("UIStroke")
    if v_u_221 then
        v_u_221.Transparency = 0
    end
    local v_u_222 = os.clock()
    local v_u_223 = {}
    v_u_42.floatToken = v_u_223
    task.spawn(function()
        -- upvalues: (ref) v_u_42, (copy) v_u_223, (copy) v_u_222, (copy) v_u_220, (copy) v_u_221, (ref) v_u_3
        while v_u_42.floatToken == v_u_223 do
            local v224 = (os.clock() - v_u_222) / 1.8
            if v224 >= 1 then
                v_u_220.Visible = false
                return
            end
            v_u_220.Position = UDim2.new(0.5, 0, 1, -170 - 40 * v224)
            local v225 = (v224 - 0.6) / 0.4
            local v226 = math.clamp(v225, 0, 1)
            v_u_220.TextTransparency = v226
            if v_u_221 then
                v_u_221.Transparency = v226
            end
            v_u_3.RenderStepped:Wait()
        end
    end)
end
local function v_u_234(p228, p229, p230, p231, p232) -- name: banner
    -- upvalues: (copy) v_u_42, (copy) v_u_25, (copy) v_u_12, (ref) v_u_36
    v_u_42.top.Text = p228
    v_u_42.topGrad.Color = ColorSequence.new(p230[1], p230[2])
    v_u_42.sub.Text = p229 or ""
    v_u_42.sub.TextColor3 = p231 or v_u_25
    v_u_42.banner.Visible = true
    v_u_42.bannerUp = true
    v_u_42.relics.Visible = false
    v_u_42.hint.Visible = false
    v_u_42.bannerScale.Scale = 0.6
    v_u_12.Pop(v_u_42.bannerScale, 0.6, 0.3)
    local v_u_233 = {}
    v_u_42.bannerToken = v_u_233
    task.delay(p232 or 3, function()
        -- upvalues: (ref) v_u_42, (copy) v_u_233, (ref) v_u_36
        if v_u_42.bannerToken == v_u_233 then
            v_u_42.banner.Visible = false
            v_u_42.bannerUp = false
            v_u_42.relics.Visible = v_u_36.Open ~= true
            v_u_42.hint.Visible = v_u_42.hint.Text ~= ""
        end
    end)
end
local v_u_235 = nil
local v_u_236 = nil
local function v_u_241() -- name: toastsBottom
    -- upvalues: (ref) v_u_236, (ref) v_u_235, (copy) v_u_22
    if not (v_u_236 and (v_u_236.Parent and (v_u_235 and v_u_235.Parent))) then
        v_u_235 = nil
        v_u_236 = nil
        local v237 = v_u_22.PlayerGui:FindFirstChild("Toasts")
        for _, v238 in ipairs(v237 and v237:GetChildren() or {}) do
            local v239 = v238:IsA("Frame")
            if v239 then
                v239 = v238:FindFirstChildOfClass("UIListLayout")
            end
            if not v239 then
                continue
            end
            v_u_235 = v238
            v_u_236 = v239
        end
    end
    local v240 = v_u_236 and v_u_236.AbsoluteContentSize.Y or 0
    if v240 < 2 then
        return nil
    else
        return v_u_235.AbsolutePosition.Y + v240
    end
end
local function v_u_268(p242) -- name: keepClear
    -- upvalues: (copy) v_u_42, (copy) v_u_241
    if v_u_42.gui and v_u_42.scale then
        local v243 = v_u_42.scale.Scale
        local v244 = math.max(v243, 0.01)
        local v245 = v_u_241()
        local v246 = v245 and ((v245 + 8 - v_u_42.gui.AbsolutePosition.Y) / v244 or 0) or 0
        local v247 = math.max(84, v246)
        local v248 = v_u_42.hint.Visible and (v247 + 40 or 0) or 0
        math.max(124, v246, v248)
        local v249 = v_u_42.gui.AbsoluteSize.Y / v244 * 0.27
        local v250 = v246 + 75
        local v251 = math.max(v249, v250)
        local v252
        if p242 then
            local v253 = p242 * 12
            v252 = math.min(1, v253) or 1
        else
            v252 = 1
        end
        local v254 = v_u_42.hint
        local v255 = UDim2.new
        local v256 = 0.5
        local v257 = 0
        local v258 = 0
        local v259 = v_u_42.hintAt
        local v260 = v_u_42
        if v259 then
            v247 = v259 + (v247 - v259) * v252 or v247
        end
        v260.hintAt = v247
        v254.Position = v255(v256, v257, v258, v_u_42.hintAt)
        local v261 = v_u_42.banner
        local v262 = UDim2.new
        local v263 = 0.5
        local v264 = 0
        local v265 = 0
        local v266 = v_u_42.bannerAt
        local v267 = v_u_42
        if v266 then
            v251 = v266 + (v251 - v266) * v252 or v251
        end
        v267.bannerAt = v251
        v261.Position = v262(v263, v264, v265, v_u_42.bannerAt)
    end
end
local function v_u_286(p269) -- name: paint
    -- upvalues: (copy) v_u_42, (copy) v_u_50, (copy) v_u_10, (ref) v_u_36, (copy) v_u_24, (copy) v_u_16, (copy) v_u_34, (copy) v_u_14, (copy) v_u_33, (copy) v_u_32, (copy) v_u_137
    if v_u_42.gui then
        local v270 = v_u_50()
        local v271 = v_u_42.bag
        local v272
        if v270 > 0 then
            local v273 = string.format
            local v274 = v_u_10.commas
            local v275 = (v_u_36.Bag and v_u_36.Bag.Value or 0) + 0.5
            v272 = v273("FISH BAG: %d FISH, WORTH %s FROST COINS", v270, v274((math.floor(v275)))) or "FISH BAG: EMPTY"
        else
            v272 = "FISH BAG: EMPTY"
        end
        v271.Text = v272
        local v276 = 0
        for _, v277 in ipairs(v_u_24.Relics) do
            local v278 = v_u_42.relicSlots[v277.Id]
            local v279 = v_u_36.Relics
            if v279 then
                v279 = v_u_36.Relics[v277.Id]
            end
            local v280 = v_u_36.Placed
            if v280 then
                v280 = v_u_36.Placed[v277.Id]
            end
            if v279 then
                v276 = v276 + 1
            end
            if not v278 then
                continue
            end
            v_u_16.silhouette(v278.vp, not v279)
            v278.stroke.Color = v280 and v_u_34 or (v279 and Color3.fromRGB(255, 206, 60) or v_u_14.Edge)
            v278.cell.BackgroundColor3 = v280 and v_u_33 or v_u_32
        end
        v_u_42.relicTitle.Text = v_u_36.Open and "CHAMBER OPEN" or "RELICS " .. v276 .. "/" .. #v_u_24.Relics
        local v281 = v_u_42.relics
        local v282
        if v_u_36.Open == true then
            v282 = false
        else
            v282 = not v_u_42.bannerUp
        end
        v281.Visible = v282
        local v283 = v_u_36.Hole and "" or "All five ice holes are taken: one frees up when someone paddles home."
        v_u_42.hint.Text = v283
        local v284 = v_u_42.hint
        local v285
        if v283 == "" then
            v285 = false
        else
            v285 = not v_u_42.bannerUp
        end
        v284.Visible = v285
        v_u_137(p269)
    end
end
local function v_u_295(p287) -- name: swayAurora
    -- upvalues: (copy) v_u_42
    for _, v288 in ipairs(v_u_42.beams or {}) do
        if not v288.beam.Parent then
            continue
        end
        local v289 = v288.beam
        local v290 = v288.base
        local v291 = p287 * 0.33 + v288.phase
        v289.CurveSize0 = v290 * (math.sin(v291) * 0.3 + 1)
        local v292 = v288.beam
        local v293 = -v288.base
        local v294 = p287 * 0.27 + v288.phase * 1.7
        v292.CurveSize1 = v293 * (math.sin(v294) * 0.3 + 1)
    end
end
local function v_u_300() -- name: findBeams
    -- upvalues: (copy) v_u_42, (ref) v_u_38
    v_u_42.beams = {}
    if v_u_38 then
        for _, v296 in ipairs(v_u_38:GetDescendants()) do
            if not v296:IsA("Beam") or v296.Name ~= "Aurora" then
                continue
            end
            local v297 = v296.Parent
            local v298 = v_u_42.beams
            local v299 = {
                ["beam"] = v296,
                ["base"] = v297 and v297:GetAttribute("Curve") or v296.CurveSize0,
                ["phase"] = #v_u_42.beams * 1.3
            }
            table.insert(v298, v299)
        end
    end
end
local function v_u_303() -- name: yourWater
    -- upvalues: (ref) v_u_38, (ref) v_u_36
    local v301 = v_u_38
    if v301 then
        v301 = v_u_38:FindFirstChild("Holes")
    end
    local v302 = v_u_36.Hole
    if v302 then
        if v301 then
            v301 = v301:FindFirstChild("Hole" .. v_u_36.Hole)
        end
    else
        v301 = v302
    end
    if v301 then
        v301 = v301:FindFirstChild("Water", true)
    end
    return v301
end
local function v_u_307(p304) -- name: rigBody
    local v305 = nil
    for _, v306 in ipairs(p304 and p304:GetChildren() or {}) do
        if not v306:IsA("BasePart") or (v306.Name ~= "Body" or v305 and v306.Size.Y <= v305.Size.Y) then
            continue
        end
        v305 = v306
    end
    return v305
end
local v_u_308 = nil
local function v_u_320() -- name: paintRigPrompt
    -- upvalues: (ref) v_u_37, (copy) v_u_307, (ref) v_u_38, (ref) v_u_36, (ref) v_u_308, (copy) v_u_24
    local v309
    if v_u_37 then
        local v310 = v_u_307
        local v311 = v_u_38
        if v311 then
            v311 = v_u_38:FindFirstChild("Holes")
        end
        local v312 = v_u_36.Hole
        if v312 then
            if v311 then
                v311 = v311:FindFirstChild("Hole" .. v_u_36.Hole)
            end
        else
            v311 = v312
        end
        if v311 then
            v311 = v311:FindFirstChild("Drill")
        end
        v309 = v310(v311) or nil
    else
        v309 = nil
    end
    if v_u_308 and (not v309 or v_u_308.Parent ~= v309) then
        v_u_308:Destroy()
        v_u_308 = nil
    end
    if v309 and not v_u_308 then
        local v313 = v_u_38
        if v313 then
            v313 = v_u_38:FindFirstChild("Prompts")
        end
        if v313 then
            v313 = v313:FindFirstChildWhichIsA("ProximityPrompt", true)
        end
        local v314 = v313 and v313:Clone() or Instance.new("ProximityPrompt")
        v314.Name = "DrillPrompt"
        v314.HoldDuration = 0
        v314.MaxActivationDistance = 10
        v314.RequiresLineOfSight = false
        v314.ObjectText = "Your Drill"
        v314:SetAttribute("FrozenAction", "Drills")
        local v315 = Instance.new("Attachment")
        v315.Name = "FrozenDrillAt"
        v315.Parent = v309
        local v316 = v309.Position.X
        local v317 = v309.Position.Z
        v315.WorldPosition = Vector3.new(v316, 64.2, v317)
        v314.Parent = v315
        v_u_308 = v315
    end
    local v318 = v_u_308
    if v318 then
        v318 = v_u_308:FindFirstChild("DrillPrompt")
    end
    if v318 then
        local v319 = v_u_24.Drills[(v_u_36.Drill or 1) + 1] and "Upgrade Drill" or "Best Drill"
        if v318.ActionText ~= v319 then
            v318.ActionText = v319
        end
    end
end
local v_u_321 = {
    ["Body"] = true,
    ["Badge"] = true,
    ["Vent"] = true,
    ["Handle"] = true,
    ["Grip"] = true,
    ["Chuck"] = true,
    ["Shaft"] = true,
    ["Tip"] = true,
    ["Hook"] = true
}
local v_u_322 = {
    ["Chuck"] = true,
    ["Shaft"] = true,
    ["Tip"] = true
}
local function v_u_422(p323) -- name: drillDig
    -- upvalues: (copy) v_u_42, (ref) v_u_38, (ref) v_u_36, (copy) v_u_322, (copy) v_u_321, (copy) v_u_24, (copy) v_u_34, (copy) v_u_3, (copy) v_u_11, (copy) v_u_4, (copy) v_u_422
    if v_u_42.drillBusy and os.clock() - v_u_42.drillBusy < 9 then
        v_u_42.drillAgain = p323
        return
    end
    if v_u_42.drillHome then
        local v324 = v_u_42.drillHome
        pcall(v324)
        v_u_42.drillHome = nil
    end
    v_u_42.drillBusy = nil
    local v325 = v_u_38
    if v325 then
        v325 = v_u_38:FindFirstChild("Holes")
    end
    local v326 = v_u_36.Hole
    if v326 then
        if v325 then
            v325 = v325:FindFirstChild("Hole" .. v_u_36.Hole)
        end
    else
        v325 = v326
    end
    if v325 then
        v325 = v325:FindFirstChild("Drill")
    end
    local v_u_327
    if v325 then
        v_u_327 = v325:FindFirstChild("Hook")
    else
        v_u_327 = v325
    end
    local v_u_328
    if v325 then
        v_u_328 = v325:FindFirstChild("Trolley")
    else
        v_u_328 = v325
    end
    local v_u_329
    if v325 then
        v_u_329 = v325:FindFirstChild("Cable")
    else
        v_u_329 = v325
    end
    if not (v325 and (v_u_327 and (v_u_328 and v_u_329))) then
        return
    end
    local v330 = v_u_38
    if v330 then
        v330 = v_u_38:FindFirstChild("Holes")
    end
    local v331 = v_u_36.Hole
    if v331 then
        if v330 then
            v330 = v330:FindFirstChild("Hole" .. v_u_36.Hole)
        end
    else
        v330 = v331
    end
    if v330 then
        v330 = v330:FindFirstChild("Water", true)
    end
    local v_u_332 = v325:GetPivot()
    local v_u_333 = v_u_327.CFrame
    local v_u_334 = v_u_328.CFrame
    local v_u_335 = v_u_329.CFrame
    local v_u_336 = v_u_329.Size
    local v_u_337 = {}
    local v_u_338 = (1 / 0)
    local v_u_339 = nil
    local function v353(p340) -- name: add
        -- upvalues: (copy) v_u_337, (copy) v_u_333, (ref) v_u_322, (ref) v_u_338, (ref) v_u_339
        if p340:IsA("BasePart") then
            local v341 = v_u_337
            local v342 = {
                ["part"] = p340,
                ["cf"] = p340.CFrame,
                ["rel"] = v_u_333:Inverse() * p340.CFrame,
                ["spin"] = v_u_322[p340.Name] or false
            }
            table.insert(v341, v342)
            if p340.Name == "Tip" or p340.Name == "Shaft" then
                local v343 = p340.CFrame
                local v344 = p340.Size
                local v345 = v343.RightVector.Y
                local v346 = math.abs(v345) * v344.X / 2
                local v347 = v343.UpVector.Y
                local v348 = v346 + math.abs(v347) * v344.Y / 2
                local v349 = v343.LookVector.Y
                local v350 = v348 + math.abs(v349) * v344.Z / 2
                local v351 = v_u_338
                local v352 = v343.Position.Y - v350
                v_u_338 = math.min(v351, v352)
            end
            if p340.Name == "Shaft" then
                v_u_339 = v_u_333:PointToObjectSpace(p340.Position)
            end
        end
    end
    local v354 = v_u_339
    local v355 = v_u_338
    for _, v356 in ipairs(v325:GetChildren()) do
        if not v_u_321[v356.Name] then
            continue
        end
        v353(v356)
    end
    local v357 = v325:FindFirstChild("TierBits")
    for _, v358 in ipairs(v357 and v357:GetDescendants() or {}) do
        v353(v358)
    end
    if #v_u_337 == 0 or v355 == (1 / 0) then
        return
    end
    local function v_u_364() -- name: home
        -- upvalues: (copy) v_u_337, (copy) v_u_328, (copy) v_u_329, (copy) v_u_334, (copy) v_u_335, (copy) v_u_336
        for _, v359 in ipairs(v_u_337) do
            if not v359.part.Parent then
                continue
            end
            v359.part.CFrame = v359.cf
        end
        local v360 = v_u_329
        local v361 = v_u_329
        local v362 = v_u_335
        local v363 = v_u_336
        v_u_328.CFrame = v_u_334
        v360.CFrame = v362
        v361.Size = v363
    end
    v_u_42.drillHome = v_u_364
    v_u_42.drillBusy = os.clock()
    task.delay(9, function()
        -- upvalues: (ref) v_u_42, (copy) v_u_364
        if v_u_42.drillHome == v_u_364 then
            v_u_42.drillHome = nil
            v_u_42.drillBusy = nil
            local v365 = v_u_364
            pcall(v365)
        end
    end)
    local v366
    if v354 then
        local v367 = v354.X
        local v368 = v354.Z
        v366 = Vector3.new(v367, 0, v368) or Vector3.new(0, 0, 0)
    else
        v366 = Vector3.new(0, 0, 0)
    end
    v_u_339 = v366
    local v369 = v_u_332:PointToObjectSpace(v_u_333.Position)
    local v370 = (v330 and v_u_332:PointToObjectSpace(v330.Position) or v369 + Vector3.new(0, 0, -7.2)).Z - v369.Z
    local v371
    if v330 then
        local v372 = v330.Position
        local v373 = v330.Size.X / 2
        v371 = v372 + Vector3.new(0, v373, 0)
        if not v371 then
            v371 = v_u_333.Position - Vector3.new(0, 6, 0)
        end
    else
        v371 = v_u_333.Position - Vector3.new(0, 6, 0)
    end
    local v374 = v371.Y + 0.25 - v355
    local v375 = v374 - 4.2
    local v376
    if p323 then
        v376 = v_u_24.Depths[p323]
    else
        v376 = p323
    end
    if p323 then
        p323 = v_u_24.Depths[p323 - 1]
    end
    if v376 then
        v376 = v376.Water
    end
    if v330 and (v376 and (p323 and p323.Water)) then
        v330.Color = p323.Water
    end
    local v377 = Instance.new("Part")
    v377.Anchored = true
    v377.CanCollide = false
    v377.CanQuery = false
    v377.CanTouch = false
    v377.Transparency = 1
    v377.Size = Vector3.new(2.5, 0.2, 2.5)
    v377.CFrame = CFrame.new(v371 + Vector3.new(0, 0.15, 0))
    local v378 = Instance.new("ParticleEmitter")
    v378.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    v378.Color = ColorSequence.new(Color3.fromRGB(236, 248, 255), v_u_34)
    v378.LightEmission = 0.15
    v378.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0.2) })
    v378.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
    v378.Lifetime = NumberRange.new(0.5, 0.9)
    v378.Speed = NumberRange.new(9, 15)
    v378.SpreadAngle = Vector2.new(50, 50)
    v378.Acceleration = Vector3.new(0, -40, 0)
    v378.EmissionDirection = Enum.NormalId.Top
    v378.Rate = 0
    v378.Parent = v377
    v377.Parent = workspace
    local v_u_379 = 0
    local function v_u_398(p380, p381, p382, p383, p384) -- name: put
        -- upvalues: (ref) v_u_379, (copy) v_u_333, (copy) v_u_332, (ref) v_u_339, (copy) v_u_337, (copy) v_u_334, (copy) v_u_328, (copy) v_u_327, (copy) v_u_329, (copy) v_u_336
        v_u_379 = v_u_379 + p383 * p384
        local v385 = (v_u_333 + v_u_332:VectorToWorldSpace((Vector3.new(0, p381, p380)))) * CFrame.Angles(p382, 0, 0)
        local v386 = v385 * CFrame.new(v_u_339) * CFrame.Angles(0, v_u_379, 0) * CFrame.new(-v_u_339)
        for _, v387 in ipairs(v_u_337) do
            if not v387.part.Parent then
                continue
            end
            v387.part.CFrame = (v387.spin and v386 and v386 or v385) * v387.rel
        end
        local v388 = v_u_334 + v_u_332:VectorToWorldSpace((Vector3.new(0, 0, p380)))
        v_u_328.CFrame = v388
        local v389 = v388.Position
        local v390 = v_u_328.Size.Y / 2
        local v391 = v389 - Vector3.new(0, v390, 0)
        local v392 = v385.Position + v385.UpVector * (v_u_327.Size.Y / 2)
        local v393 = (v391 - v392).Magnitude
        local v394 = math.max(0.05, v393)
        local v395 = v_u_329
        local v396 = v_u_336.X
        local v397 = v_u_336.Z
        v395.Size = Vector3.new(v396, v394, v397)
        v_u_329.CFrame = CFrame.lookAt((v391 + v392) / 2, (v391 + v392) / 2 + v_u_332.LookVector, (v391 - v392).Unit)
    end
    local function v414(p399, p400, p401, p402, p403, p404, p405) -- name: go
        -- upvalues: (copy) v_u_398, (ref) v_u_3
        local v406 = os.clock()
        local v407 = v406
        while true do
            local v408 = os.clock()
            local v409 = (v408 - v406) / p403
            local v410 = math.min(1, v409)
            local v411 = v410 < 0.5 and v410 * 2 * v410 or 1 - (v410 * -2 + 2) ^ 2 / 2
            local v412
            if p405 then
                local v413 = v410 * 3.141592653589793 * 2
                v412 = math.sin(v413) * 0.06 * p405 or 0
            else
                v412 = 0
            end
            v_u_398(p399 + (p400 - p399) * v411, p401 + (p402 - p401) * v411, v412, p404, v408 - v407)
            if v410 >= 1 then
                return
            end
            v_u_3.RenderStepped:Wait()
            v407 = v408
        end
    end
    v_u_11.Play("Swing", {
        ["volume"] = 0.4
    })
    v414(0, 0, 0, 0.45, 0.3, 1)
    v414(0, v370, 0.45, 0.45, 0.8, 3, 1)
    v_u_11.Play("Rumble", {
        ["volume"] = 0.6
    })
    v414(v370, v370, 0.45, v374, 0.35, 12)
    v_u_11.Play("BigSplash", {
        ["volume"] = 0.6
    })
    v378:Emit(20)
    v_u_11.Play("GroundCrack", {
        ["volume"] = 0.5
    })
    if v330 and v376 then
        v_u_4:Create(v330, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            ["Color"] = v376
        }):Play()
    end
    local v415 = os.clock()
    local v416 = v415
    local v417 = 0
    while os.clock() - v415 < 1.6 do
        local v418 = os.clock()
        local v419 = (v418 - v415) / 1.6
        local v420 = v418 * 40
        v_u_398(v370 + math.sin(v420) * 0.04, v374 + (v375 - v374) * v419, 0, 18, v418 - v416)
        if v418 - v417 > 0.08 then
            v378:Emit(5)
            v417 = v418
        end
        v_u_3.RenderStepped:Wait()
        v416 = v418
    end
    v378:Emit(14)
    v_u_11.Play("GroundBreak", {
        ["volume"] = 0.5
    })
    v414(v370, v370, v375, 0.45, 0.55, 8)
    v414(v370, 0, 0.45, 0.45, 0.7, 3, -1)
    v414(0, 0, 0.45, 0, 0.3, 1)
    v_u_364()
    if v_u_42.drillHome == v_u_364 then
        v_u_42.drillHome = nil
        v_u_42.drillBusy = nil
    end
    if v330 and v376 then
        v330.Color = v376
    end
    game:GetService("Debris"):AddItem(v377, 1.5)
    local v421 = v_u_42.drillAgain
    v_u_42.drillAgain = nil
    if v421 then
        task.defer(v_u_422, v421)
    end
end
local v_u_423 = {}
local v_u_424 = false
local v_u_425 = false
local v_u_426 = {}
local function v_u_434() -- name: paintSlots
    -- upvalues: (ref) v_u_38, (copy) v_u_2, (ref) v_u_36, (copy) v_u_423
    local v427 = v_u_38
    if v427 then
        v427 = v_u_38:FindFirstChild("RelicGate")
    end
    if v427 then
        v427 = v427:FindFirstChild("Slots")
    end
    local v428 = v_u_2:FindFirstChild("FrozenAssets")
    if v427 and v428 then
        for _, v429 in ipairs(v427:GetChildren()) do
            local v430 = v429:GetAttribute("Relic")
            if not v430 or (not v_u_36.Placed or (not v_u_36.Placed[v430] or v_u_423[v430] and v_u_423[v430].Parent)) then
                continue
            end
            local v431 = v428.Relics:FindFirstChild(v430)
            if not v431 then
                continue
            end
            local v432 = v431:Clone()
            for _, v433 in ipairs(v432:GetDescendants()) do
                if not v433:IsA("BasePart") then
                    continue
                end
                v433.Anchored = true
                v433.CanCollide = false
                v433.CanQuery = false
                v433.CanTouch = false
            end
            v432:PivotTo(CFrame.new(v429.Position))
            v432.Parent = v429
            v_u_423[v430] = v432
        end
    end
end
local function v_u_448(p435) -- name: paintDoor
    -- upvalues: (ref) v_u_38, (copy) v_u_434, (ref) v_u_36, (ref) v_u_424, (copy) v_u_426, (copy) v_u_4
    if v_u_38 then
        v_u_434()
        local v436 = v_u_38:FindFirstChild("RelicGate")
        if v436 then
            v436 = v436:FindFirstChild("Door")
        end
        if v436 and (v_u_36.Open and not v_u_424) then
            v_u_424 = true
            local v437 = v436:GetBoundingBox().Position
            for _, v438 in ipairs({ "Left", "Right" }) do
                local v439 = v436:FindFirstChild(v438)
                if not v439 then
                    continue
                end
                local v440 = v439:GetBoundingBox().Position - v437
                local v441 = v440.X
                local v442 = v440.Z
                local v443 = Vector3.new(v441, 0, v442)
                local v444 = (v443.Magnitude > 0.01 and v443.Unit or Vector3.new(1, 0, 0) * (v438 == "Left" and -1 or 1)) * 6.7
                for _, v445 in ipairs(v439:GetDescendants()) do
                    if not v445:IsA("BasePart") then
                        continue
                    end
                    if not v_u_426[v445] then
                        v_u_426[v445] = {
                            v445.CFrame,
                            v445.Transparency,
                            v445.CanCollide,
                            v445.CanQuery
                        }
                    end
                    v445.CanCollide = false
                    v445.CanQuery = false
                    if p435 then
                        v_u_4:Create(v445, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            ["CFrame"] = v445.CFrame + v444
                        }):Play()
                    else
                        v445.CFrame = v445.CFrame + v444
                    end
                end
            end
            local v446 = v436:FindFirstChild("Seal")
            if v446 then
                for _, v447 in ipairs(v446:GetDescendants()) do
                    if not v447:IsA("BasePart") then
                        continue
                    end
                    if not v_u_426[v447] then
                        v_u_426[v447] = {
                            v447.CFrame,
                            v447.Transparency,
                            v447.CanCollide,
                            v447.CanQuery
                        }
                    end
                    v447.CanCollide = false
                    v447.CanQuery = false
                    if p435 then
                        v_u_4:Create(v447, TweenInfo.new(1.2), {
                            ["Transparency"] = 1
                        }):Play()
                    else
                        v447.Transparency = 1
                    end
                end
            end
        end
    end
end
local function v_u_458() -- name: clearDoor
    -- upvalues: (copy) v_u_423, (copy) v_u_426, (ref) v_u_424
    for v449, v450 in pairs(v_u_423) do
        if v450 then
            v450:Destroy()
        end
        v_u_423[v449] = nil
    end
    for v451, v452 in pairs(v_u_426) do
        if not v451.Parent then
            continue
        end
        local v453 = v452[1]
        local v454 = v452[2]
        local v455 = v452[3]
        local v456 = v452[4]
        v451.CFrame = v453
        v451.Transparency = v454
        v451.CanCollide = v455
        v451.CanQuery = v456
    end
    local v457 = v_u_426
    table.clear(v457)
    v_u_424 = false
end
local v_u_459 = nil
local v_u_460 = nil
local function v_u_462() -- name: catchUp
    -- upvalues: (ref) v_u_459, (ref) v_u_460
    if v_u_459 then
        local v461 = v_u_459
        v_u_459 = nil
        v_u_460(v461)
    end
end
local function v_u_474() -- name: netSpot
    -- upvalues: (copy) v_u_22, (ref) v_u_36, (ref) v_u_38, (copy) v_u_24
    local v463 = v_u_22.Character
    local v464
    if v463 then
        v464 = v463:FindFirstChildOfClass("Humanoid")
    else
        v464 = v463
    end
    if v463 then
        v463 = v463:FindFirstChild("HumanoidRootPart")
    end
    if not v464 or (not v463 or v464.Health <= 0) then
        v463 = nil
    end
    if not v463 then
        return nil
    end
    local v465 = v_u_36.Open
    if v465 then
        v465 = v_u_38
        if v465 then
            v465 = v_u_38:FindFirstChild("Sanctuary")
        end
        if v465 then
            v465 = v465:FindFirstChild("Pool", true)
        end
    end
    if v465 then
        local v466 = v463.Position - v465.Position
        local v467 = v466.X
        local v468 = v466.Z
        if Vector3.new(v467, 0, v468).Magnitude <= (v_u_24.SanctuaryReach or v_u_24.Reach + 4) then
            return v465, true
        end
    end
    local v469 = v_u_38
    if v469 then
        v469 = v_u_38:FindFirstChild("Holes")
    end
    local v470 = v_u_36.Hole
    if v470 then
        if v469 then
            v469 = v469:FindFirstChild("Hole" .. v_u_36.Hole)
        end
    else
        v469 = v470
    end
    if v469 then
        v469 = v469:FindFirstChild("Water", true)
    end
    if v469 then
        local v471 = v463.Position - v469.Position
        local v472 = v471.X
        local v473 = v471.Z
        if Vector3.new(v472, 0, v473).Magnitude <= v_u_24.Reach then
            return v469, false
        end
    end
    return nil
end
local function v_u_487() -- name: paintNet
    -- upvalues: (copy) v_u_42, (copy) v_u_474, (copy) v_u_14, (ref) v_u_39, (ref) v_u_36, (copy) v_u_24, (ref) v_u_38
    if not v_u_42.net then
        return
    end
    local v475, v476 = v_u_474()
    local v477 = v_u_42.net:FindFirstChildOfClass("UIGradient")
    if v477 then
        local v478 = v475 and (v476 and v_u_14.Purple or v_u_14.Blue) or v_u_14.Gray
        v477.Color = ColorSequence.new(v478[1], v478[2])
    end
    v_u_42.netLabel.Text = v_u_39 and "NETTING..." or "NET"
    local v479 = v_u_42.netSub
    local v480, v481, v482, v483, v484
    if v476 then
        v480 = "THE SANCTUARY"
        v479.Text = v480
        if v_u_42.mark then
            v481 = v_u_38
            if v481 then
                v481 = v_u_38:FindFirstChild("Holes")
            end
            v482 = v_u_36.Hole
            if v482 then
                if v481 then
                    v481 = v481:FindFirstChild("Hole" .. v_u_36.Hole)
                end
            else
                v481 = v482
            end
            if v481 then
                v481 = v481:FindFirstChild("Water", true)
            end
            v_u_42.mark.Adornee = v481
            v483 = v_u_42.mark
            if v481 == nil then
                v484 = false
            else
                v484 = v475 == nil
            end
            v483.Enabled = v484
        end
        if v_u_42.netFill then
            v_u_42.netFill.Visible = v_u_39
        end
    else
        if v475 then
            local v485 = v_u_36.Drill or 1
            local v486 = v_u_24.Depths[v485]
            v480 = v486 and string.upper(v486.Name) or ""
            if v480 then
                v479.Text = v480
                if v_u_42.mark then
                    v481 = v_u_38
                    if v481 then
                        v481 = v_u_38:FindFirstChild("Holes")
                    end
                    v482 = v_u_36.Hole
                    if v482 then
                        if v481 then
                            v481 = v481:FindFirstChild("Hole" .. v_u_36.Hole)
                        end
                    else
                        v481 = v482
                    end
                    if v481 then
                        v481 = v481:FindFirstChild("Water", true)
                    end
                    v_u_42.mark.Adornee = v481
                    v483 = v_u_42.mark
                    if v481 == nil then
                        v484 = false
                    else
                        v484 = v475 == nil
                    end
                    v483.Enabled = v484
                end
                if v_u_42.netFill then
                    v_u_42.netFill.Visible = v_u_39
                end
                return
            end
            v480 = v_u_36.Hole and "GO TO YOUR HOLE" or "NO HOLE FREE"
        else
            v480 = v_u_36.Hole and "GO TO YOUR HOLE" or "NO HOLE FREE"
        end
        v479.Text = v480
        if v_u_42.mark then
            v481 = v_u_38
            if v481 then
                v481 = v_u_38:FindFirstChild("Holes")
            end
            v482 = v_u_36.Hole
            if v482 then
                if v481 then
                    v481 = v481:FindFirstChild("Hole" .. v_u_36.Hole)
                end
            else
                v481 = v482
            end
            if v481 then
                v481 = v481:FindFirstChild("Water", true)
            end
            v_u_42.mark.Adornee = v481
            v483 = v_u_42.mark
            if v481 == nil then
                v484 = false
            else
                v484 = v475 == nil
            end
            v483.Enabled = v484
        end
        if v_u_42.netFill then
            v_u_42.netFill.Visible = v_u_39
        end
    end
end
local function v_u_511(p_u_488, p_u_489, p_u_490, p_u_491) -- name: flyToYou
    -- upvalues: (copy) v_u_22, (copy) v_u_3
    local v_u_492 = os.clock()
    local v_u_493 = math.random() * 6
    local v_u_494 = 1
    task.spawn(function()
        -- upvalues: (copy) p_u_488, (copy) v_u_492, (copy) p_u_490, (ref) v_u_22, (copy) p_u_489, (ref) v_u_494, (copy) p_u_491, (copy) v_u_493, (ref) v_u_3
        while p_u_488.Parent do
            local v495 = (os.clock() - v_u_492) / p_u_490
            local v496 = math.min(1, v495)
            local v497 = v_u_22.Character
            local v498
            if v497 then
                v498 = v497:FindFirstChildOfClass("Humanoid")
            else
                v498 = v497
            end
            if v497 then
                v497 = v497:FindFirstChild("HumanoidRootPart")
            end
            if not v498 or (not v497 or v498.Health <= 0) then
                v497 = nil
            end
            local v499 = v497 and v497.Position + Vector3.new(0, 1.2, 0) or p_u_489
            local v500 = (p_u_489 + v499) / 2 + Vector3.new(0, 6, 0)
            local v501 = p_u_489:Lerp(v500, v496):Lerp(v500:Lerp(v499, v496), v496)
            local v502 = 1 - v496 * 0.7 * v496
            local v503 = v502 - v_u_494
            if math.abs(v503) > 0.02 then
                local v504 = p_u_488
                local v505 = (p_u_491 or 1) * v502
                v504:ScaleTo((math.max(0.05, v505)))
                v_u_494 = v502
            end
            local v506 = p_u_488
            local v507 = CFrame.new(v501)
            local v508 = CFrame.Angles
            local v509 = v_u_493 + v496 * 5
            local v510 = v496 * 6
            v506:PivotTo(v507 * v508(0, v509, math.sin(v510) * 0.4))
            if v496 >= 1 then
                p_u_488:Destroy()
                return
            end
            v_u_3.RenderStepped:Wait()
        end
    end)
end
local function v_u_514(p512) -- name: anchorAll
    for _, v513 in ipairs(p512:GetDescendants()) do
        if not v513:IsA("BasePart") then
            continue
        end
        v513.Anchored = true
        v513.CanCollide = false
        v513.CanQuery = false
        v513.CanTouch = false
    end
end
local function v_u_520(p515, p516, p517) -- name: splash
    -- upvalues: (copy) v_u_11, (copy) v_u_29
    if not p517 then
        v_u_11.Play(p516 and "BigSplash" or "Splash", {
            ["volume"] = p516 and 0.6 or 0.15
        })
    end
    local v518 = Instance.new("Part")
    v518.Anchored = true
    v518.CanCollide = false
    v518.CanQuery = false
    v518.CanTouch = false
    v518.Transparency = 1
    v518.Size = Vector3.new(3, 0.2, 3)
    v518.CFrame = CFrame.new(p515)
    local v519 = Instance.new("ParticleEmitter")
    v519.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    v519.Color = ColorSequence.new(v_u_29(220, 244, 255))
    v519.LightEmission = 0.2
    v519.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0.15) })
    v519.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
    v519.Lifetime = NumberRange.new(0.6, 1)
    v519.Speed = NumberRange.new(8, 14)
    v519.SpreadAngle = Vector2.new(35, 35)
    v519.Acceleration = Vector3.new(0, -30, 0)
    v519.EmissionDirection = Enum.NormalId.Top
    v519.Rate = 0
    v519.Parent = v518
    v518.Parent = workspace
    v519:Emit(p516 and 40 or 22)
    game:GetService("Debris"):AddItem(v518, 2)
end
local function v_u_530(p_u_521, p522, p_u_523) -- name: ripples
    -- upvalues: (copy) v_u_4
    for v_u_524 = 1, p522 or 3 do
        task.delay((v_u_524 - 1) * 0.16, function()
            -- upvalues: (copy) p_u_521, (copy) v_u_524, (copy) p_u_523, (ref) v_u_4
            local v525 = Instance.new("Part")
            v525.Name = "FrozenRipple"
            v525.Anchored = true
            v525.CanCollide = false
            v525.CanQuery = false
            v525.CanTouch = false
            v525.CastShadow = false
            v525.Shape = Enum.PartType.Cylinder
            v525.Material = Enum.Material.SmoothPlastic
            v525.Color = Color3.fromRGB(225, 245, 255)
            v525.Transparency = 0.45
            v525.Size = Vector3.new(0.06, 0.8, 0.8)
            local v526 = CFrame.new
            local v527 = p_u_521
            local v528 = v_u_524 * 0.01 + 0.05
            v525.CFrame = v526(v527 + Vector3.new(0, v528, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
            v525.Parent = workspace
            local v529 = p_u_523 or 5
            v_u_4:Create(v525, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ["Size"] = nil,
                ["Transparency"] = 1,
                ["Size"] = Vector3.new(0.06, v529, v529)
            }):Play()
            game:GetService("Debris"):AddItem(v525, 1)
        end)
    end
end
local function v_u_535(p531, p532) -- name: emitter
    -- upvalues: (copy) v_u_29
    local v533 = Instance.new("Part")
    v533.Anchored = true
    v533.CanCollide = false
    v533.CanQuery = false
    v533.CanTouch = false
    v533.Transparency = 1
    v533.Size = Vector3.new(2.6, 0.2, 2.6)
    v533.CFrame = CFrame.new(p531)
    local v534 = Instance.new("ParticleEmitter")
    v534.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    v534.Color = ColorSequence.new(Color3.fromRGB(225, 245, 255), v_u_29(150, 215, 255))
    v534.LightEmission = 0.1
    v534.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p532 and 0.3 or 0.22), NumberSequenceKeypoint.new(1, 0.05) })
    v534.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1) })
    v534.Lifetime = NumberRange.new(0.45, 0.85)
    v534.Speed = p532 and NumberRange.new(1.5, 3.2) or NumberRange.new(0.5, 1.2)
    v534.SpreadAngle = p532 and Vector2.new(25, 25) or Vector2.new(10, 10)
    v534.Acceleration = p532 and Vector3.new(0, 1, 0) or Vector3.new(0, -26, 0)
    v534.EmissionDirection = p532 and Enum.NormalId.Top or Enum.NormalId.Bottom
    v534.Rate = p532 and 16 or 26
    v534.Parent = v533
    v533.Parent = workspace
    return v533, v534
end
local v_u_536 = {}
local function v_u_565(p537) -- name: speedLines
    -- upvalues: (copy) v_u_536, (copy) v_u_22, (copy) v_u_25, (copy) v_u_3
    if not v_u_536.gui then
        local v538 = Instance.new("ScreenGui")
        v538.Name = "FrozenSpeedLines"
        v538.IgnoreGuiInset = true
        v538.ResetOnSpawn = false
        v538.DisplayOrder = 13
        v538.Enabled = false
        v538.Parent = v_u_22:WaitForChild("PlayerGui")
        v_u_536.gui = v538
        v_u_536.list = {}
        v_u_536.k = 0
        local v539 = Random.new(7)
        for v540 = 1, 56 do
            local v541 = Instance.new("Frame")
            v541.BorderSizePixel = 0
            v541.AnchorPoint = Vector2.new(0.5, 0.5)
            v541.BackgroundColor3 = v_u_25
            v541.BackgroundTransparency = 1
            v541.Parent = v538
            local v542 = v_u_536.list
            local v543 = {
                ["f"] = v541,
                ["a"] = (v540 - 1) / 56 * 3.141592653589793 * 2 + v539:NextNumber(-0.045, 0.045),
                ["len"] = v539:NextNumber(0, 1),
                ["w"] = v539:NextInteger(2, 5),
                ["ph"] = v539:NextNumber(0, 6.28)
            }
            table.insert(v542, v543)
        end
    end
    v_u_536.on = p537
    if p537 and not v_u_536.running then
        v_u_536.running = true
        v_u_536.gui.Enabled = true
        task.spawn(function()
            -- upvalues: (ref) v_u_536, (ref) v_u_3
            local v544 = os.clock()
            while true do
                local v545 = os.clock()
                local v546 = v545 - v544
                local v547 = v_u_536
                local v548 = v_u_536.k + (v_u_536.on and v546 / 0.18 or -v546 / 0.7)
                v547.k = math.clamp(v548, 0, 1)
                if v_u_536.k <= 0 and not v_u_536.on then
                    break
                end
                local v549 = v_u_536.gui.AbsoluteSize
                local v550 = v549.X * v549.X + v549.Y * v549.Y
                local v551 = math.sqrt(v550) / 2
                local v552 = 1 - (1 - v_u_536.k) ^ 2
                v544 = v545
                for _, v553 in ipairs(v_u_536.list) do
                    local v554 = v545 * 2.4 + v553.ph
                    local v555 = math.sin(v554) * 0.5 + 0.5
                    local v556 = v551 * (0.3 + 0.22 * v553.len) * (v555 * 0.12 + 0.88) * (0.6 + 0.4 * v552)
                    local v557 = v551 - v556 / 2 + v551 * 0.1 * (1 - v552)
                    v553.f.Size = UDim2.fromOffset(v556, v553.w)
                    local v558 = v553.f
                    local v559 = UDim2.new
                    local v560 = v553.a
                    local v561 = math.cos(v560) * v557
                    local v562 = v553.a
                    v558.Position = v559(0.5, v561, 0.5, math.sin(v562) * v557)
                    local v563 = v553.f
                    local v564 = v553.a
                    v563.Rotation = math.deg(v564)
                    v553.f.BackgroundTransparency = 1 - v552 * (v555 * 0.25 + 0.55)
                end
                v_u_3.RenderStepped:Wait()
            end
            v_u_536.running = false
            v_u_536.gui.Enabled = false
        end)
    end
end
local function v_u_570(p566) -- name: bigBite
    -- upvalues: (copy) v_u_565, (copy) v_u_11, (copy) v_u_42, (copy) v_u_4, (copy) v_u_530, (copy) v_u_520
    v_u_565(true)
    v_u_11.Play("RoarBig", {
        ["volume"] = 0.8
    })
    v_u_11.Play("Rumble", {
        ["volume"] = 0.8
    })
    local v_u_567 = workspace.CurrentCamera
    local v_u_568 = v_u_567.FieldOfView
    v_u_42.biteFov = v_u_568
    v_u_4:Create(v_u_567, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ["FieldOfView"] = v_u_568 + 12
    }):Play()
    v_u_530(p566, 5, 10)
    v_u_520(p566, true, true)
    task.delay(1.6, function()
        -- upvalues: (ref) v_u_42, (ref) v_u_4, (copy) v_u_567, (copy) v_u_568
        if not v_u_42.leviFight then
            local v569 = {
                ["FieldOfView"] = v_u_568
            }
            v_u_4:Create(v_u_567, TweenInfo.new(0.7, Enum.EasingStyle.Quad), v569):Play()
        end
    end)
end
local function v_u_611(p_u_571, p572, p573, p574) -- name: rise
    -- upvalues: (copy) v_u_514, (copy) v_u_520, (copy) v_u_3, (copy) v_u_22
    v_u_514(p_u_571)
    local _, v575 = p_u_571:GetBoundingBox()
    local v576 = v575.Y
    local v577 = v575.Z
    local v578 = v575.X * 0.6
    local v579 = p573 / math.max(v576, v577, v578, 0.1)
    local v580 = math.clamp(v579, 0.05, 8)
    local v_u_581 = p_u_571:GetScale() * v580
    p_u_571:ScaleTo(v_u_581)
    local v582 = p573 * 0.9
    local v583 = p572 - Vector3.new(0, v582, 0)
    local v584 = p573 * 0.55 + 1.5
    local v585 = p572 + Vector3.new(0, v584, 0)
    p_u_571:PivotTo(CFrame.new(v583))
    p_u_571.Parent = workspace
    v_u_520(p572, true)
    local v586 = os.clock()
    while os.clock() - v586 < p574 do
        local v587 = (os.clock() - v586) / 0.9
        local v588 = 1 - (1 - math.min(1, v587)) ^ 3
        local v589 = (os.clock() - v586) * 0.9
        p_u_571:PivotTo(CFrame.new(v583:Lerp(v585, v588)) * CFrame.Angles(0, v589 + 3.141592653589793, 0))
        v_u_3.RenderStepped:Wait()
    end
    local v_u_590 = p_u_571:GetPivot().Position
    local v_u_591 = os.clock()
    local v_u_592 = math.random() * 6
    local v_u_593 = 1
    local v_u_594 = 0.55
    task.spawn(function()
        -- upvalues: (copy) p_u_571, (copy) v_u_591, (copy) v_u_594, (ref) v_u_22, (copy) v_u_590, (ref) v_u_593, (copy) v_u_581, (copy) v_u_592, (ref) v_u_3
        while p_u_571.Parent do
            local v595 = (os.clock() - v_u_591) / v_u_594
            local v596 = math.min(1, v595)
            local v597 = v_u_22.Character
            local v598
            if v597 then
                v598 = v597:FindFirstChildOfClass("Humanoid")
            else
                v598 = v597
            end
            if v597 then
                v597 = v597:FindFirstChild("HumanoidRootPart")
            end
            if not v598 or (not v597 or v598.Health <= 0) then
                v597 = nil
            end
            local v599 = v597 and v597.Position + Vector3.new(0, 1.2, 0) or v_u_590
            local v600 = (v_u_590 + v599) / 2 + Vector3.new(0, 6, 0)
            local v601 = v_u_590:Lerp(v600, v596):Lerp(v600:Lerp(v599, v596), v596)
            local v602 = 1 - v596 * 0.7 * v596
            local v603 = v602 - v_u_593
            if math.abs(v603) > 0.02 then
                local v604 = p_u_571
                local v605 = (v_u_581 or 1) * v602
                v604:ScaleTo((math.max(0.05, v605)))
                v_u_593 = v602
            end
            local v606 = p_u_571
            local v607 = CFrame.new(v601)
            local v608 = CFrame.Angles
            local v609 = v_u_592 + v596 * 5
            local v610 = v596 * 6
            v606:PivotTo(v607 * v608(0, v609, math.sin(v610) * 0.4))
            if v596 >= 1 then
                p_u_571:Destroy()
                return
            end
            v_u_3.RenderStepped:Wait()
        end
    end)
end
local function v_u_681(p_u_612, p613, p614, p615) -- name: riseBig
    -- upvalues: (copy) v_u_514, (copy) v_u_22, (copy) v_u_520, (copy) v_u_3
    v_u_514(p_u_612)
    local _, v616 = p_u_612:GetBoundingBox()
    local v617 = p_u_612:GetScale()
    local v618 = v616.Z
    local v619 = v616.X
    local v620 = p614 / math.max(v618, v619, 0.1)
    local v_u_621 = v617 * math.clamp(v620, 0.05, 8)
    p_u_612:ScaleTo(v_u_621)
    local v622 = p_u_612:GetPivot()
    local v623, v624 = p_u_612:GetBoundingBox()
    local v625 = v622:PointToObjectSpace(v623.Position)
    local v626 = v623.Position.Y - v624.Y / 2 - v622.Position.Y
    local v627 = v_u_22.Character
    local v628
    if v627 then
        v628 = v627:FindFirstChildOfClass("Humanoid")
    else
        v628 = v627
    end
    if v627 then
        v627 = v627:FindFirstChild("HumanoidRootPart")
    end
    if not v628 or (not v627 or v628.Health <= 0) then
        v627 = nil
    end
    local v629
    if v627 then
        local v630 = v627.Position.X - p613.X
        local v631 = v627.Position.Z - p613.Z
        v629 = Vector3.new(v630, 0, v631) or Vector3.new(0, 0, 0)
    else
        v629 = Vector3.new(0, 0, 0)
    end
    if v629.Magnitude < 0.5 then
        local v632 = workspace.CurrentCamera.CFrame.LookVector
        local v633 = -v632.X
        local v634 = -v632.Z
        v629 = Vector3.new(v633, 0, v634)
    end
    local v635 = v629.Magnitude > 0.01 and v629.Unit or Vector3.new(0, 0, 1)
    local v636 = -v635.Z
    local v637 = v635.X
    local v638 = (Vector3.new(v636, 0, v637) * 0.8191520442889918 + v635 * 0.573576436351046).Unit
    local v639 = CFrame.lookAt(Vector3.new(0, 0, 0), v638)
    local v640 = p613.X
    local v641 = p613.Y - 0.6 - v626
    local v642 = p613.Z
    local v643 = Vector3.new(v640, v641, v642)
    local v644 = v625.X
    local v645 = v625.Z
    local v646 = v643 - v639:VectorToWorldSpace((Vector3.new(v644, 0, v645)))
    local v647 = v624.Y + 2
    local v648 = v646 - Vector3.new(0, v647, 0)
    p_u_612:PivotTo(CFrame.new(v648) * v639)
    p_u_612.Parent = workspace
    v_u_520(p613, true)
    local v649 = os.clock()
    while os.clock() - v649 < p615 do
        local v650 = os.clock() - v649
        local v651 = v650 / 1.1
        local v652 = 1 - (1 - math.min(1, v651)) ^ 3
        local v653 = v648:Lerp(v646, v652)
        local v654 = v650 * 2.2
        local v655 = math.sin(v654) * 0.25 * v652
        local v656 = v653 + Vector3.new(0, v655, 0)
        local v657 = CFrame.new(v656) * v639
        local v658 = CFrame.Angles
        local v659 = v650 * 1.5
        p_u_612:PivotTo(v657 * v658(0, math.sin(v659) * 0.1, 0))
        v_u_3.RenderStepped:Wait()
    end
    local v_u_660 = p_u_612:GetPivot().Position
    local v_u_661 = os.clock()
    local v_u_662 = math.random() * 6
    local v_u_663 = 1
    local v_u_664 = 0.6
    task.spawn(function()
        -- upvalues: (copy) p_u_612, (copy) v_u_661, (copy) v_u_664, (ref) v_u_22, (copy) v_u_660, (ref) v_u_663, (copy) v_u_621, (copy) v_u_662, (ref) v_u_3
        while p_u_612.Parent do
            local v665 = (os.clock() - v_u_661) / v_u_664
            local v666 = math.min(1, v665)
            local v667 = v_u_22.Character
            local v668
            if v667 then
                v668 = v667:FindFirstChildOfClass("Humanoid")
            else
                v668 = v667
            end
            if v667 then
                v667 = v667:FindFirstChild("HumanoidRootPart")
            end
            if not v668 or (not v667 or v668.Health <= 0) then
                v667 = nil
            end
            local v669 = v667 and v667.Position + Vector3.new(0, 1.2, 0) or v_u_660
            local v670 = (v_u_660 + v669) / 2 + Vector3.new(0, 6, 0)
            local v671 = v_u_660:Lerp(v670, v666):Lerp(v670:Lerp(v669, v666), v666)
            local v672 = 1 - v666 * 0.7 * v666
            local v673 = v672 - v_u_663
            if math.abs(v673) > 0.02 then
                local v674 = p_u_612
                local v675 = (v_u_621 or 1) * v672
                v674:ScaleTo((math.max(0.05, v675)))
                v_u_663 = v672
            end
            local v676 = p_u_612
            local v677 = CFrame.new(v671)
            local v678 = CFrame.Angles
            local v679 = v_u_662 + v666 * 5
            local v680 = v666 * 6
            v676:PivotTo(v677 * v678(0, v679, math.sin(v680) * 0.4))
            if v666 >= 1 then
                p_u_612:Destroy()
                return
            end
            v_u_3.RenderStepped:Wait()
        end
    end)
end
local function v_u_686(p682) -- name: rarityColors
    -- upvalues: (copy) v_u_9, (copy) v_u_34, (copy) v_u_25
    local v683 = v_u_9.BeastById[p682]
    local v684 = v683 and v_u_9.RarityById
    if v684 then
        v684 = v_u_9.RarityById[v683.Rarity]
    end
    local v685 = v684 and v684.Color or v_u_34
    return { v685:Lerp(v_u_25, 0.45), v685 }
end
local function v_u_694(p687) -- name: beastName
    -- upvalues: (copy) v_u_9
    local v688 = v_u_9.BeastById[p687]
    if v688 then
        p687 = v688.FrozenOf or p687
    end
    local v689 = v_u_9.BeastName
    local v690, v691 = pcall(v689, p687)
    if v690 and (type(v691) == "string" and v691 ~= "") then
        return v691
    end
    local v692 = v_u_9.BeastById[p687]
    local v693 = v692 and v692.Name
    if v693 then
        p687 = v693
    elseif v688 then
        p687 = v688.Name or p687
    end
    return p687
end
local v_u_695 = 0
local function v_u_698() -- name: camTake
    -- upvalues: (ref) v_u_695, (copy) v_u_15, (copy) v_u_42
    v_u_695 = v_u_695 + 1
    if v_u_695 == 1 then
        local v696 = v_u_15.setCinematic
        pcall(v696, true)
        if v_u_42.dock then
            v_u_42.dock.Visible = false
        end
    end
    local v697 = workspace.CurrentCamera
    v697.CameraType = Enum.CameraType.Scriptable
    return v697
end
local function v_u_705(p699, p700) -- name: camTo
    -- upvalues: (copy) v_u_3
    local v701 = workspace.CurrentCamera
    local v702 = v701.CFrame
    local v703 = os.clock()
    while os.clock() - v703 < p700 do
        local v704 = (os.clock() - v703) / p700
        v701.CFrame = v702:Lerp(p699, v704 < 0.5 and 2 * v704 * v704 or 1 - (-2 * v704 + 2) ^ 2 / 2)
        v_u_3.RenderStepped:Wait()
    end
    v701.CFrame = p699
end
local function v_u_717(p706) -- name: camGive
    -- upvalues: (copy) v_u_22, (copy) v_u_705, (ref) v_u_695, (copy) v_u_15, (copy) v_u_42, (ref) v_u_37
    local v707 = workspace.CurrentCamera
    local v708 = v_u_22.Character
    local v709
    if v708 then
        v709 = v708:FindFirstChildOfClass("Humanoid")
    else
        v709 = v708
    end
    if v708 then
        v708 = v708:FindFirstChild("HumanoidRootPart")
    end
    if not v709 or (not v708 or v709.Health <= 0) then
        v708 = nil
    end
    if v708 and (p706 and p706 > 0) then
        local v710 = v708.CFrame.LookVector
        local v711 = v710.X
        local v712 = v710.Z
        local v713 = Vector3.new(v711, 0, v712)
        local v714 = v713.Magnitude > 0.01 and v713.Unit or Vector3.new(0, 0, 1)
        v_u_705(CFrame.lookAt(v708.Position - v714 * 14 + Vector3.new(0, 6, 0), v708.Position + v714 * 10 + Vector3.new(0, 2, 0)), p706)
    end
    local v715 = v_u_695 - 1
    v_u_695 = math.max(0, v715)
    if v_u_695 == 0 then
        v707.CameraType = Enum.CameraType.Custom
        local v716 = v_u_15.setCinematic
        pcall(v716, false)
        if v_u_42.dock then
            v_u_42.dock.Visible = v_u_37
        end
    end
end
local function v_u_725(p718, p719) -- name: camShake
    -- upvalues: (copy) v_u_3
    local v720 = workspace.CurrentCamera
    local v721 = v720.CFrame
    local v722 = os.clock()
    while os.clock() - v722 < p718 do
        local v723 = os.clock() - v722
        local v724 = (p719 or 0.25) * (1 - v723 / p718)
        v720.CFrame = v721 * CFrame.new(math.noise(v723 * 6, 1.3) * v724, math.noise(v723 * 6, 7.1) * v724, 0)
        v_u_3.RenderStepped:Wait()
    end
    v720.CFrame = v721
end
local function v_u_745(p_u_726, p727, p_u_728, p729) -- name: lightColumn
    -- upvalues: (copy) v_u_25, (copy) v_u_3
    local v_u_730 = p729 or 14
    local v_u_731 = Instance.new("Part")
    v_u_731.Name = "FrozenGlow"
    v_u_731.Anchored = true
    v_u_731.CanCollide = false
    v_u_731.CanQuery = false
    v_u_731.CanTouch = false
    v_u_731.CastShadow = false
    v_u_731.Shape = Enum.PartType.Cylinder
    v_u_731.Material = Enum.Material.Neon
    v_u_731.Color = p727
    v_u_731.Size = Vector3.new(0.2, 2.6, 2.6)
    v_u_731.CFrame = CFrame.new(p_u_726) * CFrame.Angles(0, 0, 1.5707963267948966)
    v_u_731.Transparency = 1
    local v732 = Instance.new("ParticleEmitter")
    v732.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    v732.Color = ColorSequence.new(p727:Lerp(v_u_25, 0.5), p727)
    v732.LightEmission = 0.5
    v732.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 0) })
    v732.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
    v732.Lifetime = NumberRange.new(0.8, 1.4)
    v732.Speed = NumberRange.new(4, 9)
    v732.SpreadAngle = Vector2.new(30, 30)
    v732.EmissionDirection = Enum.NormalId.Right
    v732.Rate = 0
    v732.Parent = v_u_731
    v_u_731.Parent = workspace
    v732:Emit(40)
    task.spawn(function()
        -- upvalues: (copy) p_u_728, (copy) v_u_731, (ref) v_u_730, (copy) p_u_726, (ref) v_u_3
        local v733 = os.clock()
        while os.clock() - v733 < p_u_728 and v_u_731.Parent do
            local v734 = (os.clock() - v733) / p_u_728
            local v735 = v734 / 0.25
            local v736 = math.min(1, v735)
            local v737 = v_u_731
            local v738 = v_u_730 * v736
            v737.Size = Vector3.new(v738, 2.6, 2.6)
            local v739 = v_u_731
            local v740 = CFrame.new
            local v741 = p_u_726
            local v742 = v_u_730 * v736 / 2
            v739.CFrame = v740(v741 + Vector3.new(0, v742, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
            local v743 = v_u_731
            local v744 = (v734 - 0.55) / 0.45
            v743.Transparency = math.max(0, v744) * 0.45 + 0.55
            v_u_3.RenderStepped:Wait()
        end
        v_u_731:Destroy()
    end)
end
local function v_u_749(p746) -- name: popSlot
    -- upvalues: (copy) v_u_42, (copy) v_u_12
    local v747 = v_u_42.relicSlots
    if v747 then
        v747 = v_u_42.relicSlots[p746]
    end
    if v747 then
        local v748 = v747.cell:FindFirstChild("Pop") or Instance.new("UIScale")
        v748.Name = "Pop"
        v748.Parent = v747.cell
        v748.Scale = 1.5
        v_u_12.ScaleTo(v748, 0.45, 1, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end
end
local function v_u_755() -- name: showChamber
    -- upvalues: (ref) v_u_38, (ref) v_u_37, (ref) v_u_695, (copy) v_u_15, (copy) v_u_42, (copy) v_u_705, (copy) v_u_11, (copy) v_u_234, (copy) v_u_30, (copy) v_u_25, (copy) v_u_3, (copy) v_u_717
    local v750 = v_u_38
    if v750 then
        v750 = v_u_38:FindFirstChild("RelicGate")
    end
    if v750 then
        v750 = v750:FindFirstChild("Door")
    end
    if v750 and v_u_37 then
        local v751 = v750:GetBoundingBox().Position
        v_u_695 = v_u_695 + 1
        if v_u_695 == 1 then
            local v752 = v_u_15.setCinematic
            pcall(v752, true)
            if v_u_42.dock then
                v_u_42.dock.Visible = false
            end
        end
        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
        v_u_705(CFrame.lookAt(v751 + Vector3.new(-12, 6, -32), v751 + Vector3.new(-8, 0, 0)), 1.5)
        v_u_11.Play("Reveal")
        v_u_234("THE RELIC CHAMBER", "Bring all 6 relics to its door: talk to Ice Gramps!", v_u_30, v_u_25, 3.4)
        local v753 = os.clock()
        local v754 = workspace.CurrentCamera.CFrame
        while os.clock() - v753 < 3 do
            workspace.CurrentCamera.CFrame = v754 * CFrame.new(0, 0, -1.2 * (os.clock() - v753))
            v_u_3.RenderStepped:Wait()
        end
        v_u_717(1.1)
    end
end
local function v_u_761(p756, p757) -- name: relicReveal
    -- upvalues: (copy) v_u_24, (copy) v_u_34, (copy) v_u_11, (copy) v_u_234, (copy) v_u_31, (copy) v_u_25, (copy) v_u_745, (copy) v_u_2, (copy) v_u_611, (copy) v_u_749, (copy) v_u_755
    local v758 = v_u_24.RelicById
    if v758 then
        v758 = v_u_24.RelicById[p756.Id]
    end
    local v759 = v758 and v758.Color or v_u_34
    v_u_11.Play("Shing")
    v_u_11.Play("Sparkle", {
        ["volume"] = 0.7
    })
    v_u_234("RELIC FOUND: " .. string.upper(v758 and v758.Name or p756.Id) .. "!", "Put it in the Relic Chamber\'s door (" .. (p756.Count or 1) .. " of " .. #v_u_24.Relics .. ")", v_u_31, v_u_25, 4)
    v_u_745(p757, v759, 3.2, 16)
    local v760 = v_u_2.FrozenAssets.Relics:FindFirstChild(p756.Id)
    if v760 then
        v_u_611(v760:Clone(), p757 + Vector3.new(0, 1.5, 0), 3.6, 2.6)
    end
    task.delay(0.6, v_u_749, p756.Id)
    if p756.Count == 1 then
        task.wait(0.9)
        v_u_755()
    end
end
local v_u_762 = Color3.fromRGB(92, 160, 222)
local function v_u_768() -- name: talkGramps
    -- upvalues: (ref) v_u_37, (copy) v_u_18, (copy) v_u_24, (ref) v_u_36, (copy) v_u_762
    if v_u_37 and v_u_18.say then
        local v763 = 0
        local v764 = 0
        for _, v765 in ipairs(v_u_24.Relics) do
            if v_u_36.Relics and v_u_36.Relics[v765.Id] then
                v763 = v763 + 1
            end
            if not (v_u_36.Placed and v_u_36.Placed[v765.Id]) then
                continue
            end
            v764 = v764 + 1
        end
        local v766
        if v_u_36.Open then
            v766 = { "Ho ho! You opened the Sanctuary, just like I knew you would.", "Net at its pool for the BLIZZARD DRAGON. Hold on tight: it fights back!" }
        elseif v763 == 0 then
            v766 = { "Brr, hello there! I\'m Ice Gramps. Behind me is the Relic Chamber.", "Collect all 6 relics, then come back to me!", "Relics are caught while you net fish. The deeper your drill digs, the more relics you can find!" }
        elseif v764 < v763 then
            v766 = { "Ooh, you found " .. v763 .. " of the 6 relics!", "Put them in the door\'s slots, then keep netting deeper for the rest. Come back to me when you have all 6!" }
        else
            v766 = { "You\'ve placed " .. v764 .. " of the 6 relics. Splendid!", "The rest are deeper down: upgrade your drill, net deeper, and come back to me!" }
        end
        local v767 = {
            ["who"] = "ICE GRAMPS",
            ["color"] = nil,
            ["color"] = v_u_762
        }
        v_u_18.say(v766, v767)
    end
end
local function v_u_816(p_u_769, p_u_770, p771) -- name: leviUp
    -- upvalues: (copy) v_u_514, (copy) v_u_520, (copy) v_u_3
    v_u_514(p_u_769)
    local _, v772 = p_u_769:GetBoundingBox()
    local v773 = p_u_769:GetScale()
    local v774 = v772.Z
    local v775 = v772.X
    local v776 = p771 / math.max(v774, v775, 0.1)
    p_u_769:ScaleTo(v773 * math.clamp(v776, 0.05, 8))
    local v777 = workspace.CurrentCamera
    local v778 = v777.CFrame.Position.X - p_u_770.X
    local v779 = v777.CFrame.Position.Z - p_u_770.Z
    local v780 = Vector3.new(v778, 0, v779)
    local v_u_781 = v780.Magnitude > 0.01 and v780.Unit or Vector3.new(0, 0, 1)
    local v_u_782 = CFrame.lookAt(Vector3.new(0, 0, 0), v_u_781) * CFrame.Angles(0.6632251157578453, 0, 0)
    local v783, v_u_784 = p_u_769:GetBoundingBox()
    local v785 = p_u_769:GetPivot():PointToObjectSpace(v783.Position)
    local v786 = v_u_784.Y * 0.18
    local v_u_787 = p_u_770 + Vector3.new(0, v786, 0) - v_u_782:VectorToWorldSpace(v785)
    local v788 = v_u_784.Y + 6
    local v_u_789 = v_u_787 - Vector3.new(0, v788, 0)
    p_u_769:PivotTo(CFrame.new(v_u_789) * v_u_782)
    p_u_769.Parent = workspace
    v_u_520(p_u_770, true)
    local v_u_790 = {
        ["m"] = nil,
        ["stop"] = false,
        ["midW"] = nil,
        ["nose"] = nil,
        ["head"] = nil,
        ["m"] = p_u_769,
        ["midW"] = v_u_782:VectorToWorldSpace(v785)
    }
    local v791 = v_u_782.LookVector
    local v792 = v_u_784.Z
    local v793 = v_u_784.X
    v_u_790.nose = v791 * math.max(v792, v793) * 0.4
    v_u_790.head = p_u_769:FindFirstChild("Neck3", true) or p_u_769:FindFirstChild("Head", true)
    task.spawn(function()
        -- upvalues: (copy) v_u_790, (copy) p_u_769, (copy) v_u_789, (copy) v_u_787, (ref) v_u_781, (copy) v_u_782, (ref) v_u_3, (ref) v_u_520, (copy) p_u_770, (copy) v_u_784
        local v794 = os.clock()
        while not v_u_790.stop and p_u_769.Parent do
            local v795 = os.clock() - v794
            local v796 = v795 / 1
            local v797 = 1 - (1 - math.min(1, v796)) ^ 3
            v_u_790.liftNow = (v_u_790.liftNow or 0) + ((v_u_790.lift or 0) - (v_u_790.liftNow or 0)) * 0.15
            v_u_790.kick = (v_u_790.kick or 0) * 0.9
            v_u_790.thrash = (v_u_790.thrash or 0) * 0.95
            v_u_790.pullNow = (v_u_790.pullNow or 0) + ((v_u_790.pull or 0) - (v_u_790.pullNow or 0)) * 0.08
            local v798 = 1 + 2.5 * v_u_790.thrash
            local v799 = v_u_789:Lerp(v_u_787, v797)
            local v800 = v795 * 3.1
            local v801 = math.sin(v800) * 0.5 * v797 + v_u_790.liftNow
            local v802 = v799 + Vector3.new(0, v801, 0) + v_u_781 * (v_u_790.pullNow * (v_u_790.reach or 6) - v_u_790.kick)
            v_u_790.at = v802
            local v803 = p_u_769
            local v804 = CFrame.new(v802) * v_u_782
            local v805 = CFrame.Angles
            local v806 = v795 * 2.3
            local v807 = math.sin(v806) * 0.08 * v798 + v_u_790.kick * 0.04
            local v808 = v795 * 1.7 * (1 + v_u_790.thrash)
            local v809 = math.sin(v808) * 0.22 * v798
            local v810 = v795 * 2.9
            v803:PivotTo(v804 * v805(v807, v809, math.sin(v810) * 0.06 * v798))
            v_u_3.RenderStepped:Wait()
        end
        if v_u_790.sink and p_u_769.Parent then
            local v811 = p_u_769:GetPivot()
            local v812 = os.clock()
            v_u_520(p_u_770, true)
            while os.clock() - v812 < 0.9 do
                local v813 = (os.clock() - v812) / 0.9
                local v814 = p_u_769
                local v815 = (v_u_784.Y + 6) * v813 * v813
                v814:PivotTo(v811 - Vector3.new(0, v815, 0))
                v_u_3.RenderStepped:Wait()
            end
            p_u_769:Destroy()
        end
        v_u_790.done = true
    end)
    return v_u_790
end
local v_u_817 = {
    ".XX.XX.",
    "XXXXXXX",
    "XXXXXXX",
    ".XXXXX.",
    "..XXX..",
    "...X..."
}
local v_u_818 = {}
local function v_u_832(p819, p820) -- name: heartIcon
    -- upvalues: (copy) v_u_817
    local v821 = {
        ["Name"] = "Heart",
        ["BackgroundTransparency"] = 1,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 43,
        ["Position"] = UDim2.fromOffset(p820, 0),
        ["Size"] = UDim2.fromOffset(35, 30)
    }
    local v822 = Instance.new("Frame")
    v822.BorderSizePixel = 0
    for v823, v824 in pairs(v821) do
        v822[v823] = v824
    end
    v822.Parent = p819
    for v825, v826 in ipairs(v_u_817) do
        for v827 = 1, #v826 do
            if string.sub(v826, v827, v827) ~= "X" then
                continue
            end
            local v828 = {
                ["Name"] = "Px",
                ["Position"] = nil,
                ["Size"] = nil,
                ["BackgroundColor3"] = nil,
                ["ZIndex"] = 44,
                ["Position"] = UDim2.fromOffset((v827 - 1) * 5, (v825 - 1) * 5),
                ["Size"] = UDim2.fromOffset(5, 5),
                ["BackgroundColor3"] = Color3.fromRGB(236, 56, 70)
            }
            local v829 = Instance.new("Frame")
            v829.BorderSizePixel = 0
            for v830, v831 in pairs(v828) do
                v829[v830] = v831
            end
            v829.Parent = v822
        end
    end
    return v822
end
local function v_u_922() -- name: buildRing
    -- upvalues: (copy) v_u_42, (copy) v_u_818, (copy) v_u_14, (copy) v_u_30, (copy) v_u_24, (copy) v_u_832, (copy) v_u_32, (copy) v_u_33, (copy) v_u_25, (copy) v_u_34, (copy) v_u_31, (copy) v_u_21, (copy) v_u_29
    local v833 = v_u_42.gui
    local v834 = {
        ["Name"] = "Ring",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["Visible"] = false,
        ["ZIndex"] = 40,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.55),
        ["Size"] = UDim2.fromOffset(420, 470)
    }
    local v835 = Instance.new("Frame")
    v835.BorderSizePixel = 0
    for v836, v837 in pairs(v834) do
        v835[v836] = v837
    end
    v835.Parent = v833
    v_u_818.root = v835
    v_u_818.pop = Instance.new("UIScale")
    v_u_818.pop.Parent = v835
    local v838 = Instance.new("ScreenGui")
    v838.Name = "FrozenRingTap"
    v838.ResetOnSpawn = false
    v838.IgnoreGuiInset = true
    v838.DisplayOrder = 13
    v838.Parent = v_u_42.gui.Parent
    local v839 = Instance.new("TextButton")
    v839.Name = "Catcher"
    v839.Text = ""
    v839.AutoButtonColor = false
    v839.BackgroundTransparency = 1
    v839.Size = UDim2.fromScale(1, 1)
    v839.Visible = false
    v839.Parent = v838
    v_u_818.catcher = v839
    local v840 = v_u_14.text(v835, "REEL IT IN!", {
        ["Name"] = "Title",
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 4,
        ["ZIndex"] = 43,
        ["Size"] = UDim2.fromOffset(420, 46),
        ["Position"] = UDim2.fromOffset(0, 0)
    })
    v_u_818.titleGrad = v_u_14.gradient(v840, v_u_30, 90)
    v_u_818.title = v840
    local v841 = {
        ["Name"] = "Hearts",
        ["BackgroundTransparency"] = 1,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 42,
        ["Position"] = UDim2.fromOffset(16, 52),
        ["Size"] = UDim2.fromOffset(130, 30)
    }
    local v842 = Instance.new("Frame")
    v842.BorderSizePixel = 0
    for v843, v844 in pairs(v841) do
        v842[v843] = v844
    end
    v842.Parent = v835
    v_u_818.hearts = {}
    for v845 = 1, v_u_24.Leviathan.Catch and v_u_24.Leviathan.Catch.Hearts or 3 do
        v_u_818.hearts[v845] = v_u_832(v842, (v845 - 1) * 42)
    end
    local v846 = {
        ["Name"] = "Pips",
        ["BackgroundTransparency"] = 1,
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 42,
        ["AnchorPoint"] = Vector2.new(1, 0),
        ["Position"] = UDim2.new(1, -16, 0, 54),
        ["Size"] = UDim2.fromOffset(170, 26)
    }
    local v847 = Instance.new("Frame")
    v847.BorderSizePixel = 0
    for v848, v849 in pairs(v846) do
        v847[v848] = v849
    end
    v847.Parent = v835
    v_u_818.pips = {}
    for v850 = 1, v_u_24.Leviathan.Catch and v_u_24.Leviathan.Catch.Hits or 5 do
        local v851 = {
            ["Name"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 43,
            ["Name"] = "Pip" .. v850,
            ["Position"] = UDim2.fromOffset((v850 - 1) * 34, 0),
            ["Size"] = UDim2.fromOffset(26, 26),
            ["BackgroundColor3"] = v_u_32
        }
        local v852 = Instance.new("Frame")
        v852.BorderSizePixel = 0
        for v853, v854 in pairs(v851) do
            v852[v853] = v854
        end
        v852.Parent = v847
        v_u_14.stroke(v852, 2.5, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
        v_u_818.pips[v850] = v852
    end
    local v855 = {
        ["Name"] = "Dial",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["ZIndex"] = 41,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromOffset(210, 280),
        ["Size"] = UDim2.fromOffset(276, 276)
    }
    local v856 = Instance.new("Frame")
    v856.BorderSizePixel = 0
    for v857, v858 in pairs(v855) do
        v856[v857] = v858
    end
    v856.Parent = v835
    v_u_818.dial = v856
    local v859 = {
        ["Name"] = "Back",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["BackgroundTransparency"] = 0.25,
        ["Rotation"] = 45,
        ["ZIndex"] = 41,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.fromOffset(210, 210),
        ["BackgroundColor3"] = v_u_32
    }
    local v860 = Instance.new("Frame")
    v860.BorderSizePixel = 0
    for v861, v862 in pairs(v859) do
        v860[v861] = v862
    end
    v860.Parent = v856
    v_u_818.segs = {}
    for v863 = 1, 48 do
        local v864 = (v863 - 1) / 48 * 360
        local v865 = math.rad(v864)
        local v866 = {
            ["Name"] = nil,
            ["AnchorPoint"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["Rotation"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 42,
            ["Name"] = "Seg" .. v863,
            ["AnchorPoint"] = Vector2.new(0.5, 0.5),
            ["Position"] = UDim2.new(0.5, math.sin(v865) * 118, 0.5, -math.cos(v865) * 118),
            ["Size"] = UDim2.fromOffset(13, 22),
            ["Rotation"] = v864,
            ["BackgroundColor3"] = v_u_33
        }
        local v867 = Instance.new("Frame")
        v867.BorderSizePixel = 0
        for v868, v869 in pairs(v866) do
            v867[v868] = v869
        end
        v867.Parent = v856
        local v870 = Color3.fromRGB(8, 16, 34)
        v_u_14.stroke(v867, 1.5, v870 or v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
        v_u_818.segs[v863] = {
            ["f"] = v867,
            ["a"] = v864
        }
    end
    local v871 = {
        ["Name"] = "Spinner",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["ZIndex"] = 45,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.fromOffset(276, 276)
    }
    local v872 = Instance.new("Frame")
    v872.BorderSizePixel = 0
    for v873, v874 in pairs(v871) do
        v872[v873] = v874
    end
    v872.Parent = v856
    local v875 = {
        ["Name"] = "Needle",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 45,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.fromOffset(8, 122),
        ["BackgroundColor3"] = v_u_25
    }
    local v876 = Instance.new("Frame")
    v876.BorderSizePixel = 0
    for v877, v878 in pairs(v875) do
        v876[v877] = v878
    end
    v876.Parent = v872
    local v879 = v_u_32
    v_u_14.stroke(v876, 2, v879 or v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v880 = {
        ["Name"] = "Tip",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Rotation"] = 45,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 46,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.new(0.5, 0, 0.5, -118),
        ["Size"] = UDim2.fromOffset(20, 20),
        ["BackgroundColor3"] = v_u_25
    }
    local v881 = Instance.new("Frame")
    v881.BorderSizePixel = 0
    for v882, v883 in pairs(v880) do
        v881[v882] = v883
    end
    v881.Parent = v872
    local v884 = v_u_32
    v_u_14.stroke(v881, 3, v884 or v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    v_u_818.needle = v872
    v_u_818.tip = v881
    local v885 = {
        ["Name"] = "Hub",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["Rotation"] = 45,
        ["ZIndex"] = 46,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.fromOffset(26, 26),
        ["BackgroundColor3"] = v_u_34
    }
    local v886 = Instance.new("Frame")
    v886.BorderSizePixel = 0
    for v887, v888 in pairs(v885) do
        v886[v887] = v888
    end
    v886.Parent = v856
    local v889 = v_u_32
    v_u_14.stroke(v886, 2.5, v889 or v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    v_u_818.hint = v_u_14.text(v835, "TAP, CLICK OR PRESS F WHEN THE NEEDLE\'S IN THE GREEN!", {
        ["Name"] = "Hint",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Stroke"] = 2.5,
        ["ZIndex"] = 43,
        ["Font"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.new(0.5, 0, 1, 0),
        ["Size"] = UDim2.fromOffset(440, 26),
        ["Font"] = v_u_14.FontBold
    })
    local v890 = {
        ["Name"] = "Timer",
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 42,
        ["Position"] = UDim2.fromOffset(60, 422),
        ["Size"] = UDim2.fromOffset(300, 14),
        ["BackgroundColor3"] = v_u_32
    }
    local v891 = Instance.new("Frame")
    v891.BorderSizePixel = 0
    for v892, v893 in pairs(v890) do
        v891[v892] = v893
    end
    v891.Parent = v835
    v_u_14.stroke(v891, 2.5, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v894 = v_u_818
    local v895 = {
        ["Name"] = "Fill",
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 43,
        ["Size"] = UDim2.fromScale(1, 1),
        ["BackgroundColor3"] = Color3.fromRGB(255, 214, 90)
    }
    local v896 = Instance.new("Frame")
    v896.BorderSizePixel = 0
    for v897, v898 in pairs(v895) do
        v896[v897] = v898
    end
    v896.Parent = v891
    v894.timerFill = v896
    local v899 = {
        ["Name"] = "Pull",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["Visible"] = false,
        ["ZIndex"] = 41,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromOffset(210, 280),
        ["Size"] = UDim2.fromOffset(96, 250),
        ["BackgroundColor3"] = v_u_32
    }
    local v900 = Instance.new("Frame")
    v900.BorderSizePixel = 0
    for v901, v902 in pairs(v899) do
        v900[v901] = v902
    end
    v900.Parent = v835
    v_u_14.stroke(v900, 4, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v903 = v_u_818
    local v904 = {
        ["Name"] = "Fill",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 42,
        ["AnchorPoint"] = Vector2.new(0.5, 1),
        ["Position"] = UDim2.new(0.5, 0, 1, -6),
        ["Size"] = UDim2.new(1, -12, 0, 0),
        ["BackgroundColor3"] = Color3.fromRGB(96, 236, 120)
    }
    local v905 = Instance.new("Frame")
    v905.BorderSizePixel = 0
    for v906, v907 in pairs(v904) do
        v905[v906] = v907
    end
    v905.Parent = v900
    v903.pullFill = v905
    for v908 = 1, 3 do
        local v909 = {
            ["Name"] = "Tick",
            ["Position"] = nil,
            ["Size"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 43,
            ["Position"] = UDim2.new(0, 6, v908 / 4, 0),
            ["Size"] = UDim2.new(1, -12, 0, 2),
            ["BackgroundColor3"] = v_u_33
        }
        local v910 = Instance.new("Frame")
        v910.BorderSizePixel = 0
        for v911, v912 in pairs(v909) do
            v910[v911] = v912
        end
        v910.Parent = v900
    end
    v_u_818.pull = v900
    v_u_818.tapWord = v_u_14.text(v835, "TAP!", {
        ["Name"] = "Tap",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Stroke"] = 4,
        ["ZIndex"] = 43,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromOffset(330, 280),
        ["Size"] = UDim2.fromOffset(150, 64)
    })
    v_u_14.gradient(v_u_818.tapWord, v_u_31, 90)
    v_u_21.words(v_u_818.tapWord, {
        ["Mouse"] = "TAP!"
    }, Enum.KeyCode.ButtonA)
    v_u_818.tapWord.Visible = false
    local v913 = {
        ["Name"] = "Lost",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["Visible"] = false,
        ["ZIndex"] = 50,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromOffset(210, 280),
        ["Size"] = UDim2.fromOffset(360, 170),
        ["BackgroundColor3"] = v_u_32
    }
    local v914 = Instance.new("Frame")
    v914.BorderSizePixel = 0
    for v915, v916 in pairs(v913) do
        v914[v915] = v916
    end
    v914.Parent = v835
    v_u_14.stroke(v914, 4, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v917 = v_u_14.text(v914, "IT BROKE FREE!", {
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 3.5,
        ["ZIndex"] = 51,
        ["Size"] = UDim2.fromOffset(340, 40),
        ["Position"] = UDim2.fromOffset(10, 10)
    })
    v_u_14.gradient(v917, { Color3.fromRGB(255, 200, 200), v_u_29(255, 90, 90) }, 90)
    v_u_14.text(v914, "It\'s still on your line: try again as many times as you like!", {
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 2,
        ["ZIndex"] = 51,
        ["Font"] = nil,
        ["Size"] = UDim2.fromOffset(320, 40),
        ["Position"] = UDim2.fromOffset(20, 52),
        ["Font"] = v_u_14.FontBold
    }).TextWrapped = true
    local v918 = v_u_14.button(v914, "TRY AGAIN", v_u_14.Green, {
        ["Name"] = "Again",
        ["Square"] = true,
        ["Size"] = nil,
        ["Position"] = nil,
        ["ZIndex"] = 52,
        ["Size"] = UDim2.fromOffset(196, 54),
        ["Position"] = UDim2.fromOffset(14, 104)
    })
    local v919 = v_u_14.button(v914, "LATER", v_u_14.Gray, {
        ["Name"] = "Later",
        ["Square"] = true,
        ["Size"] = nil,
        ["Position"] = nil,
        ["ZIndex"] = 52,
        ["Size"] = UDim2.fromOffset(126, 54),
        ["Position"] = UDim2.fromOffset(220, 104)
    })
    local v920 = v_u_818
    local v921 = v_u_818
    v_u_818.lost = v914
    v920.again = v918
    v921.later = v919
end
local function v_u_928(p923, p924) -- name: paintZone
    -- upvalues: (copy) v_u_818, (copy) v_u_33
    for _, v925 in ipairs(v_u_818.segs) do
        local v926 = (v925.a - p923 + 180) % 360 - 180
        local v927 = math.abs(v926) <= p924
        v925.f.BackgroundColor3 = v927 and Color3.fromRGB(96, 236, 120) or v_u_33
    end
end
local function v_u_983(p929) -- name: ringGame
    -- upvalues: (copy) v_u_818, (copy) v_u_922, (copy) v_u_24, (copy) v_u_32, (copy) v_u_42, (ref) v_u_695, (copy) v_u_30, (copy) v_u_21, (copy) v_u_12, (copy) v_u_928, (copy) v_u_8, (copy) v_u_6, (copy) v_u_11, (copy) v_u_25, (ref) v_u_37, (copy) v_u_3
    if not v_u_818.root then
        v_u_922()
    end
    local v930 = v_u_24.Leviathan.Catch or {
        ["Hits"] = 5,
        ["Hearts"] = 3
    }
    local v931 = v930.Hearts
    local v932 = 0
    for v933, v934 in ipairs(v_u_818.hearts) do
        for _, v935 in ipairs(v934:GetChildren()) do
            v935.BackgroundColor3 = Color3.fromRGB(236, 56, 70)
        end
        v934.Visible = v933 <= v930.Hearts
    end
    for _, v936 in ipairs(v_u_818.pips) do
        v936.BackgroundColor3 = v_u_32
    end
    v_u_818.lost.Visible = false
    v_u_818.root.Visible = true
    v_u_818.catcher.Visible = true
    if v_u_42.dock then
        v_u_42.dock.Visible = false
    end
    v_u_818.dial.Visible = true
    v_u_818.pull.Visible = false
    v_u_818.tapWord.Visible = false
    v_u_818.title.Text = "REEL IT IN!"
    v_u_818.titleGrad.Color = ColorSequence.new(v_u_30[1], v_u_30[2])
    v_u_21.words(v_u_818.hint, {
        ["Mouse"] = "TAP, CLICK OR PRESS F WHEN THE NEEDLE\'S IN THE GREEN!",
        ["Touch"] = "TAP WHEN THE NEEDLE\'S IN THE GREEN!",
        ["Gamepad"] = "WHEN THE NEEDLE\'S IN THE GREEN!"
    }, Enum.KeyCode.ButtonA)
    v_u_818.timerFill.Size = UDim2.fromScale(1, 1)
    v_u_818.timerFill.BackgroundColor3 = Color3.fromRGB(255, 214, 90)
    v_u_818.pop.Scale = 0.6
    v_u_12.Pop(v_u_818.pop, 0.6, 0.3)
    local v_u_937 = math.random(0, 359)
    local v938 = v930.Speed or 165
    local v939 = v930.Half or 28
    local v940 = (v_u_937 + 150 + math.random(0, 60)) % 360
    local v941 = os.clock()
    local v942 = v930.Seconds or 12
    v_u_928(v940, v939)
    local v_u_943 = false
    local v_u_944 = v_u_937
    local v947 = v_u_8.InputBegan:Connect(function(p945)
        -- upvalues: (ref) v_u_943, (ref) v_u_944, (ref) v_u_937
        local v946 = p945.UserInputType
        if (v946 == Enum.UserInputType.MouseButton1 or v946 == Enum.UserInputType.Touch) and not v_u_943 then
            v_u_943 = true
            v_u_944 = v_u_937
        end
    end)
    v_u_6:BindActionAtPriority("FrozenRing", function(_, p948)
        -- upvalues: (ref) v_u_943, (ref) v_u_944, (ref) v_u_937
        if p948 == Enum.UserInputState.Begin and not v_u_943 then
            v_u_943 = true
            v_u_944 = v_u_937
        end
        return Enum.ContextActionResult.Sink
    end, false, Enum.ContextActionPriority.High.Value + 1, Enum.KeyCode.F, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonR2)
    local v949 = os.clock()
    local v950 = v_u_944
    local v951 = v_u_943
    local v952 = v_u_937
    local v953 = nil
    local v954 = 0
    local v955 = 0
    while v953 == nil do
        local v956 = os.clock()
        local v957 = v956 - v949
        v949 = v956
        v_u_937 = (v952 + v938 * v957) % 360
        v_u_818.needle.Rotation = v_u_937
        local v958 = 1 - (v956 - v941) / v942
        v_u_818.timerFill.Size = UDim2.fromScale(math.clamp(v958, 0, 1), 1)
        v_u_818.timerFill.BackgroundColor3 = v958 < 0.3 and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(255, 214, 90)
        if v958 <= 0 then
            v_u_11.Play("Error")
            v953 = false
            break
        end
        local v959 = (v_u_937 - v940 + 180) % 360 - 180
        local v960 = math.abs(v959) <= v939 + 4
        v_u_818.tip.BackgroundColor3 = v960 and Color3.fromRGB(120, 255, 140) or v_u_25
        if v956 < v955 then
            v_u_818.dial.Position = UDim2.fromOffset(210 + math.noise(v956 * 30, 2) * 8, 280 + math.noise(v956 * 30, 9) * 4)
        else
            v_u_818.dial.Position = UDim2.fromOffset(210, 280)
        end
        if v951 then
            v_u_943 = false
            local v961 = (v950 - v940 + 180) % 360 - 180
            local v962
            if -(v939 + 9) <= v961 then
                v962 = v961 <= v939 + 9 + v938 * 0.1
            else
                v962 = false
            end
            if v962 or v956 - v954 > 0.25 then
                v954 = v956
                if v962 then
                    v932 = v932 + 1
                    v_u_11.Play("Perfect", {
                        ["pitch"] = v932 * 0.06 + 0.9
                    })
                    local v963 = v_u_818.pips[v932]
                    if v963 then
                        v963.BackgroundColor3 = Color3.fromRGB(96, 236, 120)
                    end
                    v_u_818.pop.Scale = 1.08
                    v_u_12.ScaleTo(v_u_818.pop, 0.25, 1, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    if p929 and p929.onHit then
                        p929.onHit(v932, v930.Hits)
                    end
                    if v930.Hits <= v932 then
                        v953 = true
                        break
                    end
                    v938 = v938 * (v930.SpeedUp or 1.14)
                    local v964 = v930.MinHalf or 16
                    local v965 = v939 - (v930.Shrink or 2.5)
                    v939 = math.max(v964, v965)
                    v940 = (v_u_937 + 120 + math.random(0, 120)) % 360
                    v_u_928(v940, v939)
                    v951 = v_u_943
                    v952 = v_u_937
                else
                    v931 = v931 - 1
                    v_u_11.Play("Error")
                    v955 = v956 + 0.35
                    if p929 and p929.onMiss then
                        p929.onMiss(v931)
                    end
                    local v966 = v_u_818.hearts[v931 + 1]
                    if v966 then
                        v951 = v_u_943
                        v952 = v_u_937
                        for _, v967 in ipairs(v966:GetChildren()) do
                            v967.BackgroundColor3 = Color3.fromRGB(60, 66, 84)
                        end
                    else
                        v951 = v_u_943
                        v952 = v_u_937
                    end
                    if v931 <= 0 then
                        v953 = false
                        break
                    end
                end
            else
                v951 = v_u_943
                v952 = v_u_937
            end
        else
            v952 = v_u_937
        end
        if not v_u_37 then
            v953 = nil
            break
        end
        v_u_3.RenderStepped:Wait()
    end
    if v953 == true then
        v953 = nil
        v_u_943 = false
        v_u_818.dial.Visible = false
        v_u_818.pull.Visible = true
        v_u_818.tapWord.Visible = true
        v_u_818.title.Text = "PULL IT UP!"
        v_u_21.words(v_u_818.hint, {
            ["Mouse"] = "TAP, CLICK OR PRESS F AS FAST AS YOU CAN!",
            ["Touch"] = "TAP AS FAST AS YOU CAN!",
            ["Gamepad"] = "AS FAST AS YOU CAN!"
        }, Enum.KeyCode.ButtonA)
        v_u_818.pullFill.Size = UDim2.new(1, -12, 0, 0)
        v_u_11.Play("Roar", {
            ["volume"] = 0.5
        })
        if p929 and p929.onPullStart then
            p929.onPullStart()
        end
        local v968 = os.clock()
        local v969 = v930.PullSeconds or 8
        local v970 = v968
        local v971 = v_u_943
        local v972 = 0
        while v953 == nil do
            local v973 = os.clock()
            local v974 = v973 - v968
            local v975 = v972 - (v930.Drain or 0.1) * v974
            v972 = math.max(0, v975)
            if v971 then
                v_u_943 = false
                v972 = v972 + (v930.Tap or 0.06)
                v_u_11.Play("Click", {
                    ["volume"] = 0.45,
                    ["pitch"] = nil,
                    ["pitch"] = math.min(v972, 1) * 0.5 + 0.85
                })
                if p929 and p929.onTap then
                    p929.onTap(v972)
                end
                v_u_818.pop.Scale = 1.04
                v_u_12.ScaleTo(v_u_818.pop, 0.12, 1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                v971 = v_u_943
            end
            v_u_818.pullFill.Size = UDim2.new(1, -12, 0, math.clamp(v972, 0, 1) * 238)
            local v976 = v_u_818.tapWord
            local v977 = v973 * 9
            v976.Rotation = math.sin(v977) * 6
            if p929 then
                p929.lift = math.clamp(v972, 0, 1) * 3
                p929.pull = math.clamp(v972, 0, 1) * 0.7 + 0.3
            end
            local v978 = 1 - (v973 - v970) / v969
            v_u_818.timerFill.Size = UDim2.fromScale(math.clamp(v978, 0, 1), 1)
            v_u_818.timerFill.BackgroundColor3 = v978 < 0.3 and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(255, 214, 90)
            if v972 >= 1 then
                v953 = true
                break
            end
            if v978 <= 0 then
                v_u_11.Play("Error")
                v953 = false
                break
            end
            if not v_u_37 then
                v953 = nil
                break
            end
            v_u_3.RenderStepped:Wait()
            v968 = v973
        end
        v_u_818.pull.Visible = false
        v_u_818.tapWord.Visible = false
        v_u_818.dial.Visible = true
        if p929 and v953 ~= true then
            p929.lift = 0
        end
    end
    v947:Disconnect()
    v_u_6:UnbindAction("FrozenRing")
    v_u_818.catcher.Visible = false
    if v953 ~= false then
        v_u_818.root.Visible = false
        if v953 ~= true and (v_u_42.dock and v_u_695 == 0) then
            v_u_42.dock.Visible = true
        end
        return v953
    end
    if p929 and p929.onLost then
        p929.onLost()
    end
    v_u_818.lost.Visible = true
    local v_u_979 = nil
    local v980 = v_u_818.again.Activated:Connect(function()
        -- upvalues: (ref) v_u_979
        v_u_979 = true
    end)
    local v981 = v_u_818.later.Activated:Connect(function()
        -- upvalues: (ref) v_u_979
        v_u_979 = false
    end)
    v_u_21.focus(v_u_818.lost, v_u_818.again, function()
        -- upvalues: (ref) v_u_979
        v_u_979 = false
    end)
    local v982 = os.clock()
    while v_u_979 == nil and (v_u_37 and os.clock() - v982 < 60) do
        task.wait()
    end
    v980:Disconnect()
    v981:Disconnect()
    v_u_818.lost.Visible = false
    v_u_818.root.Visible = false
    if v_u_42.dock and v_u_695 == 0 then
        v_u_42.dock.Visible = true
    end
    return false, v_u_979 == true
end
local function v_u_1106(p_u_984, p_u_985) -- name: leviFight
    -- upvalues: (copy) v_u_42, (ref) v_u_695, (copy) v_u_15, (copy) v_u_22, (copy) v_u_29, (copy) v_u_3, (copy) v_u_34, (copy) v_u_818, (copy) v_u_30, (copy) v_u_4, (copy) v_u_11, (copy) v_u_31, (copy) v_u_520, (copy) v_u_717
    local v_u_986 = {
        ["drive"] = true,
        ["pull"] = 0,
        ["frost"] = 0.25
    }
    v_u_42.leviFight = v_u_986
    v_u_695 = v_u_695 + 1
    if v_u_695 == 1 then
        local v987 = v_u_15.setCinematic
        pcall(v987, true)
        if v_u_42.dock then
            v_u_42.dock.Visible = false
        end
    end
    local v_u_988 = workspace.CurrentCamera
    v_u_988.CameraType = Enum.CameraType.Scriptable
    local v_u_989 = v_u_42.biteFov or v_u_988.FieldOfView
    local v990 = v_u_22.Character
    v990 = v990
    local v991
    if v990 then
        v991 = v990:FindFirstChildOfClass("Humanoid")
    end
    v990 = v990
    local v992
    if v990 then
        v992 = v990:FindFirstChild("HumanoidRootPart")
    end
    if not v991 or (not v992 or v991.Health <= 0) then
        v991 = nil
        v992 = nil
        v990 = nil
    end
    local v_u_993
    if v991 and v992 then
        v_u_993 = {
            ["hum"] = v991,
            ["ws"] = v991.WalkSpeed,
            ["jp"] = v991.JumpPower,
            ["jh"] = v991.JumpHeight,
            ["ar"] = v991.AutoRotate
        }
        v991.WalkSpeed = 0
        v991.JumpPower = 0
        v991.JumpHeight = 0
        v991.AutoRotate = false
        local v994 = p_u_985.X - v992.Position.X
        local v995 = p_u_985.Z - v992.Position.Z
        local v996 = Vector3.new(v994, 0, v995)
        if v996.Magnitude > 0.5 then
            v992.CFrame = CFrame.lookAt(v992.Position, v992.Position + v996)
        end
    else
        v_u_993 = nil
    end
    if p_u_984 then
        p_u_984.reach = 6
    end
    local v_u_997 = Instance.new("Part")
    v_u_997.Name = "FrozenLineEnd"
    v_u_997.Anchored = true
    v_u_997.CanCollide = false
    v_u_997.CanQuery = false
    v_u_997.CanTouch = false
    v_u_997.Transparency = 1
    v_u_997.Size = Vector3.new(0.2, 0.2, 0.2)
    v_u_997.CFrame = CFrame.new(p_u_985)
    v_u_997.Parent = workspace
    local v998 = Instance.new("Attachment")
    v998.Parent = v_u_997
    if v990 then
        v990 = v990:FindFirstChild("RightHand")
    end
    if v990 then
        v990 = v990:FindFirstChild("RightGripAttachment")
    end
    local v_u_999
    if v990 then
        v_u_999 = Instance.new("Beam")
        v_u_999.Name = "FrozenLine"
        v_u_999.Attachment0 = v990
        v_u_999.Attachment1 = v998
        v_u_999.Width0 = 0.24
        v_u_999.Width1 = 0.16
        v_u_999.Color = ColorSequence.new(Color3.fromRGB(236, 250, 255), v_u_29(120, 206, 255))
        v_u_999.LightEmission = 0.8
        v_u_999.LightInfluence = 0.2
        v_u_999.FaceCamera = true
        v_u_999.Segments = 16
        v_u_999.Transparency = NumberSequence.new(0.05)
        v_u_999.Parent = v_u_997
    else
        v_u_999 = nil
    end
    local v_u_1000 = Instance.new("ScreenGui")
    v_u_1000.Name = "FrozenFrost"
    v_u_1000.IgnoreGuiInset = true
    v_u_1000.ResetOnSpawn = false
    v_u_1000.DisplayOrder = 12
    v_u_1000.Parent = v_u_22:WaitForChild("PlayerGui")
    local v_u_1001 = {}
    for _, v1002 in ipairs({
        {
            0,
            0,
            1,
            0.24,
            90
        },
        {
            0,
            0.76,
            1,
            0.24,
            -90
        },
        {
            0,
            0,
            0.18,
            1,
            0
        },
        {
            0.82,
            0,
            0.18,
            1,
            180
        }
    }) do
        local v1003 = Instance.new("Frame")
        v1003.BorderSizePixel = 0
        v1003.BackgroundColor3 = Color3.fromRGB(205, 238, 255)
        v1003.BackgroundTransparency = 1
        v1003.Position = UDim2.fromScale(v1002[1], v1002[2])
        v1003.Size = UDim2.fromScale(v1002[3], v1002[4])
        local v1004 = Instance.new("UIGradient")
        v1004.Rotation = v1002[5]
        v1004.Transparency = NumberSequence.new(0, 1)
        v1004.Parent = v1003
        v1003.Parent = v_u_1000
        table.insert(v_u_1001, v1003)
    end
    local v_u_1005 = 0
    local v_u_1006 = 0
    local v_u_1007 = 0
    local v_u_1008 = 0
    local v_u_1009 = v_u_988.CFrame
    local v_u_1051 = v_u_3.RenderStepped:Connect(function(p1010)
        -- upvalues: (ref) v_u_22, (copy) p_u_985, (copy) p_u_984, (copy) v_u_997, (ref) v_u_1007, (ref) v_u_1005, (ref) v_u_1006, (ref) v_u_999, (copy) v_u_986, (ref) v_u_1009, (copy) v_u_988, (copy) v_u_989, (ref) v_u_1008, (copy) v_u_1001
        local v1011 = math.min(p1010, 0.1)
        local v1012 = v_u_22.Character
        local v1013
        if v1012 then
            v1013 = v1012:FindFirstChildOfClass("Humanoid")
        else
            v1013 = v1012
        end
        if v1012 then
            v1012 = v1012:FindFirstChild("HumanoidRootPart")
        end
        if not v1013 or (not v1012 or v1013.Health <= 0) then
            v1012 = nil
        end
        local v1014 = v1012 and v1012.Position or p_u_985 - Vector3.new(0, 0, 18)
        local v1015 = p_u_985.X - v1014.X
        local v1016 = p_u_985.Z - v1014.Z
        local v1017 = Vector3.new(v1015, 0, v1016)
        local v1018 = v1017.Magnitude > 0.01 and v1017.Unit or Vector3.new(0, 0, 1)
        local v1019 = -v1018.Z
        local v1020 = v1018.X
        local v1021 = Vector3.new(v1019, 0, v1020)
        local v1022 = p_u_984 and (p_u_984.at and p_u_984.at + (p_u_984.midW or Vector3.new(0, 0, 0))) or p_u_985 + Vector3.new(0, 4, 0)
        local v1023 = p_u_984
        if v1023 then
            v1023 = p_u_984.head
        end
        local v1024 = v1023 and (v1023:IsA("BasePart") and (v1023.Parent and v1023.Position)) or v1022 + (p_u_984 and p_u_984.nose or Vector3.new(0, 6, 0))
        v_u_997.CFrame = CFrame.new(v1024)
        local v1025 = v_u_1007
        local v1026 = -v1011 * 2.5
        v_u_1007 = v1025 * math.exp(v1026)
        local v1027 = v_u_1005
        local v1028 = -v1011 * 6
        v_u_1005 = v1027 * math.exp(v1028)
        local v1029 = v_u_1006
        local v1030 = -v1011 * 5
        v_u_1006 = v1029 * math.exp(v1030)
        if v_u_999 then
            v_u_999.Enabled = v_u_986.drive
            v_u_999.CurveSize0 = v_u_1007 * -1.5
            v_u_999.CurveSize1 = v_u_1007 * 3
        end
        if v_u_986.drive then
            local v1031 = v1014 - v1018 * (9 - 3 * v_u_986.pull) + v1021 * 3.4
            local v1032 = 1.1 - 0.4 * v_u_986.pull
            local v1033 = v1031 + Vector3.new(0, v1032, 0)
            local v1034 = v1014:Lerp(v1022, 0.85)
            local v1035 = v1034.X
            local v1036 = p_u_985.Y - 1 + 2.5 * v_u_986.pull
            local v1037 = v1034.Z
            local v1038 = Vector3.new(v1035, v1036, v1037)
            local v1039 = v_u_1009
            local v1040 = CFrame.lookAt(v1033, v1038)
            local v1041 = -v1011 * 4
            v_u_1009 = v1039:Lerp(v1040, 1 - math.exp(v1041))
            local v1042 = os.clock()
            v_u_988.CFrame = v_u_1009 * CFrame.new(math.noise(v1042 * 7, 1.7) * v_u_1006, math.noise(v1042 * 7, 5.3) * v_u_1006, 0)
            local v1043 = v_u_988
            local v1044 = v1043.FieldOfView
            local v1045 = v_u_989 + 8 * v_u_986.pull - v_u_1005 * 6 - v_u_988.FieldOfView
            local v1046 = -v1011 * 6
            v1043.FieldOfView = v1044 + v1045 * (1 - math.exp(v1046))
        end
        local v1047 = v_u_1008
        local v1048 = (v_u_986.drive and v_u_986.frost or 0) - v_u_1008
        local v1049 = v1011 * 1.5
        v_u_1008 = v1047 + v1048 * math.min(1, v1049)
        for _, v1050 in ipairs(v_u_1001) do
            v1050.BackgroundTransparency = 1 - v_u_1008 * 0.6
        end
    end)
    local function v_u_1056(p1052, p1053) -- name: spray
        -- upvalues: (ref) v_u_34
        local v1054 = Instance.new("Part")
        v1054.Anchored = true
        v1054.CanCollide = false
        v1054.CanQuery = false
        v1054.CanTouch = false
        v1054.Transparency = 1
        v1054.Size = Vector3.new(2, 0.2, 2)
        v1054.CFrame = CFrame.new(p1052)
        local v1055 = Instance.new("ParticleEmitter")
        v1055.Texture = "rbxasset://textures/particles/sparkles_main.dds"
        v1055.Color = ColorSequence.new(Color3.fromRGB(240, 252, 255), v_u_34)
        v1055.LightEmission = 0.3
        v1055.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0.15) })
        v1055.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(1, 1) })
        v1055.Lifetime = NumberRange.new(0.5, 1)
        v1055.Speed = NumberRange.new(10, 20)
        v1055.SpreadAngle = Vector2.new(70, 70)
        v1055.Acceleration = Vector3.new(0, -35, 0)
        v1055.Rate = 0
        v1055.Parent = v1054
        v1054.Parent = workspace
        v1055:Emit(p1053 or 30)
        game:GetService("Debris"):AddItem(v1054, 1.5)
    end
    local function v_u_1061(p1057, p1058, p1059) -- name: call
        -- upvalues: (ref) v_u_818, (copy) v_u_986, (ref) v_u_30
        if v_u_818.title and v_u_818.titleGrad then
            v_u_818.title.Text = p1057
            v_u_818.titleGrad.Color = ColorSequence.new(p1058[1], p1058[2])
            local v_u_1060 = {}
            v_u_986.callToken = v_u_1060
            task.delay(p1059, function()
                -- upvalues: (ref) v_u_986, (copy) v_u_1060, (ref) v_u_818, (ref) v_u_30
                if v_u_986.callToken == v_u_1060 and (v_u_818.dial and v_u_818.dial.Visible) then
                    v_u_818.title.Text = "REEL IT IN!"
                    v_u_818.titleGrad.Color = ColorSequence.new(v_u_30[1], v_u_30[2])
                end
            end)
        end
    end
    local v_u_1062 = nil
    local v_u_1063 = 0
    if p_u_984 then
        function p_u_984.onHit(p1064, p1065)
            -- upvalues: (copy) p_u_984, (ref) v_u_1005, (ref) v_u_1006, (ref) v_u_1007, (copy) v_u_986, (copy) v_u_1056, (copy) v_u_997, (copy) p_u_985, (ref) v_u_4, (ref) v_u_11, (copy) v_u_1061, (ref) v_u_31
            p_u_984.kick = -1.6
            p_u_984.pull = 0.3 * p1064 / p1065
            v_u_1005 = 1
            local v1066 = v_u_1006
            v_u_1006 = math.max(v1066, 0.12)
            v_u_1007 = 0
            v_u_986.frost = 0.25 + 0.35 * p1064 / p1065
            v_u_1056(v_u_997.Position, 26 + p1064 * 6)
            local v_u_1067 = p_u_985
            local v_u_1068 = 1
            local v_u_1069 = 9
            task.delay(0, function()
                -- upvalues: (copy) v_u_1067, (copy) v_u_1068, (copy) v_u_1069, (ref) v_u_4
                local v1070 = Instance.new("Part")
                v1070.Name = "FrozenRipple"
                v1070.Anchored = true
                v1070.CanCollide = false
                v1070.CanQuery = false
                v1070.CanTouch = false
                v1070.CastShadow = false
                v1070.Shape = Enum.PartType.Cylinder
                v1070.Material = Enum.Material.SmoothPlastic
                v1070.Color = Color3.fromRGB(225, 245, 255)
                v1070.Transparency = 0.45
                v1070.Size = Vector3.new(0.06, 0.8, 0.8)
                local v1071 = CFrame.new
                local v1072 = v_u_1067
                local v1073 = v_u_1068 * 0.01 + 0.05
                v1070.CFrame = v1071(v1072 + Vector3.new(0, v1073, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
                v1070.Parent = workspace
                local v1074 = v_u_1069 or 5
                v_u_4:Create(v1070, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["Size"] = nil,
                    ["Transparency"] = 1,
                    ["Size"] = Vector3.new(0.06, v1074, v1074)
                }):Play()
                game:GetService("Debris"):AddItem(v1070, 1)
            end)
            local v_u_1075 = 2
            local v_u_1076 = 9
            task.delay(0.16, function()
                -- upvalues: (copy) v_u_1067, (copy) v_u_1075, (copy) v_u_1076, (ref) v_u_4
                local v1077 = Instance.new("Part")
                v1077.Name = "FrozenRipple"
                v1077.Anchored = true
                v1077.CanCollide = false
                v1077.CanQuery = false
                v1077.CanTouch = false
                v1077.CastShadow = false
                v1077.Shape = Enum.PartType.Cylinder
                v1077.Material = Enum.Material.SmoothPlastic
                v1077.Color = Color3.fromRGB(225, 245, 255)
                v1077.Transparency = 0.45
                v1077.Size = Vector3.new(0.06, 0.8, 0.8)
                local v1078 = CFrame.new
                local v1079 = v_u_1067
                local v1080 = v_u_1075 * 0.01 + 0.05
                v1077.CFrame = v1078(v1079 + Vector3.new(0, v1080, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
                v1077.Parent = workspace
                local v1081 = v_u_1076 or 5
                v_u_4:Create(v1077, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["Size"] = nil,
                    ["Transparency"] = 1,
                    ["Size"] = Vector3.new(0.06, v1081, v1081)
                }):Play()
                game:GetService("Debris"):AddItem(v1077, 1)
            end)
            v_u_11.Play("Impact", {
                ["volume"] = 0.55,
                ["pitch"] = nil,
                ["pitch"] = 0.9 + p1064 * 0.05
            })
            v_u_1061(p1065 <= p1064 and "HOOKED!" or "HIT " .. p1064 .. " OF " .. p1065 .. "!", v_u_31, 0.75)
        end
        function p_u_984.onMiss()
            -- upvalues: (copy) p_u_984, (ref) v_u_1006, (ref) v_u_1007, (ref) v_u_520, (copy) p_u_985, (ref) v_u_11, (copy) v_u_1061, (ref) v_u_29
            p_u_984.kick = 1.4
            p_u_984.thrash = 1
            local v1082 = v_u_1006
            v_u_1006 = math.max(v1082, 0.35)
            v_u_1007 = 1
            v_u_520(p_u_985, true, true)
            v_u_11.Play("Roar", {
                ["volume"] = 0.55
            })
            v_u_1061("IT\'S FIGHTING BACK!", { Color3.fromRGB(255, 200, 200), v_u_29(255, 90, 90) }, 0.85)
        end
        function p_u_984.onPullStart()
            -- upvalues: (copy) v_u_986, (ref) v_u_818, (ref) v_u_31, (ref) v_u_1062, (ref) v_u_11, (ref) v_u_1063
            v_u_986.callToken = nil
            if v_u_818.titleGrad then
                v_u_818.titleGrad.Color = ColorSequence.new(v_u_31[1], v_u_31[2])
            end
            if v_u_1062 then
                v_u_11.FadeOut(v_u_1062, 0.2)
            end
            v_u_1062 = v_u_11.Play("Rumble", {
                ["volume"] = 0.35,
                ["looped"] = true
            })
            v_u_986.rumbleBase = v_u_1062 and v_u_1062.Volume or nil
            v_u_1063 = 0
        end
        function p_u_984.onTap(p1083)
            -- upvalues: (copy) v_u_986, (ref) v_u_1005, (ref) v_u_1007, (ref) v_u_1062, (ref) v_u_1063, (ref) v_u_11, (ref) v_u_1006, (ref) v_u_520, (copy) p_u_985
            v_u_986.pull = math.clamp(p1083, 0, 1)
            v_u_986.frost = 0.6 + 0.3 * v_u_986.pull
            local v1084 = v_u_1005
            v_u_1005 = math.max(v1084, 0.35)
            v_u_1007 = 0
            if v_u_1062 and v_u_986.rumbleBase then
                v_u_1062.Volume = v_u_986.rumbleBase * (1 + 1.2 * v_u_986.pull)
            end
            local v1085 = v_u_986.pull * 3
            local v1086 = math.floor(v1085)
            if v_u_1063 < v1086 and v1086 < 3 then
                v_u_1063 = v1086
                v_u_11.Play("GroundCrack", {
                    ["volume"] = 0.55
                })
                local v1087 = v_u_1006
                v_u_1006 = math.max(v1087, 0.2)
                for _ = 1, 6 do
                    local v1088 = math.random() * 3.141592653589793 * 2
                    local v1089 = v_u_520
                    local v1090 = p_u_985
                    local v1091 = math.cos(v1088) * 15
                    local v1092 = math.sin(v1088) * 15
                    v1089(v1090 + Vector3.new(v1091, 0.3, v1092), false, true)
                end
            end
        end
        function p_u_984.onLost()
            -- upvalues: (copy) p_u_984, (copy) v_u_986, (ref) v_u_1007, (ref) v_u_1062, (ref) v_u_11
            p_u_984.pull = 0
            p_u_984.thrash = 1
            v_u_986.pull = 0
            v_u_986.frost = 0.25
            v_u_1007 = 1
            if v_u_1062 then
                v_u_11.FadeOut(v_u_1062, 0.4)
                v_u_1062 = nil
            end
        end
    end
    function v_u_986.stop() -- name: stop
        -- upvalues: (copy) v_u_986, (copy) v_u_1051, (ref) v_u_42, (ref) v_u_1062, (ref) v_u_11, (copy) p_u_984, (copy) v_u_997, (copy) v_u_1000, (ref) v_u_993, (ref) v_u_4, (copy) v_u_988, (copy) v_u_989, (ref) v_u_717
        v_u_986.drive = false
        v_u_1051:Disconnect()
        if v_u_42.leviFight == v_u_986 then
            v_u_42.leviFight = nil
        end
        if v_u_1062 then
            v_u_11.FadeOut(v_u_1062, 0.4)
            v_u_1062 = nil
        end
        if p_u_984 then
            local v1093 = p_u_984
            local v1094 = p_u_984
            local v1095 = p_u_984
            local v1096 = p_u_984
            p_u_984.onHit = nil
            v1093.onMiss = nil
            v1094.onPullStart = nil
            v1095.onTap = nil
            v1096.onLost = nil
        end
        v_u_997:Destroy()
        v_u_1000:Destroy()
        if v_u_993 and v_u_993.hum.Parent then
            local v1097 = v_u_993.hum
            local v1098 = v_u_993.hum
            local v1099 = v_u_993.hum
            local v1100 = v_u_993.hum
            local v1101 = v_u_993.ws
            local v1102 = v_u_993.jp
            local v1103 = v_u_993.jh
            local v1104 = v_u_993.ar
            v1097.WalkSpeed = v1101
            v1098.JumpPower = v1102
            v1099.JumpHeight = v1103
            v1100.AutoRotate = v1104
        end
        v_u_993 = nil
        local v1105 = {
            ["FieldOfView"] = v_u_989
        }
        v_u_4:Create(v_u_988, TweenInfo.new(0.5, Enum.EasingStyle.Quad), v1105):Play()
        v_u_717(0.6)
    end
    return v_u_986
end
local function v_u_1141(p1107, p_u_1108, p1109) -- name: catchLevi
    -- upvalues: (copy) v_u_17, (ref) v_u_695, (copy) v_u_15, (copy) v_u_42, (copy) v_u_22, (ref) v_u_38, (copy) v_u_11, (copy) v_u_4, (copy) v_u_705, (copy) v_u_234, (copy) v_u_31, (copy) v_u_686, (copy) v_u_25, (copy) v_u_745, (copy) v_u_34, (copy) v_u_29, (copy) v_u_3, (copy) v_u_681, (copy) v_u_717
    local v1110
    if p1109 then
        v1110 = p1109.m
    else
        v1110 = p1109
    end
    if p1109 then
        p1109.sink = false
        p1109.stop = true
    end
    if not (v1110 and v1110.Parent) then
        v1110 = v_u_17.makeModel(p1107.Beast, p1107.Traits or "")
    end
    v_u_695 = v_u_695 + 1
    if v_u_695 == 1 then
        local v1111 = v_u_15.setCinematic
        pcall(v1111, true)
        if v_u_42.dock then
            v_u_42.dock.Visible = false
        end
    end
    local v_u_1112 = workspace.CurrentCamera
    v_u_1112.CameraType = Enum.CameraType.Scriptable
    local v1113 = v_u_42.biteFov or v_u_1112.FieldOfView
    local v1114 = v_u_22.Character
    v1114 = v1114
    if v1114 then
        local v1115 = v1114:FindFirstChildOfClass("Humanoid")
    end
    if v1114 then
        v1114 = v1114:FindFirstChild("HumanoidRootPart")
    end
    if not v1115 or (not v1114 or v1115.Health <= 0) then
        v1114 = nil
    end
    local v1116
    if v1114 then
        local v1117 = v1114.Position.X - p_u_1108.X
        local v1118 = v1114.Position.Z - p_u_1108.Z
        v1116 = Vector3.new(v1117, 0, v1118) or Vector3.new(0, 0, 0)
    else
        v1116 = Vector3.new(0, 0, 0)
    end
    local v1119 = v1116.Magnitude > 0.01 and v1116.Unit or Vector3.new(0, 0, -1)
    local v1120 = p_u_1108 + Vector3.new(0, 6, 0)
    local v1121 = RaycastParams.new()
    v1121.FilterType = Enum.RaycastFilterType.Include
    v1121.FilterDescendantsInstances = { v_u_38 }
    local v1122 = v_u_38
    if v1122 then
        v1122 = workspace:Raycast(p_u_1108 + Vector3.new(0, 10, 0), -v1119 * 15, v1121)
    end
    local v1123
    if v1122 then
        local v1124 = (v1122.Position - (p_u_1108 + Vector3.new(0, 10, 0))).Magnitude - 1.5
        v1123 = math.max(6, v1124) or 12
    else
        v1123 = 12
    end
    v_u_11.Play("ImpactBig", {
        ["volume"] = 0.7
    })
    local v1125 = v_u_4
    local v1126 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v1127 = {}
    local v1128 = v_u_1112.FieldOfView - 14
    v1127.FieldOfView = math.max(40, v1128)
    v1125:Create(v_u_1112, v1126, v1127):Play()
    task.wait(0.45)
    v_u_4:Create(v_u_1112, TweenInfo.new(0.7, Enum.EasingStyle.Quad), {
        ["FieldOfView"] = 80
    }):Play()
    v_u_705(CFrame.lookAt(v1120 - v1119 * v1123, p_u_1108 + Vector3.new(0, 7, 0)), 0.7)
    v_u_11.Play("WinBig")
    v_u_11.Play("RoarBig")
    task.delay(0.3, function()
        -- upvalues: (ref) v_u_11
        v_u_11.Play("Jackpot", {
            ["volume"] = 0.7
        })
    end)
    task.delay(0.9, function()
        -- upvalues: (ref) v_u_11
        v_u_11.Play("CoinShower", {
            ["volume"] = 0.55
        })
    end)
    v_u_234(p1107.Shiny and "SHINY BLIZZARD DRAGON CAUGHT!" or "BLIZZARD DRAGON CAUGHT!", p1107.First and "Your first! It\'s yours to keep." or "Another one! It\'s yours to keep.", p1107.Shiny and v_u_31 or v_u_686(p1107.Beast), v_u_25, 4.5)
    v_u_745(p_u_1108, p1107.Shiny and Color3.fromRGB(255, 214, 90) or v_u_34, 3.4, 26)
    local v1129 = Instance.new("Part")
    v1129.Anchored = true
    v1129.CanCollide = false
    v1129.CanQuery = false
    v1129.CanTouch = false
    v1129.Transparency = 1
    v1129.Size = Vector3.new(6, 6, 6)
    v1129.CFrame = CFrame.new(p_u_1108 + Vector3.new(0, 9, 0))
    local v_u_1130 = Instance.new("ParticleEmitter")
    v_u_1130.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    v_u_1130.Color = p1107.Shiny and ColorSequence.new(Color3.fromRGB(255, 246, 200), v_u_29(255, 196, 60)) or ColorSequence.new(v_u_25, v_u_34)
    v_u_1130.LightEmission = 0.35
    v_u_1130.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0.2) })
    v_u_1130.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.2), NumberSequenceKeypoint.new(1, 1) })
    v_u_1130.Lifetime = NumberRange.new(1.4, 2.4)
    v_u_1130.Speed = NumberRange.new(14, 30)
    v_u_1130.SpreadAngle = Vector2.new(180, 180)
    v_u_1130.Drag = 2
    v_u_1130.Acceleration = Vector3.new(0, -6, 0)
    v_u_1130.RotSpeed = NumberRange.new(-90, 90)
    v_u_1130.Rate = 0
    v_u_1130.Parent = v1129
    v1129.Parent = workspace
    v_u_1130:Emit(150)
    task.delay(0.5, function()
        -- upvalues: (copy) v_u_1130
        v_u_1130:Emit(80)
    end)
    game:GetService("Debris"):AddItem(v1129, 4)
    local v_u_1131 = true
    task.spawn(function()
        -- upvalues: (copy) p_u_1108, (copy) v_u_1112, (ref) v_u_1131, (ref) v_u_3
        local v1132 = p_u_1108 + Vector3.new(0, 7, 0)
        local v1133 = v_u_1112.CFrame.Position - v1132
        local v1134 = os.clock()
        while v_u_1131 do
            local v1135 = os.clock() - v1134
            local v1136 = v1135 / 3.4
            local v1137 = (1 - (1 - math.min(1, v1136)) ^ 2) * 0.5585053606381855
            local v1138 = 1 - v1135 / 1.2
            local v1139 = math.max(0, v1138) * 0.3
            local v1140 = v1132 + CFrame.Angles(0, v1137, 0):VectorToWorldSpace(v1133)
            v_u_1112.CFrame = CFrame.lookAt(v1140, v1132) * CFrame.new(math.noise(v1135 * 6, 1.3) * v1139, math.noise(v1135 * 6, 7.1) * v1139, 0)
            v_u_3.RenderStepped:Wait()
        end
    end)
    if v1110 then
        v1110:PivotTo(CFrame.new(v1110:GetPivot().Position))
        v_u_681(v1110, p_u_1108, 26, 3.4)
    else
        task.wait(3.4)
    end
    v_u_1131 = false
    v_u_4:Create(v_u_1112, TweenInfo.new(0.9, Enum.EasingStyle.Quad), {
        ["FieldOfView"] = v1113
    }):Play()
    v_u_717(0.9)
end
local function v_u_1151(p1142, p1143) -- name: hooked
    -- upvalues: (copy) v_u_234, (copy) v_u_24, (copy) v_u_31, (copy) v_u_30, (copy) v_u_25, (copy) v_u_17, (copy) v_u_9, (copy) v_u_816, (copy) v_u_1106, (copy) v_u_565, (copy) v_u_42, (ref) v_u_37, (copy) v_u_983, (copy) v_u_13, (copy) v_u_1141, (copy) v_u_15, (copy) v_u_11
    v_u_234(p1142.Shiny and "A SHINY BLIZZARD DRAGON BIT!" or "THE BLIZZARD DRAGON BIT!", "Hit the green " .. (v_u_24.Leviathan.Catch and v_u_24.Leviathan.Catch.Hits or 5) .. " times before time runs out, then PULL!", p1142.Shiny and v_u_31 or v_u_30, v_u_25, 2.6)
    local v1144 = v_u_17.makeModel(p1142.Beast, p1142.Shiny and (v_u_9.Shiny and v_u_9.Shiny.Id or "Shiny") or "")
    local v1145
    if v1144 then
        v1145 = v_u_816(v1144, p1143, 22) or nil
    else
        v1145 = nil
    end
    local v1146 = v_u_1106(v1145, p1143)
    task.wait(1.2)
    v_u_565(false)
    local v1147 = os.clock()
    while v_u_42.bannerUp and (v_u_37 and os.clock() - v1147 < 2) do
        task.wait()
    end
    while v_u_37 do
        local v1148, v1149 = v_u_983(v1145)
        if v1148 == true then
            local v1150 = v_u_13.invoke("Frozen", "Levi", true)
            if type(v1150) == "table" and (v1150.Ok and v1150.Leviathan) then
                v1146.drive = false
                v_u_1141(v1150.Leviathan, p1143, v1145)
                v1146.stop()
                return
            end
            v_u_15.toast(type(v1150) == "table" and (v1150.Why or "Try again!") or "Try again!", "error", 2.5, "frozenlevi")
        else
            if v1148 ~= false or not v1149 then
                v_u_13.invoke("Frozen", "Levi", false)
                if v1145 then
                    v1145.sink = true
                    v1145.stop = true
                end
                v1146.stop()
                if v_u_37 then
                    v_u_15.toast("It\'s still on your line: net at the Sanctuary\'s pool to fight it again!", "info", 4, "frozenlevi")
                end
                return
            end
            v_u_11.Play("Roar", {
                ["volume"] = 0.6
            })
        end
    end
    if v1145 then
        v1145.sink = true
        v1145.stop = true
    end
    v1146.stop()
end
local function v_u_1172() -- name: openingCinematic
    -- upvalues: (ref) v_u_38, (copy) v_u_448, (copy) v_u_234, (copy) v_u_30, (copy) v_u_25, (ref) v_u_695, (copy) v_u_15, (copy) v_u_42, (copy) v_u_705, (copy) v_u_24, (copy) v_u_34, (copy) v_u_4, (copy) v_u_745, (copy) v_u_11, (copy) v_u_725, (copy) v_u_17, (copy) v_u_816, (copy) v_u_717
    local v1152 = v_u_38
    if v1152 then
        v1152 = v_u_38:FindFirstChild("RelicGate")
    end
    local v1153
    if v1152 then
        v1153 = v1152:FindFirstChild("Door")
    else
        v1153 = v1152
    end
    local v1154 = v_u_38
    if v1154 then
        v1154 = v_u_38:FindFirstChild("Sanctuary")
    end
    if v1154 then
        v1154 = v1154:FindFirstChild("Pool", true)
    end
    if v1153 and v1154 then
        local v1155 = v1153:GetBoundingBox().Position
        v_u_695 = v_u_695 + 1
        if v_u_695 == 1 then
            local v1156 = v_u_15.setCinematic
            pcall(v1156, true)
            if v_u_42.dock then
                v_u_42.dock.Visible = false
            end
        end
        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
        v_u_705(CFrame.lookAt(v1155 + Vector3.new(0, 6, -30), v1155 + Vector3.new(0, 4, 0)), 1.3)
        local v1157 = v1152:FindFirstChild("Slots")
        local v1158 = v1157 and v1157:GetChildren() or {}
        table.sort(v1158, function(p1159, p1160)
            return p1159.Name < p1160.Name
        end)
        local v1161 = {}
        for v1162, v1163 in ipairs(v1158) do
            local v1164 = v_u_24.RelicById
            if v1164 then
                v1164 = v_u_24.RelicById[v1163:GetAttribute("Relic")]
            end
            local v1165 = Instance.new("PointLight")
            v1165.Color = v1164 and v1164.Color or v_u_34
            v1165.Range = 9
            v1165.Brightness = 0
            v1165.Parent = v1163
            table.insert(v1161, v1165)
            v_u_4:Create(v1165, TweenInfo.new(0.5), {
                ["Brightness"] = 2.2
            }):Play()
            v_u_745(v1163.Position - Vector3.new(0, 1, 0), v1164 and v1164.Color or v_u_34, 2, 5)
            v_u_11.Play("Shing", {
                ["volume"] = 0.5,
                ["pitch"] = nil,
                ["pitch"] = 0.8 + v1162 * 0.08
            })
            task.wait(0.32)
        end
        task.wait(0.3)
        v_u_11.Play("Rumble")
        v_u_11.Play("GroundCrack", {
            ["volume"] = 0.7
        })
        v_u_448(true)
        v_u_725(2.4, 0.3)
        local v1166 = v1154.Position
        local v1167 = v1154.Size.X / 2
        local v1168 = v1166 + Vector3.new(0, v1167, 0)
        v_u_705(CFrame.lookAt(v1168 + Vector3.new(0, 9, -24), v1168 + Vector3.new(0, 5, 0)), 1.8)
        local v1169 = v_u_17.makeModel(v_u_24.Leviathan.Beast, "")
        local v1170 = v1169 and v_u_816(v1169, v1168, 24) or nil
        task.wait(0.8)
        v_u_11.Play("RoarBig")
        v_u_234("THE SANCTUARY IS OPEN!", "Net at its pool to catch the BLIZZARD DRAGON", v_u_30, v_u_25, 4.5)
        v_u_725(1.4, 0.35)
        task.wait(1.4)
        if v1170 then
            v1170.sink = true
            v1170.stop = true
        end
        task.wait(0.8)
        for _, v1171 in ipairs(v1161) do
            v_u_4:Create(v1171, TweenInfo.new(1.5), {
                ["Brightness"] = 0.6
            }):Play()
        end
        v_u_717(1.4)
    else
        v_u_448(true)
        v_u_234("THE RELIC CHAMBER IS OPEN!", "Net at the Sanctuary\'s pool for the BLIZZARD DRAGON", v_u_30, v_u_25, 5)
    end
end
local function v_u_1399() -- name: doNet
    -- upvalues: (ref) v_u_39, (ref) v_u_37, (ref) v_u_38, (copy) v_u_22, (copy) v_u_474, (copy) v_u_15, (ref) v_u_36, (ref) v_u_41, (copy) v_u_487, (copy) v_u_13, (copy) v_u_42, (copy) v_u_4, (copy) v_u_2, (copy) v_u_514, (copy) v_u_3, (copy) v_u_11, (copy) v_u_29, (copy) v_u_530, (copy) v_u_520, (copy) v_u_535, (ref) v_u_459, (ref) v_u_460, (copy) v_u_24, (copy) v_u_570, (copy) v_u_227, (copy) v_u_10, (copy) v_u_34, (copy) v_u_462, (copy) v_u_1151, (copy) v_u_9, (copy) v_u_234, (copy) v_u_686, (copy) v_u_25, (copy) v_u_17, (copy) v_u_611, (copy) v_u_761, (copy) v_u_30
    if v_u_39 or not (v_u_37 and v_u_38) then
        return
    end
    local v1173 = v_u_22.Character
    local v1174
    if v1173 then
        v1174 = v1173:FindFirstChildOfClass("Humanoid")
    else
        v1174 = v1173
    end
    local v1175 = v1173
    if v1175 then
        v1175 = v1173:FindFirstChild("HumanoidRootPart")
    end
    if not v1174 or (not v1175 or v1174.Health <= 0) then
        v1175 = nil
    end
    if not v1175 then
        return
    end
    local v1176, _ = v_u_474()
    if not v1176 then
        v_u_15.toast(v_u_36.Hole and "Stand at your ice hole to net!" or "No ice hole is free right now: one frees up when someone paddles home.", "info", 2.5, "frozennet")
        return
    end
    if os.clock() - v_u_41 < 4 then
        return
    end
    v_u_39 = true
    v_u_41 = os.clock()
    v_u_487()
    local v1177 = v1176.Position
    local v1178 = v1176.Size.X / 2
    local v_u_1179 = v1177 + Vector3.new(0, v1178, 0)
    local v1180 = v_u_1179.X - v1175.Position.X
    local v1181 = v_u_1179.Z - v1175.Position.Z
    local v1182 = Vector3.new(v1180, 0, v1181)
    if v1182.Magnitude > 0.5 then
        v1175.CFrame = CFrame.lookAt(v1175.Position, v1175.Position + v1182)
    end
    local v_u_1183 = nil
    task.spawn(function()
        -- upvalues: (ref) v_u_1183, (ref) v_u_13, (ref) v_u_36
        v_u_1183 = v_u_13.invoke("Frozen", "Net", v_u_36.Drill) or false
    end)
    v_u_42.netFill.Size = UDim2.fromScale(0, 0.1)
    v_u_4:Create(v_u_42.netFill, TweenInfo.new(3.8, Enum.EasingStyle.Linear), {
        ["Size"] = UDim2.fromScale(1, 0.1)
    }):Play()
    local v_u_1184 = v_u_2.FrozenAssets.Net:Clone()
    v_u_514(v_u_1184)
    local v_u_1185 = v_u_1184:GetScale()
    local v1186 = v1182.Magnitude > 0.5 and v1182.Unit or Vector3.new(0, 0, 1)
    local v1187 = -v1186.X
    local v1188 = -v1186.Z
    local v1189 = math.atan2(v1187, v1188)
    local v_u_1190 = v1175.Parent
    local v1191 = CFrame.lookAt(v1175.Position, v1175.Position + v1186)
    local v_u_1192 = v1191:PointToWorldSpace(Vector3.new(0.45, -0.2, -0.6))
    local v_u_1193 = v1191:PointToWorldSpace(Vector3.new(-0.45, -0.2, -0.6))
    local v1194 = v1191:PointToWorldSpace(Vector3.new(0.9, -0.55, 0.55))
    local v1195 = v1191:PointToWorldSpace(Vector3.new(0.4, -0.5, 0.5))
    local v1196 = v1191:PointToWorldSpace(Vector3.new(0.35, 1.1, -1.6))
    local v1197 = v1191:PointToWorldSpace(Vector3.new(-0.1, 1, -1.6))
    local v1198 = v1191:PointToWorldSpace(Vector3.new(0.3, 0.45, -1.7))
    local v1199 = v1191:PointToWorldSpace(Vector3.new(-0.3, 0.45, -1.7))
    local v1200 = v1191:PointToWorldSpace(Vector3.new(0.15, -0.1, -1.3))
    local v1201 = v1191:PointToWorldSpace(Vector3.new(-0.15, 0.05, -1.1))
    local v_u_1202 = v1191:PointToWorldSpace(Vector3.new(0.3, 0.9, -0.4))
    local v_u_1203 = v1191:PointToWorldSpace(Vector3.new(-0.25, 0.6, -0.7))
    local v1204 = (v1196 + v1197) / 2
    local v1205 = v_u_1179 + Vector3.new(0, 0.5, 0)
    local v1206 = v_u_1179 - Vector3.new(0, 3.2, 0)
    local v1207 = v1204:Lerp(v1205, 0.5) + Vector3.new(0, 4, 0)
    v_u_1184:ScaleTo(v_u_1185 * 0.5)
    v_u_1184:PivotTo(CFrame.new((v_u_1192 + v_u_1193) / 2))
    v_u_1184.Parent = workspace
    local v1208 = os.clock()
    local v_u_1209 = v_u_1183
    while os.clock() - v1208 < 0.22 do
        local v1210 = (os.clock() - v1208) / 0.22
        local v1211 = v1210 * v1210 * (3 - 2 * v1210)
        local v1212 = v_u_1192:Lerp(v1194, v1211)
        local v1213 = v_u_1193:Lerp(v1195, v1211)
        local v1214 = 0.12 * v1211
        local v1215 = -0.35 * v1211
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, v1212 and ({
                ["R"] = v1212,
                ["L"] = v1213,
                ["lean"] = v1214,
                ["turn"] = v1215
            } or nil) or nil)
        end
        v_u_1184:PivotTo(CFrame.new((v1212 + v1213) / 2 - Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, v1189, 0))
        v_u_3.RenderStepped:Wait()
    end
    v_u_11.Play("Swing", {
        ["volume"] = 0.45
    })
    local v1216 = os.clock()
    while os.clock() - v1216 < 0.16 do
        local v1217 = (os.clock() - v1216) / 0.16
        local v1218 = v1194:Lerp(v1196, v1217)
        local v1219 = v1195:Lerp(v1197, v1217)
        local v1220 = 0.12 - 0.32 * v1217
        local v1221 = -0.35 + 0.5 * v1217
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, v1218 and ({
                ["R"] = v1218,
                ["L"] = v1219,
                ["lean"] = v1220,
                ["turn"] = v1221
            } or nil) or nil)
        end
        v_u_1184:PivotTo(CFrame.new((v1218 + v1219) / 2) * CFrame.Angles(0, v1189, 0))
        v_u_3.RenderStepped:Wait()
    end
    local v1222 = v_u_1190 and v_u_1190:FindFirstChild("RightHand")
    if v1222 then
        v1222 = v_u_1190.RightHand:FindFirstChild("RightGripAttachment")
    end
    local v1223 = v_u_1184.PrimaryPart or v_u_1184:FindFirstChildWhichIsA("BasePart", true)
    if v1222 and v1223 then
        local v1224 = Instance.new("Attachment")
        v1224.Name = "RopeAt"
        v1224.Parent = v1223
        local v1225 = Instance.new("Beam")
        v1225.Name = "Rope"
        v1225.Attachment0 = v1222
        v1225.Attachment1 = v1224
        v1225.Width0 = 0.08
        v1225.Width1 = 0.08
        v1225.Color = ColorSequence.new(v_u_29(132, 104, 72))
        v1225.FaceCamera = true
        v1225.Segments = 12
        v1225.CurveSize0 = -0.6
        v1225.CurveSize1 = 0.4
        v1225.LightInfluence = 1
        v1225.Transparency = NumberSequence.new(0)
        v1225.Parent = v1223
    end
    local v1226 = os.clock()
    while os.clock() - v1226 < 0.5 do
        local v1227 = (os.clock() - v1226) / 0.5
        local v1228 = v1204:Lerp(v1207, v1227):Lerp(v1207:Lerp(v1205, v1227), v1227)
        v_u_1184:ScaleTo(v_u_1185 * (0.5 + 0.5 * v1227))
        v_u_1184:PivotTo(CFrame.new(v1228) * CFrame.Angles(0, v1189 + v1227 * 3.141592653589793, 0))
        local v1229 = v1196:Lerp(v1198, v1227)
        local v1230 = v1197:Lerp(v1199, v1227)
        local v1231 = -0.2 - 0.05 * v1227
        local v1232 = 0.15 * (1 - v1227)
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, v1229 and {
                ["R"] = v1229,
                ["L"] = v1230,
                ["lean"] = v1231,
                ["turn"] = v1232
            } or nil)
        end
        v_u_3.RenderStepped:Wait()
    end
    v_u_1184:ScaleTo(v_u_1185)
    v_u_11.Play("Plunge", {
        ["volume"] = 0.5
    })
    v_u_530(v_u_1179, 3, 5.5)
    v_u_520(v_u_1179, false, true)
    local v1233 = os.clock()
    while os.clock() - v1233 < 0.35 do
        local v1234 = (os.clock() - v1233) / 0.35
        v_u_1184:PivotTo(CFrame.new(v1205:Lerp(v1206, 1 - (1 - v1234) ^ 2)) * CFrame.Angles(0, v1189 + 3.141592653589793, 0))
        local v1235 = v1198:Lerp(v1200, v1234)
        local v1236 = v1199:Lerp(v1201, v1234)
        local v1237 = -0.25 + 0.1 * v1234
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, v1235 and {
                ["R"] = nil,
                ["L"] = nil,
                ["lean"] = nil,
                ["turn"] = 0,
                ["R"] = v1235,
                ["L"] = v1236,
                ["lean"] = v1237
            } or nil)
        end
        v_u_3.RenderStepped:Wait()
    end
    local v1238 = v_u_535(v_u_1179 + Vector3.new(0, 0.1, 0), true)
    local v1239 = os.clock()
    local v1240 = false
    local v1241 = false
    while os.clock() - v1239 < 1.25 or v_u_1209 == nil and os.clock() - v1239 < 5 do
        local v1242 = os.clock() - v1239
        if v1242 > 0.3 and (type(v_u_1209) == "table" and (v_u_1209.Ok and (v_u_1209.Leviathan and v_u_1209.Leviathan.Hook))) then
            v1241 = true
            break
        end
        local v1243 = 0
        for _, v1244 in ipairs({ 0.45, 0.9 }) do
            local v1245 = v1242 - v1244
            if v1245 <= 0 or v1245 >= 0.3 then
                continue
            end
            local v1246 = v1245 / 0.3 * 3.141592653589793
            v1243 = v1243 + math.sin(v1246) * 0.5
        end
        if v1242 > 0.45 and not v1240 then
            v_u_11.Play("Bob", {
                ["volume"] = 0.5
            })
            v1240 = true
        end
        local v1247 = CFrame.new
        local v1248 = v1242 * 3.1
        local v1249 = math.sin(v1248) * 0.12
        local v1250 = -v1243
        local v1251 = v1242 * 2.3
        local v1252 = v1250 + math.sin(v1251) * 0.08
        local v1253 = v1242 * 2.7
        local v1254 = math.cos(v1253) * 0.12
        local v1255 = v1247(v1206 + Vector3.new(v1249, v1252, v1254))
        local v1256 = CFrame.Angles
        local v1257 = v1189 + 3.141592653589793 + v1242 * 0.35
        local v1258 = v1242 * 2
        v_u_1184:PivotTo(v1255 * v1256(0, v1257, math.sin(v1258) * 0.05))
        local v1259 = v1243 * 0.6
        local v1260 = v1200 - Vector3.new(0, v1259, 0)
        local v1261 = v1243 * 0.6
        local v1262 = v1201 - Vector3.new(0, v1261, 0)
        local v1263 = -0.15 - v1243 * 0.12
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, v1260 and {
                ["R"] = nil,
                ["L"] = nil,
                ["lean"] = nil,
                ["turn"] = 0,
                ["R"] = v1260,
                ["L"] = v1262,
                ["lean"] = v1263
            } or nil)
        end
        v_u_3.RenderStepped:Wait()
    end
    v1238:Destroy()
    local function v1265() -- name: finish
        -- upvalues: (ref) v_u_41, (ref) v_u_39, (ref) v_u_42, (ref) v_u_459, (ref) v_u_460, (ref) v_u_487
        while os.clock() - v_u_41 < 4 do
            task.wait(0.05)
        end
        v_u_39 = false
        v_u_42.netFill.Size = UDim2.fromScale(0, 0.1)
        if v_u_459 then
            local v1264 = v_u_459
            v_u_459 = nil
            v_u_460(v1264)
        end
        v_u_487()
    end
    local function v1271() -- name: haulWords
        -- upvalues: (ref) v_u_24, (ref) v_u_1209
        local v1266 = {}
        for _, v1267 in ipairs(v_u_24.Fish) do
            local v1268 = v_u_1209
            local v1269 = type(v1268) == "table" and v_u_1209.Fish and (v_u_1209.Fish[v1267.Id] or 0) or 0
            if v1269 <= 0 then
                continue
            end
            local v1270 = "+" .. v1269 .. " " .. string.upper(v1267.Name)
            table.insert(v1266, v1270)
        end
        return v1266
    end
    if v1241 then
        if v_u_42.lake then
            v_u_42.lake.hide(true)
        end
        task.spawn(v_u_570, v_u_1179)
        local v1272 = v_u_1184:GetPivot()
        local v1273 = os.clock()
        while os.clock() - v1273 < 0.5 do
            local v1274 = (os.clock() - v1273) / 0.5
            local v1275 = CFrame.new
            local v1276 = v1274 * 40
            local v1277 = math.sin(v1276) * 0.4 * (1 - v1274)
            local v1278 = -6 * v1274 * v1274
            local v1279 = v1274 * 37
            v_u_1184:PivotTo(v1272 * v1275(v1277, v1278, math.cos(v1279) * 0.4 * (1 - v1274)))
            local v1280 = v1191:PointToWorldSpace(Vector3.new(0.2, -0.6, -1.9)) - v1200
            local v1281 = v1274 * 3
            local v1282 = v1200 + v1280 * math.min(1, v1281)
            local v1283 = v1191:PointToWorldSpace(Vector3.new(-0.2, -0.5, -1.8)) - v1201
            local v1284 = v1274 * 3
            local v1285 = v1201 + v1283 * math.min(1, v1284)
            if v_u_42.motion then
                v_u_42.motion.reach(v_u_1190, v1282 and {
                    ["R"] = nil,
                    ["L"] = nil,
                    ["lean"] = -0.32,
                    ["turn"] = 0,
                    ["R"] = v1282,
                    ["L"] = v1285
                } or nil)
            end
            v_u_3.RenderStepped:Wait()
        end
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, nil)
        end
        v_u_1184:Destroy()
        local v1286 = v1271()
        if #v1286 > 0 then
            local v1287 = v_u_227
            local v1288 = table.concat(v1286, "   ")
            local v1289 = v_u_10.commas
            local v1290 = (v_u_1209.Value or 0) + 0.5
            v1287(v1288 .. "   WORTH " .. v1289((math.floor(v1290))), v_u_34)
        end
        task.delay(0.6, v_u_462)
        task.wait(0.35)
        v_u_1151(v_u_1209.Leviathan, v_u_1179)
        if v_u_42.lake then
            v_u_42.lake.hide(false)
        end
        v1265()
        return
    elseif type(v_u_1209) == "table" and v_u_1209.Ok then
        local v_u_1291 = {}
        for _, v1292 in ipairs(v_u_24.Fish) do
            local v1293 = v_u_1209.Fish and (v_u_1209.Fish[v1292.Id] or 0) or 0
            for _ = 1, math.min(v1293, 6) do
                if #v_u_1291 >= 8 then
                    continue
                end
                local v1294 = v_u_2.FrozenAssets.Fish[v1292.Id]:Clone()
                v_u_514(v1294)
                local v1295 = 0.6 * (v1292.Size or 1)
                v1294:ScaleTo(v1295)
                v1294.Parent = workspace
                local v1296 = {
                    ["m"] = v1294,
                    ["s"] = v1295,
                    ["ph"] = math.random() * 6,
                    ["rel"] = CFrame.new(math.random() * 1.4 - 0.7, -0.7 + math.random() * 0.5, math.random() * 1.4 - 0.7) * CFrame.Angles(0, math.random() * 6.28, 1.5707963267948966)
                }
                table.insert(v_u_1291, v1296)
            end
        end
        v_u_11.Play("Splash", {
            ["volume"] = 0.12
        })
        v_u_520(v_u_1179, false, true)
        local v_u_1297 = 1
        local v_u_1298 = 5
        task.delay(0, function()
            -- upvalues: (copy) v_u_1179, (copy) v_u_1297, (copy) v_u_1298, (ref) v_u_4
            local v1299 = Instance.new("Part")
            v1299.Name = "FrozenRipple"
            v1299.Anchored = true
            v1299.CanCollide = false
            v1299.CanQuery = false
            v1299.CanTouch = false
            v1299.CastShadow = false
            v1299.Shape = Enum.PartType.Cylinder
            v1299.Material = Enum.Material.SmoothPlastic
            v1299.Color = Color3.fromRGB(225, 245, 255)
            v1299.Transparency = 0.45
            v1299.Size = Vector3.new(0.06, 0.8, 0.8)
            local v1300 = CFrame.new
            local v1301 = v_u_1179
            local v1302 = v_u_1297 * 0.01 + 0.05
            v1299.CFrame = v1300(v1301 + Vector3.new(0, v1302, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
            v1299.Parent = workspace
            local v1303 = v_u_1298 or 5
            v_u_4:Create(v1299, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ["Size"] = nil,
                ["Transparency"] = 1,
                ["Size"] = Vector3.new(0.06, v1303, v1303)
            }):Play()
            game:GetService("Debris"):AddItem(v1299, 1)
        end)
        local v_u_1304 = 2
        local v_u_1305 = 5
        task.delay(0.16, function()
            -- upvalues: (copy) v_u_1179, (copy) v_u_1304, (copy) v_u_1305, (ref) v_u_4
            local v1306 = Instance.new("Part")
            v1306.Name = "FrozenRipple"
            v1306.Anchored = true
            v1306.CanCollide = false
            v1306.CanQuery = false
            v1306.CanTouch = false
            v1306.CastShadow = false
            v1306.Shape = Enum.PartType.Cylinder
            v1306.Material = Enum.Material.SmoothPlastic
            v1306.Color = Color3.fromRGB(225, 245, 255)
            v1306.Transparency = 0.45
            v1306.Size = Vector3.new(0.06, 0.8, 0.8)
            local v1307 = CFrame.new
            local v1308 = v_u_1179
            local v1309 = v_u_1304 * 0.01 + 0.05
            v1306.CFrame = v1307(v1308 + Vector3.new(0, v1309, 0)) * CFrame.Angles(0, 0, 1.5707963267948966)
            v1306.Parent = workspace
            local v1310 = v_u_1305 or 5
            v_u_4:Create(v1306, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ["Size"] = nil,
                ["Transparency"] = 1,
                ["Size"] = Vector3.new(0.06, v1310, v1310)
            }):Play()
            game:GetService("Debris"):AddItem(v1306, 1)
        end)
        local v1311 = v_u_1179 + Vector3.new(0, 2.6, 0) - v1186 * 0.8
        local v_u_1312 = v_u_535(v1206, false)
        local v1313 = os.clock()
        local function v1320(p1314) -- name: hold
            -- upvalues: (copy) v_u_1184, (copy) v_u_1291, (copy) v_u_1312
            v_u_1184:PivotTo(p1314)
            for _, v1315 in ipairs(v_u_1291) do
                if not v1315.m.Parent then
                    continue
                end
                local v1316 = v1315.m
                local v1317 = p1314 * v1315.rel
                local v1318 = CFrame.Angles
                local v1319 = os.clock() * 13 + v1315.ph
                v1316:PivotTo(v1317 * v1318(0, 0, math.sin(v1319) * 0.45))
            end
            v_u_1312.CFrame = CFrame.new(p1314.Position - Vector3.new(0, 1.1, 0))
        end
        while os.clock() - v1313 < 0.5 do
            local v1321 = (os.clock() - v1313) / 0.5
            v1320(CFrame.new(v1206:Lerp(v1311, 1 - (1 - v1321) ^ 2)) * CFrame.Angles(0, v1189 + 3.141592653589793 + 0.35 + v1321 * 0.3, 0))
            local v1322 = 1 - (1 - v1321) ^ 2
            local v1323 = v1321 * 3.141592653589793 * 2
            local v1324 = math.sin(v1323) * 0.25
            local v1325 = v1200:Lerp(v_u_1202, v1322) + Vector3.new(0, v1324, 0)
            local v1326 = v1201:Lerp(v_u_1203, v1322) - Vector3.new(0, v1324, 0)
            local v1327 = -0.15 + 0.33 * v1322
            if v_u_42.motion then
                v_u_42.motion.reach(v_u_1190, v1325 and {
                    ["R"] = nil,
                    ["L"] = nil,
                    ["lean"] = nil,
                    ["turn"] = 0,
                    ["R"] = v1325,
                    ["L"] = v1326,
                    ["lean"] = v1327
                } or nil)
            end
            v_u_3.RenderStepped:Wait()
        end
        local v1328 = v_u_1184:GetPivot()
        local v1329 = os.clock()
        while os.clock() - v1329 < 0.3 do
            local v1330 = CFrame.new
            local v1331 = (os.clock() - v1329) * 8
            v1320(v1328 * v1330(0, math.sin(v1331) * 0.08, 0))
            if v_u_42.motion then
                v_u_42.motion.reach(v_u_1190, v_u_1202 and ({
                    ["R"] = nil,
                    ["L"] = nil,
                    ["lean"] = 0.18,
                    ["turn"] = 0,
                    ["R"] = v_u_1202,
                    ["L"] = v_u_1203
                } or nil) or nil)
            end
            v_u_3.RenderStepped:Wait()
        end
        task.spawn(function()
            -- upvalues: (copy) v_u_1202, (copy) v_u_1192, (copy) v_u_1203, (copy) v_u_1193, (ref) v_u_42, (copy) v_u_1190, (ref) v_u_3
            local v1332 = os.clock()
            while os.clock() - v1332 < 0.25 do
                local v1333 = (os.clock() - v1332) / 0.25
                local v1334 = v_u_1202:Lerp(v_u_1192, v1333)
                local v1335 = v_u_1203:Lerp(v_u_1193, v1333)
                local v1336 = 0.18 * (1 - v1333)
                if v_u_42.motion then
                    v_u_42.motion.reach(v_u_1190, v1334 and {
                        ["R"] = nil,
                        ["L"] = nil,
                        ["lean"] = nil,
                        ["turn"] = 0,
                        ["R"] = v1334,
                        ["L"] = v1335,
                        ["lean"] = v1336
                    } or nil)
                end
                v_u_3.RenderStepped:Wait()
            end
            if v_u_42.motion then
                v_u_42.motion.reach(v_u_1190, nil)
            end
        end)
        for v1337, v_u_1338 in ipairs(v_u_1291) do
            task.delay((v1337 - 1) * 0.06, function()
                -- upvalues: (copy) v_u_1338, (ref) v_u_22, (ref) v_u_3
                if v_u_1338.m.Parent then
                    local v_u_1339 = v_u_1338.m
                    local v_u_1340 = v_u_1338.m:GetPivot().Position
                    local v_u_1341 = v_u_1338.s
                    local v_u_1342 = os.clock()
                    local v_u_1343 = math.random() * 6
                    local v_u_1344 = 1
                    local v_u_1345 = 0.55
                    task.spawn(function()
                        -- upvalues: (copy) v_u_1339, (copy) v_u_1342, (copy) v_u_1345, (ref) v_u_22, (copy) v_u_1340, (ref) v_u_1344, (copy) v_u_1341, (copy) v_u_1343, (ref) v_u_3
                        while v_u_1339.Parent do
                            local v1346 = (os.clock() - v_u_1342) / v_u_1345
                            local v1347 = math.min(1, v1346)
                            local v1348 = v_u_22.Character
                            local v1349
                            if v1348 then
                                v1349 = v1348:FindFirstChildOfClass("Humanoid")
                            else
                                v1349 = v1348
                            end
                            if v1348 then
                                v1348 = v1348:FindFirstChild("HumanoidRootPart")
                            end
                            if not v1349 or (not v1348 or v1349.Health <= 0) then
                                v1348 = nil
                            end
                            local v1350 = v1348 and v1348.Position + Vector3.new(0, 1.2, 0) or v_u_1340
                            local v1351 = (v_u_1340 + v1350) / 2 + Vector3.new(0, 6, 0)
                            local v1352 = v_u_1340:Lerp(v1351, v1347):Lerp(v1351:Lerp(v1350, v1347), v1347)
                            local v1353 = 1 - v1347 * 0.7 * v1347
                            local v1354 = v1353 - v_u_1344
                            if math.abs(v1354) > 0.02 then
                                local v1355 = v_u_1339
                                local v1356 = (v_u_1341 or 1) * v1353
                                v1355:ScaleTo((math.max(0.05, v1356)))
                                v_u_1344 = v1353
                            end
                            local v1357 = v_u_1339
                            local v1358 = CFrame.new(v1352)
                            local v1359 = CFrame.Angles
                            local v1360 = v_u_1343 + v1347 * 5
                            local v1361 = v1347 * 6
                            v1357:PivotTo(v1358 * v1359(0, v1360, math.sin(v1361) * 0.4))
                            if v1347 >= 1 then
                                v_u_1339:Destroy()
                                return
                            end
                            v_u_3.RenderStepped:Wait()
                        end
                    end)
                end
            end)
        end
        if #v_u_1291 > 0 then
            task.delay(0.35, function()
                -- upvalues: (ref) v_u_11
                v_u_11.Play("Pop", {
                    ["volume"] = 0.6
                })
            end)
        end
        v_u_1312:Destroy()
        local v1362 = v1271()
        local v1363 = v_u_227
        local v1364 = table.concat(v1362, "   ")
        local v1365 = v_u_10.commas
        local v1366 = (v_u_1209.Value or 0) + 0.5
        v1363(v1364 .. "   WORTH " .. v1365((math.floor(v1366))), v_u_34)
        task.delay(0.7, v_u_462)
        local v1367 = not v_u_42.catch or v_u_1209.Frozen or (v_u_1209.Relic or v_u_1209.Rare)
        task.spawn(function()
            -- upvalues: (copy) v_u_1184, (copy) v_u_1185, (ref) v_u_3
            local v1368 = v_u_1184:GetPivot()
            local v1369 = os.clock()
            while os.clock() - v1369 < 0.4 and v_u_1184.Parent do
                local v1370 = v_u_1184
                local v1371 = v_u_1185 * (1 - (os.clock() - v1369) / 0.4)
                v1370:ScaleTo((math.max(0.05, v1371)))
                v_u_1184:PivotTo(v1368)
                v_u_3.RenderStepped:Wait()
            end
            v_u_1184:Destroy()
        end)
        if v1367 then
            local v1372 = v_u_42.catch.sequence
            local v1373, v1374 = pcall(v1372, v_u_1209, v_u_1179)
            if not v1373 then
                warn("[Frozen] catch: " .. tostring(v1374))
            end
            v1265()
        else
            if v_u_1209.Frozen then
                local v1375 = v_u_1209.Frozen
                local v1376 = string.upper
                local v1377 = v1375.Beast
                local v1378 = v_u_9.BeastById[v1377]
                if v1378 then
                    v1377 = v1378.FrozenOf or v1377
                end
                local v1379 = v_u_9.BeastName
                local v1380, v1381 = pcall(v1379, v1377)
                if v1380 and (type(v1381) == "string" and v1381 ~= "") then
                    v1377 = v1381
                else
                    local v1382 = v_u_9.BeastById[v1377]
                    local v1383 = v1382 and v1382.Name
                    if v1383 then
                        v1377 = v1383
                    elseif v1378 then
                        v1377 = v1378.Name or v1377
                    end
                end
                local v1384 = v1376(v1377)
                if v1375.New then
                    v_u_11.Play("Reveal")
                    v_u_234("FROZEN " .. v1384 .. "!", "NEW! It\'s yours to keep   (1 in " .. v_u_10.commas(v1375.OneIn or v_u_24.FrozenOneIn) .. ")", v_u_686(v1375.Beast), v_u_25, 3.6)
                    local v1385 = v_u_17.makeModel(v1375.Beast, v1375.Traits or v_u_24.Trait)
                    if v1385 then
                        v_u_611(v1385, v_u_1179, 6, 2.4)
                    end
                else
                    v_u_11.Play("Coin")
                    v_u_234("FROZEN " .. v1384, "You have one already: +" .. v_u_10.commas(v1375.Coins or 0) .. " FROST COINS", v_u_686(v1375.Beast), v_u_34, 3)
                end
            end
            if v_u_1209.Relic then
                if v_u_1209.Frozen then
                    task.wait(1.2)
                end
                v_u_761(v_u_1209.Relic, v_u_1179)
            end
            if v_u_1209.Rare then
                if v_u_1209.Frozen or v_u_1209.Relic then
                    task.wait(1.4)
                end
                local v1386 = v_u_1209.Rare
                local v1387 = "1 in " .. v_u_10.commas(v1386.OneIn or 0)
                v_u_11.Play("Reveal")
                if v1386.Beast then
                    local v1388 = string.upper
                    local v1389 = v1386.Beast
                    local v1390 = v_u_9.BeastById[v1389]
                    if v1390 then
                        v1389 = v1390.FrozenOf or v1389
                    end
                    local v1391 = v_u_9.BeastName
                    local v1392, v1393 = pcall(v1391, v1389)
                    if v1392 and (type(v1393) == "string" and v1393 ~= "") then
                        v1389 = v1393
                    else
                        local v1394 = v_u_9.BeastById[v1389]
                        local v1395 = v1394 and v1394.Name
                        if v1395 then
                            v1389 = v1395
                        elseif v1390 then
                            v1389 = v1390.Name or v1389
                        end
                    end
                    local v1396 = v1388(v1389)
                    if v1386.New then
                        v_u_234("LEGENDARY CATCH!", "FROZEN " .. v1396 .. ": it\'s yours to keep   (" .. v1387 .. ")", v_u_686(v1386.Beast), v_u_25, 4)
                        local v1397 = v_u_17.makeModel(v1386.Beast, v1386.Traits or v_u_24.Trait)
                        if v1397 then
                            v_u_611(v1397, v_u_1179, 7, 2.6)
                        end
                    else
                        v_u_234("LEGENDARY " .. v1396, "You have one already: +" .. v_u_10.commas(v1386.Coins or 0) .. " FROST COINS", v_u_686(v1386.Beast), v_u_34, 3.4)
                    end
                else
                    v_u_234(v1386.Kind == "Pet" and "A RARE FROST PET!" or "A FROST EGG!", (v1386.Kind == "Pet" and "One of its four best is hatching" or "It\'s hatching now") .. "   (" .. v1387 .. ")", v_u_30, v_u_25, 3)
                end
            end
            v1265()
        end
    else
        if type(v_u_1209) == "table" and v_u_1209.Why then
            v_u_15.toast(v_u_1209.Why, "info", 3, "frozennet")
        end
        if v_u_42.motion then
            v_u_42.motion.reach(v_u_1190, nil)
        end
        v_u_1184:Destroy()
        v_u_39 = false
        v_u_42.netFill.Size = UDim2.fromScale(0, 0.1)
        if v_u_459 then
            local v1398 = v_u_459
            v_u_459 = nil
            v_u_460(v1398)
        end
        v_u_487()
        return
    end
end
local function v_u_1421(p1400) -- name: flyShards
    -- upvalues: (ref) v_u_113, (copy) v_u_123, (copy) v_u_34, (copy) v_u_4
    local v1401 = v_u_113 and v_u_113.Visible
    if v1401 then
        v1401 = v_u_113:FindFirstChild("Icon")
    end
    local v_u_1402
    if v1401 then
        v_u_1402 = v1401:FindFirstAncestorWhichIsA("ScreenGui")
    else
        v_u_1402 = v1401
    end
    if v1401 and (v_u_1402 and v_u_1402.Enabled) then
        local v_u_1403 = v1401:FindFirstChild("ShardBump")
        if not v_u_1403 then
            v_u_1403 = Instance.new("UIScale")
            v_u_1403.Name = "ShardBump"
            v_u_1403.Parent = v1401
        end
        local v_u_1404 = v1401.AbsolutePosition + v1401.AbsoluteSize / 2
        local v_u_1405 = v_u_1402.AbsoluteSize / 2
        local v1406 = v_u_1402.AbsoluteSize.Y * 0.045
        local v1407 = math.floor(v1406)
        local v_u_1408 = math.clamp(v1407, 20, 40)
        local v1409 = (tonumber(p1400) or 8) / 2
        local v1410 = math.floor(v1409)
        for v1411 = 1, math.clamp(v1410, 6, 12) do
            task.delay((v1411 - 1) * 0.045, function()
                -- upvalues: (copy) v_u_1402, (copy) v_u_1405, (copy) v_u_1408, (ref) v_u_123, (ref) v_u_34, (ref) v_u_4, (copy) v_u_1404, (ref) v_u_1403
                local v1412 = v_u_1402
                local v1413 = {
                    ["Name"] = "FrostShard",
                    ["AnchorPoint"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["BackgroundTransparency"] = 1,
                    ["ZIndex"] = 60,
                    ["AnchorPoint"] = Vector2.new(0.5, 0.5),
                    ["Position"] = UDim2.fromOffset(v_u_1405.X, v_u_1405.Y),
                    ["Size"] = UDim2.fromOffset(v_u_1408, v_u_1408)
                }
                local v1414 = Instance.new("Frame")
                v1414.BorderSizePixel = 0
                for v1415, v1416 in pairs(v1413) do
                    v1414[v1415] = v1416
                end
                v1414.Parent = v1412
                v_u_123(v1414, 1, v_u_34, 60)
                local v1417 = math.random() * 3.141592653589793 * 2
                local v1418 = v_u_1405 + Vector2.new(math.cos(v1417), (math.sin(v1417))) * (50 + math.random() * 60)
                local v1419 = v_u_4:Create(v1414, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["Position"] = UDim2.fromOffset(v1418.X, v1418.Y),
                    ["Rotation"] = math.random(-90, 90)
                })
                v1419:Play()
                v1419.Completed:Wait()
                local v1420 = v_u_4:Create(v1414, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    ["Position"] = UDim2.fromOffset(v_u_1404.X, v_u_1404.Y),
                    ["Size"] = UDim2.fromOffset(v_u_1408 * 0.6, v_u_1408 * 0.6),
                    ["Rotation"] = v1414.Rotation + 180
                })
                v1420:Play()
                v1420.Completed:Wait()
                v1414:Destroy()
                v_u_1403.Scale = 1.22
                v_u_4:Create(v_u_1403, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ["Scale"] = 1
                }):Play()
            end)
        end
    end
end
local function v_u_1423() -- name: sellFish
    -- upvalues: (ref) v_u_37, (copy) v_u_50, (ref) v_u_36, (copy) v_u_15, (copy) v_u_13, (copy) v_u_11, (copy) v_u_234, (copy) v_u_10, (copy) v_u_30, (copy) v_u_34, (copy) v_u_1421
    if v_u_37 then
        if v_u_50() <= 0 and (not v_u_36.Fisher or (v_u_36.Fisher.Fish or 0) <= 0) then
            v_u_15.toast("Your fish bag is empty! Net some fish at your ice hole first.", "info", 3, "frozensell")
            return
        else
            local v1422 = v_u_13.invoke("Frozen", "Sell")
            if type(v1422) == "table" then
                if v1422.Ok then
                    v_u_11.Play("Sell")
                    v_u_11.Play("CoinShower", {
                        ["volume"] = 0.6
                    })
                    v_u_234("SOLD " .. v_u_10.commas(v1422.Count or 0) .. " FISH!", "+" .. v_u_10.commas(v1422.Coins or 0) .. " FROST COINS" .. (v1422.Bonus and "   (FIRST SALE BONUS!)" or ""), v_u_30, v_u_34, v1422.Bonus and 3.4 or 2.6)
                    task.spawn(v_u_1421, v1422.Count)
                else
                    v_u_15.toast(v1422.Why or "Can\'t sell right now!", "error", 3, "frozensell")
                end
            else
                return
            end
        end
    else
        return
    end
end
local v_u_1424 = nil
local v_u_1425 = nil
local v_u_1426 = nil
local function v_u_1427() -- name: closeDrills
    -- upvalues: (ref) v_u_1424
    if v_u_1424 then
        v_u_1424.Visible = false
    end
end
local function v_u_1440() -- name: paintDrills
    -- upvalues: (ref) v_u_1424, (copy) v_u_24, (ref) v_u_36, (copy) v_u_14, (copy) v_u_10, (copy) v_u_33, (copy) v_u_32
    if v_u_1424 then
        for v1428, v1429 in ipairs(v_u_24.Drills) do
            local v1430 = v_u_1424.List:FindFirstChild("Drill" .. v1428)
            if not v1430 then
                continue
            end
            local v1431 = v1428 <= (v_u_36.Drill or 1)
            local v1432 = v1428 == (v_u_36.Drill or 1) + 1
            local v1433 = v1430.Buy
            local v1434 = v1430.Buy:FindFirstChild("Label")
            local v1435 = v1433:FindFirstChildOfClass("UIGradient")
            local v1436
            if v1432 then
                v1436 = (v_u_36.Coins or 0) >= v1429.Price
            else
                v1436 = v1432
            end
            local v1437 = v1431 and v_u_14.Green or v1432 and (v1436 and v_u_14.Blue or v_u_14.Gray) or v_u_14.Gray
            if v1435 then
                v1435.Color = ColorSequence.new(v1437[1], v1437[2])
            end
            if v1434 then
                local v1438
                if v1431 then
                    v1438 = v1428 == (v_u_36.Drill or 1) and "YOURS" or "OWNED"
                else
                    v1438 = v_u_10.commas(v1429.Price)
                end
                v1434.Text = v1438
                v1434.Position = v1431 and UDim2.fromScale(0.07, 0.14) or UDim2.fromScale(0.22, 0.14)
                v1434.Size = v1431 and UDim2.fromScale(0.86, 0.72) or UDim2.fromScale(0.72, 0.72)
            end
            local v1439 = v1433:FindFirstChild("Coin")
            if v1439 then
                v1439.Visible = not v1431
            end
            v1433.Active = v1432
            v1430.BackgroundColor3 = v1428 == (v_u_36.Drill or 1) and v_u_33 or v_u_32
        end
    end
end
local function v_u_1481() -- name: buildDrills
    -- upvalues: (copy) v_u_42, (copy) v_u_32, (copy) v_u_14, (copy) v_u_33, (copy) v_u_30, (copy) v_u_11, (ref) v_u_1424, (copy) v_u_21, (copy) v_u_24, (copy) v_u_2, (copy) v_u_16, (copy) v_u_34, (copy) v_u_123, (ref) v_u_36, (copy) v_u_15, (copy) v_u_13, (copy) v_u_422, (copy) v_u_234, (copy) v_u_25, (ref) v_u_1425, (copy) v_u_1440
    local v1441 = v_u_42.gui
    local v1442 = {
        ["Name"] = "Drills",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["Visible"] = false,
        ["ZIndex"] = 30,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.52),
        ["Size"] = UDim2.fromOffset(600, 476),
        ["BackgroundColor3"] = v_u_32
    }
    local v1443 = Instance.new("Frame")
    v1443.BorderSizePixel = 0
    for v1444, v1445 in pairs(v1442) do
        v1443[v1444] = v1445
    end
    v1443.Parent = v1441
    v_u_14.stroke(v1443, 4, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v1446 = {
        ["Name"] = "Head",
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 31,
        ["Size"] = UDim2.new(1, 0, 0, 58),
        ["BackgroundColor3"] = v_u_33
    }
    local v1447 = Instance.new("Frame")
    v1447.BorderSizePixel = 0
    for v1448, v1449 in pairs(v1446) do
        v1447[v1448] = v1449
    end
    v1447.Parent = v1443
    v_u_14.stroke(v1447, 3, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v1450 = v_u_14.text(v1447, "DRILLS", {
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 3.5,
        ["ZIndex"] = 32,
        ["Size"] = UDim2.new(1, -120, 0, 44),
        ["Position"] = UDim2.fromOffset(60, 7)
    })
    v_u_14.gradient(v1450, v_u_30, 90)
    local v1451, _ = v_u_14.button(v1447, "X", v_u_14.Red, {
        ["Name"] = "Close",
        ["Square"] = true,
        ["Size"] = nil,
        ["Position"] = nil,
        ["ZIndex"] = 33,
        ["Size"] = UDim2.fromOffset(46, 46),
        ["Position"] = UDim2.new(1, -54, 0, 6)
    })
    v1451.MouseButton1Click:Connect(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_1424
        v_u_11.Play("Close")
        if v_u_1424 then
            v_u_1424.Visible = false
        end
    end)
    v_u_21.glyph(v1451, Enum.KeyCode.ButtonB, {
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.08, 0.92),
        ["Size"] = UDim2.fromScale(0.55, 0.55)
    })
    v_u_14.text(v1443, "A better drill nets deeper: bigger hauls, worth more, new Frozen Sea Beasts and relics.", {
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 2,
        ["ZIndex"] = 31,
        ["Font"] = nil,
        ["Color"] = nil,
        ["Size"] = UDim2.new(1, -40, 0, 24),
        ["Position"] = UDim2.fromOffset(20, 64),
        ["Font"] = v_u_14.FontBold,
        ["Color"] = Color3.fromRGB(200, 230, 255)
    })
    local v1452 = {
        ["Name"] = "List",
        ["Size"] = nil,
        ["Position"] = nil,
        ["BackgroundTransparency"] = 1,
        ["ZIndex"] = 31,
        ["Size"] = UDim2.new(1, -24, 1, -104),
        ["Position"] = UDim2.fromOffset(12, 94)
    }
    local v1453 = Instance.new("Frame")
    v1453.BorderSizePixel = 0
    for v1454, v1455 in pairs(v1452) do
        v1453[v1454] = v1455
    end
    v1453.Parent = v1443
    for v_u_1456, v_u_1457 in ipairs(v_u_24.Drills) do
        local v1458 = {
            ["Name"] = nil,
            ["Size"] = nil,
            ["Position"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 32,
            ["Name"] = "Drill" .. v_u_1456,
            ["Size"] = UDim2.new(1, 0, 0, 58),
            ["Position"] = UDim2.fromOffset(0, (v_u_1456 - 1) * 62),
            ["BackgroundColor3"] = v_u_32
        }
        local v1459 = Instance.new("Frame")
        v1459.BorderSizePixel = 0
        for v1460, v1461 in pairs(v1458) do
            v1459[v1460] = v1461
        end
        v1459.Parent = v1453
        v_u_14.stroke(v1459, 2.5, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
        local v1462 = v_u_2:FindFirstChild("FrozenAssets")
        if v1462 then
            v1462 = v1462:FindFirstChild("Drill")
        end
        local v1463 = {
            ["Name"] = "Chip",
            ["Size"] = nil,
            ["Position"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 33,
            ["Size"] = UDim2.fromOffset(44, 44),
            ["Position"] = UDim2.fromOffset(8, 7),
            ["BackgroundColor3"] = v1462 and v_u_33 or v_u_1457.Color
        }
        local v1464 = Instance.new("Frame")
        v1464.BorderSizePixel = 0
        for v1465, v1466 in pairs(v1463) do
            v1464[v1465] = v1466
        end
        v1464.Parent = v1459
        v_u_14.stroke(v1464, 2.5, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
        if v1462 then
            local v1467 = v1462:Clone()
            for _, v1468 in ipairs(v1467:GetDescendants()) do
                if not v1468:IsA("BasePart") then
                    continue
                end
                if v1468.Name == "Frame" or v1468.Name == "Sled" then
                    v1468:Destroy()
                elseif v1468.Name == "Body" then
                    v1468.Color = v_u_1457.Color
                else
                    if v1468.Name ~= "Tip" then
                        continue
                    end
                    v1468.Color = v_u_1457.Tip
                end
            end
            v_u_16.viewport(v1464, v1467, {
                ["Size"] = nil,
                ["Zoom"] = 0.78,
                ["Dir"] = Vector3.new(-1, 0.25, -0.5),
                ["ZIndex"] = 34,
                ["Size"] = UDim2.fromScale(1, 1)
            })
        else
            local v1469 = {
                ["Name"] = "Tip",
                ["AnchorPoint"] = nil,
                ["Position"] = nil,
                ["Size"] = nil,
                ["BackgroundColor3"] = nil,
                ["ZIndex"] = 34,
                ["AnchorPoint"] = Vector2.new(0.5, 1),
                ["Position"] = UDim2.fromScale(0.5, 1),
                ["Size"] = UDim2.fromScale(0.36, 0.5),
                ["BackgroundColor3"] = v_u_1457.Tip
            }
            local v1470 = Instance.new("Frame")
            v1470.BorderSizePixel = 0
            for v1471, v1472 in pairs(v1469) do
                v1470[v1471] = v1472
            end
            v1470.Parent = v1464
        end
        v_u_14.text(v1459, string.upper(v_u_1457.Name), {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 2.5,
            ["ZIndex"] = 33,
            ["XAlign"] = nil,
            ["Size"] = UDim2.fromOffset(230, 28),
            ["Position"] = UDim2.fromOffset(62, 4),
            ["XAlign"] = Enum.TextXAlignment.Left
        })
        local v1473 = v_u_24.Depths[v_u_1456]
        v_u_14.text(v1459, "NETS: " .. (v1473 and (string.upper(v1473.Name) or "") or ""), {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 2,
            ["ZIndex"] = 33,
            ["XAlign"] = nil,
            ["Font"] = nil,
            ["Color"] = nil,
            ["Size"] = UDim2.fromOffset(230, 20),
            ["Position"] = UDim2.fromOffset(62, 32),
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["Font"] = v_u_14.FontBold,
            ["Color"] = v1473 and v1473.Color or v_u_34
        })
        local v1474, v1475 = v_u_14.button(v1459, "", v_u_14.Gray, {
            ["Name"] = "Buy",
            ["Square"] = true,
            ["Size"] = nil,
            ["Position"] = nil,
            ["ZIndex"] = 33,
            ["Size"] = UDim2.fromOffset(180, 44),
            ["Position"] = UDim2.new(1, -188, 0, 7)
        })
        if v_u_1456 > 1 then
            local v1476 = {
                ["Name"] = "Coin",
                ["Size"] = nil,
                ["Position"] = nil,
                ["BackgroundTransparency"] = 1,
                ["ZIndex"] = 35,
                ["Size"] = UDim2.fromOffset(24, 24),
                ["Position"] = UDim2.fromOffset(10, 10)
            }
            local v1477 = Instance.new("Frame")
            v1477.BorderSizePixel = 0
            for v1478, v1479 in pairs(v1476) do
                v1477[v1478] = v1479
            end
            v1477.Parent = v1474
            v_u_123(v1477, 1, v_u_34, 35)
            v1475.Position = UDim2.fromScale(0.22, 0.14)
            v1475.Size = UDim2.fromScale(0.72, 0.72)
        end
        v1474.MouseButton1Click:Connect(function()
            -- upvalues: (copy) v_u_1456, (ref) v_u_36, (ref) v_u_15, (ref) v_u_24, (copy) v_u_1457, (ref) v_u_13, (ref) v_u_11, (ref) v_u_1424, (ref) v_u_422, (ref) v_u_234, (ref) v_u_25, (ref) v_u_34, (ref) v_u_1425
            if v_u_1456 <= (v_u_36.Drill or 1) then
                return
            elseif v_u_1456 > (v_u_36.Drill or 1) + 1 then
                v_u_15.toast("Buy the " .. v_u_24.Drills[v_u_1456 - 1].Name .. " first!", "info", 2.6, "frozendrill")
                return
            elseif (v_u_36.Coins or 0) < v_u_1457.Price then
                v_u_15.toast("Not enough Frost Coins! Sell more fish.", "error", 2.6, "frozendrill")
                return
            else
                local v_u_1480 = v_u_13.invoke("Frozen", "Drill")
                if type(v_u_1480) == "table" and v_u_1480.Ok then
                    v_u_11.Play("Upgrade")
                    if v_u_1424 then
                        v_u_1424.Visible = false
                    end
                    task.spawn(function()
                        -- upvalues: (ref) v_u_422, (copy) v_u_1480, (ref) v_u_1456, (ref) v_u_234, (ref) v_u_1457, (ref) v_u_24, (ref) v_u_25, (ref) v_u_34, (ref) v_u_1425, (ref) v_u_36
                        v_u_422(v_u_1480.Drill or v_u_1456)
                        v_u_234(string.upper(v_u_1457.Name) .. "!", "You net down to " .. string.upper(v_u_24.Depths[v_u_1480.Drill or v_u_1456].Name) .. " now", { v_u_25, v_u_1457.Color:Lerp(v_u_25, 0.2) }, v_u_34, 3.2)
                        if v_u_1425 and not (v_u_36.Seen and v_u_36.Seen.Deeper) then
                            task.wait(3.3)
                            v_u_1425()
                        end
                    end)
                elseif type(v_u_1480) == "table" then
                    v_u_15.toast(v_u_1480.Why or "Can\'t buy that now!", "error", 2.6, "frozendrill")
                end
            end
        end)
    end
    v_u_1424 = v1443
    v_u_1440()
end
local v_u_1482 = nil
local v_u_1483 = {
    ["Worm"] = "WormJar",
    ["Luck"] = "LuckPotion",
    ["Jackpot"] = "JackpotBox",
    ["Kaiju"] = "KaijuPotion"
}
local v_u_1484 = {
    ["Luck"] = "rbxassetid://139652693474364",
    ["Kaiju"] = "rbxassetid://89126173586258"
}
local function v_u_1485() -- name: closeShop
    -- upvalues: (ref) v_u_1482
    if v_u_1482 then
        v_u_1482.Visible = false
    end
end
local function v_u_1493() -- name: paintShop
    -- upvalues: (ref) v_u_1482, (copy) v_u_24, (copy) v_u_9, (ref) v_u_36, (copy) v_u_10, (copy) v_u_14
    if v_u_1482 then
        for _, v1486 in ipairs(v_u_24.Shop or {}) do
            local v1487 = v_u_1482.List:FindFirstChild(v1486.Id)
            if not v1487 then
                continue
            end
            local v1488 = v_u_9.FrozenShopPrice(v1486, v_u_36.Drill or 1)
            local v1489 = v1487.Buy
            local v1490 = v1489:FindFirstChild("Label")
            if v1490 then
                v1490.Text = v1488 >= 1000000 and v_u_10.short(v1488) or v_u_10.commas(v1488)
            end
            local v1491 = v1489:FindFirstChildOfClass("UIGradient")
            local v1492 = v1488 <= (v_u_36.Coins or 0) and v_u_14.Blue or v_u_14.Gray
            if not v1491 then
                continue
            end
            v1491.Color = ColorSequence.new(v1492[1], v1492[2])
        end
    end
end
local function v_u_1543() -- name: buildShop
    -- upvalues: (copy) v_u_24, (copy) v_u_42, (copy) v_u_32, (copy) v_u_14, (copy) v_u_33, (copy) v_u_123, (copy) v_u_34, (copy) v_u_30, (copy) v_u_11, (ref) v_u_1482, (copy) v_u_21, (ref) v_u_38, (copy) v_u_1484, (copy) v_u_2, (copy) v_u_1483, (copy) v_u_16, (copy) v_u_9, (ref) v_u_36, (copy) v_u_15, (copy) v_u_13, (copy) v_u_1493
    local v1494 = v_u_24.Shop or {}
    local v1495 = v_u_42.gui
    local v1496 = {
        ["Name"] = "IceShop",
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["Visible"] = false,
        ["ZIndex"] = 30,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.52),
        ["Size"] = UDim2.fromOffset(640, #v1494 * 78 + 112),
        ["BackgroundColor3"] = v_u_32
    }
    local v1497 = Instance.new("Frame")
    v1497.BorderSizePixel = 0
    for v1498, v1499 in pairs(v1496) do
        v1497[v1498] = v1499
    end
    v1497.Parent = v1495
    v_u_14.stroke(v1497, 4, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v1500 = {
        ["Name"] = "Head",
        ["Size"] = nil,
        ["BackgroundColor3"] = nil,
        ["ZIndex"] = 31,
        ["Size"] = UDim2.new(1, 0, 0, 58),
        ["BackgroundColor3"] = v_u_33
    }
    local v1501 = Instance.new("Frame")
    v1501.BorderSizePixel = 0
    for v1502, v1503 in pairs(v1500) do
        v1501[v1502] = v1503
    end
    v1501.Parent = v1497
    v_u_14.stroke(v1501, 3, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
    local v1504 = {
        ["Name"] = "Coin",
        ["Size"] = nil,
        ["Position"] = nil,
        ["BackgroundTransparency"] = 1,
        ["ZIndex"] = 32,
        ["Size"] = UDim2.fromOffset(36, 36),
        ["Position"] = UDim2.fromOffset(14, 11)
    }
    local v1505 = Instance.new("Frame")
    v1505.BorderSizePixel = 0
    for v1506, v1507 in pairs(v1504) do
        v1505[v1506] = v1507
    end
    v1505.Parent = v1501
    v_u_123(v1505, 1, v_u_34, 32)
    local v1508 = v_u_14.text(v1501, "ICE SHOP", {
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 3.5,
        ["ZIndex"] = 32,
        ["Size"] = UDim2.new(1, -150, 0, 44),
        ["Position"] = UDim2.fromOffset(75, 7)
    })
    v_u_14.gradient(v1508, v_u_30, 90)
    local v1509 = v_u_14.button(v1501, "X", v_u_14.Red, {
        ["Name"] = "Close",
        ["Square"] = true,
        ["Size"] = nil,
        ["Position"] = nil,
        ["ZIndex"] = 33,
        ["Size"] = UDim2.fromOffset(46, 46),
        ["Position"] = UDim2.new(1, -54, 0, 6)
    })
    v1509.MouseButton1Click:Connect(function()
        -- upvalues: (ref) v_u_11, (ref) v_u_1482
        v_u_11.Play("Close")
        if v_u_1482 then
            v_u_1482.Visible = false
        end
    end)
    v_u_21.glyph(v1509, Enum.KeyCode.ButtonB, {
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.08, 0.92),
        ["Size"] = UDim2.fromScale(0.55, 0.55)
    })
    v_u_14.text(v1497, "Spend your Frost Coins! Prices go up as your drill nets deeper.", {
        ["Size"] = nil,
        ["Position"] = nil,
        ["Stroke"] = 2,
        ["ZIndex"] = 31,
        ["Font"] = nil,
        ["Color"] = nil,
        ["Size"] = UDim2.new(1, -40, 0, 24),
        ["Position"] = UDim2.fromOffset(20, 66),
        ["Font"] = v_u_14.FontBold,
        ["Color"] = Color3.fromRGB(200, 230, 255)
    })
    local v1510 = {
        ["Name"] = "List",
        ["Size"] = nil,
        ["Position"] = nil,
        ["BackgroundTransparency"] = 1,
        ["ZIndex"] = 31,
        ["Size"] = UDim2.new(1, -24, 1, -112),
        ["Position"] = UDim2.fromOffset(12, 100)
    }
    local v1511 = Instance.new("Frame")
    v1511.BorderSizePixel = 0
    for v1512, v1513 in pairs(v1510) do
        v1511[v1512] = v1513
    end
    v1511.Parent = v1497
    local v1514 = v_u_38 and v_u_38:FindFirstChild("DrillShop")
    if v1514 then
        v1514 = v_u_38.DrillShop:FindFirstChild("Goods")
    end
    for v1515, v_u_1516 in ipairs(v1494) do
        local v1517 = {
            ["Name"] = nil,
            ["Size"] = nil,
            ["Position"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 32,
            ["Name"] = v_u_1516.Id,
            ["Size"] = UDim2.new(1, 0, 0, 70),
            ["Position"] = UDim2.fromOffset(0, (v1515 - 1) * 78),
            ["BackgroundColor3"] = v_u_32
        }
        local v1518 = Instance.new("Frame")
        v1518.BorderSizePixel = 0
        for v1519, v1520 in pairs(v1517) do
            v1518[v1519] = v1520
        end
        v1518.Parent = v1511
        v_u_14.stroke(v1518, 2.5, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
        local v1521 = {
            ["Name"] = "Pic",
            ["Size"] = nil,
            ["Position"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 33,
            ["Size"] = UDim2.fromOffset(58, 58),
            ["Position"] = UDim2.fromOffset(6, 6),
            ["BackgroundColor3"] = v_u_33
        }
        local v1522 = Instance.new("Frame")
        v1522.BorderSizePixel = 0
        for v1523, v1524 in pairs(v1521) do
            v1522[v1523] = v1524
        end
        v1522.Parent = v1518
        v_u_14.stroke(v1522, 2, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
        local v1525 = v_u_1484[v_u_1516.Id]
        local v1526 = v_u_2:FindFirstChild("Baits")
        local v1527 = v_u_1516.Bait
        if v1527 then
            if v1526 then
                v1526 = v1526:FindFirstChild(v_u_1516.Bait)
            end
        else
            v1526 = v1527
        end
        local v1528
        if v1514 then
            v1528 = v1514:FindFirstChild(v_u_1483[v_u_1516.Id] or "")
        else
            v1528 = v1514
        end
        local v1529 = v_u_1516.Egg
        if v1529 then
            v1529 = v_u_2:FindFirstChild("NestEggs")
        end
        if v1529 then
            v1529 = v1529:FindFirstChild(v_u_1516.Egg)
        end
        if v1529 then
            v_u_16.viewport(v1522, v1529:Clone(), {
                ["Size"] = nil,
                ["Zoom"] = 0.78,
                ["Dir"] = Vector3.new(-0.5, 0.3, -1),
                ["ZIndex"] = 34,
                ["Size"] = UDim2.fromScale(1, 1)
            })
        elseif v1525 then
            local v1530 = Instance.new("ImageLabel")
            v1530.Name = "Art"
            v1530.BackgroundTransparency = 1
            v1530.Image = v1525
            v1530.ScaleType = Enum.ScaleType.Fit
            v1530.AnchorPoint = Vector2.new(0.5, 0.5)
            v1530.Position = UDim2.fromScale(0.5, 0.5)
            v1530.Size = UDim2.fromScale(0.92, 0.92)
            v1530.ZIndex = 34
            v1530.Parent = v1522
        elseif v1526 then
            v_u_16.viewport(v1522, v1526:Clone(), {
                ["Size"] = nil,
                ["Zoom"] = 0.74,
                ["Dir"] = Vector3.new(-1, 0.3, -0.35),
                ["ZIndex"] = 34,
                ["Size"] = UDim2.fromScale(1, 1)
            })
        elseif v1528 then
            v_u_16.viewport(v1522, v1528:Clone(), {
                ["Size"] = nil,
                ["Zoom"] = 0.8,
                ["Dir"] = Vector3.new(-1, 0.35, 0.25),
                ["ZIndex"] = 34,
                ["Size"] = UDim2.fromScale(1, 1)
            })
        end
        v_u_14.text(v1518, string.upper(v_u_1516.Name), {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 2.5,
            ["ZIndex"] = 33,
            ["XAlign"] = nil,
            ["Size"] = UDim2.fromOffset(330, 28),
            ["Position"] = UDim2.fromOffset(76, 6),
            ["XAlign"] = Enum.TextXAlignment.Left
        })
        if v_u_1516.Limited then
            local v1531 = {
                ["Name"] = "Limited",
                ["Size"] = nil,
                ["Position"] = nil,
                ["BackgroundColor3"] = nil,
                ["ZIndex"] = 36,
                ["Size"] = UDim2.fromOffset(62, 16),
                ["Position"] = UDim2.fromOffset(4, 52),
                ["BackgroundColor3"] = Color3.fromRGB(214, 36, 48)
            }
            local v1532 = Instance.new("Frame")
            v1532.BorderSizePixel = 0
            for v1533, v1534 in pairs(v1531) do
                v1532[v1533] = v1534
            end
            v1532.Parent = v1518
            v_u_14.stroke(v1532, 2, v_u_14.Edge, true).LineJoinMode = Enum.LineJoinMode.Miter
            v_u_14.text(v1532, "LIMITED", {
                ["Size"] = nil,
                ["Stroke"] = 1.5,
                ["ZIndex"] = 37,
                ["Size"] = UDim2.fromScale(1, 1)
            })
        end
        v_u_14.text(v1518, v_u_1516.Desc or "", {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 2,
            ["ZIndex"] = 33,
            ["XAlign"] = nil,
            ["Font"] = nil,
            ["Color"] = nil,
            ["Size"] = UDim2.fromOffset(340, 22),
            ["Position"] = UDim2.fromOffset(76, 38),
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["Font"] = v_u_14.FontBold,
            ["Color"] = Color3.fromRGB(200, 230, 255)
        })
        local v1535, v1536 = v_u_14.button(v1518, "", v_u_14.Gray, {
            ["Name"] = "Buy",
            ["Square"] = true,
            ["Size"] = nil,
            ["Position"] = nil,
            ["ZIndex"] = 33,
            ["Size"] = UDim2.fromOffset(178, 50),
            ["Position"] = UDim2.new(1, -186, 0, 10)
        })
        local v1537 = {
            ["Name"] = "Coin",
            ["Size"] = nil,
            ["Position"] = nil,
            ["BackgroundTransparency"] = 1,
            ["ZIndex"] = 35,
            ["Size"] = UDim2.fromOffset(26, 26),
            ["Position"] = UDim2.fromOffset(10, 12)
        }
        local v1538 = Instance.new("Frame")
        v1538.BorderSizePixel = 0
        for v1539, v1540 in pairs(v1537) do
            v1538[v1539] = v1540
        end
        v1538.Parent = v1535
        v_u_123(v1538, 1, v_u_34, 35)
        v1536.Position = UDim2.fromScale(0.24, 0.14)
        v1536.Size = UDim2.fromScale(0.7, 0.72)
        local v_u_1541 = false
        v1535.MouseButton1Click:Connect(function()
            -- upvalues: (ref) v_u_1541, (ref) v_u_9, (copy) v_u_1516, (ref) v_u_36, (ref) v_u_11, (ref) v_u_15, (ref) v_u_13
            if v_u_1541 then
                return
            elseif v_u_9.FrozenShopPrice(v_u_1516, v_u_36.Drill or 1) > (v_u_36.Coins or 0) then
                v_u_11.Play("Error")
                v_u_15.toast("Not enough Frost Coins! Sell more fish.", "error", 2.6, "frozenshop")
                return
            else
                v_u_1541 = true
                local v1542 = v_u_13.invoke("Frozen", "Buy", v_u_1516.Id)
                v_u_1541 = false
                if type(v1542) == "table" and v1542.Ok then
                    v_u_11.Play("Purchase")
                    v_u_15.toast(v1542.Said or "You bought a " .. v_u_1516.Name .. "!", "gold", 3.5, "frozenshop")
                elseif type(v1542) == "table" then
                    v_u_11.Play("Error")
                    v_u_15.toast(v1542.Why or "Can\'t buy that now!", "error", 2.6, "frozenshop")
                end
            end
        end)
    end
    v_u_1482 = v1497
    v_u_1493()
end
local function v_u_1544() -- name: openShop
    -- upvalues: (ref) v_u_37, (ref) v_u_1424, (copy) v_u_42, (ref) v_u_1482, (copy) v_u_1543, (copy) v_u_1493, (copy) v_u_158, (copy) v_u_11, (copy) v_u_21, (copy) v_u_1485
    if v_u_37 then
        if v_u_1424 then
            v_u_1424.Visible = false
        end
        if v_u_42.fisher then
            v_u_42.fisher.close()
        end
        if not v_u_1482 then
            v_u_1543()
        end
        v_u_1493()
        v_u_158(v_u_1482)
        v_u_1482.Visible = true
        v_u_11.Play("Open")
        v_u_21.focus(v_u_1482, nil, v_u_1485)
    end
end
local function v_u_1545() -- name: pressAuto
    -- upvalues: (copy) v_u_42, (ref) v_u_37, (copy) v_u_11
    if v_u_42.fisher and v_u_37 then
        if v_u_42.fisher.isOpen() then
            v_u_11.Play("Close")
            v_u_42.fisher.close()
        else
            v_u_42.fisher.open()
        end
    else
        return
    end
end
v_u_460 = function(p1546)
    -- upvalues: (ref) v_u_36, (copy) v_u_286, (copy) v_u_1440, (copy) v_u_1493, (copy) v_u_320, (ref) v_u_1426, (copy) v_u_42, (ref) v_u_425, (copy) v_u_448
    local v1547 = v_u_36.Coins or 0
    v_u_36 = p1546
    v_u_286(v1547 < (v_u_36.Coins or 0))
    v_u_1440()
    v_u_1493()
    v_u_320()
    v_u_1426()
    if v_u_42.fisher then
        v_u_42.fisher.paint()
    end
    if not v_u_425 then
        v_u_448(false)
    end
end
local function v_u_1549() -- name: openDrills
    -- upvalues: (ref) v_u_37, (ref) v_u_1424, (copy) v_u_1481, (ref) v_u_1482, (copy) v_u_42, (copy) v_u_1440, (copy) v_u_158, (copy) v_u_11, (copy) v_u_21, (ref) v_u_36, (copy) v_u_1427
    if v_u_37 then
        if not v_u_1424 then
            v_u_1481()
        end
        if v_u_1482 then
            v_u_1482.Visible = false
        end
        if v_u_42.fisher then
            v_u_42.fisher.close()
        end
        v_u_1440()
        v_u_158(v_u_1424)
        v_u_1424.Visible = true
        v_u_11.Play("Open")
        v_u_21.focus(v_u_1424, function()
            -- upvalues: (ref) v_u_1424, (ref) v_u_36
            local v1548 = v_u_1424.List:FindFirstChild("Drill" .. (v_u_36.Drill or 1) + 1)
            if v1548 then
                v1548 = v1548:FindFirstChild("Buy")
            end
            return v1548
        end, v_u_1427)
    end
end
local function v_u_1570() -- name: placeRelics
    -- upvalues: (ref) v_u_37, (copy) v_u_24, (ref) v_u_36, (copy) v_u_15, (ref) v_u_425, (copy) v_u_13, (ref) v_u_38, (copy) v_u_22, (copy) v_u_2, (copy) v_u_514, (copy) v_u_3, (copy) v_u_11, (copy) v_u_434, (copy) v_u_1172, (copy) v_u_448, (copy) v_u_234, (copy) v_u_31, (copy) v_u_25
    if v_u_37 then
        local v1550 = 0
        for _, v1551 in ipairs(v_u_24.Relics) do
            if not v_u_36.Relics[v1551.Id] or v_u_36.Placed[v1551.Id] then
                continue
            end
            v1550 = v1550 + 1
        end
        if v1550 == 0 then
            local v1552 = 0
            for _ in pairs(v_u_36.Relics or {}) do
                v1552 = v1552 + 1
            end
            v_u_15.toast(v_u_36.Open and "The Relic Chamber is open! Net at the Sanctuary\'s pool." or (v1552 == 0 and "Net fish to find relics: one waits at every depth!" or "You\'ve placed every relic you have. Find the rest by netting deeper!"), "info", 3.5, "frozenplace")
            return
        else
            v_u_425 = true
            local v_u_1553 = v_u_13.invoke("Frozen", "Place")
            if type(v_u_1553) == "table" and v_u_1553.Ok then
                local v1554 = v_u_38
                if v1554 then
                    v1554 = v_u_38:FindFirstChild("RelicGate")
                end
                if v1554 then
                    v1554 = v1554:FindFirstChild("Slots")
                end
                local v_u_1555 = v_u_22.Character
                local v1556
                if v_u_1555 then
                    v1556 = v_u_1555:FindFirstChildOfClass("Humanoid")
                else
                    v1556 = v_u_1555
                end
                if v_u_1555 then
                    v_u_1555 = v_u_1555:FindFirstChild("HumanoidRootPart")
                end
                if not v1556 or (not v_u_1555 or v1556.Health <= 0) then
                    v_u_1555 = nil
                end
                for v1557, v1558 in ipairs(v_u_1553.Placed or {}) do
                    local v_u_1559 = nil
                    for _, v1560 in ipairs(v1554 and (v1554:GetChildren() or {}) or {}) do
                        if v1560:GetAttribute("Relic") ~= v1558 then
                            continue
                        end
                        v_u_1559 = v1560
                    end
                    local v_u_1561 = v_u_2.FrozenAssets.Relics:FindFirstChild(v1558)
                    if not (v_u_1559 and (v_u_1561 and v_u_1555)) then
                        break
                    end
                    task.delay((v1557 - 1) * 0.35, function()
                        -- upvalues: (copy) v_u_1561, (ref) v_u_514, (copy) v_u_1555, (ref) v_u_1559, (ref) v_u_3, (ref) v_u_11, (ref) v_u_434
                        local v1562 = v_u_1561:Clone()
                        v_u_514(v1562)
                        local v1563 = v_u_1555.Position + Vector3.new(0, 2, 0)
                        local v1564 = v_u_1559.Position
                        local v1565 = (v1563 + v1564) / 2 + Vector3.new(0, 8, 0)
                        v1562.Parent = workspace
                        local v1566 = os.clock()
                        while true do
                            local v1567 = (os.clock() - v1566) / 0.9
                            local v1568 = math.min(1, v1567)
                            local v1569 = v1563:Lerp(v1565, v1568):Lerp(v1565:Lerp(v1564, v1568), v1568)
                            v1562:PivotTo(CFrame.new(v1569) * CFrame.Angles(0, (1 - v1568) * 6, 0))
                            if v1568 >= 1 then
                                break
                            end
                            v_u_3.RenderStepped:Wait()
                        end
                        v1562:Destroy()
                        v_u_11.Play("Place")
                        v_u_434()
                    end)
                end
                task.delay(#(v_u_1553.Placed or {}) * 0.35 + 0.9, function()
                    -- upvalues: (ref) v_u_425, (copy) v_u_1553, (ref) v_u_1172, (ref) v_u_448, (ref) v_u_234, (ref) v_u_24, (ref) v_u_31, (ref) v_u_25
                    v_u_425 = false
                    if v_u_1553.Opened then
                        v_u_1172()
                    else
                        v_u_448(true)
                        v_u_234("RELICS PLACED: " .. (v_u_1553.Total or 0) .. " OF " .. #v_u_24.Relics, "Find the rest deeper down!", v_u_31, v_u_25, 3)
                    end
                end)
            else
                v_u_425 = false
                if type(v_u_1553) == "table" then
                    v_u_15.toast(v_u_1553.Why or "Can\'t place them now!", "error", 3, "frozenplace")
                end
            end
        end
    else
        return
    end
end
local function v_u_1582() -- name: faceIn
    -- upvalues: (copy) v_u_22
    local v1571 = os.clock()
    local v1572 = workspace:FindFirstChild("FrozenCavern")
    if v1572 then
        v1572 = v1572:FindFirstChild("Marks")
    end
    if v1572 then
        v1572 = v1572:FindFirstChild("Arrive")
    end
    local v1573 = v_u_22.Character
    local v1574
    if v1573 then
        v1574 = v1573:FindFirstChildOfClass("Humanoid")
    else
        v1574 = v1573
    end
    if v1573 then
        v1573 = v1573:FindFirstChild("HumanoidRootPart")
    end
    if not v1574 or (not v1573 or v1574.Health <= 0) then
        v1573 = nil
    end
    if v1572 and v1573 then
        local v1575 = v1573.Position - v1572.Position
        local v1576 = v1575.X
        local v1577 = v1575.Z
        if Vector3.new(v1576, 0, v1577).Magnitude < 20 then
            local v1578 = v1572.CFrame.LookVector
            local v1579 = v1578.X
            local v1580 = v1578.Z
            local v1581 = Vector3.new(v1579, 0, v1580).Unit
            workspace.CurrentCamera.CFrame = CFrame.lookAt(v1573.Position - v1581 * 14 + Vector3.new(0, 6, 0), v1573.Position + v1581 * 20 + Vector3.new(0, 2, 0))
            return
        end
    end
    task.wait(0.05)
    if os.clock() - v1571 <= 2.5 then
        continue
    end
end
local function v_u_1587() -- name: goThere
    -- upvalues: (ref) v_u_37, (copy) v_u_18, (copy) v_u_35, (copy) v_u_15, (copy) v_u_11, (copy) v_u_13, (copy) v_u_1582
    if v_u_37 or not (v_u_18.say and v_u_18.trip) then
        return
    else
        local v1583 = {
            ["who"] = "CANOE GUIDE",
            ["color"] = nil,
            ["choices"] = true,
            ["color"] = v_u_35
        }
        if v_u_18.say({ "Brr! Out on the ice there\'s an igloo full of fish. Net them through your own ice hole and sell them for Frost Coins!", "Want me to paddle you out to the Frozen Depths?" }, v1583) == "YES" then
            v_u_15.closeAll(true)
            v_u_11.Play("Swim")
            v_u_18.trip(function()
                -- upvalues: (ref) v_u_13, (ref) v_u_15, (ref) v_u_37, (ref) v_u_1582
                local v1584, v1585 = v_u_13.invoke("Frozen", "Go")
                if v1584 ~= true then
                    task.defer(v_u_15.toast, v1585 or "Can\'t paddle out right now!", "error", 3)
                    return false
                end
                if v1585 then
                    task.delay(1.6, v_u_15.toast, v1585, "info", 4)
                end
                local v1586 = os.clock()
                while not v_u_37 and os.clock() - v1586 < 3 do
                    task.wait()
                end
                v_u_1582()
                return true
            end)
        end
    end
end
local function v_u_1590() -- name: goHome
    -- upvalues: (ref) v_u_37, (copy) v_u_18, (copy) v_u_35, (copy) v_u_11, (copy) v_u_13
    if v_u_37 and (v_u_18.say and v_u_18.trip) then
        local v1588 = {
            ["who"] = "CANOE GUIDE",
            ["color"] = nil,
            ["choices"] = true,
            ["color"] = v_u_35
        }
        if v_u_18.say({ "Had enough of the cold? I\'ll paddle you back to your pen." }, v1588) == "YES" then
            v_u_11.Play("Swim")
            v_u_18.trip(function()
                -- upvalues: (ref) v_u_13, (ref) v_u_37
                if v_u_13.invoke("Frozen", "Back") ~= true then
                    return false
                end
                local v1589 = os.clock()
                while v_u_37 and os.clock() - v1589 < 2 do
                    task.wait()
                end
                return true
            end)
        end
    else
        return
    end
end
local v_u_1591 = {}
local v_u_1592 = {}
local function v_u_1606(p1593) -- name: stallCircle
    -- upvalues: (copy) v_u_1591, (ref) v_u_38
    local v1594 = v_u_1591[p1593]
    if v1594 and v1594[3].Parent then
        return v1594[1], v1594[2]
    end
    local v1595 = v_u_38
    if v1595 then
        v1595 = v_u_38:FindFirstChild(p1593)
    end
    if v1595 then
        v1595 = v1595:FindFirstChild("Circle")
    end
    if not (v1595 and (v1595:IsA("Model") and v1595:FindFirstChildWhichIsA("BasePart", true))) then
        return nil
    end
    local v1596, v1597 = v1595:GetBoundingBox()
    local v1598 = v_u_1591
    local v1599 = {}
    local v1600 = v1596.Position
    local v1601 = v1597.X
    local v1602 = v1597.Z
    __set_list(v1599, 1, {v1600, math.max(v1601, v1602) / 2, v1595})
    v1598[p1593] = v1599
    local v1603 = v1596.Position
    local v1604 = v1597.X
    local v1605 = v1597.Z
    return v1603, math.max(v1604, v1605) / 2
end
local v_u_1607 = nil
local v_u_1608 = {
    ["deeperUntil"] = 0,
    ["allSetUntil"] = 0,
    ["baseNets"] = nil
}
local function v_u_1612(p_u_1609) -- name: seen
    -- upvalues: (ref) v_u_36, (copy) v_u_13
    local v1610 = v_u_36
    local v1611 = v_u_36.Seen
    v1610.Seen = type(v1611) == "table" and (v_u_36.Seen or {}) or {}
    v_u_36.Seen[p_u_1609] = true
    task.spawn(function()
        -- upvalues: (ref) v_u_13, (copy) p_u_1609
        for _ = 1, 4 do
            if v_u_13.invoke("Frozen", "Seen", p_u_1609) ~= nil then
                break
            end
            task.wait(0.35)
        end
    end)
end
v_u_1425 = function()
    -- upvalues: (ref) v_u_37, (copy) v_u_1612, (copy) v_u_1608, (ref) v_u_36, (copy) v_u_11, (copy) v_u_234, (copy) v_u_30, (copy) v_u_34
    if v_u_37 then
        v_u_1612("Deeper")
        v_u_1608.baseNets = v_u_36.Nets or 0
        v_u_1608.deeperUntil = os.clock() + 4.5
        v_u_11.Play("Sparkle")
        v_u_11.Play("LevelUp", {
            ["volume"] = 0.6
        })
        v_u_234("THE DEEPER YOU GO,", "THE BETTER THE REWARDS!", v_u_30, v_u_34, 4.2)
    end
end
local function v_u_1694() -- name: tutStep
    -- upvalues: (copy) v_u_1608, (ref) v_u_1607, (copy) v_u_22, (ref) v_u_39, (copy) v_u_15, (ref) v_u_695, (ref) v_u_36, (copy) v_u_50, (copy) v_u_474, (copy) v_u_21, (ref) v_u_38, (copy) v_u_1606, (copy) v_u_24, (ref) v_u_1424, (copy) v_u_10, (ref) v_u_41, (ref) v_u_40
    local v1613 = os.clock()
    if v1613 < v_u_1608.allSetUntil then
        local v1614 = {
            ["words"] = "YOU\'RE ALL SET! HAPPY NETTING!"
        }
        if not v_u_1607 then
            local v1615 = require
            local v1616 = script.Parent.Tutorial
            local v1617, v1618 = pcall(v1615, v1616)
            v_u_1607 = v1617 and v1618 and v1618 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(v1614)
        end
        return
    end
    if v1613 < v_u_1608.deeperUntil then
        local v1619 = {
            ["words"] = "THE DEEPER YOU GO, THE BETTER THE REWARDS!"
        }
        if not v_u_1607 then
            local v1620 = require
            local v1621 = script.Parent.Tutorial
            local v1622, v1623 = pcall(v1620, v1621)
            v_u_1607 = v1622 and v1623 and v1623 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(v1619)
        end
        return
    end
    local v1624 = v_u_22.Character
    local v1625
    if v1624 then
        v1625 = v1624:FindFirstChildOfClass("Humanoid")
    else
        v1625 = v1624
    end
    if v1624 then
        v1624 = v1624:FindFirstChild("HumanoidRootPart")
    end
    if not v1625 or (not v1624 or v1625.Health <= 0) then
        v1624 = nil
    end
    if not v1624 or (v_u_39 or (v_u_15.cinematic or (v_u_695 > 0 or not v_u_36.Hole))) then
        if not v_u_1607 then
            local v1626 = require
            local v1627 = script.Parent.Tutorial
            local v1628, v1629 = pcall(v1626, v1627)
            v_u_1607 = v1628 and v1629 and v1629 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(nil)
        end
        return
    end
    local v1630 = v_u_36.Nets or 0
    local v1631 = v_u_36.Earned or 0
    local v1632 = v_u_36.Drill or 1
    if v1632 == 1 and (v1631 <= 0 and (v1630 == 0 or v_u_50() == 0)) then
        if v_u_474() then
            local v1633 = {
                ["words"] = v_u_21.say({
                    ["Mouse"] = "Press NET (or F) to catch some fish!",
                    ["Touch"] = "Tap NET to catch some fish!",
                    ["Gamepad"] = "Pull the right trigger to catch some fish!"
                })
            }
            if not v_u_1607 then
                local v1634 = require
                local v1635 = script.Parent.Tutorial
                local v1636, v1637 = pcall(v1634, v1635)
                v_u_1607 = v1636 and v1637 and v1637 or false
            end
            if v_u_1607 and v_u_1607.guide then
                v_u_1607.guide(v1633)
                return
            end
        else
            local v1638 = v_u_38
            if v1638 then
                v1638 = v_u_38:FindFirstChild("Holes")
            end
            local v1639 = v_u_36.Hole
            if v1639 then
                if v1638 then
                    v1638 = v1638:FindFirstChild("Hole" .. v_u_36.Hole)
                end
            else
                v1638 = v1639
            end
            if v1638 then
                v1638 = v1638:FindFirstChild("Water", true)
            end
            local v1640 = {
                ["words"] = "Walk up to YOUR HOLE!",
                ["spot"] = nil,
                ["height"] = 6,
                ["stop"] = 5
            }
            if v1638 then
                v1638 = v1638.Position
            end
            v1640.spot = v1638
            if not v_u_1607 then
                local v1641 = require
                local v1642 = script.Parent.Tutorial
                local v1643, v1644 = pcall(v1641, v1642)
                v_u_1607 = v1643 and v1644 and v1644 or false
            end
            if v_u_1607 and v_u_1607.guide then
                v_u_1607.guide(v1640)
            end
        end
        return
    end
    if v1632 == 1 and v1631 <= 0 then
        local v1645, v1646 = v_u_1606("SellShop")
        local v1647 = {
            ["words"] = "Sell your fish at SELL FISH!",
            ["spot"] = nil,
            ["height"] = 12,
            ["stop"] = nil,
            ["spot"] = v1645
        }
        if v1646 then
            local v1648 = v1646 - 2.5
            v1646 = math.max(1, v1648)
        end
        v1647.stop = v1646
        if not v_u_1607 then
            local v1649 = require
            local v1650 = script.Parent.Tutorial
            local v1651, v1652 = pcall(v1649, v1650)
            v_u_1607 = v1651 and v1652 and v1652 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(v1647)
        end
        return
    end
    if v1632 ~= 1 then
        if not (v_u_36.Seen and v_u_36.Seen.Shop) then
            v_u_1608.baseNets = v_u_1608.baseNets or v1630
            if v1630 - v_u_1608.baseNets >= 3 and (v1613 - v_u_41 > 8 and not v_u_40) then
                local v1653, v1654 = v_u_1606("DrillShop")
                local v1655 = {
                    ["words"] = "Spend your Frost Coins at the ICE SHOP!",
                    ["spot"] = nil,
                    ["height"] = 12,
                    ["stop"] = nil,
                    ["spot"] = v1653
                }
                if v1654 then
                    local v1656 = v1654 - 2.5
                    v1654 = math.max(1, v1656)
                end
                v1655.stop = v1654
                if not v_u_1607 then
                    local v1657 = require
                    local v1658 = script.Parent.Tutorial
                    local v1659, v1660 = pcall(v1657, v1658)
                    v_u_1607 = v1659 and v1660 and v1660 or false
                end
                if v_u_1607 and v_u_1607.guide then
                    v_u_1607.guide(v1655)
                end
                return
            end
        end
        if not v_u_1607 then
            local v1661 = require
            local v1662 = script.Parent.Tutorial
            local v1663, v1664 = pcall(v1661, v1662)
            v_u_1607 = v1663 and v1664 and v1664 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(nil)
        end
        return
    end
    local v1665 = v_u_24.Drills[2]
    if v_u_1424 and v_u_1424.Visible then
        local v1666 = {
            ["words"] = "Buy the " .. string.upper(v1665.Name) .. "!"
        }
        if not v_u_1607 then
            local v1667 = require
            local v1668 = script.Parent.Tutorial
            local v1669, v1670 = pcall(v1667, v1668)
            v_u_1607 = v1669 and v1670 and v1670 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(v1666)
        end
        return
    end
    if (v_u_36.Coins or 0) < v1665.Price then
        local v1671 = {}
        local v1672 = string.upper(v1665.Name)
        local v1673 = v_u_10.commas
        local v1674 = v_u_36.Coins or 0
        v1671.words = "Net and sell fish for the " .. v1672 .. ": " .. v1673((math.floor(v1674))) .. " / " .. v_u_10.commas(v1665.Price)
        if not v_u_1607 then
            local v1675 = require
            local v1676 = script.Parent.Tutorial
            local v1677, v1678 = pcall(v1675, v1676)
            v_u_1607 = v1677 and v1678 and v1678 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(v1671)
        end
        return
    end
    local v1679 = v_u_38
    if v1679 then
        v1679 = v_u_38:FindFirstChild("Holes")
    end
    local v1680 = v_u_36.Hole
    if v1680 then
        if v1679 then
            v1679 = v1679:FindFirstChild("Hole" .. v_u_36.Hole)
        end
    else
        v1679 = v1680
    end
    if v1679 then
        v1679 = v1679:FindFirstChild("Drill")
    end
    if v1679 then
        v1679 = v1679:GetPivot().Position
    end
    local v1681, v1682, v1683, v1684, v1685
    if v1679 then
        local v1686 = v1624.Position - v1679
        local v1687 = v1686.X
        local v1688 = v1686.Z
        if Vector3.new(v1687, 0, v1688).Magnitude <= 9 then
            local v1689 = {
                ["words"] = v_u_21.say({
                    ["Mouse"] = "Press E at YOUR DRILL to upgrade it!",
                    ["Touch"] = "Tap YOUR DRILL\'s button to upgrade it!",
                    ["Gamepad"] = "Press the button at YOUR DRILL to upgrade it!"
                })
            }
            if not v_u_1607 then
                local v1690 = require
                local v1691 = script.Parent.Tutorial
                local v1692, v1693 = pcall(v1690, v1691)
                v_u_1607 = v1692 and v1693 and v1693 or false
            end
            if v_u_1607 and v_u_1607.guide then
                v_u_1607.guide(v1689)
                return
            end
        else
            v1681 = {
                ["words"] = "Upgrade your drill at YOUR HOLE!",
                ["spot"] = nil,
                ["height"] = 9,
                ["stop"] = 3,
                ["spot"] = v1679
            }
            if not v_u_1607 then
                v1682 = require
                v1683 = script.Parent.Tutorial
                v1684, v1685 = pcall(v1682, v1683)
                v_u_1607 = v1684 and v1685 and v1685 or false
            end
            if v_u_1607 and v_u_1607.guide then
                v_u_1607.guide(v1681)
            end
        end
    else
        v1681 = {
            ["words"] = "Upgrade your drill at YOUR HOLE!",
            ["spot"] = nil,
            ["height"] = 9,
            ["stop"] = 3,
            ["spot"] = v1679
        }
        if not v_u_1607 then
            v1682 = require
            v1683 = script.Parent.Tutorial
            v1684, v1685 = pcall(v1682, v1683)
            v_u_1607 = v1684 and v1685 and v1685 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(v1681)
        end
        return
    end
end
local function v_u_1704() -- name: watchStalls
    -- upvalues: (copy) v_u_22, (copy) v_u_15, (ref) v_u_695, (copy) v_u_1606, (copy) v_u_1592, (copy) v_u_1423, (copy) v_u_1544, (ref) v_u_36, (copy) v_u_1612, (copy) v_u_1608, (copy) v_u_11, (ref) v_u_1482
    local v1695 = v_u_22.Character
    local v1696
    if v1695 then
        v1696 = v1695:FindFirstChildOfClass("Humanoid")
    else
        v1696 = v1695
    end
    if v1695 then
        v1695 = v1695:FindFirstChild("HumanoidRootPart")
    end
    if not v1696 or (not v1695 or v1696.Health <= 0) then
        v1695 = nil
    end
    if v1695 and (not v_u_15.cinematic and v_u_695 <= 0) then
        for _, v1697 in ipairs({ "SellShop", "DrillShop" }) do
            local v1698, v1699 = v_u_1606(v1697)
            if not v1698 then
                continue
            end
            local v1700 = v1695.Position - v1698
            local v1701 = v1700.X
            local v1702 = v1700.Z
            local v1703 = Vector3.new(v1701, 0, v1702).Magnitude
            if v_u_1592[v1697] or v1703 > v1699 then
                if not v_u_1592[v1697] or v1699 + 2 >= v1703 then
                    continue
                end
                v_u_1592[v1697] = nil
                if v1697 ~= "DrillShop" or not v_u_1482 then
                    continue
                end
                v_u_1482.Visible = false
            else
                v_u_1592[v1697] = true
                if v1697 == "SellShop" then
                    task.spawn(v_u_1423)
                else
                    v_u_1544()
                    if (v_u_36.Drill or 1) < 2 or v_u_36.Seen and v_u_36.Seen.Shop then
                        continue
                    end
                    v_u_1612("Shop")
                    v_u_1608.allSetUntil = os.clock() + 3.2
                    v_u_11.Play("Sparkle")
                end
            end
        end
    end
end
local v_u_1705 = {
    ["cells"] = {}
}
v_u_1426 = function()
    -- upvalues: (copy) v_u_1705, (ref) v_u_36, (copy) v_u_16, (copy) v_u_9
    if v_u_1705.gui then
        local v1706 = 0
        local v1707 = 0
        for v1715, v1709 in pairs(v_u_1705.cells) do
            v1706 = v1706 + 1
            local v1710 = v_u_36.Got
            if v1710 then
                v1710 = v_u_36.Got[v1715]
            end
            if v1710 then
                v1707 = v1707 + 1
            end
            if v1709.vp then
                v_u_16.silhouette(v1709.vp, not v1710)
            end
            v1709.edge.Color = v1710 and v1709.color or Color3.fromRGB(40, 60, 96)
            local v1711 = v1709.name
            local v1712
            if v1710 then
                local v1713 = string.upper
                local v1714 = v_u_9.BeastById[v1715]
                local v1715
                if v1714 then
                    v1715 = v1714.FrozenOf or v1715
                end
                local v1716 = v_u_9.BeastName
                local v1717, v1718 = pcall(v1716, v1715)
                if v1717 and (type(v1718) == "string" and v1718 ~= "") then
                    v1715 = v1718
                else
                    local v1719 = v_u_9.BeastById[v1715]
                    local v1720 = v1719 and v1719.Name
                    if v1720 then
                        v1715 = v1720
                    elseif v1714 then
                        v1715 = v1714.Name or v1715
                    end
                end
                v1712 = v1713(v1715) or "???"
            else
                v1712 = "???"
            end
            v1711.Text = v1712
        end
        local v1721 = (v_u_36.Levi or 0) > 0
        local v1722 = v1706 + 1
        if v1721 then
            v1707 = v1707 + 1
        end
        if v_u_1705.levi then
            if v_u_1705.levi.vp then
                v_u_16.silhouette(v_u_1705.levi.vp, not v1721)
                v_u_1705.levi.vp.ImageTransparency = v1721 and 0 or 0.08
            end
            v_u_1705.levi.name.Text = v1721 and "THE BLIZZARD DRAGON" or "? ? ?"
            v_u_1705.levi.sub.Text = v1721 and "Caught! It\'s in your pen." or "Something huge sleeps under the Sanctuary..."
            v_u_1705.levi.edge.Color = v1721 and Color3.fromRGB(150, 230, 255) or Color3.fromRGB(70, 50, 120)
        end
        v_u_1705.count.Text = v1707 .. " / " .. v1722
    end
end
local function v_u_1793() -- name: buildIndex
    -- upvalues: (ref) v_u_38, (copy) v_u_1705, (copy) v_u_22, (copy) v_u_14, (copy) v_u_30, (copy) v_u_24, (copy) v_u_33, (copy) v_u_686, (copy) v_u_29, (ref) v_u_1426, (copy) v_u_17, (copy) v_u_16
    local v1723 = v_u_38
    if v1723 then
        v1723 = v_u_38:FindFirstChild("IndexBoard")
    end
    if v1723 then
        v1723 = v1723:FindFirstChild("Screen")
    end
    if v1723 and (not v_u_1705.gui or (not v_u_1705.gui.Parent or v_u_1705.gui.Adornee ~= v1723)) then
        if v_u_1705.gui then
            v_u_1705.gui:Destroy()
        end
        v_u_1705.cells = {}
        local v_u_1724 = Instance.new("SurfaceGui")
        v_u_1724.Name = "FrozenIndexGui"
        v_u_1724.Adornee = v1723
        v_u_1724.Face = Enum.NormalId.Front
        v_u_1724.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        v_u_1724.PixelsPerStud = 50
        v_u_1724.LightInfluence = 0
        v_u_1724.ResetOnSpawn = false
        v_u_1724.Parent = v_u_22:WaitForChild("PlayerGui")
        v_u_1705.gui = v_u_1724
        local v1725 = v1723.Size.X * 50
        local v1726 = v1723.Size.Y * 50
        local v1727 = v_u_14.text(v_u_1724, "FROZEN INDEX", {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 3,
            ["XAlign"] = nil,
            ["Size"] = UDim2.fromOffset(v1725 * 0.62, 52),
            ["Position"] = UDim2.fromOffset(16, 8),
            ["XAlign"] = Enum.TextXAlignment.Left
        })
        v_u_14.gradient(v1727, v_u_30, 90)
        v_u_1705.count = v_u_14.text(v_u_1724, "0 / 31", {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 3,
            ["XAlign"] = nil,
            ["Color"] = nil,
            ["Size"] = UDim2.fromOffset(v1725 * 0.3, 44),
            ["Position"] = UDim2.new(1, -v1725 * 0.3 - 16, 0, 12),
            ["XAlign"] = Enum.TextXAlignment.Right,
            ["Color"] = Color3.fromRGB(255, 230, 140)
        })
        local v1728 = v1726 * 0.24
        local v1729 = math.floor(v1728)
        local v1730 = (v1726 - 70 - v1729 - 24) / #v_u_24.Depths
        local v1731 = math.floor(v1730)
        local v1732 = (v1725 - 24 - 150 - 30) / 5
        local v1733 = math.floor(v1732)
        local v1734 = {}
        for v1735, v1736 in ipairs(v_u_24.Depths) do
            local v1737 = 70 + (v1735 - 1) * v1731
            v_u_14.text(v_u_1724, string.upper(v1736.Name), {
                ["Size"] = nil,
                ["Position"] = nil,
                ["Stroke"] = 2.5,
                ["XAlign"] = nil,
                ["Color"] = nil,
                ["Font"] = nil,
                ["Size"] = UDim2.fromOffset(150, v1731 - 10),
                ["Position"] = UDim2.fromOffset(12, v1737 + 5),
                ["XAlign"] = Enum.TextXAlignment.Left,
                ["Color"] = v1736.Color,
                ["Font"] = v_u_14.FontBold
            }).TextWrapped = true
            for v1738, v1739 in ipairs(v1736.Beasts or {}) do
                local v1740 = {
                    ["Name"] = nil,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["BackgroundColor3"] = nil,
                    ["ZIndex"] = 2,
                    ["Name"] = v1739.Id,
                    ["Position"] = UDim2.fromOffset(168 + (v1738 - 1) * (v1733 + 6), v1737 + 3),
                    ["Size"] = UDim2.fromOffset(v1733, v1731 - 6),
                    ["BackgroundColor3"] = v_u_33
                }
                local v1741 = Instance.new("Frame")
                v1741.BorderSizePixel = 0
                for v1742, v1743 in pairs(v1740) do
                    v1741[v1742] = v1743
                end
                v1741.Parent = v_u_1724
                local v1744 = Color3.fromRGB(40, 60, 96)
                local v1745 = v_u_14.stroke(v1741, 3, v1744 or v_u_14.Edge, true)
                v1745.LineJoinMode = Enum.LineJoinMode.Miter
                local v1746 = v_u_14.text(v1741, "???", {
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["Stroke"] = 1.5,
                    ["ZIndex"] = 5,
                    ["Font"] = nil,
                    ["MaxSize"] = 14,
                    ["Size"] = UDim2.new(1, -6, 0, 16),
                    ["Position"] = UDim2.new(0, 3, 1, -18),
                    ["Font"] = v_u_14.FontBold
                })
                local v1747 = v_u_686(v1739.Id)
                v_u_1705.cells[v1739.Id] = {
                    ["cell"] = v1741,
                    ["edge"] = v1745,
                    ["name"] = v1746,
                    ["color"] = v1747[2]
                }
                local v1748 = v1739.Id
                table.insert(v1734, v1748)
            end
        end
        local v1749 = {
            ["Name"] = "Leviathan",
            ["Position"] = nil,
            ["Size"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 2,
            ["ClipsDescendants"] = true,
            ["Position"] = UDim2.fromOffset(12, v1726 - v1729 - 12),
            ["Size"] = UDim2.fromOffset(v1725 - 24, v1729),
            ["BackgroundColor3"] = Color3.fromRGB(10, 12, 30)
        }
        local v_u_1750 = Instance.new("Frame")
        v_u_1750.BorderSizePixel = 0
        for v1751, v1752 in pairs(v1749) do
            v_u_1750[v1751] = v1752
        end
        v_u_1750.Parent = v_u_1724
        local v1753 = Color3.fromRGB(70, 50, 120)
        local v1754 = v_u_14.stroke(v_u_1750, 4, v1753 or v_u_14.Edge, true)
        v1754.LineJoinMode = Enum.LineJoinMode.Miter
        v_u_14.gradient(v_u_1750, { Color3.fromRGB(46, 36, 104), v_u_29(8, 8, 26) }, 90)
        local v1755 = {
            ["Name"] = "Glow",
            ["AnchorPoint"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["BackgroundColor3"] = nil,
            ["ZIndex"] = 2,
            ["AnchorPoint"] = Vector2.new(0.5, 0.5),
            ["Position"] = UDim2.fromScale(0.5, 0.55),
            ["Size"] = UDim2.fromScale(0.86, 0.9),
            ["BackgroundColor3"] = Color3.fromRGB(110, 140, 240)
        }
        local v_u_1756 = Instance.new("Frame")
        v_u_1756.BorderSizePixel = 0
        for v1757, v1758 in pairs(v1755) do
            v_u_1756[v1757] = v1758
        end
        v_u_1756.Parent = v_u_1750
        local v1759 = Instance.new("UIGradient")
        v1759.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.45), NumberSequenceKeypoint.new(1, 1) })
        v1759.Parent = v_u_1756
        local v_u_1760 = {}
        for v1761 = 1, 4 do
            local v1762 = {
                ["Name"] = "Mist",
                ["AnchorPoint"] = nil,
                ["Position"] = nil,
                ["Size"] = nil,
                ["BackgroundColor3"] = nil,
                ["BackgroundTransparency"] = 0.88,
                ["ZIndex"] = 4,
                ["AnchorPoint"] = Vector2.new(0.5, 0.5),
                ["Position"] = UDim2.fromScale(0.5, 0.5),
                ["Size"] = UDim2.fromScale(0.7, 0.5),
                ["BackgroundColor3"] = Color3.fromRGB(160, 190, 255)
            }
            local v1763 = Instance.new("Frame")
            v1763.BorderSizePixel = 0
            for v1764, v1765 in pairs(v1762) do
                v1763[v1764] = v1765
            end
            v1763.Parent = v_u_1750
            local v1766 = {
                ["f"] = v1763,
                ["ph"] = v1761 * 1.7,
                ["sp"] = v1761 * 0.03 + 0.08
            }
            table.insert(v_u_1760, v1766)
        end
        local v1767 = v_u_14.text(v_u_1750, "? ? ?", {
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 3,
            ["ZIndex"] = 6,
            ["Size"] = UDim2.new(1, -20, 0, 40),
            ["Position"] = UDim2.fromOffset(10, 6)
        })
        v_u_14.gradient(v1767, { Color3.fromRGB(220, 200, 255), v_u_29(130, 100, 220) }, 90)
        v_u_1705.levi = {
            ["frame"] = v_u_1750,
            ["edge"] = v1754,
            ["name"] = v1767,
            ["sub"] = v_u_14.text(v_u_1750, "", {
                ["Size"] = nil,
                ["Position"] = nil,
                ["Stroke"] = 2,
                ["ZIndex"] = 6,
                ["Font"] = nil,
                ["Color"] = nil,
                ["Size"] = UDim2.new(1, -20, 0, 22),
                ["Position"] = UDim2.new(0, 10, 1, -28),
                ["Font"] = v_u_14.FontBold,
                ["Color"] = Color3.fromRGB(190, 180, 230)
            })
        }
        task.spawn(function()
            -- upvalues: (copy) v_u_1724, (copy) v_u_1760, (copy) v_u_1756
            while v_u_1724.Parent do
                local v1768 = os.clock()
                for _, v1769 in ipairs(v_u_1760) do
                    local v1770 = v1769.f
                    local v1771 = UDim2.fromScale
                    local v1772 = v1768 * v1769.sp + v1769.ph
                    local v1773 = math.sin(v1772) * 0.32 + 0.5
                    local v1774 = v1768 * v1769.sp * 0.7 + v1769.ph * 2
                    v1770.Position = v1771(v1773, math.sin(v1774) * 0.18 + 0.5)
                    local v1775 = v1769.f
                    local v1776 = v1768 * 0.5 + v1769.ph
                    v1775.BackgroundTransparency = math.sin(v1776) * 0.06 + 0.86
                end
                local v1777 = v_u_1756
                local v1778 = v1768 * 0.9
                v1777.BackgroundTransparency = math.sin(v1778) * 0.15 + 0.35
                task.wait(0.05)
            end
        end)
        v_u_1426()
        local v1779 = table.clone(v1734)
        local v1780 = v_u_24.Leviathan.Beast
        table.insert(v1779, v1780)
        local v1781 = v_u_17.need
        pcall(v1781, v1779)
        for _, v_u_1782 in ipairs(v1734) do
            task.spawn(function()
                -- upvalues: (ref) v_u_17, (copy) v_u_1782, (ref) v_u_24, (ref) v_u_1705, (ref) v_u_16, (ref) v_u_1426
                local v1783 = v_u_17.makeModel
                local v1784 = v_u_1782
                local v1785 = v_u_24.Trait
                local v1786, v1787 = pcall(v1783, v1784, v1785)
                local v1788 = v_u_1705.cells[v_u_1782]
                if v1786 and (v1787 and (v1788 and v1788.cell.Parent)) then
                    v1788.vp = v_u_16.viewport(v1788.cell, v1787, {
                        ["Size"] = nil,
                        ["Position"] = nil,
                        ["ZIndex"] = 3,
                        ["Zoom"] = 0.62,
                        ["Size"] = UDim2.new(1, -8, 1, -20),
                        ["Position"] = UDim2.new(0.5, 0, 0.5, -7)
                    })
                    v_u_1426()
                end
            end)
        end
        task.spawn(function()
            -- upvalues: (ref) v_u_17, (ref) v_u_24, (ref) v_u_1705, (copy) v_u_1750, (ref) v_u_16, (ref) v_u_1426
            local v1789 = v_u_17.makeModel
            local v1790 = v_u_24.Leviathan.Beast
            local v1791, v1792 = pcall(v1789, v1790, "")
            if v1791 and (v1792 and (v_u_1705.levi and v_u_1750.Parent)) then
                v_u_1705.levi.vp = v_u_16.viewport(v_u_1750, v1792, {
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["ZIndex"] = 3,
                    ["Zoom"] = 0.5,
                    ["Dir"] = Vector3.new(-1, 0.25, -0.35),
                    ["Size"] = UDim2.new(1, -16, 1, -60),
                    ["Position"] = UDim2.new(0.5, 0, 0.5, 2)
                })
                v_u_1426()
            end
        end)
    end
end
local function v_u_1826() -- name: enter
    -- upvalues: (ref) v_u_37, (ref) v_u_38, (copy) v_u_70, (copy) v_u_98, (copy) v_u_112, (copy) v_u_103, (ref) v_u_43, (copy) v_u_22, (copy) v_u_13, (ref) v_u_36, (ref) v_u_113, (copy) v_u_42, (copy) v_u_300, (copy) v_u_286, (copy) v_u_487, (copy) v_u_448, (copy) v_u_320, (copy) v_u_268, (copy) v_u_1793, (copy) v_u_1608, (copy) v_u_6, (copy) v_u_1399, (copy) v_u_3, (copy) v_u_295, (copy) v_u_1704, (copy) v_u_1694, (copy) v_u_1705, (ref) v_u_1424, (copy) v_u_24, (ref) v_u_1482, (ref) v_u_40, (ref) v_u_39, (ref) v_u_41, (copy) v_u_474
    if not v_u_37 then
        v_u_37 = true
        v_u_38 = workspace:FindFirstChild("FrozenCavern") or workspace:WaitForChild("FrozenCavern", 10)
        v_u_70()
        v_u_98(true)
        task.spawn(v_u_112, true)
        local function v1795(p_u_1794) -- name: signAdded
            -- upvalues: (ref) v_u_37, (ref) v_u_103
            if p_u_1794:IsA("BillboardGui") then
                task.defer(function()
                    -- upvalues: (ref) v_u_37, (ref) v_u_103, (copy) p_u_1794
                    if v_u_37 then
                        v_u_103(p_u_1794)
                    end
                end)
            end
        end
        local v1796 = v_u_43
        local v1797 = workspace.DescendantAdded
        table.insert(v1796, v1797:Connect(v1795))
        local v1798 = v_u_22:FindFirstChild("PlayerGui")
        if v1798 then
            local v1799 = v_u_43
            local v1800 = v1798.DescendantAdded
            table.insert(v1799, v1800:Connect(v1795))
        end
        local v1801 = v_u_13.invoke("Frozen", "State")
        if type(v1801) == "table" then
            v_u_36 = v1801
        end
        if v_u_113 then
            v_u_113.Visible = true
        end
        v_u_42.gui.Enabled = true
        if v_u_42.dock then
            v_u_42.dock.Visible = true
        end
        v_u_300()
        v_u_286()
        v_u_487()
        v_u_448(false)
        v_u_42.auto.Visible = true
        if v_u_42.fisher then
            v_u_42.fisher.enter()
        end
        if v_u_42.lake then
            v_u_42.lake.enter()
        end
        if v_u_42.fisher then
            v_u_42.fisher.paint()
        end
        v_u_320()
        local v1802 = v_u_42
        local v1803 = v_u_42
        v_u_42.hintAt = nil
        v1802.relicsAt = nil
        v1803.bannerAt = nil
        v_u_268(nil)
        v_u_1793()
        v_u_1608.baseNets = nil
        v_u_6:BindActionAtPriority("FrozenNet", function(_, p1804)
            -- upvalues: (ref) v_u_1399
            if p1804 == Enum.UserInputState.Begin then
                task.spawn(v_u_1399)
            end
            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.F, Enum.KeyCode.ButtonR2)
        local v_u_1805 = 0
        local v_u_1806 = 0
        local v1807 = v_u_43
        local v1808 = v_u_3.RenderStepped
        local function v1813(p1809)
            -- upvalues: (ref) v_u_1805, (ref) v_u_295, (ref) v_u_268, (ref) v_u_1704, (ref) v_u_1806, (ref) v_u_1694, (ref) v_u_42
            v_u_1805 = v_u_1805 + p1809
            v_u_295(v_u_1805)
            v_u_268(p1809)
            v_u_1704()
            if v_u_1806 <= v_u_1805 then
                v_u_1806 = v_u_1805 + 0.1
                v_u_1694()
            end
            if v_u_42.mark and v_u_42.mark.Enabled then
                local v1810 = v_u_42.mark
                local v1811 = v_u_1805 * 2
                local v1812 = math.sin(v1811) * 0.6 + 12.5
                v1810.StudsOffset = Vector3.new(0, v1812, 0)
            end
        end
        table.insert(v1807, v1808:Connect(v1813))
        task.spawn(function()
            -- upvalues: (ref) v_u_43, (ref) v_u_37, (ref) v_u_38, (ref) v_u_300, (ref) v_u_448, (ref) v_u_42, (ref) v_u_1705, (ref) v_u_1793, (ref) v_u_487, (ref) v_u_320, (ref) v_u_98, (ref) v_u_22, (ref) v_u_1424, (ref) v_u_36, (ref) v_u_24, (ref) v_u_1482, (ref) v_u_40, (ref) v_u_39, (ref) v_u_41, (ref) v_u_474, (ref) v_u_1399
            local v1814 = v_u_43
            while true do
                local v1815, v1816, v1817, v1818
                while true do
                    while true do
                        if not v_u_37 or v_u_43 ~= v1814 then
                            return
                        end
                        v_u_38 = not (v_u_38 and v_u_38.Parent) and workspace:FindFirstChild("FrozenCavern")
                        if v_u_38 then
                            v_u_300()
                            v_u_448(false)
                            if v_u_42.fisher then
                                v_u_42.fisher.enter()
                            end
                        end
                        if v_u_38 and not (v_u_1705.gui and v_u_1705.gui.Parent) then
                            v_u_1793()
                        end
                        v_u_487()
                        v_u_320()
                        v_u_98(true)
                        local v1819 = v_u_22.Character
                        local v1820
                        if v1819 then
                            v1820 = v1819:FindFirstChildOfClass("Humanoid")
                        else
                            v1820 = v1819
                        end
                        if v1819 then
                            v1819 = v1819:FindFirstChild("HumanoidRootPart")
                        end
                        if not v1820 or (not v1819 or v1820.Health <= 0) then
                            v1819 = nil
                        end
                        if v_u_1424 and v_u_1424.Visible then
                            break
                        end
                        if v_u_1482 and v_u_1482.Visible then
                            v1815 = v_u_38
                            if v1815 then
                                v1815 = v_u_38:FindFirstChild("Marks")
                            end
                            if v1815 then
                                v1815 = v1815:FindFirstChild("Drills")
                            end
                            if not (v1815 and v1819) then
                                if v_u_1482 then
                                    v_u_1482.Visible = false
                                end
                                goto l8
                            end
                            v1816 = v1819.Position - v1815.Position
                            v1817 = v1816.X
                            v1818 = v1816.Z
                            if Vector3.new(v1817, 0, v1818).Magnitude > v_u_24.ShopReach + 6 then
                                if v_u_1482 then
                                    v_u_1482.Visible = false
                                end
                                ::l8::
                                if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                    task.spawn(v_u_1399)
                                end
                                task.wait(0.25)
                            else
                                if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                    task.spawn(v_u_1399)
                                end
                                task.wait(0.25)
                            end
                        else
                            if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                task.spawn(v_u_1399)
                            end
                            task.wait(0.25)
                        end
                    end
                    local v1821 = v_u_38
                    if v1821 then
                        v1821 = v_u_38:FindFirstChild("Holes")
                    end
                    local v1822 = v_u_36.Hole
                    if v1822 then
                        if v1821 then
                            v1821 = v1821:FindFirstChild("Hole" .. v_u_36.Hole)
                        end
                    else
                        v1821 = v1822
                    end
                    if v1821 then
                        v1821 = v1821:FindFirstChild("Drill")
                    end
                    if v1821 and v1819 then
                        break
                    end
                    if v_u_1424 then
                        v_u_1424.Visible = false
                    end
                    if v_u_1482 and v_u_1482.Visible then
                        v1815 = v_u_38
                        if v1815 then
                            v1815 = v_u_38:FindFirstChild("Marks")
                        end
                        if v1815 then
                            v1815 = v1815:FindFirstChild("Drills")
                        end
                        if not (v1815 and v1819) then
                            if v_u_1482 then
                                v_u_1482.Visible = false
                            end
                            goto l8
                        end
                        v1816 = v1819.Position - v1815.Position
                        v1817 = v1816.X
                        v1818 = v1816.Z
                        if Vector3.new(v1817, 0, v1818).Magnitude > v_u_24.ShopReach + 6 then
                            if v_u_1482 then
                                v_u_1482.Visible = false
                            end
                            ::l8::
                            if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                task.spawn(v_u_1399)
                            end
                            task.wait(0.25)
                        else
                            if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                task.spawn(v_u_1399)
                            end
                            task.wait(0.25)
                        end
                    else
                        if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                            task.spawn(v_u_1399)
                        end
                        task.wait(0.25)
                    end
                end
                local v1823 = v1819.Position - v1821:GetPivot().Position
                local v1824 = v1823.X
                local v1825 = v1823.Z
                if Vector3.new(v1824, 0, v1825).Magnitude > v_u_24.ShopReach + 6 then
                    if v_u_1424 then
                        v_u_1424.Visible = false
                    end
                    if v_u_1482 and v_u_1482.Visible then
                        v1815 = v_u_38
                        if v1815 then
                            v1815 = v_u_38:FindFirstChild("Marks")
                        end
                        if v1815 then
                            v1815 = v1815:FindFirstChild("Drills")
                        end
                        if not (v1815 and v1819) then
                            if v_u_1482 then
                                v_u_1482.Visible = false
                            end
                            goto l8
                        end
                        v1816 = v1819.Position - v1815.Position
                        v1817 = v1816.X
                        v1818 = v1816.Z
                        if Vector3.new(v1817, 0, v1818).Magnitude > v_u_24.ShopReach + 6 then
                            if v_u_1482 then
                                v_u_1482.Visible = false
                            end
                            ::l8::
                            if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                task.spawn(v_u_1399)
                            end
                            task.wait(0.25)
                        else
                            if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                                task.spawn(v_u_1399)
                            end
                            task.wait(0.25)
                        end
                    else
                        if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                            task.spawn(v_u_1399)
                        end
                        task.wait(0.25)
                    end
                elseif v_u_1482 and v_u_1482.Visible then
                    v1815 = v_u_38
                    if v1815 then
                        v1815 = v_u_38:FindFirstChild("Marks")
                    end
                    if v1815 then
                        v1815 = v1815:FindFirstChild("Drills")
                    end
                    if not (v1815 and v1819) then
                        if v_u_1482 then
                            v_u_1482.Visible = false
                        end
                        goto l8
                    end
                    v1816 = v1819.Position - v1815.Position
                    v1817 = v1816.X
                    v1818 = v1816.Z
                    if Vector3.new(v1817, 0, v1818).Magnitude > v_u_24.ShopReach + 6 then
                        if v_u_1482 then
                            v_u_1482.Visible = false
                        end
                        ::l8::
                        if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                            task.spawn(v_u_1399)
                        end
                        task.wait(0.25)
                    else
                        if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                            task.spawn(v_u_1399)
                        end
                        task.wait(0.25)
                    end
                else
                    if v_u_40 and (not v_u_39 and (os.clock() - v_u_41 >= 4 and v_u_474())) then
                        task.spawn(v_u_1399)
                    end
                    task.wait(0.25)
                end
            end
        end)
    end
end
local function v_u_1838() -- name: leave
    -- upvalues: (ref) v_u_37, (ref) v_u_40, (copy) v_u_42, (ref) v_u_43, (copy) v_u_6, (ref) v_u_1607, (copy) v_u_565, (copy) v_u_1592, (copy) v_u_1591, (copy) v_u_1705, (copy) v_u_85, (copy) v_u_86, (ref) v_u_113, (ref) v_u_1424, (ref) v_u_1482, (ref) v_u_308, (copy) v_u_458, (ref) v_u_38
    if v_u_37 then
        v_u_37 = false
        v_u_40 = false
        if v_u_42.fisher then
            v_u_42.fisher.paint()
        end
        for _, v1827 in ipairs(v_u_43) do
            v1827:Disconnect()
        end
        v_u_43 = {}
        v_u_6:UnbindAction("FrozenNet")
        if not v_u_1607 then
            local v1828 = require
            local v1829 = script.Parent.Tutorial
            local v1830, v1831 = pcall(v1828, v1829)
            v_u_1607 = v1830 and v1831 and v1831 or false
        end
        if v_u_1607 and v_u_1607.guide then
            v_u_1607.guide(nil)
        end
        v_u_565(false)
        local v1832 = v_u_1592
        table.clear(v1832)
        local v1833 = v_u_1591
        table.clear(v1833)
        if v_u_1705.gui then
            v_u_1705.gui:Destroy()
            v_u_1705.gui = nil
        end
        v_u_85()
        for v1834, v1835 in pairs(v_u_86.rows) do
            if not v1834.Parent then
                continue
            end
            v1834.Visible = v1835
        end
        v_u_86.rows = {}
        for v1836, v1837 in pairs(v_u_86.signs) do
            if not v1836.Parent or v1836.MaxDistance ~= 1 then
                continue
            end
            v1836.MaxDistance = v1837
        end
        v_u_86.signs = {}
        if v_u_113 then
            v_u_113.Visible = false
        end
        v_u_42.gui.Enabled = false
        if v_u_42.mark then
            v_u_42.mark.Enabled = false
            v_u_42.mark.Adornee = nil
        end
        if v_u_1424 then
            v_u_1424.Visible = false
        end
        if v_u_1482 then
            v_u_1482.Visible = false
        end
        if v_u_42.fisher then
            v_u_42.fisher.leave()
        end
        if v_u_42.lake then
            v_u_42.lake.leave()
        end
        if v_u_308 then
            v_u_308:Destroy()
            v_u_308 = nil
        end
        v_u_458()
        v_u_38 = nil
        v_u_42.beams = {}
    end
end
function v23.init() -- name: init
    -- upvalues: (copy) v_u_24, (copy) v_u_9, (copy) v_u_2, (copy) v_u_217, (copy) v_u_42, (copy) v_u_143, (copy) v_u_163, (copy) v_u_123, (copy) v_u_234, (copy) v_u_520, (copy) v_u_530, (copy) v_u_514, (copy) v_u_32, (copy) v_u_33, (copy) v_u_34, (copy) v_u_30, (ref) v_u_36, (ref) v_u_37, (ref) v_u_38, (ref) v_u_1482, (ref) v_u_1424, (copy) v_u_158, (copy) v_u_13, (ref) v_u_39, (ref) v_u_459, (ref) v_u_460, (copy) v_u_698, (copy) v_u_717, (copy) v_u_745, (copy) v_u_511, (copy) v_u_686, (copy) v_u_694, (copy) v_u_749, (copy) v_u_755, (copy) v_u_47, (copy) v_u_303, (copy) v_u_17, (copy) v_u_129, (copy) v_u_1399, (copy) v_u_1545, (copy) v_u_21, (copy) v_u_15, (copy) v_u_11, (copy) v_u_7, (copy) v_u_1587, (copy) v_u_1590, (copy) v_u_1423, (copy) v_u_1549, (copy) v_u_1544, (copy) v_u_768, (copy) v_u_1570, (copy) v_u_22, (copy) v_u_1826, (copy) v_u_1838
    if v_u_24 and v_u_9.FrozenOn then
        local v1839 = v_u_2:WaitForChild("Remotes")
        local v1840 = v1839:WaitForChild("Frozen", 60)
        local v1841 = v1839:WaitForChild("FrozenSync", 60)
        if v1840 and v1841 then
            v_u_2:WaitForChild("FrozenAssets", 30)
            v_u_217()
            v_u_42.motion = require(script.Parent.Motion)
            local v1842 = require
            local v1843 = script.Parent.FrozenFisher
            local v1844, v1845 = pcall(v1842, v1843)
            if v1844 and type(v1845) == "table" then
                v_u_42.fisher = v1845
                local v1847 = {
                    ["G"] = v_u_42,
                    ["frame"] = v_u_143,
                    ["edge"] = v_u_163,
                    ["snowflake"] = v_u_123,
                    ["banner"] = v_u_234,
                    ["splash"] = v_u_520,
                    ["ripples"] = v_u_530,
                    ["anchorAll"] = v_u_514,
                    ["NAVY"] = v_u_32,
                    ["NAVY2"] = v_u_33,
                    ["ICE"] = v_u_34,
                    ["FROST_TEXT"] = v_u_30,
                    ["state"] = function() -- name: state
                        -- upvalues: (ref) v_u_36
                        return v_u_36
                    end,
                    ["inside"] = function() -- name: inside
                        -- upvalues: (ref) v_u_37
                        return v_u_37
                    end,
                    ["cave"] = function() -- name: cave
                        -- upvalues: (ref) v_u_38
                        return v_u_38
                    end,
                    ["closeOthers"] = function() -- name: closeOthers
                        -- upvalues: (ref) v_u_1482, (ref) v_u_1424
                        if v_u_1482 then
                            v_u_1482.Visible = false
                        end
                        if v_u_1424 then
                            v_u_1424.Visible = false
                        end
                    end,
                    ["fitPanel"] = v_u_158,
                    ["refresh"] = function() -- name: refresh
                        -- upvalues: (ref) v_u_13, (ref) v_u_37, (ref) v_u_39, (ref) v_u_459, (ref) v_u_460
                        task.spawn(function()
                            -- upvalues: (ref) v_u_13, (ref) v_u_37, (ref) v_u_39, (ref) v_u_459, (ref) v_u_460
                            local v1846 = v_u_13.invoke("Frozen", "State")
                            if v_u_37 and type(v1846) == "table" then
                                if v_u_39 then
                                    v_u_459 = v1846
                                    return
                                end
                                v_u_460(v1846)
                            end
                        end)
                    end
                }
                v1845.setup(v1847)
            else
                warn("[Frozen] the fisherman: " .. tostring(v1845))
            end
            local v1848 = require
            local v1849 = script.Parent.FrozenCatch
            local v1850, v1851 = pcall(v1848, v1849)
            if v1850 and type(v1851) == "table" then
                v_u_42.catch = v1851
                local v1852 = {
                    ["camTake"] = v_u_698,
                    ["camGive"] = v_u_717,
                    ["splash"] = v_u_520,
                    ["ripples"] = v_u_530,
                    ["lightColumn"] = v_u_745,
                    ["anchorAll"] = v_u_514,
                    ["flyToYou"] = v_u_511,
                    ["rarityColors"] = v_u_686,
                    ["beastName"] = v_u_694,
                    ["popSlot"] = v_u_749,
                    ["showChamber"] = v_u_755,
                    ["body"] = v_u_47,
                    ["yourWater"] = v_u_303,
                    ["inside"] = function() -- name: inside
                        -- upvalues: (ref) v_u_37
                        return v_u_37
                    end,
                    ["busy"] = function() -- name: busy
                        -- upvalues: (ref) v_u_39, (ref) v_u_42
                        return v_u_39 or v_u_42.leviFight ~= nil
                    end
                }
                v1851.setup(v1852)
            else
                warn("[Frozen] the catches: " .. tostring(v1851))
            end
            local v1853 = require
            local v1854 = script.Parent.FrozenLake
            local v1855, v1856 = pcall(v1853, v1854)
            if v1855 and type(v1856) == "table" then
                v_u_42.lake = v1856
                v1856.setup({
                    ["cave"] = function() -- name: cave
                        -- upvalues: (ref) v_u_38
                        return v_u_38
                    end,
                    ["state"] = function() -- name: state
                        -- upvalues: (ref) v_u_36
                        return v_u_36
                    end,
                    ["makeModel"] = v_u_17.makeModel,
                    ["anchorAll"] = v_u_514,
                    ["ripples"] = v_u_530
                })
            end
            task.spawn(v_u_129)
            v_u_42.net.MouseButton1Click:Connect(function()
                -- upvalues: (ref) v_u_1399
                task.spawn(v_u_1399)
            end)
            v_u_42.auto.MouseButton1Click:Connect(v_u_1545)
            v_u_21.claim(Enum.KeyCode.ButtonY, function()
                -- upvalues: (ref) v_u_37, (ref) v_u_42, (ref) v_u_15, (ref) v_u_11
                if not v_u_37 or (not v_u_42.auto.Visible or (v_u_15.Current or v_u_15.cinematic)) then
                    return false
                end
                if v_u_42.fisher and v_u_37 then
                    if v_u_42.fisher.isOpen() then
                        v_u_11.Play("Close")
                        v_u_42.fisher.close()
                    else
                        v_u_42.fisher.open()
                    end
                end
                return true
            end)
            v1841.OnClientEvent:Connect(function(p1857)
                -- upvalues: (ref) v_u_39, (ref) v_u_459, (ref) v_u_460, (ref) v_u_42
                if type(p1857) == "table" then
                    if p1857.Kind == "State" then
                        if v_u_39 then
                            v_u_459 = p1857
                        else
                            v_u_460(p1857)
                        end
                    elseif p1857.Kind == "Away" and v_u_42.fisher then
                        v_u_42.fisher.away(p1857)
                    elseif p1857.Kind == "FisherRelic" and v_u_42.catch then
                        v_u_42.catch.fisherRelic(p1857)
                    end
                else
                    return
                end
            end)
            v_u_7.PromptTriggered:Connect(function(p1858)
                -- upvalues: (ref) v_u_1587, (ref) v_u_1590, (ref) v_u_1423, (ref) v_u_1549, (ref) v_u_1544, (ref) v_u_768, (ref) v_u_1570
                local v1859 = p1858:GetAttribute("FrozenAction")
                if v1859 then
                    if v1859 == "Go" then
                        v_u_1587()
                        return
                    elseif v1859 == "Back" then
                        v_u_1590()
                        return
                    elseif v1859 == "Sell" then
                        v_u_1423()
                        return
                    elseif v1859 == "Drills" then
                        v_u_1549()
                        return
                    elseif v1859 == "Shop" then
                        v_u_1544()
                        return
                    elseif v1859 == "Gramps" then
                        v_u_768()
                    elseif v1859 == "Place" then
                        v_u_1570()
                    end
                else
                    return
                end
            end)
            local function v1860() -- name: check
                -- upvalues: (ref) v_u_22, (ref) v_u_1826, (ref) v_u_1838
                if v_u_22:GetAttribute("InFrozen") == true then
                    task.spawn(v_u_1826)
                else
                    v_u_1838()
                end
            end
            v_u_22:GetAttributeChangedSignal("InFrozen"):Connect(v1860)
            if v_u_22:GetAttribute("InFrozen") == true then
                task.spawn(v_u_1826)
            else
                v_u_1838()
            end
        else
            return
        end
    else
        return
    end
end
return v23
