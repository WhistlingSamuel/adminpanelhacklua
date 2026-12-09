-- Script Path: game:GetService("Players").ConnectEyes.PlayerScripts.Client.Extras
-- Took 0.53s to decompile.

local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("GroupService")
local v_u_4 = game:GetService("MarketplaceService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = game:GetService("GuiService")
local v_u_7 = game:GetService("TweenService")
local v_u_8 = game:GetService("RunService")
local v_u_9 = game:GetService("TextChatService")
local v_u_10 = require(v_u_2.Shared.Config)
local v_u_11 = require(v_u_2.Shared.Format)
local v_u_12 = require(v_u_2:WaitForChild("Sfx"))
local v_u_13 = require(script.Parent.Net)
local v_u_14 = require(script.Parent.Style)
local v_u_15 = require(script.Parent.Input)
local v_u_16 = require(script.Parent.UI)
local v_u_17 = require(script.Parent.Widgets)
local v_u_18 = require(script.Parent.Pens)
local v_u_19 = v_u_1.LocalPlayer
local v20 = {}
local v_u_21 = nil
local v_u_22 = v_u_14.Green
local v_u_23 = v_u_14.Gray
local v_u_24 = {
    ["Worm"] = "\240\159\144\155",
    ["Cricket"] = "\240\159\166\151",
    ["Shrimp"] = "\240\159\166\144",
    ["Squid"] = "\240\159\166\145",
    ["GoldenLure"] = "\226\156\168",
    ["RainbowLure"] = "\240\159\140\136"
}
local function v_u_29(p25, p26, p27) -- name: emoji
    local v28 = Instance.new("TextLabel")
    v28.Name = "Emoji"
    v28.BackgroundTransparency = 1
    v28.AnchorPoint = Vector2.new(0.5, 0.5)
    v28.Position = UDim2.fromScale(0.5, 0.5)
    v28.Size = UDim2.fromScale(0.9, 0.9)
    v28.Text = p26
    v28.TextScaled = true
    v28.Font = Enum.Font.SourceSans
    v28.ZIndex = p27 or 5
    v28.Parent = p25
    return v28
end
local v_u_30 = {}
local function v_u_38(p31) -- name: giftText
    -- upvalues: (copy) v_u_11, (copy) v_u_19, (copy) v_u_10
    if p31.Cash then
        local v32 = v_u_11.cash
        local v33 = p31.Min or 0
        local v34 = (v_u_19:GetAttribute("Income") or 0) * p31.Cash * 60
        return v32((math.max(v33, v34)))
    end
    local v35 = v_u_10.BaitById[p31.Bait]
    if v35 then
        return string.format("%dx <font color=\"#%s\">%s</font>", p31.Count, v35.Color:ToHex(), v35.Name)
    end
    local v36 = p31.Count
    local v37 = p31.Bait
    return v36 .. "x " .. tostring(v37)
end
local function v_u_48() -- name: refreshGifts
    -- upvalues: (copy) v_u_30, (ref) v_u_21, (copy) v_u_38, (copy) v_u_11, (copy) v_u_16, (copy) v_u_10
    for v39, v40 in pairs(v_u_30) do
        local v41 = v_u_21 and v_u_21.Gifts
        if v41 then
            v41 = v_u_21.Gifts[v39]
        end
        local v42 = v40.gift
        local v43 = not (v_u_21 and v_u_21.SessionStart) and (1 / 0) or v42.Minutes * 60 - (workspace:GetServerTimeNow() - v_u_21.SessionStart)
        v40.reward.Text = v_u_38(v40.gift)
        if v41 then
            v40.time.Text = "CLAIMED"
            v40.time.TextColor3 = Color3.fromRGB(170, 170, 180)
        elseif v43 <= 0 then
            v40.time.Text = "READY!"
            v40.time.TextColor3 = Color3.fromRGB(120, 255, 90)
        else
            v40.time.Text = v_u_11.time(v43)
            v40.time.TextColor3 = Color3.new(1, 1, 1)
        end
    end
    local v44 = v_u_16.Panels.Gifts
    if v44 then
        v44 = v_u_16.Panels.Gifts:FindFirstChild("Panel")
    end
    if v44 then
        v44 = v44:FindFirstChild("ChanceLabel")
    end
    if v44 then
        local v45 = true
        for v46 in ipairs(v_u_10.Gifts) do
            if v_u_21 and (v_u_21.Gifts and v_u_21.Gifts[v46]) then
                continue
            end
            v45 = false
        end
        v44.Visible = true
        if v45 and v_u_21 then
            local v47 = v_u_21.GiftsResetAt
            if tonumber(v47) then
                v44.Text = "All claimed today! New gifts in " .. v_u_11.time(v_u_21.GiftsResetAt - workspace:GetServerTimeNow())
                v44.TextColor3 = Color3.fromRGB(120, 255, 90)
                return
            end
        end
        v44.Text = "Your playtime today counts even if you leave. New gifts every day!"
        v44.TextColor3 = Color3.fromRGB(255, 233, 74)
    end
end
local function v_u_55(p49, p50) -- name: claimGift
    -- upvalues: (copy) v_u_30, (ref) v_u_21, (copy) v_u_16, (copy) v_u_13, (copy) v_u_12
    local v51 = v_u_30[p49]
    if not v51 or v_u_21 and (v_u_21.Gifts and v_u_21.Gifts[p49]) then
        return false
    end
    local v52 = v51.gift
    if (not (v_u_21 and v_u_21.SessionStart) and (1 / 0) or v52.Minutes * 60 - (workspace:GetServerTimeNow() - v_u_21.SessionStart)) > 0 then
        if not p50 then
            v_u_16.toast("Not ready yet!", "error")
        end
        return false
    end
    local v53, v54 = v_u_13.invoke("Claim", "Gift", p49)
    if v53 then
        v_u_12.Play("Coin")
        v_u_16.toast("+" .. tostring(v54), "gold")
    end
    return v53
end
local function v_u_66() -- name: setupGifts
    -- upvalues: (copy) v_u_16, (copy) v_u_10, (copy) v_u_14, (copy) v_u_17, (copy) v_u_2, (copy) v_u_30, (copy) v_u_55, (copy) v_u_48
    local v56 = v_u_16.Panels.Gifts
    if v56 then
        v56 = v_u_16.Panels.Gifts:FindFirstChild("Panel")
    end
    if v56 then
        if v56:FindFirstChild("ChanceLabel") then
            v56.ChanceLabel.Visible = false
        end
        for v_u_57 = 1, 12 do
            local v58 = v56.GiftGrid:FindFirstChild("Gift" .. v_u_57)
            if not v58 then
                continue
            end
            local v59 = v_u_10.Gifts[v_u_57]
            if v59 then
                local v60 = v_u_14.text(v58, "", {
                    ["Name"] = "Reward",
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["ZIndex"] = 7,
                    ["Stroke"] = 2.5,
                    ["Size"] = UDim2.fromScale(1, 0.24),
                    ["Position"] = UDim2.fromScale(0, 0.44)
                })
                local v61 = v59.Bait
                if v61 then
                    v61 = v58:FindFirstChild("Icon")
                end
                if v61 then
                    v61.ImageTransparency = 1
                    local v_u_62 = v59.Bait
                    v_u_17.lazyViewport(v61, function()
                        -- upvalues: (ref) v_u_2, (copy) v_u_62
                        local v63 = v_u_2:FindFirstChild("Baits")
                        if v63 then
                            v63 = v63:FindFirstChild(v_u_62)
                        end
                        if v63 then
                            v63 = v63:Clone()
                        end
                        return v63
                    end, {
                        ["Zoom"] = 0.8,
                        ["Dir"] = Vector3.new(-1, 0.35, -0.65),
                        ["Size"] = nil,
                        ["ZIndex"] = nil,
                        ["Size"] = UDim2.fromScale(1, 1),
                        ["ZIndex"] = v61.ZIndex
                    })
                end
                v_u_30[v_u_57] = {
                    ["button"] = v58,
                    ["time"] = v58.TimeLabel,
                    ["reward"] = v60,
                    ["gift"] = v59
                }
                v_u_16.onClick(v58, function()
                    -- upvalues: (ref) v_u_55, (copy) v_u_57
                    v_u_55(v_u_57)
                end)
            else
                v58:Destroy()
            end
        end
        v_u_16.onClick(v56.ClaimAllButton, function()
            -- upvalues: (ref) v_u_30, (ref) v_u_55, (ref) v_u_16
            local v64 = false
            for v65 in pairs(v_u_30) do
                if not v_u_55(v65, true) then
                    continue
                end
                v64 = true
            end
            if not v64 then
                v_u_16.toast("No gifts ready yet!", "error")
            end
        end)
        v_u_16.onOpen("Gifts", v_u_48)
        task.spawn(function()
            -- upvalues: (ref) v_u_16, (ref) v_u_48
            while true do
                repeat
                    task.wait(0.5)
                until v_u_16.isOpen("Gifts")
                v_u_48()
            end
        end)
    end
end
local v_u_67 = nil
local function v_u_68() -- name: refreshGroup
    -- upvalues: (ref) v_u_67, (ref) v_u_21, (copy) v_u_17, (copy) v_u_23, (copy) v_u_22
    if v_u_67 and v_u_21 then
        if v_u_21.GroupClaimed then
            v_u_17.set(v_u_67, "Claimed", v_u_23)
        else
            v_u_17.set(v_u_67, "Claim", v_u_22)
        end
    else
        return
    end
end
local function v_u_94() -- name: setupGroup
    -- upvalues: (copy) v_u_16, (copy) v_u_10, (copy) v_u_24, (copy) v_u_29, (copy) v_u_3, (ref) v_u_67, (ref) v_u_21, (copy) v_u_13, (copy) v_u_12, (copy) v_u_68
    local v69 = v_u_16.Panels.Group
    if v69 then
        v69 = v_u_16.Panels.Group:FindFirstChild("Panel")
    end
    if v69 then
        local v70 = v69.RewardsRow.RewardList
        local v71 = v70.RewardTemplate
        v71.Parent = nil
        local v72 = v_u_10.GroupReward
        local v73 = v_u_10.BaitById[v72.Bait]
        local v74 = ipairs
        local v75 = {}
        local v76 = {
            ["text"] = nil,
            ["emoji"] = "\240\159\141\128"
        }
        local v77 = v72.Luck
        v76.text = "x" .. tostring(v77) .. " Luck " .. v72.LuckMinutes .. " Min"
        local v78 = {
            ["text"] = v72.BaitCount .. "x " .. (v73 and v73.Name or v72.Bait),
            ["emoji"] = v_u_24[v72.Bait]
        }
        local v79 = {
            ["text"] = nil,
            ["emoji"] = "\240\159\146\176"
        }
        local v80 = v_u_10.GroupBoost * 100 + 0.5
        v79.text = "+" .. math.floor(v80) .. "% Cash"
        __set_list(v75, 1, {v76, v78, v79})
        for v81, v82 in v74(v75) do
            local v83 = v71:Clone()
            v83.Name = "Reward" .. v81
            v83.LayoutOrder = v81
            v83.ValueLabel.Text = v82.text
            if v82.emoji then
                v83.Icon.ImageTransparency = 1
                v_u_29(v83.Icon, v82.emoji, v83.Icon.ZIndex + 1)
            end
            v83.Parent = v70
        end
        v71:Destroy()
        v_u_16.onClick(v69.JoinButton, function()
            -- upvalues: (ref) v_u_10, (ref) v_u_16, (ref) v_u_3
            if v_u_10.GroupId == 0 then
                v_u_16.toast("The group is coming soon!", "info")
            else
                local v84 = v_u_3.PromptJoinAsync
                local v85 = v_u_3
                local v86 = v_u_10.GroupId
                pcall(v84, v85, v86)
            end
        end)
        v_u_67 = v69.ClaimButton
        v_u_16.onClick(v_u_67, function()
            -- upvalues: (ref) v_u_21, (ref) v_u_13, (ref) v_u_12, (ref) v_u_16, (ref) v_u_10
            if v_u_21 and v_u_21.GroupClaimed then
                return
            else
                local v87, v88 = v_u_13.invoke("Claim", "Group")
                if v87 then
                    v_u_12.Play("Coin")
                    local v89 = v_u_16.toast
                    local v90 = v_u_10.GroupReward.Luck
                    local v91 = tostring(v90)
                    local v92 = v_u_10.GroupReward.LuckMinutes
                    local v93 = v_u_10.GroupBoost * 100 + 0.5
                    v89("Group rewards claimed! x" .. v91 .. " Luck for " .. v92 .. " min, +" .. math.floor(v93) .. "% Cash forever", "gold")
                else
                    v_u_16.toast(v88 or "Join the group first!", "error")
                end
            end
        end)
        v_u_16.onOpen("Group", v_u_68)
    end
end
local function v_u_101() -- name: setupFavorite
    -- upvalues: (copy) v_u_16, (copy) v_u_10, (copy) v_u_29, (copy) v_u_14, (copy) v_u_17, (copy) v_u_22, (ref) v_u_21, (copy) v_u_13
    local v95 = v_u_16.Panels.Favorite
    if v95 then
        v95 = v_u_16.Panels.Favorite:FindFirstChild("Panel")
    end
    if v95 and v_u_10.FavoritePopup then
        local v96 = v95:FindFirstChild("Header")
        if v96 then
            v96 = v95.Header:FindFirstChild("Title")
        end
        if v96 then
            v96.Text = "Enjoying Catch Rare Fish?"
        end
        local v97 = v95:FindFirstChild("HeaderIcon")
        if v97 then
            v97.ImageTransparency = 1
            v_u_29(v97, "\226\157\164\239\184\143", v97.ZIndex + 1)
        end
        v95.InfoLabel.Text = "Show your support with a <font color=\"#7CFF3C\">\240\159\145\141 thumbs up</font> on the game page!"
        local v98 = v95.RewardsRow
        v98.RewardList.Visible = false
        local v99 = (v98.ZIndex or 1) + 3
        v_u_14.text(v98, "1. Open this game\'s page on Roblox", {
            ["Name"] = "Step1",
            ["Size"] = nil,
            ["Position"] = nil,
            ["XAlign"] = nil,
            ["Stroke"] = 2.5,
            ["ZIndex"] = nil,
            ["MaxSize"] = 30,
            ["Size"] = UDim2.fromScale(0.9, 0.27),
            ["Position"] = UDim2.fromScale(0.05, 0.07),
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["ZIndex"] = v99
        })
        v_u_14.text(v98, "2. Tap \240\159\145\141 under the Play button", {
            ["Name"] = "Step2",
            ["Size"] = nil,
            ["Position"] = nil,
            ["XAlign"] = nil,
            ["Stroke"] = 2.5,
            ["ZIndex"] = nil,
            ["MaxSize"] = 30,
            ["Size"] = UDim2.fromScale(0.9, 0.27),
            ["Position"] = UDim2.fromScale(0.05, 0.38),
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["ZIndex"] = v99
        })
        v_u_14.text(v98, "It really helps us out! \240\159\146\151", {
            ["Name"] = "Note",
            ["Size"] = nil,
            ["Position"] = nil,
            ["Stroke"] = 2,
            ["ZIndex"] = nil,
            ["MaxSize"] = 24,
            ["Color"] = nil,
            ["Size"] = UDim2.fromScale(0.9, 0.2),
            ["Position"] = UDim2.fromScale(0.05, 0.73),
            ["ZIndex"] = v99,
            ["Color"] = Color3.fromRGB(255, 225, 120)
        })
        local v100 = v95.FavoriteButton
        v_u_17.set(v100, "\240\159\145\141 Will do!", v_u_22)
        v_u_16.onClick(v100, function()
            -- upvalues: (ref) v_u_16, (ref) v_u_21, (ref) v_u_13
            v_u_16.close("Favorite")
            if not (v_u_21 and v_u_21.FavoriteClaimed) then
                if v_u_13.invoke("Claim", "Favorite") then
                    v_u_16.toast("Thanks for the support! \240\159\146\151", "gold")
                end
            end
        end)
    end
end
local function v_u_103() -- name: isAdmin
    -- upvalues: (copy) v_u_10, (copy) v_u_19
    for _, v102 in ipairs(v_u_10.Admins or {}) do
        if v_u_19.UserId ~= v102 then
            continue
        end
        return true
    end
    return false
end
local function v_u_107(p104) -- name: rainbowSeq
    local v105 = {}
    for v106 = 0, 6 do
        v105[v106 + 1] = ColorSequenceKeypoint.new(v106 / 6, Color3.fromHSV((p104 + v106 / 6) % 1, 0.75, 1))
    end
    return ColorSequence.new(v105)
end
local v_u_108 = {
    2,
    4,
    8,
    16,
    32
}
local v_u_109 = {
    { "Cash30", "\240\159\146\176 30 MIN CASH" },
    { "Cash480", "\240\159\146\176 8 HR CASH" },
    { "Cash1440", "\240\159\146\184 1 DAY CASH" },
    { "Power10", "\226\154\161 +10 POWER" },
    { "Power40", "\226\154\161 +40 POWER" },
    { "Luck", "\240\159\141\128 x2 LUCK 15m" },
    { "RainbowWorm", "\240\159\146\175 3 RAINBOW WORMS" },
    { "LuckyCharm", "\240\159\141\128 5 LUCKY CHARMS" },
    { "JackpotBait", "\240\159\142\176 JACKPOT BAIT" },
    { "SecretSiren", "\240\159\144\154 SECRET SIREN" },
    { "MythicMagnet", "\240\159\167\178 3 MYTHIC MAGNETS" },
    { "Egg", "\226\156\168 MYSTIC EGG" },
    { "Egg10", "\226\156\168 10 MYSTIC EGGS" },
    { "RainbowEgg", "\240\159\140\136 3 RAINBOW EGGS" },
    { "Limited", "\240\159\166\136 LIMITED SECRET" },
    { "Gold1k", "1K GOLD" },
    { "Gold5k", "5K GOLD" },
    { "DivineBait", "DIVINE BAIT" },
    { "KaijuPotion", "KAIJU POTION" }
}
local function v_u_738() -- name: setupAdmin
    -- upvalues: (copy) v_u_16, (copy) v_u_103, (copy) v_u_29, (copy) v_u_19, (copy) v_u_13, (copy) v_u_14, (copy) v_u_12, (copy) v_u_8, (copy) v_u_10, (copy) v_u_109, (copy) v_u_108, (copy) v_u_1, (copy) v_u_107
    local v_u_110 = v_u_16.Panels.Admin
    if v_u_110 then
        v_u_110 = v_u_16.Panels.Admin:FindFirstChild("Panel")
    end
    if v_u_110 and v_u_103() then
        local v111 = v_u_110:FindFirstChild("HeaderIcon")
        if v111 then
            v111.ImageTransparency = 1
            v_u_29(v111, "\240\159\152\136", v111.ZIndex + 1)
        end
        local function v112()
            -- upvalues: (ref) v_u_19
            return v_u_19.PlayerGui.HUD.Hud.Right.Buttons.Buttons
        end
        local v113, v114 = pcall(v112)
        if v113 then
            if v114 then
                v113 = v114:FindFirstChild("Pets")
            else
                v113 = v114
            end
        end
        if v113 then
            local v115 = v113:Clone()
            v115.Name = "Admin"
            for _, v116 in ipairs(v115:GetChildren()) do
                if v116.Name == "Icon" or (v116.Name == "Header" or v116:IsA("UIAspectRatioConstraint")) then
                    continue
                end
                v116:Destroy()
            end
            v115.Header.Text = "Admin"
            v115.Icon.ImageTransparency = 1
            v_u_29(v115.Icon, "\240\159\155\161\239\184\143", v115.Icon.ZIndex + 1)
            v115.LayoutOrder = v113.LayoutOrder + 3
            v115.Parent = v114
            v_u_16.onClick(v115, function()
                -- upvalues: (ref) v_u_16
                v_u_16.toggle("Admin")
            end)
        end
        for _, v117 in ipairs({
            "Status",
            "LuckButton",
            "EndLuckButton",
            "SecretButton",
            "AnnounceButton",
            "MessageBox"
        }) do
            local v118 = v_u_110:FindFirstChild(v117)
            if not v118 then
                continue
            end
            v118.Visible = false
        end
        local v119 = v_u_110:FindFirstChild("Header")
        if v119 then
            v119 = v119:FindFirstChildWhichIsA("TextLabel", true)
        end
        local v_u_120
        if v119 then
            v119.Text = "ADMIN ABUSE"
            v_u_120 = v119:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient")
            v_u_120.Parent = v119
        else
            v_u_120 = nil
        end
        local v_u_121 = true
        local v_u_122 = false
        local v_u_123 = Instance.new("ScrollingFrame")
        v_u_123.Name = "Abuse"
        v_u_123.BackgroundTransparency = 1
        v_u_123.BorderSizePixel = 0
        v_u_123.Position = UDim2.fromScale(0.035, 0.18)
        v_u_123.Size = UDim2.fromScale(0.93, 0.79)
        v_u_123.CanvasSize = UDim2.new()
        v_u_123.AutomaticCanvasSize = Enum.AutomaticSize.Y
        v_u_123.ScrollingDirection = Enum.ScrollingDirection.Y
        v_u_123.ScrollBarThickness = 8
        v_u_123.ScrollBarImageColor3 = Color3.fromRGB(255, 214, 64)
        v_u_123.ZIndex = 3
        v_u_123.Parent = v_u_110
        local v124 = Instance.new("UIListLayout")
        v124.SortOrder = Enum.SortOrder.LayoutOrder
        v124.Padding = UDim.new(0, 8)
        v124.Parent = v_u_123
        local v125 = Instance.new("UIPadding")
        v125.PaddingTop = UDim.new(0, 4)
        v125.PaddingBottom = UDim.new(0, 12)
        v125.PaddingRight = UDim.new(0, 14)
        v125.Parent = v_u_123
        local v_u_126 = 0
        local function v_u_131(p127) -- name: heading
            -- upvalues: (ref) v_u_14, (ref) v_u_126, (copy) v_u_123
            local v128 = v_u_14.text
            v_u_126 = v_u_126 + 1
            local v129 = Instance.new("Frame")
            v129.BackgroundTransparency = 1
            v129.Size = UDim2.new(1, 0, 0, 28)
            v129.Name = "Row" .. v_u_126
            v129.LayoutOrder = v_u_126
            v129.ZIndex = 3
            v129.Parent = v_u_123
            local v130 = v128(v129, p127, {
                ["Size"] = nil,
                ["XAlign"] = nil,
                ["Stroke"] = 3,
                ["ZIndex"] = 4,
                ["Size"] = UDim2.fromScale(1, 1),
                ["XAlign"] = Enum.TextXAlignment.Left
            })
            v_u_14.gradient(v130, v_u_14.Gold, 90)
            return v130
        end
        local function v_u_136(p132, p133) -- name: grid
            -- upvalues: (ref) v_u_126, (copy) v_u_123
            v_u_126 = v_u_126 + 1
            local v134 = Instance.new("Frame")
            v134.BackgroundTransparency = 1
            v134.Size = UDim2.new(1, 0, 0, 0)
            v134.Name = "Row" .. v_u_126
            v134.LayoutOrder = v_u_126
            v134.ZIndex = 3
            v134.Parent = v_u_123
            v134.AutomaticSize = Enum.AutomaticSize.Y
            local v135 = Instance.new("UIGridLayout")
            v135.CellPadding = UDim2.fromOffset(8, 8)
            v135.CellSize = UDim2.new(1 / p132, -8 + 8 / p132 - 1, 0, p133 or 46)
            v135.SortOrder = Enum.SortOrder.LayoutOrder
            v135.Parent = v134
            return v134
        end
        local v_u_137 = {}
        local function v153(p138, p_u_139, p140, p_u_141, p_u_142, p_u_143) -- name: actionButton
            -- upvalues: (ref) v_u_14, (ref) v_u_16, (ref) v_u_121, (copy) v_u_137, (ref) v_u_12, (ref) v_u_122, (ref) v_u_13
            local v_u_144, v_u_145 = v_u_14.button(p138, p_u_139, p140, {
                ["Name"] = nil,
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Name"] = p_u_141 .. ((p_u_142 == nil or type(p_u_142) == "function") and "" or (tostring(p_u_142) or ""))
            })
            v_u_144.LayoutOrder = #p138:GetChildren()
            v_u_16.onClick(v_u_144, function()
                -- upvalues: (copy) p_u_143, (ref) v_u_121, (ref) v_u_137, (copy) v_u_144, (copy) v_u_145, (ref) v_u_12, (copy) p_u_139, (copy) p_u_141, (copy) p_u_142, (ref) v_u_122, (ref) v_u_13, (ref) v_u_16
                if p_u_143 and v_u_121 then
                    local v146 = v_u_137[v_u_144]
                    if not v146 or os.clock() - v146 > 3 then
                        local v_u_147 = os.clock()
                        v_u_137[v_u_144] = v_u_147
                        v_u_145.Text = "TAP AGAIN: ALL SERVERS!"
                        v_u_12.Play("Tick")
                        task.delay(3, function()
                            -- upvalues: (ref) v_u_137, (ref) v_u_144, (copy) v_u_147, (ref) v_u_145, (ref) p_u_139
                            if v_u_137[v_u_144] == v_u_147 then
                                v_u_137[v_u_144] = nil
                                v_u_145.Text = p_u_139
                            end
                        end)
                        return
                    end
                    v_u_137[v_u_144] = nil
                    v_u_145.Text = p_u_139
                end
                local v148 = p_u_141
                local v149 = p_u_142
                local v150 = type(v149) == "function" and p_u_142() or p_u_142
                if not v_u_122 then
                    v_u_122 = true
                    local v151, v152 = v_u_13.invoke("Admin", v148, v150, v_u_121)
                    v_u_122 = false
                    if v152 then
                        v_u_16.toast(v152, v151 and "gold" or "error", 4)
                    end
                end
            end)
            return v_u_144, v_u_145
        end
        local v_u_154
        if v_u_8:IsStudio() then
            v_u_131("\240\159\167\170 TEST THE UPDATE (STUDIO ONLY: JUST YOU)")
            local v155 = v_u_136(1, 46)
            local v156 = v_u_14.button(v155, "SKIP THE TUTORIAL", v_u_14.Green, {
                ["Name"] = "Test:SkipTutorial",
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Square"] = true
            })
            v_u_16.onClick(v156, function()
                -- upvalues: (ref) v_u_122, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
                local v157
                if v_u_122 then
                    v157 = false
                else
                    v_u_122 = true
                    local v158
                    v157, v158 = v_u_13.invoke("Admin", "Test:SkipTutorial", nil, v_u_121)
                    v_u_122 = false
                    if v158 then
                        v_u_16.toast(v158, v157 and "gold" or "error", 4)
                    end
                end
                if v157 then
                    require(script.Parent.Tutorial).skip()
                end
            end)
            local v159 = v_u_136(2, 46)
            v_u_154 = v_u_122
            for v160, v_u_161 in ipairs({
                { "POWER: END OF COSMIC SEA", v_u_14.Gold, "TestPower" },
                { "POWER: END OF THE LANE", v_u_14.Gold, "Test:PowerEnd" },
                { "GIVE ME EVERY ROD", v_u_14.Blue, "Test:Rods" },
                { "GIVE ME THE BEST BAR", v_u_14.Blue, "Test:Bars" },
                { "GIVE ME EVERY PET", v_u_14.Green, "TestPets" },
                { "FINALE PETS (GHOST SHIP)", v_u_14.Green, "Test:FinalePets" },
                { "HATCH A PIRATE EGG", v_u_14.Red, "Test:PirateHatch" },
                { "3 PIRATE EGGS IN MY NEST", v_u_14.Red, "Test:PirateNest" },
                { "HATCH A CARTOON EGG", v_u_14.Purple, "Test:CartoonHatch" },
                { "MAKE MY PETS SHINY", v_u_14.Green, "Test:ShinyPets" },
                { "10 OF EVERY BAIT", v_u_14.Green, "Test:Baits" },
                { "LOTS OF CASH", v_u_14.Gold, "Test:Cash" },
                { "CASH TO $0 (NEED MORE CASH?)", v_u_14.Red, "Test:NoCash" },
                { "+5,000 GOLD", v_u_14.Red, "Test:Eight" },
                { "+5 SAVED RESPINS", v_u_14.Purple, "Test:Respins" },
                { "5 GOLDEN DUCKS (FUSION)", v_u_14.Purple, "Test:Fusion" },
                { "READY TO PRESTIGE", v_u_14.Purple, "Test:Prestige" },
                { "READY FOR WORLD 2 (+1T LC)", v_u_14.Purple, "Test:World2" },
                { "+50M FROST COINS (FROZEN)", v_u_14.Blue, "Test:FrostCoins" },
                { "ALL 6 RELICS (FROZEN)", v_u_14.Blue, "Test:FrozenRelics" }
            }) do
                local v162 = v_u_14.button(v159, v_u_161[1], v_u_161[2], {
                    ["Name"] = nil,
                    ["ZIndex"] = 4,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Name"] = v_u_161[3]
                })
                v162.LayoutOrder = v160
                v_u_16.onClick(v162, function()
                    -- upvalues: (copy) v_u_161, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
                    local v163 = v_u_161[3]
                    if not v_u_154 then
                        v_u_154 = true
                        local v164, v165 = v_u_13.invoke("Admin", v163, nil, v_u_121)
                        v_u_154 = false
                        if v165 then
                            v_u_16.toast(v165, v164 and "gold" or "error", 4)
                        end
                    end
                end)
            end
            v_u_131("TEST SWITCHES (STUDIO ONLY: TAP ON AND OFF)")
            local v166 = v_u_136(2, 46)
            local v_u_167 = {}
            for v168, v_u_169 in ipairs({
                { "EVERY CAST A SECRET CAST", "Secret" },
                { "SECRET CASTS LAND ON ???", "Mystery" },
                { "EVERY CATCH SHINY", "Shiny" },
                { "EVERY CATCH PIRATE", "Pirate" },
                { "EVERY HATCH A SHINY PET", "ShinyPet" },
                { "EVERY CAST A PIRATE EGG", "PirateEgg" },
                { "EVERY NET A FROZEN SEA BEAST", "FrozenNet" }
            }) do
                local v_u_170, v_u_171 = v_u_14.button(v166, v_u_169[1] .. ": OFF", v_u_14.Gray, {
                    ["Name"] = nil,
                    ["ZIndex"] = 4,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Name"] = "Switch" .. v_u_169[2]
                })
                v_u_170.LayoutOrder = v168
                local function v176(p172) -- name: paint
                    -- upvalues: (copy) v_u_171, (copy) v_u_169, (copy) v_u_170, (ref) v_u_14
                    v_u_171.Text = v_u_169[1] .. (p172 and ": ON" or ": OFF")
                    local v173 = v_u_170
                    local v174 = p172 and v_u_14.Green or v_u_14.Gray
                    local v175 = v173:FindFirstChildOfClass("UIGradient")
                    if v175 then
                        v175.Color = ColorSequence.new(v174[1], v174[2])
                    end
                end
                v_u_167[v_u_169[2]] = v176
                v_u_16.onClick(v_u_170, function()
                    -- upvalues: (ref) v_u_13, (copy) v_u_169, (copy) v_u_171, (copy) v_u_170, (ref) v_u_14, (ref) v_u_16
                    local v177, v178, v179 = v_u_13.invoke("Admin", "Test:Toggle", v_u_169[2], false)
                    if v177 then
                        local v180 = v179 == true
                        v_u_171.Text = v_u_169[1] .. (v180 and ": ON" or ": OFF")
                        local v181 = v_u_170
                        local v182 = v180 and v_u_14.Green or v_u_14.Gray
                        local v183 = v181:FindFirstChildOfClass("UIGradient")
                        if v183 then
                            v183.Color = ColorSequence.new(v182[1], v182[2])
                        end
                    end
                    if v178 then
                        v_u_16.toast(v178, v177 and "gold" or "error", 3)
                    end
                end)
            end
            local function v188() -- name: fetchSwitches
                -- upvalues: (ref) v_u_13, (copy) v_u_167
                local v184, _, v185 = v_u_13.invoke("Admin", "Test:States", nil, false)
                if v184 and type(v185) == "table" then
                    for v186, v187 in pairs(v_u_167) do
                        v187(v185[v186] == true)
                    end
                end
            end
            task.spawn(v188)
            v_u_16.onOpen("Admin", v188)
            v_u_131("TEST THE SHOWS (STUDIO ONLY: THIS SERVER)")
            local v189 = v_u_136(2, 46)
            for v196, v197 in ipairs({
                { "START THE PIRATE SHIP", v_u_14.Red, function()
                        -- upvalues: (ref) v_u_13, (ref) v_u_16
                        local v190, v191 = v_u_13.invoke("Admin", "StartEvent", "PirateRaid", false)
                        if v191 then
                            v_u_16.toast(v191, v190 and "gold" or "error", 4)
                        end
                    end },
                {
                    "START A SHINY STORM",
                    { Color3.fromRGB(130, 255, 222), Color3.fromRGB(20, 186, 146) },
                    function()
                        -- upvalues: (ref) v_u_13, (ref) v_u_16
                        local v192, v193 = v_u_13.invoke("Admin", "StartEvent", "ShinyStorm", false)
                        if v193 then
                            v_u_16.toast(v193, v192 and "gold" or "error", 4)
                        end
                    end
                },
                { "WHAT\'S NEW SCREEN", v_u_14.Blue, function()
                        -- upvalues: (ref) v_u_16
                        v_u_16.open("PatchNotes")
                    end },
                { "NEXT CAST: KAIJU DIVINE", v_u_14.Green, function()
                        -- upvalues: (ref) v_u_13, (ref) v_u_16
                        local v194, v195 = v_u_13.invoke("Admin", "KaijuDivine", nil, false)
                        if v195 then
                            v_u_16.toast(v195, v194 and "gold" or "error", 4)
                        end
                    end }
            }) do
                local v198 = v_u_14.button(v189, v197[1], v197[2], {
                    ["Name"] = nil,
                    ["ZIndex"] = 4,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Name"] = "Show" .. v196
                })
                v198.LayoutOrder = v196
                v_u_16.onClick(v198, v197[3])
            end
        else
            v_u_154 = v_u_122
        end
        local v199 = v_u_136(2, 50)
        local v_u_200 = v_u_14.button(v199, "\240\159\143\160 THIS SERVER", v_u_14.Gray, {
            ["Name"] = "ThisServer",
            ["ZIndex"] = 4
        })
        v_u_200.LayoutOrder = 1
        local v_u_201 = v_u_14.button(v199, "\240\159\140\141 ALL SERVERS", v_u_14.Purple, {
            ["Name"] = "AllServers",
            ["ZIndex"] = 4
        })
        v_u_201.LayoutOrder = 2
        v_u_16.onClick(v_u_200, function()
            -- upvalues: (ref) v_u_121, (copy) v_u_200, (ref) v_u_14, (copy) v_u_201
            v_u_121 = false
            local v202 = v_u_200
            local v203 = v_u_121 and v_u_14.Gray or v_u_14.Blue
            local v204 = v202:FindFirstChildOfClass("UIGradient")
            if v204 then
                v204.Color = ColorSequence.new(v203[1], v203[2])
            end
            local v205 = v_u_201
            local v206 = v_u_121 and v_u_14.Purple or v_u_14.Gray
            local v207 = v205:FindFirstChildOfClass("UIGradient")
            if v207 then
                v207.Color = ColorSequence.new(v206[1], v206[2])
            end
        end)
        v_u_16.onClick(v_u_201, function()
            -- upvalues: (ref) v_u_121, (copy) v_u_200, (ref) v_u_14, (copy) v_u_201
            v_u_121 = true
            local v208 = v_u_200
            local v209 = v_u_121 and v_u_14.Gray or v_u_14.Blue
            local v210 = v208:FindFirstChildOfClass("UIGradient")
            if v210 then
                v210.Color = ColorSequence.new(v209[1], v209[2])
            end
            local v211 = v_u_201
            local v212 = v_u_121 and v_u_14.Purple or v_u_14.Gray
            local v213 = v211:FindFirstChildOfClass("UIGradient")
            if v213 then
                v213.Color = ColorSequence.new(v212[1], v212[2])
            end
        end)
        local v214 = v_u_121 and v_u_14.Gray or v_u_14.Blue
        local v215 = v_u_200:FindFirstChildOfClass("UIGradient")
        if v215 then
            v215.Color = ColorSequence.new(v214[1], v214[2])
        end
        local v216 = v_u_121 and v_u_14.Purple or v_u_14.Gray
        local v217 = v_u_201:FindFirstChildOfClass("UIGradient")
        if v217 then
            v217.Color = ColorSequence.new(v216[1], v216[2])
        end
        local v218 = v_u_14.text
        v_u_126 = v_u_126 + 1
        local v219 = Instance.new("Frame")
        v219.BackgroundTransparency = 1
        v219.Size = UDim2.new(1, 0, 0, 26)
        v219.Name = "Row" .. v_u_126
        v219.LayoutOrder = v_u_126
        v219.ZIndex = 3
        v219.Parent = v_u_123
        local v_u_220 = v218(v219, "", {
            ["Size"] = nil,
            ["Stroke"] = 2,
            ["Font"] = nil,
            ["ZIndex"] = 4,
            ["Size"] = UDim2.fromScale(1, 1),
            ["Font"] = v_u_14.FontBold
        })
        v_u_131("AUTO ABUSE (the automatic show)")
        local v_u_221 = v_u_136(2, 46)
        v_u_126 = v_u_126 + 1
        local v222 = Instance.new("Frame")
        v222.BackgroundTransparency = 1
        v222.Size = UDim2.new(1, 0, 0, 0)
        v222.Name = "Row" .. v_u_126
        v222.LayoutOrder = v_u_126
        v222.ZIndex = 3
        v222.Parent = v_u_123
        v222.AutomaticSize = Enum.AutomaticSize.Y
        local v_u_223 = Instance.new("TextLabel")
        v_u_223.Name = "AutoAbuseInfo"
        v_u_223.BackgroundTransparency = 1
        v_u_223.Size = UDim2.new(1, 0, 0, 0)
        v_u_223.AutomaticSize = Enum.AutomaticSize.Y
        v_u_223.FontFace = v_u_14.FontBold
        v_u_223.TextSize = 15
        v_u_223.TextWrapped = true
        v_u_223.RichText = false
        v_u_223.TextXAlignment = Enum.TextXAlignment.Left
        v_u_223.TextYAlignment = Enum.TextYAlignment.Top
        v_u_223.TextColor3 = Color3.fromRGB(255, 244, 218)
        v_u_223.Text = "Tap STATUS to ask the server."
        v_u_223.ZIndex = 4
        v_u_14.stroke(v_u_223, 1.5)
        v_u_223.Parent = v222
        local v_u_224 = false
        local v_u_225 = nil
        local v_u_226 = 0
        local function v_u_234(p227, p228) -- name: aaAsk
            -- upvalues: (ref) v_u_224, (ref) v_u_225, (copy) v_u_223, (ref) v_u_226, (ref) v_u_13, (copy) v_u_234
            local v229 = p227:gsub("^AutoAbuse", ""):upper()
            if v_u_224 then
                if p228 then
                    v_u_225 = p227
                    v_u_223.Text = "Waiting for the server, then sending " .. v229 .. "..."
                    v_u_223.TextColor3 = Color3.fromRGB(255, 244, 218)
                end
            else
                v_u_224 = true
                v_u_223.Text = p228 and ("Sending " .. v229 .. "..." or "Asking the server...") or "Asking the server..."
                v_u_223.TextColor3 = Color3.fromRGB(255, 244, 218)
                if p228 and os.clock() - v_u_226 < 0.45 then
                    task.wait(0.45 - (os.clock() - v_u_226))
                end
                v_u_226 = os.clock()
                local v230, v231 = v_u_13.invoke("Admin", p227, nil, false)
                if p228 and (v230 == false and v231 == nil) then
                    task.wait(0.5)
                    v_u_226 = os.clock()
                    v230, v231 = v_u_13.invoke("Admin", p227, nil, false)
                end
                v_u_224 = false
                local v232 = v230 == nil and v231 == nil and "No answer from the server." or (v231 == nil and (v230 and "Done." or "The server said no (too quick? tap again).") or tostring(v231))
                if p228 then
                    v232 = v229 .. (v230 == true and ": " or " DIDN\'T GO THROUGH: ") .. v232
                end
                v_u_223.Text = v232
                v_u_223.TextColor3 = v230 == true and Color3.fromRGB(255, 244, 218) or Color3.fromRGB(255, 120, 120)
                if v_u_225 then
                    local v233 = v_u_225
                    v_u_225 = nil
                    v_u_234(v233, true)
                end
            end
        end
        local v235 = v_u_14.button(v_u_221, "STATUS", v_u_14.Blue, {
            ["Name"] = "AutoAbuseStatus",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v235.LayoutOrder = 1
        v_u_16.onClick(v235, function()
            -- upvalues: (copy) v_u_234
            v_u_234("AutoAbuseStatus")
        end)
        local v236 = v_u_14.button(v_u_221, "AUDIT", v_u_14.Purple, {
            ["Name"] = "AutoAbuseAudit",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v236.LayoutOrder = 2
        v_u_16.onClick(v236, function()
            -- upvalues: (copy) v_u_234
            v_u_234("AutoAbuseAudit")
        end)
        local function v246(p_u_237, p_u_238, p239, p_u_240, p241) -- name: sureButton
            -- upvalues: (ref) v_u_14, (copy) v_u_221, (ref) v_u_16, (ref) v_u_12, (copy) v_u_234
            local v242, v_u_243 = v_u_14.button(v_u_221, p_u_237, p239, {
                ["Name"] = nil,
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = p_u_240
            })
            v242.LayoutOrder = p241
            local v_u_244 = nil
            v_u_16.onClick(v242, function()
                -- upvalues: (ref) v_u_244, (copy) v_u_243, (copy) p_u_238, (ref) v_u_12, (copy) p_u_237, (ref) v_u_234, (copy) p_u_240
                if v_u_244 and os.clock() - v_u_244 <= 3 then
                    v_u_244 = nil
                    v_u_243.Text = p_u_237
                    v_u_234(p_u_240, true)
                else
                    local v_u_245 = os.clock()
                    v_u_244 = v_u_245
                    v_u_243.Text = p_u_238
                    v_u_12.Play("Tick")
                    task.delay(3, function()
                        -- upvalues: (ref) v_u_244, (copy) v_u_245, (ref) v_u_243, (ref) p_u_237
                        if v_u_244 == v_u_245 then
                            v_u_244 = nil
                            v_u_243.Text = p_u_237
                        end
                    end)
                end
            end)
        end
        v246("STOP THE SHOW", "TAP AGAIN: STOP IT EVERYWHERE!", v_u_14.Red, "AutoAbuseStop", 3)
        v246("RESUME", "TAP AGAIN: RESUME IT EVERYWHERE!", v_u_14.Green, "AutoAbuseResume", 4)
        v_u_16.onOpen("Admin", function()
            -- upvalues: (copy) v_u_234
            task.wait(0.6)
            v_u_234("AutoAbuseStatus")
        end)
        v_u_131("FIND A PLAYER (any Roblox username: gifts and titles)")
        v_u_126 = v_u_126 + 1
        local v247 = Instance.new("Frame")
        v247.BackgroundTransparency = 1
        v247.Size = UDim2.new(1, 0, 0, 50)
        v247.Name = "Row" .. v_u_126
        v247.LayoutOrder = v_u_126
        v247.ZIndex = 3
        v247.Parent = v_u_123
        local v_u_248 = Instance.new("TextBox")
        v_u_248.Name = "FindName"
        v_u_248.Size = UDim2.new(0.74, -8, 1, 0)
        v_u_248.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
        v_u_248.BorderSizePixel = 0
        v_u_248.Text = ""
        v_u_248.PlaceholderText = "A name in this server, or @ any username"
        v_u_248.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
        v_u_248.TextColor3 = Color3.new(1, 1, 1)
        v_u_248.FontFace = v_u_14.FontBold
        v_u_248.TextScaled = true
        v_u_248.ClearTextOnFocus = false
        v_u_248.ZIndex = 4
        v_u_14.stroke(v_u_248, 2, Color3.fromRGB(16, 20, 28), true).LineJoinMode = Enum.LineJoinMode.Miter
        local v249 = Instance.new("UIPadding")
        local v250 = UDim.new(0.03, 0)
        local v251 = UDim.new(0.03, 0)
        v249.PaddingLeft = v250
        v249.PaddingRight = v251
        local v252 = UDim.new(0.2, 0)
        local v253 = UDim.new(0.2, 0)
        v249.PaddingTop = v252
        v249.PaddingBottom = v253
        v249.Parent = v_u_248
        v_u_248.Parent = v247
        local v254, v_u_255 = v_u_14.button(v247, "SEARCH", v_u_14.Green, {
            ["Name"] = "Search",
            ["Size"] = nil,
            ["Position"] = nil,
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Square"] = true,
            ["Size"] = UDim2.new(0.26, 0, 1, 0),
            ["Position"] = UDim2.fromScale(0.74, 0)
        })
        v_u_126 = v_u_126 + 1
        local v_u_256 = Instance.new("Frame")
        v_u_256.BackgroundTransparency = 1
        v_u_256.Size = UDim2.new(1, 0, 0, 0)
        v_u_256.Name = "Row" .. v_u_126
        v_u_256.LayoutOrder = v_u_126
        v_u_256.ZIndex = 3
        v_u_256.Parent = v_u_123
        v_u_256.Name = "Found"
        v_u_256.AutomaticSize = Enum.AutomaticSize.Y
        v_u_256.Visible = false
        local v257 = Instance.new("UIListLayout")
        v257.SortOrder = Enum.SortOrder.LayoutOrder
        v257.Padding = UDim.new(0, 8)
        v257.Parent = v_u_256
        local function v_u_264(p258, p259, p260, p261) -- name: cardGrid
            local v262 = Instance.new("Frame")
            v262.BackgroundTransparency = 1
            v262.Size = UDim2.new(1, 0, 0, 0)
            v262.AutomaticSize = Enum.AutomaticSize.Y
            v262.LayoutOrder = p261
            v262.ZIndex = 4
            local v263 = Instance.new("UIGridLayout")
            v263.CellPadding = UDim2.fromOffset(8, 8)
            v263.CellSize = UDim2.new(1 / p259, -8 + 8 / p259 - 1, 0, p260)
            v263.SortOrder = Enum.SortOrder.LayoutOrder
            v263.Parent = v262
            v262.Parent = p258
            return v262
        end
        local v265 = Instance.new("Frame")
        v265.Name = "Who"
        v265.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
        v265.BorderSizePixel = 0
        v265.Size = UDim2.new(1, 0, 0, 92)
        v265.LayoutOrder = 1
        v265.ZIndex = 4
        v_u_14.stroke(v265, 2, Color3.fromRGB(16, 20, 28), true).LineJoinMode = Enum.LineJoinMode.Miter
        v265.Parent = v_u_256
        local v_u_266 = Instance.new("ImageLabel")
        v_u_266.Name = "Face"
        v_u_266.BackgroundColor3 = Color3.fromRGB(20, 27, 40)
        v_u_266.BorderSizePixel = 0
        v_u_266.Position = UDim2.fromOffset(8, 8)
        v_u_266.Size = UDim2.fromOffset(76, 76)
        v_u_266.ZIndex = 5
        v_u_266.Parent = v265
        local v_u_267 = v_u_14.text(v265, "", {
            ["Name"] = "Name",
            ["Size"] = nil,
            ["Position"] = nil,
            ["XAlign"] = nil,
            ["Stroke"] = 2,
            ["ZIndex"] = 5,
            ["Size"] = UDim2.new(1, -272, 0, 32),
            ["Position"] = UDim2.new(0, 96, 0, 6),
            ["XAlign"] = Enum.TextXAlignment.Left
        })
        local v_u_268 = v_u_14.text(v265, "", {
            ["Name"] = "Where",
            ["Size"] = nil,
            ["Position"] = nil,
            ["XAlign"] = nil,
            ["Stroke"] = 1.5,
            ["Font"] = nil,
            ["ZIndex"] = 5,
            ["Size"] = UDim2.new(1, -272, 0, 22),
            ["Position"] = UDim2.new(0, 96, 0, 40),
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["Font"] = v_u_14.FontBold
        })
        local v_u_269 = v_u_14.text(v265, "", {
            ["Name"] = "Title",
            ["Size"] = nil,
            ["Position"] = nil,
            ["XAlign"] = nil,
            ["Stroke"] = 1.5,
            ["Font"] = nil,
            ["ZIndex"] = 5,
            ["Size"] = UDim2.new(1, -272, 0, 22),
            ["Position"] = UDim2.new(0, 96, 0, 64),
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["Font"] = v_u_14.FontBold
        })
        local v_u_270, v_u_271 = v_u_14.button(v265, "BAN", v_u_14.Red, {
            ["Name"] = "Ban",
            ["AnchorPoint"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["ZIndex"] = 6,
            ["TextStroke"] = 2.5,
            ["Square"] = true,
            ["AnchorPoint"] = Vector2.new(1, 0.5),
            ["Position"] = UDim2.new(1, -10, 0.5, 0),
            ["Size"] = UDim2.fromOffset(150, 58)
        })
        local v_u_272 = v_u_264(v_u_256, 7, 40, 2)
        local v_u_273 = {}
        local v_u_274 = {}
        local v_u_275 = nil
        local function v281(p_u_276, p277) -- name: page
            -- upvalues: (copy) v_u_256, (copy) v_u_273, (ref) v_u_14, (copy) v_u_272, (copy) v_u_274, (ref) v_u_16, (ref) v_u_275
            local v278 = Instance.new("Frame")
            v278.Name = p_u_276
            v278.BackgroundTransparency = 1
            v278.Size = UDim2.new(1, 0, 0, 0)
            v278.AutomaticSize = Enum.AutomaticSize.Y
            v278.LayoutOrder = 3
            v278.Visible = false
            v278.ZIndex = 4
            local v279 = Instance.new("UIListLayout")
            v279.SortOrder = Enum.SortOrder.LayoutOrder
            v279.Padding = UDim.new(0, 8)
            v279.Parent = v278
            v278.Parent = v_u_256
            v_u_273[p_u_276] = v278
            local v280 = v_u_14.button(v_u_272, p_u_276, v_u_14.Gray, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Tab" .. p_u_276
            })
            v280.LayoutOrder = p277
            v_u_274[p_u_276] = v280
            v_u_16.onClick(v280, function()
                -- upvalues: (ref) v_u_275, (copy) p_u_276
                v_u_275(p_u_276)
            end)
            return v278
        end
        v_u_275 = function(p282)
            -- upvalues: (copy) v_u_273, (copy) v_u_274, (ref) v_u_14
            for v283, v284 in pairs(v_u_273) do
                v284.Visible = v283 == p282
                local v285 = v_u_274[v283]
                local v286 = v283 == p282 and v_u_14.Blue or v_u_14.Gray
                local v287 = v285:FindFirstChildOfClass("UIGradient")
                if not v287 then
                    continue
                end
                v287.Color = ColorSequence.new(v286[1], v286[2])
            end
        end
        local v288 = Instance.new("Frame")
        v288.Name = "Result"
        v288.BackgroundTransparency = 1
        v288.Size = UDim2.new(1, 0, 0, 26)
        v288.LayoutOrder = 4
        v288.ZIndex = 4
        v288.Parent = v_u_256
        local v_u_289 = v_u_14.text(v288, "", {
            ["Name"] = "Said",
            ["XAlign"] = nil,
            ["Stroke"] = 2,
            ["Font"] = nil,
            ["ZIndex"] = 5,
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["Font"] = v_u_14.FontBold
        })
        local v_u_290 = nil
        local v_u_291 = nil
        local v_u_292 = false
        local function v_u_300(p293, p294) -- name: give
            -- upvalues: (ref) v_u_290, (ref) v_u_292, (copy) v_u_289, (ref) v_u_13, (ref) v_u_16, (ref) v_u_10, (ref) v_u_291
            if v_u_290 and not v_u_292 then
                v_u_292 = true
                v_u_289.Text = "Sending..."
                v_u_289.TextColor3 = Color3.fromRGB(196, 206, 228)
                local v295, v296 = v_u_13.invoke("Admin", "GiveUser", {
                    ["User"] = v_u_290.UserId,
                    ["Kind"] = p293,
                    ["What"] = p294
                })
                v_u_292 = false
                local v297 = type(v296) == "string" and v296 and v296 or (v295 and "Done!" or "That didn\'t go through. Try again in a moment!")
                v_u_16.toast(v297, v295 and "gold" or "error", 4)
                v_u_289.Text = v297
                v_u_289.TextColor3 = v295 and Color3.fromRGB(124, 255, 60) or Color3.fromRGB(255, 96, 96)
                if v295 and v_u_290 then
                    if p293 == "Pass" then
                        if p294 == "All" then
                            for v298 in pairs(v_u_10.Passes) do
                                v_u_290.Passes[v298] = true
                            end
                        else
                            v_u_290.Passes[p294] = true
                        end
                    elseif p293 == "Title" then
                        local v299 = v_u_290
                        if p294 == "" or not p294 then
                            p294 = nil
                        end
                        v299.Title = p294
                    end
                    v_u_291()
                end
            end
        end
        v_u_16.onClick(v_u_270, function()
            -- upvalues: (ref) v_u_290, (ref) v_u_292, (copy) v_u_137, (copy) v_u_270, (copy) v_u_271, (ref) v_u_12, (ref) v_u_291, (ref) v_u_13, (ref) v_u_16
            if v_u_290 and not v_u_292 then
                local v301 = v_u_137[v_u_270]
                if v301 and os.clock() - v301 <= 3 then
                    v_u_137[v_u_270] = nil
                    local v302 = v_u_290
                    local v303 = v302.Banned ~= true
                    v_u_292 = true
                    v_u_271.Text = "..."
                    local v304, v305 = v_u_13.invoke("Admin", v303 and "Ban" or "Unban", {
                        ["User"] = nil,
                        ["From"] = "Find",
                        ["User"] = v302.UserId
                    })
                    v_u_292 = false
                    if v304 == true then
                        v302.Banned = v303
                    end
                    if type(v305) == "string" then
                        v_u_16.toast(v305, v304 == true and "gold" or "error", 4)
                    end
                    v_u_291()
                else
                    local v_u_306 = os.clock()
                    v_u_137[v_u_270] = v_u_306
                    v_u_271.Text = "TAP AGAIN"
                    v_u_12.Play("Tick")
                    task.delay(3, function()
                        -- upvalues: (ref) v_u_137, (ref) v_u_270, (copy) v_u_306, (ref) v_u_291
                        if v_u_137[v_u_270] == v_u_306 then
                            v_u_137[v_u_270] = nil
                            v_u_291()
                        end
                    end)
                end
            else
                return
            end
        end)
        local v307 = v_u_264(v281("PASSES", 1), 3, 46, 1)
        local v_u_308 = v_u_275
        local v_u_309 = v_u_290
        local v310 = {}
        for v311, v312 in pairs(v_u_10.Passes) do
            if v312.Id == 0 then
                continue
            end
            table.insert(v310, v311)
        end
        table.sort(v310, function(p313, p314)
            -- upvalues: (ref) v_u_10
            return v_u_10.Passes[p313].Title < v_u_10.Passes[p314].Title
        end)
        local v_u_315 = {}
        for v316, v_u_317 in ipairs(v310) do
            local v318, v319 = v_u_14.button(v307, string.upper(v_u_10.Passes[v_u_317].Title), v_u_14.Green, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Pass" .. v_u_317
            })
            v318.LayoutOrder = v316
            v_u_315[v_u_317] = { v318, v319 }
            v_u_16.onClick(v318, function()
                -- upvalues: (ref) v_u_309, (copy) v_u_317, (ref) v_u_16, (ref) v_u_10, (copy) v_u_300
                if v_u_309 and v_u_309.Passes[v_u_317] then
                    v_u_16.toast(v_u_309.DisplayName .. " has " .. v_u_10.Passes[v_u_317].Title .. " already.", "info", 3)
                else
                    v_u_300("Pass", v_u_317)
                end
            end)
        end
        local v_u_320, v_u_321 = v_u_14.button(v307, "ALL PASSES", v_u_14.Gold, {
            ["Name"] = "AllPasses",
            ["ZIndex"] = 5,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v_u_320.LayoutOrder = #v310 + 1
        v_u_16.onClick(v_u_320, function()
            -- upvalues: (copy) v_u_137, (copy) v_u_320, (copy) v_u_321, (ref) v_u_12, (copy) v_u_300
            local v322 = v_u_137[v_u_320]
            if v322 and os.clock() - v322 <= 3 then
                v_u_137[v_u_320] = nil
                v_u_321.Text = "ALL PASSES"
                v_u_300("Pass", "All")
            else
                local v_u_323 = os.clock()
                v_u_137[v_u_320] = v_u_323
                v_u_321.Text = "TAP AGAIN: ALL PASSES"
                v_u_12.Play("Tick")
                task.delay(3, function()
                    -- upvalues: (ref) v_u_137, (ref) v_u_320, (copy) v_u_323, (ref) v_u_321
                    if v_u_137[v_u_320] == v_u_323 then
                        v_u_137[v_u_320] = nil
                        v_u_321.Text = "ALL PASSES"
                    end
                end)
            end
        end)
        local v324 = v_u_264(v281("ITEMS", 2), 3, 46, 1)
        local v325 = {}
        for _, v326 in ipairs(v_u_109) do
            local v327 = { v326[2]:gsub("^[^%w]+", ""), v326[1], v_u_14.Green }
            table.insert(v325, v327)
        end
        local v328 = {
            "SECRET CAST",
            {
                ["Cast"] = "Secret"
            },
            v_u_14.Purple
        }
        table.insert(v325, v328)
        local v329 = {
            "JACKPOT CAST",
            {
                ["Cast"] = "Jackpot"
            },
            v_u_14.Gold
        }
        table.insert(v325, v329)
        for v330, v_u_331 in ipairs(v325) do
            local v332 = v_u_14.button(v324, v_u_331[1], v_u_331[3], {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Item" .. v330
            })
            v332.LayoutOrder = v330
            v_u_16.onClick(v332, function()
                -- upvalues: (copy) v_u_300, (copy) v_u_331
                v_u_300("Item", v_u_331[2])
            end)
        end
        local v333 = v281("BAITS", 3)
        local v334 = v_u_264(v333, 4, 40, 1)
        local v_u_335 = 5
        local v_u_336 = {}
        for _, v_u_337 in ipairs({
            1,
            5,
            25,
            100
        }) do
            local v338 = v_u_14.button(v334, "x" .. v_u_337, v_u_337 == v_u_335 and v_u_14.Blue or v_u_14.Gray, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["Square"] = true,
                ["Name"] = "Amount" .. v_u_337
            })
            v338.LayoutOrder = v_u_337
            v_u_336[v_u_337] = v338
            v_u_16.onClick(v338, function()
                -- upvalues: (ref) v_u_335, (copy) v_u_337, (copy) v_u_336, (ref) v_u_14
                v_u_335 = v_u_337
                for v339, v340 in pairs(v_u_336) do
                    local v341 = v339 == v_u_335 and v_u_14.Blue or v_u_14.Gray
                    local v342 = v340:FindFirstChildOfClass("UIGradient")
                    if not v342 then
                        continue
                    end
                    v342.Color = ColorSequence.new(v341[1], v341[2])
                end
            end)
        end
        local v343 = v_u_264(v333, 3, 46, 2)
        local v344 = 0
        for _, v_u_345 in ipairs(v_u_10.Baits) do
            if v_u_345.Infinite then
                continue
            end
            v344 = v344 + 1
            local v346 = v_u_14.button(v343, string.upper(v_u_345.Name), v_u_345.RobuxOnly and v_u_14.Purple or v_u_14.Green, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Bait" .. v_u_345.Id
            })
            v346.LayoutOrder = v344
            v_u_16.onClick(v346, function()
                -- upvalues: (copy) v_u_300, (copy) v_u_345, (ref) v_u_335
                v_u_300("Item", {
                    ["Bait"] = v_u_345.Id,
                    ["N"] = v_u_335
                })
            end)
        end
        local v347 = v_u_264(v281("RODS", 4), 4, 40, 1)
        for v348, v_u_349 in ipairs(v_u_10.Rods) do
            local v350 = v_u_14.button(v347, string.upper((v_u_349.Name:gsub(" Rod$", ""))), v_u_14.Blue, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Rod" .. v_u_349.Id
            })
            v350.LayoutOrder = v348
            v_u_16.onClick(v350, function()
                -- upvalues: (copy) v_u_300, (copy) v_u_349
                v_u_300("Item", {
                    ["Rod"] = v_u_349.Id
                })
            end)
        end
        local v351 = v281("TITLES", 5)
        local v352 = v_u_264(v351, 3, 46, 1)
        local v_u_353 = {}
        for v354, v_u_355 in ipairs(v_u_10.StaffTitles or {}) do
            local v356, v357 = v_u_14.button(v352, v_u_355.Text, { v_u_355.Color:Lerp(Color3.new(1, 1, 1), 0.3), v_u_355.Color }, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Title" .. v_u_355.Id
            })
            v356.LayoutOrder = v354
            v_u_353[v_u_355.Id] = { v356, v357, v_u_355 }
            v_u_16.onClick(v356, function()
                -- upvalues: (ref) v_u_309, (copy) v_u_355, (ref) v_u_16, (copy) v_u_300
                if v_u_309 and v_u_309.Title == v_u_355.Id then
                    v_u_16.toast(v_u_309.DisplayName .. " has that title already.", "info", 3)
                else
                    v_u_300("Title", v_u_355.Id)
                end
            end)
        end
        local v358 = v_u_14.button(v352, "NO TITLE", v_u_14.Red, {
            ["Name"] = "NoTitle",
            ["ZIndex"] = 5,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v358.LayoutOrder = #(v_u_10.StaffTitles or {}) + 1
        v_u_16.onClick(v358, function()
            -- upvalues: (ref) v_u_309, (ref) v_u_16, (copy) v_u_300
            if v_u_309 and v_u_309.Title == nil then
                v_u_16.toast(v_u_309.DisplayName .. " has no title.", "info", 3)
            else
                v_u_300("Title", "")
            end
        end)
        local v359 = Instance.new("Frame")
        v359.BackgroundTransparency = 1
        v359.Size = UDim2.new(1, 0, 0, 22)
        v359.LayoutOrder = 2
        v359.ZIndex = 4
        v359.Parent = v351
        v_u_14.text(v359, "Shown over their head and before their name in the chat. Only a title: it doesn\'t make them an admin.", {
            ["XAlign"] = nil,
            ["Stroke"] = 1.5,
            ["Font"] = nil,
            ["Color"] = nil,
            ["ZIndex"] = 5,
            ["XAlign"] = Enum.TextXAlignment.Left,
            ["Font"] = v_u_14.FontBold,
            ["Color"] = Color3.fromRGB(196, 206, 228)
        })
        local v360 = v281("PETS", 6)
        local v_u_361 = false
        local v362 = v_u_264(v360, 3, 40, 1)
        local v_u_363, v_u_364 = v_u_14.button(v362, "SHINY: OFF", v_u_14.Gray, {
            ["Name"] = "PetShiny",
            ["ZIndex"] = 5,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v_u_363.LayoutOrder = 1
        v_u_16.onClick(v_u_363, function()
            -- upvalues: (ref) v_u_361, (copy) v_u_364, (copy) v_u_363, (ref) v_u_14
            v_u_361 = not v_u_361
            v_u_364.Text = v_u_361 and "SHINY: ON" or "SHINY: OFF"
            local v365 = v_u_363
            local v366 = v_u_361 and v_u_14.Gold or v_u_14.Gray
            local v367 = v365:FindFirstChildOfClass("UIGradient")
            if v367 then
                v367.Color = ColorSequence.new(v366[1], v366[2])
            end
        end)
        local v368 = v_u_264(v360, 3, 46, 2)
        local v_u_369 = v_u_361
        local v370 = {}
        local v371 = {}
        for _, v372 in ipairs(v_u_10.NestOn and v_u_10.NestEggs or {}) do
            for _, v373 in ipairs(v372.Rides or {}) do
                if v370[v373.Id] then
                    continue
                end
                v370[v373.Id] = true
                local v374 = v373.Id
                table.insert(v371, v374)
            end
        end
        local v375 = {}
        for v376 in pairs(v_u_10.NestOn and v_u_10.NestRideById or {}) do
            if v370[v376] then
                continue
            end
            table.insert(v375, v376)
        end
        table.sort(v375)
        for _, v377 in ipairs(v375) do
            table.insert(v371, v377)
        end
        for v378, v_u_379 in ipairs(v371) do
            local v380 = v_u_10.NestRideById[v_u_379]
            local v381 = v_u_14.button(v368, string.upper(v380 and v380.Name or v_u_10.BeastName(v_u_379)), v_u_14.Purple, {
                ["Name"] = nil,
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Name"] = "Pet" .. v_u_379
            })
            v381.LayoutOrder = v378
            v_u_16.onClick(v381, function()
                -- upvalues: (copy) v_u_300, (copy) v_u_379, (ref) v_u_369
                v_u_300("Pet", v_u_379 .. (v_u_369 and "*" or ""))
            end)
        end
        if v_u_10.BeastById.ClanLeviathan then
            local v382 = v_u_264(v360, 3, 46, 3)
            local v383 = v_u_14.button(v382, "SHINY CLAN LEVIATHAN", v_u_14.Gold, {
                ["Name"] = "ShinyClanLeviathan",
                ["ZIndex"] = 5,
                ["TextStroke"] = 2.5,
                ["Square"] = true
            })
            v383.LayoutOrder = 1
            v_u_16.onClick(v383, function()
                -- upvalues: (copy) v_u_300
                v_u_300("Beast", "ClanLeviathan*")
            end)
        end
        local v_u_384 = v281("SHOP", 7)
        local v_u_385 = {
            ["EGGS"] = v_u_14.Purple,
            ["BAITS"] = v_u_14.Green,
            ["BOOSTS"] = v_u_14.Gold,
            ["PACKS"] = v_u_14.Blue,
            ["TRAILS"] = v_u_14.Purple,
            ["GOLD"] = v_u_14.Gold
        }
        local v_u_386 = false
        local v_u_387 = false
        local function v_u_401() -- name: load
            -- upvalues: (ref) v_u_387, (ref) v_u_386, (ref) v_u_13, (ref) v_u_16, (copy) v_u_384, (ref) v_u_14, (copy) v_u_264, (copy) v_u_385, (copy) v_u_300
            if v_u_387 or v_u_386 then
                return
            else
                v_u_386 = true
                local v388, v389 = v_u_13.invoke("Admin", "ShopList")
                v_u_386 = false
                if v388 == true and type(v389) == "table" then
                    v_u_387 = true
                    local v390 = nil
                    local v391 = nil
                    local v392 = 0
                    for _, v_u_393 in ipairs(v389) do
                        if type(v_u_393) ~= "table" then
                            continue
                        end
                        local v394 = v_u_393.Id
                        if type(v394) ~= "number" then
                            continue
                        end
                        if v_u_393.Group ~= v390 or not v391 then
                            v390 = v_u_393.Group
                            local v395 = v392 + 1
                            local v396 = Instance.new("Frame")
                            v396.Name = "Kind" .. tostring(v390)
                            v396.BackgroundTransparency = 1
                            v396.Size = UDim2.new(1, 0, 0, 24)
                            v396.LayoutOrder = v395
                            v396.ZIndex = 4
                            v396.Parent = v_u_384
                            local v397 = v_u_14.text(v396, tostring(v390), {
                                ["XAlign"] = nil,
                                ["Stroke"] = 2,
                                ["ZIndex"] = 5,
                                ["XAlign"] = Enum.TextXAlignment.Left
                            })
                            v_u_14.gradient(v397, v_u_14.Gold, 90)
                            v392 = v395 + 1
                            v391 = v_u_264(v_u_384, 3, 46, v392)
                        end
                        local v398 = v_u_14.button
                        local v399 = v_u_393.Name
                        local v400 = v398(v391, tostring(v399), v_u_385[v390] or v_u_14.Green, {
                            ["Name"] = nil,
                            ["ZIndex"] = 5,
                            ["TextStroke"] = 2.5,
                            ["Square"] = true,
                            ["Name"] = "Shop" .. v_u_393.Id
                        })
                        v400.LayoutOrder = #v391:GetChildren()
                        v_u_16.onClick(v400, function()
                            -- upvalues: (ref) v_u_300, (copy) v_u_393
                            v_u_300("Product", v_u_393.Id)
                        end)
                    end
                else
                    v_u_16.toast("Couldn\'t get the Shop\'s list. Tap SHOP again in a moment!", "error", 3)
                end
            end
        end
        v_u_16.onClick(v_u_274.SHOP, function()
            -- upvalues: (copy) v_u_401
            task.spawn(v_u_401)
        end)
        v_u_291 = function()
            -- upvalues: (ref) v_u_309, (copy) v_u_266, (copy) v_u_267, (copy) v_u_268, (ref) v_u_10, (copy) v_u_269, (copy) v_u_271, (copy) v_u_270, (ref) v_u_14, (copy) v_u_315, (copy) v_u_353
            if not v_u_309 then
                return
            end
            local v402 = v_u_266
            local v403 = v_u_309.UserId
            v402.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(v403) .. "&w=150&h=150"
            local v404 = v_u_267
            local v405 = v_u_309.DisplayName
            local v406 = tostring(v405):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
            local v407 = v_u_309.Name
            v404.Text = v406 .. "  <font color=\"#B4BED2\">@" .. tostring(v407):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>"
            local v408, v409, v410, v411, v412, v413, v414, v415
            if v_u_309.Here then
                v_u_268.Text = "<font color=\"#7CFF3C\">IN THIS SERVER</font>: what you give is theirs right away"
                v408 = v_u_309.Title and v_u_10.StaffTitleById
                if v408 then
                    v408 = v_u_10.StaffTitleById[v_u_309.Title]
                end
                v_u_269.Text = (v408 and string.format("TITLE: <font color=\"#%s\">%s</font>", v408.Color:ToHex(), v408.Text) or "TITLE: none") .. (v_u_309.Banned == true and "   <font color=\"#FF5050\">BANNED</font>" or "")
                v_u_271.Text = v_u_309.Banned == true and "UNBAN" or "BAN"
                v409 = v_u_270
                v410 = v_u_309.Banned == true and v_u_14.Green or v_u_14.Red
                v411 = v409:FindFirstChildOfClass("UIGradient")
                if v411 then
                    v411.Color = ColorSequence.new(v410[1], v410[2])
                end
                for v434, v435 in pairs(v_u_315) do
                    v412 = v_u_309.Passes[v434] == true
                    v435[2].Text = string.upper(v_u_10.Passes[v434].Title) .. (v412 and " (HAS IT)" or "")
                    v413 = v435[1]
                    v414 = v412 and v_u_14.Gray or v_u_14.Green
                    v415 = v413:FindFirstChildOfClass("UIGradient")
                    if not v415 then
                        continue
                    end
                    v415.Color = ColorSequence.new(v414[1], v414[2])
                end
                for v436, v437 in pairs(v_u_353) do
                    v437[2].Text = v437[3].Text .. (v_u_309.Title == v436 and " (ON)" or "")
                end
            else
                if v_u_309.Played then
                    local v420 = v_u_309.LastOnline
                    if (tonumber(v420) or 0) > 0 then
                        local v421 = v_u_268
                        local v422 = "Not in this server (last played "
                        local v423 = v_u_309.LastOnline
                        local v424 = os.time() - (tonumber(v423) or 0)
                        local v425
                        if v424 < 3600 then
                            local v426 = v424 / 60
                            local v427 = math.floor(v426)
                            v425 = math.max(1, v427) .. "m ago"
                        elseif v424 < 86400 then
                            local v428 = v424 / 3600
                            v425 = math.floor(v428) .. "h ago"
                        else
                            local v429 = v424 / 86400
                            v425 = math.floor(v429) .. "d ago"
                        end
                        v421.Text = v422 .. v425 .. "): it waits for them"
                        v408 = v_u_309.Title and v_u_10.StaffTitleById
                        if v408 then
                            v408 = v_u_10.StaffTitleById[v_u_309.Title]
                        end
                        v_u_269.Text = (v408 and string.format("TITLE: <font color=\"#%s\">%s</font>", v408.Color:ToHex(), v408.Text) or "TITLE: none") .. (v_u_309.Banned == true and "   <font color=\"#FF5050\">BANNED</font>" or "")
                        v_u_271.Text = v_u_309.Banned == true and "UNBAN" or "BAN"
                        v409 = v_u_270
                        v410 = v_u_309.Banned == true and v_u_14.Green or v_u_14.Red
                        v411 = v409:FindFirstChildOfClass("UIGradient")
                        if v411 then
                            v411.Color = ColorSequence.new(v410[1], v410[2])
                        end
                        for v434, v435 in pairs(v_u_315) do
                            v412 = v_u_309.Passes[v434] == true
                            v435[2].Text = string.upper(v_u_10.Passes[v434].Title) .. (v412 and " (HAS IT)" or "")
                            v413 = v435[1]
                            v414 = v412 and v_u_14.Gray or v_u_14.Green
                            v415 = v413:FindFirstChildOfClass("UIGradient")
                            if not v415 then
                                continue
                            end
                            v415.Color = ColorSequence.new(v414[1], v414[2])
                        end
                        for v436, v437 in pairs(v_u_353) do
                            v437[2].Text = v437[3].Text .. (v_u_309.Title == v436 and " (ON)" or "")
                        end
                        return
                    end
                    if v_u_309.Played then
                        v_u_268.Text = "Not in this server: it waits for them"
                    else
                        v_u_268.Text = "Hasn\'t played yet: it waits for them"
                    end
                elseif v_u_309.Played then
                    v_u_268.Text = "Not in this server: it waits for them"
                else
                    v_u_268.Text = "Hasn\'t played yet: it waits for them"
                end
                v408 = v_u_309.Title and v_u_10.StaffTitleById
                if v408 then
                    v408 = v_u_10.StaffTitleById[v_u_309.Title]
                end
                v_u_269.Text = (v408 and string.format("TITLE: <font color=\"#%s\">%s</font>", v408.Color:ToHex(), v408.Text) or "TITLE: none") .. (v_u_309.Banned == true and "   <font color=\"#FF5050\">BANNED</font>" or "")
                v_u_271.Text = v_u_309.Banned == true and "UNBAN" or "BAN"
                v409 = v_u_270
                v410 = v_u_309.Banned == true and v_u_14.Green or v_u_14.Red
                v411 = v409:FindFirstChildOfClass("UIGradient")
                if v411 then
                    v411.Color = ColorSequence.new(v410[1], v410[2])
                end
                for v434, v435 in pairs(v_u_315) do
                    v412 = v_u_309.Passes[v434] == true
                    v435[2].Text = string.upper(v_u_10.Passes[v434].Title) .. (v412 and " (HAS IT)" or "")
                    v413 = v435[1]
                    v414 = v412 and v_u_14.Gray or v_u_14.Green
                    v415 = v413:FindFirstChildOfClass("UIGradient")
                    if not v415 then
                        continue
                    end
                    v415.Color = ColorSequence.new(v414[1], v414[2])
                end
                for v436, v437 in pairs(v_u_353) do
                    v437[2].Text = v437[3].Text .. (v_u_309.Title == v436 and " (ON)" or "")
                end
            end
        end
        local v_u_438 = false
        local function v_u_444() -- name: search
            -- upvalues: (copy) v_u_248, (ref) v_u_16, (ref) v_u_438, (copy) v_u_255, (ref) v_u_13, (ref) v_u_309, (copy) v_u_289, (ref) v_u_291, (copy) v_u_256, (ref) v_u_308
            local v439 = v_u_248.Text:gsub("^%s+", ""):gsub("%s+$", "")
            if v439 == "" then
                v_u_16.toast("Type a name first: part of the name of someone in this server, or @ and any Roblox username.", "error", 3)
                return
            elseif v_u_438 then
                return
            else
                v_u_438 = true
                v_u_255.Text = "SEARCHING..."
                local v440, v441 = v_u_13.invoke("Admin", "Find", v439)
                v_u_438 = false
                v_u_255.Text = "SEARCH"
                if v440 == true and type(v441) == "table" then
                    local v442 = v441.Passes
                    v441.Passes = type(v442) == "table" and (v441.Passes or {}) or {}
                    local v443 = v441.DisplayName or (v441.Name or "?")
                    v441.DisplayName = tostring(v443)
                    v_u_309 = v441
                    v_u_289.Text = ""
                    v_u_291()
                    if not v_u_256.Visible then
                        v_u_308("PASSES")
                    end
                    v_u_256.Visible = true
                else
                    v_u_16.toast(type(v441) == "string" and v441 and v441 or "Couldn\'t search right now. Try again in a moment!", "error", 4)
                end
            end
        end
        v_u_16.onClick(v254, v_u_444)
        v_u_248.FocusLost:Connect(function(p445)
            -- upvalues: (copy) v_u_444
            if p445 then
                v_u_444()
            end
        end)
        v_u_131("CHEATERS (caught by the anti-cheat)")
        local v446 = v_u_136(2, 46)
        local v447, v_u_448 = v_u_14.button(v446, "SHOW CHEATERS", v_u_14.Red, {
            ["Name"] = "ShowCheaters",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v447.LayoutOrder = 1
        local v449 = v_u_14.button(v446, "REFRESH", v_u_14.Blue, {
            ["Name"] = "RefreshCheaters",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v449.LayoutOrder = 2
        v_u_126 = v_u_126 + 1
        local v_u_450 = Instance.new("Frame")
        v_u_450.BackgroundTransparency = 1
        v_u_450.Size = UDim2.new(1, 0, 0, 0)
        v_u_450.Name = "Row" .. v_u_126
        v_u_450.LayoutOrder = v_u_126
        v_u_450.ZIndex = 3
        v_u_450.Parent = v_u_123
        v_u_450.Name = "Cheaters"
        v_u_450.AutomaticSize = Enum.AutomaticSize.Y
        v_u_450.Visible = false
        local v451 = Instance.new("UIListLayout")
        v451.SortOrder = Enum.SortOrder.LayoutOrder
        v451.Padding = UDim.new(0, 6)
        v451.Parent = v_u_450
        local function v_u_505(p452, p453) -- name: fill
            -- upvalues: (copy) v_u_450, (ref) v_u_14, (ref) v_u_16, (copy) v_u_137, (ref) v_u_12, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121
            for _, v454 in ipairs(v_u_450:GetChildren()) do
                if not v454:IsA("GuiObject") then
                    continue
                end
                v454:Destroy()
            end
            local v455 = p453 and "Just this server\'s for now (couldn\'t read the rest)." or (#p452 == 0 and "Nobody\'s been caught yet." or nil)
            if v455 then
                local v456 = Instance.new("Frame")
                v456.BackgroundTransparency = 1
                v456.Size = UDim2.new(1, 0, 0, 26)
                v456.LayoutOrder = 0
                v456.ZIndex = 4
                v456.Parent = v_u_450
                v_u_14.text(v456, v455, {
                    ["XAlign"] = nil,
                    ["Stroke"] = 2,
                    ["Font"] = nil,
                    ["ZIndex"] = 5,
                    ["XAlign"] = Enum.TextXAlignment.Left,
                    ["Font"] = v_u_14.FontBold
                })
            end
            for v457, v_u_458 in ipairs(p452) do
                local v459 = Instance.new("Frame")
                local v460 = v_u_458.u
                v459.Name = "Cheater" .. tostring(v460)
                v459.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
                v459.BorderSizePixel = 0
                v459.Size = UDim2.new(1, 0, 0, 58)
                v459.LayoutOrder = v457
                v459.ZIndex = 4
                v_u_14.stroke(v459, 2, Color3.fromRGB(16, 20, 28), true).LineJoinMode = Enum.LineJoinMode.Miter
                v459.Parent = v_u_450
                local v_u_461 = v_u_14.text(v459, "", {
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["XAlign"] = nil,
                    ["Stroke"] = 2,
                    ["ZIndex"] = 5,
                    ["Size"] = UDim2.new(0.72, -14, 0.5, 0),
                    ["Position"] = UDim2.new(0, 10, 0.07, 0),
                    ["XAlign"] = Enum.TextXAlignment.Left
                })
                local v462 = pairs
                local v463 = v_u_458.r
                local v464 = {}
                for v465, v466 in v462(type(v463) == "table" and (v_u_458.r or {}) or {}) do
                    local v467 = { tostring(v465), tonumber(v466) or 0 }
                    table.insert(v464, v467)
                end
                table.sort(v464, function(p468, p469)
                    return p468[2] > p469[2]
                end)
                local v470 = #v464
                local v471 = {}
                for v472 = 1, math.min(3, v470) do
                    local v473 = v464[v472][1]
                    local v474 = tostring(v473):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. " " .. v464[v472][2]
                    table.insert(v471, v474)
                end
                local v475
                if v_u_458.here then
                    v475 = "here now"
                else
                    local v476 = v_u_458.l
                    if (tonumber(v476) or 0) > 0 then
                        local v477 = "seen "
                        local v478 = v_u_458.l
                        local v479 = os.time() - (tonumber(v478) or 0)
                        local v480
                        if v479 < 3600 then
                            local v481 = v479 / 60
                            local v482 = math.floor(v481)
                            v480 = math.max(1, v482) .. "m ago"
                        elseif v479 < 86400 then
                            local v483 = v479 / 3600
                            v480 = math.floor(v483) .. "h ago"
                        else
                            local v484 = v479 / 86400
                            v480 = math.floor(v484) .. "d ago"
                        end
                        v475 = v477 .. v480 or ""
                    else
                        v475 = ""
                    end
                end
                v_u_14.text(v459, table.concat(v471, ", ") .. ((v475 == "" or #v471 <= 0) and "" or "   ") .. v475, {
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["XAlign"] = nil,
                    ["Stroke"] = 1.5,
                    ["Font"] = nil,
                    ["Color"] = nil,
                    ["ZIndex"] = 5,
                    ["Size"] = UDim2.new(0.72, -14, 0.34, 0),
                    ["Position"] = UDim2.new(0, 10, 0.58, 0),
                    ["XAlign"] = Enum.TextXAlignment.Left,
                    ["Font"] = v_u_14.FontBold,
                    ["Color"] = Color3.fromRGB(196, 206, 228)
                })
                local v_u_485, v_u_486 = v_u_14.button(v459, "", v_u_14.Red, {
                    ["Name"] = "Ban",
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["ZIndex"] = 5,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Size"] = UDim2.new(0.28, -6, 1, -10),
                    ["Position"] = UDim2.new(0.72, 0, 0, 5)
                })
                local function v_u_495() -- name: paint
                    -- upvalues: (copy) v_u_461, (copy) v_u_458, (copy) v_u_486, (copy) v_u_485, (ref) v_u_14
                    local v487 = v_u_461
                    local v488 = v_u_458.n
                    if not v488 then
                        local v489 = v_u_458.u
                        v488 = "User " .. tostring(v489)
                    end
                    local v490 = tostring(v488):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")
                    local v491 = v_u_458.c or 0
                    v487.Text = v490 .. "  <font color=\"#FFD640\">" .. tostring(v491) .. (v_u_458.c == 1 and " flag" or " flags") .. "</font>" .. (v_u_458.here and "  <font color=\"#7CFF3C\">HERE</font>" or "") .. (v_u_458.b and "  <font color=\"#FF5050\">BANNED</font>" or "")
                    v_u_486.Text = v_u_458.b and "UNBAN" or "BAN"
                    local v492 = v_u_485
                    local v493 = v_u_458.b and v_u_14.Gray or v_u_14.Red
                    local v494 = v492:FindFirstChildOfClass("UIGradient")
                    if v494 then
                        v494.Color = ColorSequence.new(v493[1], v493[2])
                    end
                end
                v_u_495()
                v_u_16.onClick(v_u_485, function()
                    -- upvalues: (ref) v_u_137, (copy) v_u_485, (copy) v_u_486, (copy) v_u_458, (ref) v_u_12, (copy) v_u_495, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
                    local v496 = v_u_137[v_u_485]
                    if v496 and os.clock() - v496 <= 3 then
                        v_u_137[v_u_485] = nil
                        local v497 = v_u_458.b
                        local v498 = v497 and "Unban" or "Ban"
                        local v499 = v_u_458.u
                        local v500
                        if v_u_154 then
                            v500 = false
                        else
                            v_u_154 = true
                            local v501
                            v500, v501 = v_u_13.invoke("Admin", v498, v499, v_u_121)
                            v_u_154 = false
                            if v501 then
                                v_u_16.toast(v501, v500 and "gold" or "error", 4)
                            end
                        end
                        if v500 then
                            local v502 = v_u_458
                            local v503
                            if v497 then
                                v503 = nil
                            else
                                v503 = os.time() or nil
                            end
                            v502.b = v503
                        end
                        v_u_495()
                    else
                        local v_u_504 = os.clock()
                        v_u_137[v_u_485] = v_u_504
                        v_u_486.Text = v_u_458.b and "TAP AGAIN: UNBAN" or "TAP AGAIN: BAN"
                        v_u_12.Play("Tick")
                        task.delay(3, function()
                            -- upvalues: (ref) v_u_137, (ref) v_u_485, (copy) v_u_504, (ref) v_u_495
                            if v_u_137[v_u_485] == v_u_504 then
                                v_u_137[v_u_485] = nil
                                v_u_495()
                            end
                        end)
                    end
                end)
            end
        end
        local v_u_506 = false
        local function v_u_510() -- name: load
            -- upvalues: (ref) v_u_506, (copy) v_u_448, (ref) v_u_13, (copy) v_u_450, (ref) v_u_16, (copy) v_u_505
            if v_u_506 then
                return
            else
                v_u_506 = true
                v_u_448.Text = "LOADING..."
                local v507, v508, v509 = v_u_13.invoke("Admin", "Cheaters")
                v_u_506 = false
                if v507 == true and type(v508) == "table" then
                    v_u_505(v508, v509)
                    v_u_450.Visible = true
                    v_u_448.Text = "HIDE CHEATERS"
                else
                    v_u_448.Text = v_u_450.Visible and "HIDE CHEATERS" or "SHOW CHEATERS"
                    v_u_16.toast("Couldn\'t get the list. Try again in a moment!", "error", 3)
                end
            end
        end
        v_u_16.onClick(v447, function()
            -- upvalues: (ref) v_u_506, (copy) v_u_450, (copy) v_u_448, (copy) v_u_510
            if v_u_506 then
                return
            elseif v_u_450.Visible then
                v_u_450.Visible = false
                v_u_448.Text = "SHOW CHEATERS"
            else
                v_u_510()
            end
        end)
        v_u_16.onClick(v449, v_u_510)
        v_u_131("\240\159\147\162 ANNOUNCE (big on everyone\'s screen)")
        v_u_126 = v_u_126 + 1
        local v511 = Instance.new("Frame")
        v511.BackgroundTransparency = 1
        v511.Size = UDim2.new(1, 0, 0, 50)
        v511.Name = "Row" .. v_u_126
        v511.LayoutOrder = v_u_126
        v511.ZIndex = 3
        v511.Parent = v_u_123
        local v_u_512 = Instance.new("TextBox")
        v_u_512.Name = "MessageBox"
        v_u_512.Size = UDim2.new(0.74, -8, 1, 0)
        v_u_512.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
        v_u_512.Text = ""
        v_u_512.PlaceholderText = "Type a message for everyone..."
        v_u_512.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
        v_u_512.TextColor3 = Color3.new(1, 1, 1)
        v_u_512.FontFace = v_u_14.FontBold
        v_u_512.TextScaled = true
        v_u_512.ClearTextOnFocus = false
        v_u_512.ZIndex = 4
        v_u_14.corner(v_u_512, UDim.new(0.25, 0))
        v_u_14.stroke(v_u_512, 2, Color3.fromRGB(16, 20, 28), true)
        local v513 = Instance.new("UIPadding")
        local v514 = UDim.new(0.03, 0)
        local v515 = UDim.new(0.03, 0)
        v513.PaddingLeft = v514
        v513.PaddingRight = v515
        local v516 = UDim.new(0.2, 0)
        local v517 = UDim.new(0.2, 0)
        v513.PaddingTop = v516
        v513.PaddingBottom = v517
        v513.Parent = v_u_512
        v_u_512.Parent = v511
        local v518 = v_u_14.button(v511, "SEND \240\159\147\162", v_u_14.Green, {
            ["Name"] = "Send",
            ["Size"] = nil,
            ["Position"] = nil,
            ["ZIndex"] = 4,
            ["Size"] = UDim2.new(0.26, 0, 1, 0),
            ["Position"] = UDim2.fromScale(0.74, 0)
        })
        local function v522() -- name: sendIt
            -- upvalues: (copy) v_u_512, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
            if v_u_512.Text:match("%S") then
                local v519 = v_u_512.Text
                local v520
                if v_u_154 then
                    v520 = false
                else
                    v_u_154 = true
                    local v521
                    v520, v521 = v_u_13.invoke("Admin", "Announce", v519, v_u_121)
                    v_u_154 = false
                    if v521 then
                        v_u_16.toast(v521, v520 and "gold" or "error", 4)
                    end
                end
                if v520 then
                    v_u_512.Text = ""
                end
            end
        end
        v_u_16.onClick(v518, v522)
        v_u_512.FocusLost:Connect(function(p523)
            -- upvalues: (copy) v_u_512, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
            if p523 and v_u_512.Text:match("%S") then
                local v524 = v_u_512.Text
                local v525
                if v_u_154 then
                    v525 = false
                else
                    v_u_154 = true
                    local v526
                    v525, v526 = v_u_13.invoke("Admin", "Announce", v524, v_u_121)
                    v_u_154 = false
                    if v526 then
                        v_u_16.toast(v526, v525 and "gold" or "error", 4)
                    end
                end
                if v525 then
                    v_u_512.Text = ""
                end
            end
        end)
        v_u_131("\240\159\141\128 SERVER LUCK (" .. v_u_10.ServerLuck.Minutes .. " MIN)")
        local v527 = v_u_136(6, 46)
        for _, v528 in ipairs(v_u_108) do
            if v528 > (v_u_10.AdminLuckMax or 32) then
                continue
            end
            v153(v527, "x" .. v528, v_u_14.Gold, "Luck", v528, true)
        end
        v153(v527, "END", v_u_14.Red, "EndLuck", nil, false)
        v_u_131("\226\156\168 CASTS & BOOSTS")
        local v529 = v_u_136(2, 46)
        v153(v529, "\226\156\168 SECRET CAST FOR ALL", v_u_14.Purple, "SecretCast", nil, true)
        v153(v529, "\240\159\142\176 JACKPOT FOR ALL", v_u_14.Gold, "Jackpot", nil, true)
        for _, v530 in ipairs(v_u_10.ServerBoosts or {}) do
            v153(v529, v530.Icon .. " " .. string.upper(v530.Title) .. " " .. v530.Minutes .. "m", v_u_14.Blue, "Boost", v530.Key, true)
        end
        v_u_131("\240\159\166\150 YOUR NEXT CAST (just you)")
        local v531 = v_u_136(1, 50)
        local v532 = v_u_14.button(v531, "\240\159\166\150 INFINITE KAIJU DIVINE", v_u_14.Green, {
            ["Name"] = "KaijuDivine",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Square"] = true
        })
        v_u_16.onClick(v532, function()
            -- upvalues: (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
            if not v_u_154 then
                v_u_154 = true
                local v533, v534 = v_u_13.invoke("Admin", "KaijuDivine", nil, v_u_121)
                v_u_154 = false
                if v534 then
                    v_u_16.toast(v534, v533 and "gold" or "error", 4)
                end
            end
        end)
        v_u_131("\240\159\142\175 WHO GETS IT (tap names for just them)")
        local v_u_535 = {}
        local v_u_536 = Instance.new("ScrollingFrame")
        v_u_536.Name = "Players"
        v_u_536.BackgroundTransparency = 1
        v_u_536.BorderSizePixel = 0
        v_u_536.Size = UDim2.fromScale(1, 1)
        v_u_536.CanvasSize = UDim2.new()
        v_u_536.AutomaticCanvasSize = Enum.AutomaticSize.X
        v_u_536.ScrollingDirection = Enum.ScrollingDirection.X
        v_u_536.ScrollBarThickness = 5
        v_u_536.ScrollBarImageColor3 = Color3.fromRGB(255, 214, 64)
        v_u_536.ZIndex = 4
        v_u_126 = v_u_126 + 1
        local v537 = Instance.new("Frame")
        v537.BackgroundTransparency = 1
        v537.Size = UDim2.new(1, 0, 0, 56)
        v537.Name = "Row" .. v_u_126
        v537.LayoutOrder = v_u_126
        v537.ZIndex = 3
        v537.Parent = v_u_123
        v_u_536.Parent = v537
        local v538 = Instance.new("UIListLayout")
        v538.FillDirection = Enum.FillDirection.Horizontal
        v538.SortOrder = Enum.SortOrder.LayoutOrder
        v538.Padding = UDim.new(0, 6)
        v538.Parent = v_u_536
        local v_u_539 = {}
        local function v_u_546() -- name: paintWho
            -- upvalues: (copy) v_u_539, (copy) v_u_535, (ref) v_u_14
            for v540, v541 in pairs(v_u_539) do
                local v542
                if v_u_535[v540] == true then
                    v542 = true
                elseif v540 == 0 then
                    local v543 = next(v_u_535) ~= nil
                    v542 = not v543
                else
                    v542 = false
                end
                local v544 = v542 and v_u_14.Green or v_u_14.Gray
                local v545 = v541:FindFirstChildOfClass("UIGradient")
                if not v545 then
                    continue
                end
                v545.Color = ColorSequence.new(v544[1], v544[2])
            end
        end
        local function v_u_557() -- name: fillWho
            -- upvalues: (copy) v_u_539, (copy) v_u_535, (ref) v_u_1, (ref) v_u_14, (copy) v_u_536, (ref) v_u_16, (copy) v_u_546
            for _, v547 in pairs(v_u_539) do
                v547:Destroy()
            end
            local v548 = v_u_539
            table.clear(v548)
            for v549 in pairs(v_u_535) do
                if v_u_1:GetPlayerByUserId(v549) then
                    continue
                end
                v_u_535[v549] = nil
            end
            local v550 = {
                { 0, "\240\159\145\165 EVERYONE" }
            }
            for _, v551 in ipairs(v_u_1:GetPlayers()) do
                local v552 = { v551.UserId, v551.DisplayName }
                table.insert(v550, v552)
            end
            for v553, v_u_554 in ipairs(v550) do
                local v555 = v_u_14.button(v_u_536, v_u_554[2], v_u_14.Gray, {
                    ["Name"] = nil,
                    ["Size"] = nil,
                    ["ZIndex"] = 5,
                    ["TextStroke"] = 2,
                    ["Name"] = "P" .. v_u_554[1],
                    ["Size"] = UDim2.new(0, 150, 1, -10)
                })
                v555.LayoutOrder = v553
                v_u_539[v_u_554[1]] = v555
                v_u_16.onClick(v555, function()
                    -- upvalues: (copy) v_u_554, (ref) v_u_535, (ref) v_u_546
                    if v_u_554[1] == 0 then
                        local v556 = v_u_535
                        table.clear(v556)
                    else
                        v_u_535[v_u_554[1]] = not v_u_535[v_u_554[1]] or nil
                    end
                    v_u_546()
                end)
            end
            v_u_546()
        end
        v_u_557()
        v_u_1.PlayerAdded:Connect(v_u_557)
        v_u_1.PlayerRemoving:Connect(function()
            -- upvalues: (copy) v_u_557
            task.delay(0.2, v_u_557)
        end)
        local function v575(p558, p_u_559, p560, p_u_561) -- name: giveButton
            -- upvalues: (ref) v_u_14, (ref) v_u_16, (copy) v_u_535, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (copy) v_u_137, (ref) v_u_12
            local v_u_562, v_u_563 = v_u_14.button(p558, p_u_559, p560, {
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5
            })
            v_u_562.LayoutOrder = #p558:GetChildren()
            v_u_16.onClick(v_u_562, function()
                -- upvalues: (copy) p_u_561, (ref) v_u_535, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16, (ref) v_u_137, (copy) v_u_562, (copy) v_u_563, (ref) v_u_12, (copy) p_u_559
                local v564 = p_u_561
                local v565 = p_u_561
                if type(v565) == "function" then
                    v564 = p_u_561()
                end
                if next(v_u_535) ~= nil then
                    local v566 = {}
                    for v567 in pairs(v_u_535) do
                        table.insert(v566, v567)
                    end
                    local v568 = {
                        ["Targets"] = v566,
                        ["What"] = v564
                    }
                    if not v_u_154 then
                        v_u_154 = true
                        local v569, v570 = v_u_13.invoke("Admin", "GiveTo", v568, v_u_121)
                        v_u_154 = false
                        if v570 then
                            v_u_16.toast(v570, v569 and "gold" or "error", 4)
                        end
                    end
                else
                    if v_u_121 then
                        local v571 = v_u_137[v_u_562]
                        if not v571 or os.clock() - v571 > 3 then
                            local v_u_572 = os.clock()
                            v_u_137[v_u_562] = v_u_572
                            v_u_563.Text = "TAP AGAIN: ALL SERVERS!"
                            v_u_12.Play("Tick")
                            task.delay(3, function()
                                -- upvalues: (ref) v_u_137, (ref) v_u_562, (copy) v_u_572, (ref) v_u_563, (ref) p_u_559
                                if v_u_137[v_u_562] == v_u_572 then
                                    v_u_137[v_u_562] = nil
                                    v_u_563.Text = p_u_559
                                end
                            end)
                            return
                        end
                        v_u_137[v_u_562] = nil
                        v_u_563.Text = p_u_559
                    end
                    if not v_u_154 then
                        v_u_154 = true
                        local v573, v574 = v_u_13.invoke("Admin", "Gift", v564, v_u_121)
                        v_u_154 = false
                        if v574 then
                            v_u_16.toast(v574, v573 and "gold" or "error", 4)
                        end
                    end
                end
            end)
            return v_u_562, v_u_563
        end
        v_u_131("\240\159\142\129 GIFTS")
        local v576 = v_u_136(3, 46)
        for _, v577 in ipairs(v_u_109) do
            v575(v576, v577[2], v_u_14.Green, v577[1])
        end
        v575(v576, "\226\156\168 SECRET CAST", v_u_14.Purple, {
            ["Cast"] = "Secret"
        })
        v575(v576, "\240\159\142\176 JACKPOT CAST", v_u_14.Gold, {
            ["Cast"] = "Jackpot"
        })
        v_u_131("\240\159\170\177 BAITS (pick how many, then the bait)")
        local v578 = v_u_136(4, 40)
        local v_u_579 = 5
        local v_u_580 = {}
        for _, v_u_581 in ipairs({
            1,
            5,
            25,
            100
        }) do
            local v582 = v_u_14.button(v578, "x" .. v_u_581, v_u_581 == v_u_579 and v_u_14.Blue or v_u_14.Gray, {
                ["Name"] = nil,
                ["ZIndex"] = 4,
                ["Name"] = "Amount" .. v_u_581
            })
            v582.LayoutOrder = v_u_581
            v_u_580[v_u_581] = v582
            v_u_16.onClick(v582, function()
                -- upvalues: (ref) v_u_579, (copy) v_u_581, (copy) v_u_580, (ref) v_u_14
                v_u_579 = v_u_581
                for v583, v584 in pairs(v_u_580) do
                    local v585 = v583 == v_u_579 and v_u_14.Blue or v_u_14.Gray
                    local v586 = v584:FindFirstChildOfClass("UIGradient")
                    if not v586 then
                        continue
                    end
                    v586.Color = ColorSequence.new(v585[1], v585[2])
                end
            end)
        end
        local v587 = v_u_136(3, 46)
        for _, v_u_588 in ipairs(v_u_10.Baits) do
            if v_u_588.Infinite then
                continue
            end
            v575(v587, string.upper(v_u_588.Name), v_u_588.RobuxOnly and v_u_14.Purple or v_u_14.Green, function()
                -- upvalues: (copy) v_u_588, (ref) v_u_579
                return {
                    ["Bait"] = v_u_588.Id,
                    ["N"] = v_u_579
                }
            end)
        end
        v_u_131("\240\159\142\163 RODS")
        local v589 = v_u_136(4, 40)
        for _, v590 in ipairs(v_u_10.Rods) do
            v575(v589, string.upper((v590.Name:gsub(" Rod$", ""))), v_u_14.Blue, {
                ["Rod"] = v590.Id
            })
        end
        v_u_131("\240\159\167\176 ADMIN CHEST (one winner: stays till it\'s caught)")
        local v591 = v_u_136(2, 46)
        v153(v591, "\240\159\167\176 DROP ADMIN CHEST", v_u_14.Gold, "Chest", 1, true)
        v153(v591, "REMOVE IT", v_u_14.Red, "ChestEnd", nil, false)
        v_u_131("\240\159\140\138 LEVIATHAN (pick how many can catch it, then raise it)")
        local v592 = v_u_136(3, 46)
        local v_u_593 = {
            1,
            2,
            3,
            5,
            10,
            25,
            50
        }
        local v_u_594 = table.find(v_u_593, v_u_10.Leviathan.Catches) or 3
        local v595, v_u_596 = v_u_14.button(v592, "", v_u_14.Purple, {
            ["Name"] = "LeviathanCatches",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5
        })
        v595.LayoutOrder = 1
        v_u_596.Text = "CATCHES: " .. v_u_593[v_u_594] .. "  (tap to change)"
        v_u_16.onClick(v595, function()
            -- upvalues: (ref) v_u_594, (copy) v_u_593, (copy) v_u_596
            v_u_594 = v_u_594 % #v_u_593 + 1
            v_u_596.Text = "CATCHES: " .. v_u_593[v_u_594] .. "  (tap to change)"
        end)
        v153(v592, "\240\159\140\138 RAISE THE LEVIATHAN", v_u_14.Blue, "Leviathan", function()
            -- upvalues: (copy) v_u_593, (ref) v_u_594
            return v_u_593[v_u_594]
        end, true)
        v153(v592, "SEND IT AWAY", v_u_14.Red, "LeviathanEnd", nil, false)
        if v_u_10.AnomalyLeviathan then
            v_u_131("ANOMALY LEVIATHAN (pick how many can catch it, then raise it)")
            local v597 = v_u_136(3, 46)
            local v_u_598 = table.find(v_u_593, v_u_10.AnomalyLeviathan.Catches) or 3
            local v599, v_u_600 = v_u_14.button(v597, "", v_u_14.Purple, {
                ["Name"] = "AnomalyLeviathanCatches",
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5
            })
            v599.LayoutOrder = 1
            v_u_600.Text = "CATCHES: " .. v_u_593[v_u_598] .. "  (tap to change)"
            v_u_16.onClick(v599, function()
                -- upvalues: (ref) v_u_598, (copy) v_u_593, (copy) v_u_600
                v_u_598 = v_u_598 % #v_u_593 + 1
                v_u_600.Text = "CATCHES: " .. v_u_593[v_u_598] .. "  (tap to change)"
            end)
            v153(v597, "RAISE THE ANOMALY LEVIATHAN", v_u_14.Purple, "AnomalyLeviathan", function()
                -- upvalues: (copy) v_u_593, (ref) v_u_598
                return v_u_593[v_u_598]
            end, true)
            v153(v597, "SEND IT AWAY", v_u_14.Red, "AnomalyLeviathanEnd", nil, false)
        end
        if v_u_10.PirateLeviathan then
            v_u_131("PIRATE BONE LEVIATHAN (pick how many, then raise it)")
            local v601 = v_u_136(3, 46)
            local v_u_602 = table.find(v_u_593, v_u_10.PirateLeviathan.Catches) or 1
            local v603, v_u_604 = v_u_14.button(v601, "", v_u_14.Purple, {
                ["Name"] = "PirateLeviathanCatches",
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5
            })
            v603.LayoutOrder = 1
            v_u_604.Text = "CATCHES: " .. v_u_593[v_u_602] .. "  (tap to change)"
            v_u_16.onClick(v603, function()
                -- upvalues: (ref) v_u_602, (copy) v_u_593, (copy) v_u_604
                v_u_602 = v_u_602 % #v_u_593 + 1
                v_u_604.Text = "CATCHES: " .. v_u_593[v_u_602] .. "  (tap to change)"
            end)
            v153(v601, "RAISE THE PIRATE BONE LEVIATHAN", v_u_14.Gold, "PirateLeviathan", function()
                -- upvalues: (copy) v_u_593, (ref) v_u_602
                return v_u_593[v_u_602]
            end, true)
            v153(v601, "SEND IT AWAY", v_u_14.Red, "PirateLeviathanEnd", nil, false)
        end
        if v_u_10.InkLeviathan then
            v_u_131("INK LEVIATHAN (pick how many, then raise it)")
            local v605 = v_u_136(3, 46)
            local v_u_606 = table.find(v_u_593, v_u_10.InkLeviathan.Catches) or 1
            local v607, v_u_608 = v_u_14.button(v605, "", v_u_14.Purple, {
                ["Name"] = "InkLeviathanCatches",
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5
            })
            v607.LayoutOrder = 1
            v_u_608.Text = "CATCHES: " .. v_u_593[v_u_606] .. "  (tap to change)"
            v_u_16.onClick(v607, function()
                -- upvalues: (ref) v_u_606, (copy) v_u_593, (copy) v_u_608
                v_u_606 = v_u_606 % #v_u_593 + 1
                v_u_608.Text = "CATCHES: " .. v_u_593[v_u_606] .. "  (tap to change)"
            end)
            v153(v605, "RAISE THE INK LEVIATHAN", v_u_14.Purple, "InkLeviathan", function()
                -- upvalues: (copy) v_u_593, (ref) v_u_606
                return v_u_593[v_u_606]
            end, true)
            v153(v605, "SEND IT AWAY", v_u_14.Red, "InkLeviathanEnd", nil, false)
        end
        if v_u_10.AnomalyFinale then
            v_u_131("ANOMALY FINALE (type how many fish feed it, then start it)")
            v_u_126 = v_u_126 + 1
            local v609 = Instance.new("Frame")
            v609.BackgroundTransparency = 1
            v609.Size = UDim2.new(1, 0, 0, 50)
            v609.Name = "Row" .. v_u_126
            v609.LayoutOrder = v_u_126
            v609.ZIndex = 3
            v609.Parent = v_u_123
            local v_u_610 = Instance.new("TextBox")
            v_u_610.Name = "FinaleFish"
            v_u_610.Size = UDim2.new(0.34, -8, 1, 0)
            v_u_610.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
            v_u_610.BorderSizePixel = 0
            v_u_610.Text = ""
            v_u_610.PlaceholderText = "How many fish"
            v_u_610.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
            v_u_610.TextColor3 = Color3.new(1, 1, 1)
            v_u_610.FontFace = v_u_14.FontBold
            v_u_610.TextScaled = true
            v_u_610.ClearTextOnFocus = false
            v_u_610.ZIndex = 4
            v_u_14.stroke(v_u_610, 2, Color3.fromRGB(16, 20, 28), true).LineJoinMode = Enum.LineJoinMode.Miter
            local v611 = Instance.new("UIPadding")
            local v612 = UDim.new(0.06, 0)
            local v613 = UDim.new(0.06, 0)
            v611.PaddingLeft = v612
            v611.PaddingRight = v613
            local v614 = UDim.new(0.2, 0)
            local v615 = UDim.new(0.2, 0)
            v611.PaddingTop = v614
            v611.PaddingBottom = v615
            v611.Parent = v_u_610
            v_u_610.Parent = v609
            local v_u_616, v_u_617 = v_u_14.button(v609, "START THE ANOMALY FINALE", v_u_14.Purple, {
                ["Name"] = "FinaleStart",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Size"] = UDim2.new(0.66, 0, 1, 0),
                ["Position"] = UDim2.fromScale(0.34, 0)
            })
            v_u_16.onClick(v_u_616, function()
                -- upvalues: (copy) v_u_610, (ref) v_u_16, (ref) v_u_121, (copy) v_u_137, (copy) v_u_616, (copy) v_u_617, (ref) v_u_12, (ref) v_u_154, (ref) v_u_13
                local v618 = v_u_610.Text:gsub("%D", "")
                local v619 = tonumber(v618)
                if v619 and v619 >= 1 then
                    if v_u_121 then
                        local v620 = v_u_137[v_u_616]
                        if not v620 or os.clock() - v620 > 3 then
                            local v_u_621 = os.clock()
                            v_u_137[v_u_616] = v_u_621
                            v_u_617.Text = "TAP AGAIN: ALL SERVERS!"
                            v_u_12.Play("Tick")
                            task.delay(3, function()
                                -- upvalues: (ref) v_u_137, (ref) v_u_616, (copy) v_u_621, (ref) v_u_617
                                if v_u_137[v_u_616] == v_u_621 then
                                    v_u_137[v_u_616] = nil
                                    v_u_617.Text = "START THE ANOMALY FINALE"
                                end
                            end)
                            return
                        end
                        v_u_137[v_u_616] = nil
                        v_u_617.Text = "START THE ANOMALY FINALE"
                    end
                    if not v_u_154 then
                        v_u_154 = true
                        local v622, v623 = v_u_13.invoke("Admin", "Finale", v619, v_u_121)
                        v_u_154 = false
                        if v623 then
                            v_u_16.toast(v623, v622 and "gold" or "error", 4)
                        end
                    end
                else
                    v_u_16.toast("Type how many fish feed it first.", "error", 3)
                    return
                end
            end)
            local v624 = v_u_136(2, 46)
            for v625, v_u_626 in ipairs({
                { "BURST IT NOW", v_u_14.Gold, "FinaleBurst" },
                { "END IT (NO REWARDS)", v_u_14.Red, "FinaleEnd" }
            }) do
                local v627 = v_u_14.button(v624, v_u_626[1], v_u_626[2], {
                    ["Name"] = nil,
                    ["ZIndex"] = 4,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Name"] = v_u_626[3]
                })
                v627.LayoutOrder = v625
                v_u_16.onClick(v627, function()
                    -- upvalues: (copy) v_u_626, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
                    local v628 = v_u_626[3]
                    if not v_u_154 then
                        v_u_154 = true
                        local v629, v630 = v_u_13.invoke("Admin", v628, nil, v_u_121)
                        v_u_154 = false
                        if v630 then
                            v_u_16.toast(v630, v629 and "gold" or "error", 4)
                        end
                    end
                end)
            end
        end
        if v_u_10.GhostFinale then
            v_u_131("GHOST SHIP FINALE (type how many fish, then start it)")
            v_u_126 = v_u_126 + 1
            local v631 = Instance.new("Frame")
            v631.BackgroundTransparency = 1
            v631.Size = UDim2.new(1, 0, 0, 50)
            v631.Name = "Row" .. v_u_126
            v631.LayoutOrder = v_u_126
            v631.ZIndex = 3
            v631.Parent = v_u_123
            local v_u_632 = Instance.new("TextBox")
            v_u_632.Name = "GhostFish"
            v_u_632.Size = UDim2.new(0.34, -8, 1, 0)
            v_u_632.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
            v_u_632.BorderSizePixel = 0
            v_u_632.Text = ""
            v_u_632.PlaceholderText = "How many fish"
            v_u_632.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
            v_u_632.TextColor3 = Color3.new(1, 1, 1)
            v_u_632.FontFace = v_u_14.FontBold
            v_u_632.TextScaled = true
            v_u_632.ClearTextOnFocus = false
            v_u_632.ZIndex = 4
            v_u_14.stroke(v_u_632, 2, Color3.fromRGB(16, 20, 28), true).LineJoinMode = Enum.LineJoinMode.Miter
            local v633 = Instance.new("UIPadding")
            local v634 = UDim.new(0.06, 0)
            local v635 = UDim.new(0.06, 0)
            v633.PaddingLeft = v634
            v633.PaddingRight = v635
            local v636 = UDim.new(0.2, 0)
            local v637 = UDim.new(0.2, 0)
            v633.PaddingTop = v636
            v633.PaddingBottom = v637
            v633.Parent = v_u_632
            v_u_632.Parent = v631
            local v_u_638, v_u_639 = v_u_14.button(v631, "START THE GHOST SHIP FINALE", v_u_14.Green, {
                ["Name"] = "GhostStart",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Size"] = UDim2.new(0.66, 0, 1, 0),
                ["Position"] = UDim2.fromScale(0.34, 0)
            })
            v_u_16.onClick(v_u_638, function()
                -- upvalues: (copy) v_u_632, (ref) v_u_16, (ref) v_u_121, (copy) v_u_137, (copy) v_u_638, (copy) v_u_639, (ref) v_u_12, (ref) v_u_154, (ref) v_u_13
                local v640 = v_u_632.Text:gsub("%D", "")
                local v641 = tonumber(v640)
                if v641 and v641 >= 1 then
                    if v_u_121 then
                        local v642 = v_u_137[v_u_638]
                        if not v642 or os.clock() - v642 > 3 then
                            local v_u_643 = os.clock()
                            v_u_137[v_u_638] = v_u_643
                            v_u_639.Text = "TAP AGAIN: ALL SERVERS!"
                            v_u_12.Play("Tick")
                            task.delay(3, function()
                                -- upvalues: (ref) v_u_137, (ref) v_u_638, (copy) v_u_643, (ref) v_u_639
                                if v_u_137[v_u_638] == v_u_643 then
                                    v_u_137[v_u_638] = nil
                                    v_u_639.Text = "START THE GHOST SHIP FINALE"
                                end
                            end)
                            return
                        end
                        v_u_137[v_u_638] = nil
                        v_u_639.Text = "START THE GHOST SHIP FINALE"
                    end
                    local v644 = {
                        ["Goal"] = nil,
                        ["Kind"] = "GhostShip",
                        ["Goal"] = v641
                    }
                    if not v_u_154 then
                        v_u_154 = true
                        local v645, v646 = v_u_13.invoke("Admin", "Finale", v644, v_u_121)
                        v_u_154 = false
                        if v646 then
                            v_u_16.toast(v646, v645 and "gold" or "error", 4)
                        end
                    end
                else
                    v_u_16.toast("Type how many fish first.", "error", 3)
                    return
                end
            end)
            local v647 = v_u_136(2, 46)
            for v648, v_u_649 in ipairs({
                { "BURST IT NOW", v_u_14.Gold, "FinaleBurst" },
                { "END IT (NO REWARDS)", v_u_14.Red, "FinaleEnd" }
            }) do
                local v650 = v_u_14.button(v647, v_u_649[1], v_u_649[2], {
                    ["Name"] = nil,
                    ["ZIndex"] = 4,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Name"] = "Ghost" .. v_u_649[3]
                })
                v650.LayoutOrder = v648
                v_u_16.onClick(v650, function()
                    -- upvalues: (copy) v_u_649, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
                    local v651 = v_u_649[3]
                    if not v_u_154 then
                        v_u_154 = true
                        local v652, v653 = v_u_13.invoke("Admin", v651, nil, v_u_121)
                        v_u_154 = false
                        if v653 then
                            v_u_16.toast(v653, v652 and "gold" or "error", 4)
                        end
                    end
                end)
            end
        end
        if v_u_10.ToonFinale then
            v_u_131("TOON KAIJU FINALE (type how many fish, then start it)")
            v_u_126 = v_u_126 + 1
            local v654 = Instance.new("Frame")
            v654.BackgroundTransparency = 1
            v654.Size = UDim2.new(1, 0, 0, 50)
            v654.Name = "Row" .. v_u_126
            v654.LayoutOrder = v_u_126
            v654.ZIndex = 3
            v654.Parent = v_u_123
            local v_u_655 = Instance.new("TextBox")
            v_u_655.Name = "ToonFish"
            v_u_655.Size = UDim2.new(0.34, -8, 1, 0)
            v_u_655.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
            v_u_655.BorderSizePixel = 0
            v_u_655.Text = ""
            v_u_655.PlaceholderText = "How many fish"
            v_u_655.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
            v_u_655.TextColor3 = Color3.new(1, 1, 1)
            v_u_655.FontFace = v_u_14.FontBold
            v_u_655.TextScaled = true
            v_u_655.ClearTextOnFocus = false
            v_u_655.ZIndex = 4
            v_u_14.stroke(v_u_655, 2, Color3.fromRGB(16, 20, 28), true).LineJoinMode = Enum.LineJoinMode.Miter
            local v656 = Instance.new("UIPadding")
            local v657 = UDim.new(0.06, 0)
            local v658 = UDim.new(0.06, 0)
            v656.PaddingLeft = v657
            v656.PaddingRight = v658
            local v659 = UDim.new(0.2, 0)
            local v660 = UDim.new(0.2, 0)
            v656.PaddingTop = v659
            v656.PaddingBottom = v660
            v656.Parent = v_u_655
            v_u_655.Parent = v654
            local v_u_661, v_u_662 = v_u_14.button(v654, "START THE TOON KAIJU FINALE", v_u_14.Green, {
                ["Name"] = "ToonStart",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Square"] = true,
                ["Size"] = UDim2.new(0.66, 0, 1, 0),
                ["Position"] = UDim2.fromScale(0.34, 0)
            })
            v_u_16.onClick(v_u_661, function()
                -- upvalues: (copy) v_u_655, (ref) v_u_16, (ref) v_u_121, (copy) v_u_137, (copy) v_u_661, (copy) v_u_662, (ref) v_u_12, (ref) v_u_154, (ref) v_u_13
                local v663 = v_u_655.Text:gsub("%D", "")
                local v664 = tonumber(v663)
                if v664 and v664 >= 1 then
                    if v_u_121 then
                        local v665 = v_u_137[v_u_661]
                        if not v665 or os.clock() - v665 > 3 then
                            local v_u_666 = os.clock()
                            v_u_137[v_u_661] = v_u_666
                            v_u_662.Text = "TAP AGAIN: ALL SERVERS!"
                            v_u_12.Play("Tick")
                            task.delay(3, function()
                                -- upvalues: (ref) v_u_137, (ref) v_u_661, (copy) v_u_666, (ref) v_u_662
                                if v_u_137[v_u_661] == v_u_666 then
                                    v_u_137[v_u_661] = nil
                                    v_u_662.Text = "START THE TOON KAIJU FINALE"
                                end
                            end)
                            return
                        end
                        v_u_137[v_u_661] = nil
                        v_u_662.Text = "START THE TOON KAIJU FINALE"
                    end
                    local v667 = {
                        ["Goal"] = nil,
                        ["Kind"] = "ToonKaiju",
                        ["Goal"] = v664
                    }
                    if not v_u_154 then
                        v_u_154 = true
                        local v668, v669 = v_u_13.invoke("Admin", "Finale", v667, v_u_121)
                        v_u_154 = false
                        if v669 then
                            v_u_16.toast(v669, v668 and "gold" or "error", 4)
                        end
                    end
                else
                    v_u_16.toast("Type how many fish first.", "error", 3)
                    return
                end
            end)
            local v670 = v_u_136(2, 46)
            for v671, v_u_672 in ipairs({
                { "K.O. IT NOW (GIVES REWARDS)", v_u_14.Gold, "FinaleBurst" },
                { "END IT (NO REWARDS)", v_u_14.Red, "FinaleEnd" }
            }) do
                local v673 = v_u_14.button(v670, v_u_672[1], v_u_672[2], {
                    ["Name"] = nil,
                    ["ZIndex"] = 4,
                    ["TextStroke"] = 2.5,
                    ["Square"] = true,
                    ["Name"] = "Toon" .. v_u_672[3]
                })
                v673.LayoutOrder = v671
                v_u_16.onClick(v673, function()
                    -- upvalues: (copy) v_u_672, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
                    local v674 = v_u_672[3]
                    if not v_u_154 then
                        v_u_154 = true
                        local v675, v676 = v_u_13.invoke("Admin", v674, nil, v_u_121)
                        v_u_154 = false
                        if v676 then
                            v_u_16.toast(v676, v675 and "gold" or "error", 4)
                        end
                    end
                end)
            end
        end
        v_u_131("\240\159\140\141 COMMUNITY GOAL (type its amount, pick its reward, start)")
        v_u_126 = v_u_126 + 1
        local v677 = Instance.new("Frame")
        v677.BackgroundTransparency = 1
        v677.Size = UDim2.new(1, 0, 0, 50)
        v677.Name = "Row" .. v_u_126
        v677.LayoutOrder = v_u_126
        v677.ZIndex = 3
        v677.Parent = v_u_123
        local v_u_678 = Instance.new("TextBox")
        v_u_678.Name = "GoalNumber"
        v_u_678.Size = UDim2.new(0.3, -8, 1, 0)
        v_u_678.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
        v_u_678.Text = ""
        v_u_678.PlaceholderText = "Goal amount"
        v_u_678.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
        v_u_678.TextColor3 = Color3.new(1, 1, 1)
        v_u_678.FontFace = v_u_14.FontBold
        v_u_678.TextScaled = true
        v_u_678.ClearTextOnFocus = false
        v_u_678.ZIndex = 4
        v_u_14.corner(v_u_678, UDim.new(0.25, 0))
        v_u_14.stroke(v_u_678, 2, Color3.fromRGB(16, 20, 28), true)
        local v679 = Instance.new("UIPadding")
        local v680 = UDim.new(0.06, 0)
        local v681 = UDim.new(0.06, 0)
        v679.PaddingLeft = v680
        v679.PaddingRight = v681
        local v682 = UDim.new(0.2, 0)
        local v683 = UDim.new(0.2, 0)
        v679.PaddingTop = v682
        v679.PaddingBottom = v683
        v679.Parent = v_u_678
        v_u_678.Parent = v677
        local v_u_684 = 7
        local v685, v_u_686 = v_u_14.button(v677, "", v_u_14.Green, {
            ["Name"] = "Reward",
            ["Size"] = nil,
            ["Position"] = nil,
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5,
            ["Size"] = UDim2.new(0.7, 0, 1, 0),
            ["Position"] = UDim2.fromScale(0.3, 0)
        })
        v_u_16.onClick(v685, function()
            -- upvalues: (ref) v_u_684, (ref) v_u_109, (copy) v_u_686
            v_u_684 = v_u_684 % #v_u_109 + 1
            v_u_686.Text = "REWARD: " .. v_u_109[v_u_684][2] .. "  (tap to change)"
        end)
        v_u_686.Text = "REWARD: " .. v_u_109[v_u_684][2] .. "  (tap to change)"
        local v687 = v_u_136(2, 46)
        local v_u_688 = v_u_684
        for v689, v_u_690 in ipairs({
            { "Casts", "\240\159\142\163 START CASTS GOAL" },
            { "Likes", "\240\159\145\141 START LIKES GOAL" }
        }) do
            local v691 = v_u_14.button(v687, v_u_690[2], v_u_14.Purple, {
                ["Name"] = nil,
                ["ZIndex"] = 4,
                ["TextStroke"] = 2.5,
                ["Name"] = "Start" .. v_u_690[1]
            })
            v691.LayoutOrder = v689
            v_u_16.onClick(v691, function()
                -- upvalues: (copy) v_u_678, (ref) v_u_16, (copy) v_u_690, (ref) v_u_109, (ref) v_u_688, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121
                local v692 = v_u_678.Text:gsub("%D", "")
                local v693 = tonumber(v692)
                if not v693 or v693 < 1 then
                    v_u_16.toast("Type the amount in the box first.", "error", 3)
                    v693 = nil
                end
                if v693 then
                    local v694 = {
                        ["Kind"] = v_u_690[1],
                        ["Target"] = v693,
                        ["Reward"] = v_u_109[v_u_688][1]
                    }
                    if v_u_154 then
                        return
                    end
                    v_u_154 = true
                    local v695, v696 = v_u_13.invoke("Admin", "Goal", v694, v_u_121)
                    v_u_154 = false
                    if v696 then
                        v_u_16.toast(v696, v695 and "gold" or "error", 4)
                    end
                end
            end)
        end
        local v697 = v_u_14.button(v687, "\226\156\143\239\184\143 SET COUNT NOW", v_u_14.Blue, {
            ["Name"] = "SetLikes",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5
        })
        v697.LayoutOrder = 3
        v_u_16.onClick(v697, function()
            -- upvalues: (copy) v_u_678, (ref) v_u_16, (ref) v_u_154, (ref) v_u_13, (ref) v_u_121
            local v698 = v_u_678.Text:gsub("%D", "")
            local v699 = tonumber(v698)
            if not v699 or v699 < 1 then
                v_u_16.toast("Type the amount in the box first.", "error", 3)
                v699 = nil
            end
            if v699 then
                if v_u_154 then
                    return
                end
                v_u_154 = true
                local v700, v701 = v_u_13.invoke("Admin", "GoalSet", v699, v_u_121)
                v_u_154 = false
                if v701 then
                    v_u_16.toast(v701, v700 and "gold" or "error", 4)
                end
            end
        end)
        local v702 = v_u_14.button(v687, "\240\159\155\145 END GOAL", v_u_14.Red, {
            ["Name"] = "EndGoal",
            ["ZIndex"] = 4,
            ["TextStroke"] = 2.5
        })
        v702.LayoutOrder = 4
        v_u_16.onClick(v702, function()
            -- upvalues: (ref) v_u_154, (ref) v_u_13, (ref) v_u_121, (ref) v_u_16
            if not v_u_154 then
                v_u_154 = true
                local v703, v704 = v_u_13.invoke("Admin", "GoalEnd", nil, v_u_121)
                v_u_154 = false
                if v704 then
                    v_u_16.toast(v704, v703 and "gold" or "error", 4)
                end
            end
        end)
        v_u_131("\240\159\142\137 HYPE")
        local v705 = v_u_136(2, 46)
        v153(v705, "\226\143\179 COUNTDOWN 10s", v_u_14.Red, "Countdown", 10, false)
        v153(v705, "\240\159\142\137 PARTY 20s", v_u_14.Purple, "Party", 20, false)
        local v_u_706 = {}
        local function v719() -- name: addEventButtons
            -- upvalues: (copy) v_u_706, (copy) v_u_131, (copy) v_u_136, (ref) v_u_10, (ref) v_u_14, (ref) v_u_16, (ref) v_u_121, (ref) v_u_12, (ref) v_u_154, (ref) v_u_13
            if not next(v_u_706) and workspace:GetAttribute("EventsOn") == true then
                v_u_131("\240\159\140\169\239\184\143 EVENTS (only you can start them)")
                local v707 = v_u_136(2, 46)
                for _, v_u_708 in ipairs(v_u_10.Events) do
                    local v709 = v_u_708.Storm == "Kaiju" and v_u_14.Green or (v_u_708.Storm == "Egg" and v_u_14.Gold or v_u_708.Storm == "Shiny" and { Color3.fromRGB(130, 255, 222), Color3.fromRGB(20, 186, 146) } or (v_u_708.PanelColors or v_u_14.Blue))
                    local v710, v711 = v_u_14.button(v707, "Start " .. (v_u_708.Icon == "" and "" or (v_u_708.Icon .. " " or "")) .. v_u_708.Name, v709, {
                        ["ZIndex"] = 4
                    })
                    local v_u_712 = {
                        ["e"] = v_u_708,
                        ["label"] = v711
                    }
                    v_u_706[v_u_708.Id] = v_u_712
                    v_u_16.onClick(v710, function()
                        -- upvalues: (ref) v_u_121, (copy) v_u_712, (ref) v_u_12, (copy) v_u_708, (ref) v_u_154, (ref) v_u_13, (ref) v_u_16
                        if v_u_121 and (not v_u_712.armed or os.clock() - v_u_712.armed > 3) then
                            v_u_712.armed = os.clock()
                            v_u_12.Play("Tick")
                            return
                        else
                            v_u_712.armed = nil
                            local v713 = v_u_708
                            local v714
                            if workspace:GetAttribute("EventsOn") == true then
                                v714 = (workspace:GetAttribute(v713.Id .. "Ends") or 0) > workspace:GetServerTimeNow()
                            else
                                v714 = false
                            end
                            local v715 = v714 and "StopEvent" or "StartEvent"
                            local v716 = v_u_708.Id
                            if not v_u_154 then
                                v_u_154 = true
                                local v717, v718 = v_u_13.invoke("Admin", v715, v716, v_u_121)
                                v_u_154 = false
                                if v718 then
                                    v_u_16.toast(v718, v717 and "gold" or "error", 4)
                                end
                            end
                        end
                    end)
                end
            end
        end
        v719()
        workspace:GetAttributeChangedSignal("EventsOn"):Connect(v719)
        task.spawn(function()
            -- upvalues: (copy) v_u_110, (ref) v_u_16, (copy) v_u_220, (ref) v_u_1, (ref) v_u_121, (ref) v_u_120, (ref) v_u_107, (copy) v_u_706
            while true do
                while true do
                    if not v_u_110.Parent then
                        return
                    end
                    if v_u_16.isOpen("Admin") then
                        break
                    end
                    task.wait(0.1)
                end
                local v720 = (workspace:GetAttribute("ServerLuckEnds") or 0) - workspace:GetServerTimeNow()
                local v721 = workspace:GetAttribute("ServerLuck") or 1
                local v722
                if v720 > 0 and v721 > 1 then
                    local v723 = string.format
                    local v724 = v720 / 60
                    local v725 = math.floor(v724)
                    local v726 = v720 % 60
                    v722 = v723("<font color=\"#7CFF3C\">x%d</font> for %d:%02d", v721, v725, (math.floor(v726))) or "off"
                else
                    v722 = "off"
                end
                v_u_220.Text = string.format("Server Luck here: %s   \226\128\162   %d in this server   \226\128\162   %s", v722, #v_u_1:GetPlayers(), v_u_121 and "<font color=\"#F08CFF\">\240\159\140\141 ALL SERVERS</font>" or "<font color=\"#7FD3FF\">\240\159\143\160 THIS SERVER</font>")
                if v_u_120 then
                    v_u_120.Color = v_u_107(os.clock() * 0.4)
                end
                for _, v727 in pairs(v_u_706) do
                    if not v727.label then
                        continue
                    end
                    local v728 = (workspace:GetAttribute(v727.e.Id .. "Ends") or 0) - workspace:GetServerTimeNow()
                    if v727.armed and os.clock() - v727.armed <= 3 then
                        v727.label.Text = "TAP AGAIN: ALL SERVERS!"
                    else
                        local v729 = (v727.e.Icon == "" and "" or (v727.e.Icon .. " " or "")) .. v727.e.Name
                        local v730 = v727.label
                        local v731 = v727.e
                        local v732
                        if workspace:GetAttribute("EventsOn") == true then
                            v732 = (workspace:GetAttribute(v731.Id .. "Ends") or 0) > workspace:GetServerTimeNow()
                        else
                            v732 = false
                        end
                        local v733
                        if v732 then
                            local v734 = string.format
                            local v735 = v728 / 60
                            local v736 = math.floor(v735)
                            local v737 = v728 % 60
                            v733 = v734("Stop %s (%d:%02d)", v729, v736, (math.floor(v737)))
                            if v733 then
                                v730.Text = v733
                            else
                                v733 = "Start " .. v729
                                v730.Text = v733
                            end
                        else
                            v733 = "Start " .. v729
                            v730.Text = v733
                        end
                    end
                end
                task.wait(0.1)
            end
        end)
    end
end
local v_u_739 = {
    ["Leviathan"] = { "RoarBig", "BigSplash" },
    ["AnomalyLeviathan"] = { "RoarBig", "Screech", "BigSplash" },
    ["PirateLeviathan"] = { "Boom", "RoarBig", "BigSplash" },
    ["InkLeviathan"] = { "Boom", "RoarBig", "BigSplash" },
    ["Announce"] = { "Reveal" },
    ["Luck"] = { "LuckTier", "Sparkle" },
    ["Gift"] = { "CoinShower", "WinSmall" },
    ["Cast"] = { "Jackpot" },
    ["Boost"] = { "Upgrade", "Sparkle" }
}
local v_u_740 = Color3.fromRGB(255, 205, 60)
local v_u_741 = Color3.fromRGB(255, 244, 218)
local v_u_742 = Color3.fromRGB(46, 26, 4)
local v_u_743 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 249, 214)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 216, 77)), ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 160, 28)) })
local v_u_744 = {
    v_u_740,
    v_u_740,
    Color3.fromRGB(255, 232, 140),
    Color3.fromRGB(255, 232, 140),
    Color3.fromRGB(255, 180, 40),
    Color3.fromRGB(255, 250, 240),
    Color3.fromRGB(255, 250, 240),
    Color3.fromRGB(255, 112, 190),
    Color3.fromRGB(96, 204, 255),
    Color3.fromRGB(120, 240, 160),
    Color3.fromRGB(190, 145, 255)
}
local function v_u_746(p745) -- name: noEmoji
    return p745:gsub("[\240-\244][\128-\191][\128-\191][\128-\191]", ""):gsub("\226[\140-\159][\128-\191]", ""):gsub("\226[\172-\175][\128-\191]", ""):gsub("\239\184\143", ""):gsub("\226\128\141", ""):gsub("%s%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
end
local function v_u_752(p747, p748) -- name: fxLabel
    -- upvalues: (copy) v_u_14, (copy) v_u_742
    local v749 = Instance.new("TextLabel")
    v749.Name = p748.Name or "Words"
    v749.BackgroundTransparency = 1
    v749.AnchorPoint = p748.AnchorPoint or Vector2.new(0.5, 0)
    v749.Position = p748.Position or UDim2.fromScale(0.5, 0)
    v749.Size = p748.Size or UDim2.fromScale(1, 1)
    v749.FontFace = p748.Font or v_u_14.Font
    v749.Text = ""
    v749.RichText = true
    v749.TextColor3 = p748.Color or Color3.new(1, 1, 1)
    v749.TextWrapped = true
    v749.TextScaled = true
    v749.TextXAlignment = p748.XAlign or Enum.TextXAlignment.Center
    v749.TextYAlignment = p748.YAlign or Enum.TextYAlignment.Center
    v749.ZIndex = p748.ZIndex or 5
    local v750 = Instance.new("UITextSizeConstraint")
    v750.MaxTextSize = p748.Max or 36
    v750.MinTextSize = p748.Min or 6
    v750.Parent = v749
    if p748.Stroke then
        local v751 = Instance.new("UIStroke")
        v751.Thickness = p748.Stroke
        v751.Color = p748.StrokeColor or v_u_742
        v751.LineJoinMode = Enum.LineJoinMode.Round
        v751.Parent = v749
    end
    v749.Parent = p747
    return v749
end
local function v_u_761(p753, p754) -- name: goldLabel
    -- upvalues: (copy) v_u_752, (copy) v_u_743, (copy) v_u_7
    local v_u_755 = v_u_752(p753, p754)
    local v756 = Instance.new("UIGradient")
    v756.Rotation = 90
    v756.Color = v_u_743
    v756.Parent = v_u_755
    local v_u_757 = v_u_752(v_u_755, {
        ["Name"] = "Shine",
        ["Font"] = nil,
        ["Max"] = nil,
        ["Min"] = nil,
        ["Wrap"] = nil,
        ["XAlign"] = nil,
        ["YAlign"] = nil,
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = nil,
        ["Font"] = p754.Font,
        ["Max"] = p754.Max,
        ["Min"] = p754.Min,
        ["Wrap"] = p754.Wrap,
        ["XAlign"] = p754.XAlign,
        ["YAlign"] = p754.YAlign,
        ["AnchorPoint"] = Vector2.zero,
        ["Position"] = UDim2.new(),
        ["Size"] = UDim2.fromScale(1, 1),
        ["ZIndex"] = v_u_755.ZIndex + 1
    })
    local v_u_758 = Instance.new("UIGradient")
    v_u_758.Rotation = 18
    v_u_758.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.2),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1)
    })
    v_u_758.Offset = Vector2.new(-1, 0)
    v_u_758.Parent = v_u_757
    return v_u_755, function(p759) -- name: set
        -- upvalues: (copy) v_u_755, (copy) v_u_757
        v_u_755.Text = p759
        v_u_757.Text = p759
    end, function(p760) -- name: shine
        -- upvalues: (copy) v_u_758, (ref) v_u_7
        v_u_758.Offset = Vector2.new(-1, 0)
        v_u_7:Create(v_u_758, TweenInfo.new(p760 or 0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            ["Offset"] = Vector2.new(1, 0)
        }):Play()
    end
end
local function v_u_982() -- name: setupAdminBanners
    -- upvalues: (copy) v_u_2, (copy) v_u_19, (copy) v_u_740, (copy) v_u_744, (copy) v_u_761, (copy) v_u_752, (copy) v_u_14, (copy) v_u_741, (copy) v_u_8, (copy) v_u_16, (copy) v_u_7, (copy) v_u_12, (copy) v_u_9, (copy) v_u_746, (copy) v_u_739
    local v762 = v_u_2:WaitForChild("Remotes"):WaitForChild("AdminBanner", 30)
    if v762 then
        task.spawn(function()
            -- upvalues: (ref) v_u_2, (ref) v_u_19
            local v763 = v_u_2.Remotes:WaitForChild("MyLocale", 30)
            if v763 then
                local v764, v765 = pcall(function()
                    return game:GetService("LocalizationService").RobloxLocaleId
                end)
                if not v764 or (v765 == "" or not v765) then
                    v765 = v_u_19.LocaleId
                end
                v763:FireServer(v765)
            end
        end)
        local v_u_766 = Instance.new("ScreenGui")
        v_u_766.Name = "AdminBannerGui"
        v_u_766.DisplayOrder = 70
        v_u_766.IgnoreGuiInset = true
        v_u_766.ResetOnSpawn = false
        v_u_766.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        v_u_766.Parent = v_u_19.PlayerGui
        local v_u_767 = {}
        for _, v768 in ipairs({
            { UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.2), 90 },
            { UDim2.fromScale(0, 0.8), UDim2.fromScale(1, 0.2), -90 },
            { UDim2.fromScale(0, 0), UDim2.fromScale(0.14, 1), 0 },
            { UDim2.fromScale(0.86, 0), UDim2.fromScale(0.14, 1), 180 }
        }) do
            local v769 = Instance.new("Frame")
            v769.Name = "Edge"
            v769.BorderSizePixel = 0
            v769.BackgroundColor3 = v_u_740
            v769.BackgroundTransparency = 1
            local v770 = v768[1]
            local v771 = v768[2]
            v769.Position = v770
            v769.Size = v771
            v769.ZIndex = 1
            local v772 = Instance.new("UIGradient")
            v772.Rotation = v768[3]
            v772.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.55), NumberSequenceKeypoint.new(1, 1) })
            v772.Parent = v769
            v769.Parent = v_u_766
            table.insert(v_u_767, v769)
        end
        local v_u_773 = Instance.new("Frame")
        v_u_773.Name = "Confetti"
        v_u_773.BackgroundTransparency = 1
        v_u_773.Size = UDim2.fromScale(1, 1)
        v_u_773.ZIndex = 2
        v_u_773.Parent = v_u_766
        local v_u_774 = {}
        local function v_u_796(p775, p776, p777) -- name: cannon
            -- upvalues: (copy) v_u_766, (copy) v_u_774, (ref) v_u_744, (copy) v_u_773
            local v778 = v_u_766.AbsoluteSize
            local v779 = workspace.CurrentCamera.ViewportSize
            local v780 = v779.X / 1280
            local v781 = v779.Y / 720
            local v782 = math.min(v780, v781)
            local v783 = math.clamp(v782, 0.45, 1.3)
            local v784 = os.clock()
            local v785 = 240 - #v_u_774
            for _ = 1, math.min(p776, v785) do
                local v786 = Instance.new("Frame")
                v786.Name = "Bit"
                v786.BorderSizePixel = 0
                v786.AnchorPoint = Vector2.new(0.5, 0.5)
                v786.BackgroundColor3 = v_u_744[math.random(#v_u_744)]
                v786.ZIndex = 2
                local v787 = (7 + math.random() * 5) * v783
                local v788 = (12 + math.random() * 8) * v783
                local v789 = p775 < 0 and v778.X * 0.03 or v778.X * 0.97
                local v790 = v778.Y + 10 * v783
                local v791 = 14 + math.random() * 34
                local v792 = math.rad(v791)
                local v793 = (1150 + math.random() * 700) * v783 * (p777 or 1)
                v786.Size = UDim2.fromOffset(v787, v788)
                v786.Position = UDim2.fromOffset(v789, v790)
                v786.Parent = v_u_773
                local v794 = v_u_774
                local v795 = {
                    ["f"] = v786,
                    ["x"] = v789,
                    ["y"] = v790,
                    ["vx"] = -p775 * math.sin(v792) * v793,
                    ["vy"] = -math.cos(v792) * v793,
                    ["w"] = v787,
                    ["h"] = v788,
                    ["rot"] = math.random(0, 359),
                    ["spin"] = (math.random() * 2 - 1) * 400,
                    ["flip"] = 5 + math.random() * 7,
                    ["phase"] = math.random() * 6.3,
                    ["born"] = v784 - math.random() * 0.06,
                    ["life"] = 2.8 + math.random() * 1.2
                }
                table.insert(v794, v795)
            end
        end
        local v_u_797 = Instance.new("Frame")
        v_u_797.Name = "Banner"
        v_u_797.BackgroundTransparency = 1
        v_u_797.AnchorPoint = Vector2.new(0.5, 0)
        v_u_797.Position = UDim2.new(0.5, 0, 0, 112)
        v_u_797.Size = UDim2.fromOffset(760, 150)
        v_u_797.Visible = false
        v_u_797.ZIndex = 5
        v_u_797.Parent = v_u_766
        local v_u_798 = Instance.new("UIScale")
        v_u_798.Parent = v_u_797
        local v_u_799 = Instance.new("CanvasGroup")
        v_u_799.Name = "Words"
        v_u_799.BackgroundTransparency = 1
        v_u_799.Size = UDim2.fromScale(1, 1)
        v_u_799.GroupTransparency = 1
        v_u_799.ZIndex = 5
        v_u_799.Parent = v_u_797
        local v_u_800, v_u_801, v_u_802 = v_u_761(v_u_799, {
            ["Name"] = "Title",
            ["Max"] = 36,
            ["Min"] = 12,
            ["Stroke"] = 3,
            ["Size"] = nil,
            ["Size"] = UDim2.new(1, -20, 0, 44)
        })
        local v_u_803 = Instance.new("UIScale")
        v_u_803.Parent = v_u_800
        local v_u_804 = Instance.new("Frame")
        v_u_804.Name = "Rule"
        v_u_804.AnchorPoint = Vector2.new(0.5, 0)
        v_u_804.BorderSizePixel = 0
        v_u_804.BackgroundColor3 = Color3.new(1, 1, 1)
        v_u_804.Size = UDim2.fromOffset(0, 3)
        v_u_804.ZIndex = 5
        local v805 = Instance.new("UIGradient")
        v805.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v_u_740), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 246, 200)), ColorSequenceKeypoint.new(1, v_u_740) })
        v805.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, 0.05),
            NumberSequenceKeypoint.new(0.75, 0.05),
            NumberSequenceKeypoint.new(1, 1)
        })
        v805.Parent = v_u_804
        v_u_804.Parent = v_u_799
        local v_u_806 = v_u_752(v_u_799, {
            ["Name"] = "Line",
            ["Font"] = nil,
            ["Color"] = nil,
            ["Stroke"] = 2,
            ["Max"] = 19,
            ["Wrap"] = true,
            ["YAlign"] = nil,
            ["Size"] = nil,
            ["Font"] = v_u_14.FontBold,
            ["Color"] = v_u_741,
            ["YAlign"] = Enum.TextYAlignment.Top,
            ["Size"] = UDim2.new(1, -60, 0, 46)
        })
        local v_u_807 = Instance.new("Frame")
        v_u_807.Name = "Countdown"
        v_u_807.BackgroundTransparency = 1
        v_u_807.AnchorPoint = Vector2.new(0.5, 0)
        v_u_807.Size = UDim2.fromOffset(104, 104)
        v_u_807.Visible = false
        v_u_807.ZIndex = 5
        v_u_807.Parent = v_u_766
        local v_u_808 = Instance.new("UIScale")
        v_u_808.Parent = v_u_807
        local v_u_809 = Instance.new("Frame")
        v_u_809.Name = "Face"
        v_u_809.BackgroundTransparency = 1
        v_u_809.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_809.Position = UDim2.fromScale(0.5, 0.5)
        v_u_809.Size = UDim2.fromScale(1, 1)
        v_u_809.ZIndex = 5
        v_u_809.Parent = v_u_807
        local v_u_810 = Instance.new("UIScale")
        v_u_810.Parent = v_u_809
        local function v815(p811, p812) -- name: disc
            -- upvalues: (ref) v_u_14, (ref) v_u_740, (copy) v_u_809
            local v813 = Instance.new("Frame")
            v813.Name = p811
            v813.AnchorPoint = Vector2.new(0.5, 0.5)
            v813.Position = UDim2.fromScale(0.5, 0.5)
            v813.Size = UDim2.fromScale(0.82, 0.82)
            v813.BackgroundColor3 = Color3.fromRGB(26, 17, 6)
            v813.BackgroundTransparency = p812 and 0.28 or 1
            v813.ZIndex = 5
            v_u_14.corner(v813, UDim.new(0.5, 0))
            local v814 = Instance.new("UIStroke")
            v814.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            v814.Thickness = 3
            v814.Color = v_u_740
            v814.Parent = v813
            v813.Parent = v_u_809
            return v813, v814
        end
        v815("Plate", true)
        local v_u_816, v_u_817 = v815("Ripple", false)
        local v818, v_u_819, v_u_820 = v_u_761(v_u_809, {
            ["Name"] = "Count",
            ["Max"] = 50,
            ["Stroke"] = 3,
            ["AnchorPoint"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["ZIndex"] = 6,
            ["AnchorPoint"] = Vector2.new(0.5, 0.5),
            ["Position"] = UDim2.fromScale(0.5, 0.53),
            ["Size"] = UDim2.fromScale(0.62, 0.5)
        })
        local v_u_821 = Instance.new("UIScale")
        v_u_821.Parent = v818
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- name: fit
            -- upvalues: (copy) v_u_798, (copy) v_u_808, (copy) v_u_807
            local v822 = workspace.CurrentCamera.ViewportSize
            local v823 = v822.X / 1280
            local v824 = v822.Y / 720
            local v825 = math.min(v823, v824)
            local v826 = math.clamp(v825, 0.45, 1.15)
            v_u_798.Scale = v826
            v_u_808.Scale = v826
            v_u_807.Position = UDim2.new(0.5, 0, 0, 112 + 108 * v826)
        end)
        local v827 = workspace.CurrentCamera.ViewportSize
        local v828 = v827.X / 1280
        local v829 = v827.Y / 720
        local v830 = math.min(v828, v829)
        local v831 = math.clamp(v830, 0.45, 1.15)
        v_u_798.Scale = v831
        v_u_808.Scale = v831
        v_u_807.Position = UDim2.new(0.5, 0, 0, 112 + 108 * v831)
        local v_u_955 = -10
        local v_u_945 = 0
        local v_u_834 = 0
        local v_u_835 = 0
        local v_u_836 = -1
        v_u_8.RenderStepped:Connect(function(p837)
            -- upvalues: (ref) v_u_955, (ref) v_u_945, (ref) v_u_835, (ref) v_u_834, (ref) v_u_836, (copy) v_u_767, (copy) v_u_774, (copy) v_u_766
            local v838 = os.clock()
            local v839 = v838 - v_u_955
            local v840 = v839 >= 1.3 and 0 or v_u_945 * (v839 < 0.12 and v839 / 0.12 or (1 - (v839 - 0.12) / 1.18) ^ 1.5)
            if v838 < v_u_835 + 0.8 then
                local v841 = (v838 - v_u_834) / 0.6
                local v842 = math.clamp(v841, 0, 1)
                local v843 = (v_u_835 + 0.8 - v838) / 0.8
                local v844 = math.clamp(v843, 0, 1)
                local v845 = (v838 - v_u_834) * 3.4
                local v846 = (math.sin(v845) * 0.22 + 0.5) * math.min(v842, v844)
                v840 = math.max(v840, v846)
            end
            local v847 = math.clamp(v840, 0, 1)
            local v848 = v847 - v_u_836
            if math.abs(v848) > 0.004 then
                v_u_836 = v847
                for _, v849 in ipairs(v_u_767) do
                    v849.BackgroundTransparency = 1 - v847 * 0.65
                end
            end
            if #v_u_774 > 0 then
                local v850 = v_u_766.AbsoluteSize
                local v851 = workspace.CurrentCamera.ViewportSize
                local v852 = v851.X / 1280
                local v853 = v851.Y / 720
                local v854 = math.min(v852, v853)
                local v855 = math.clamp(v854, 0.45, 1.3)
                for v856 = #v_u_774, 1, -1 do
                    local v857 = v_u_774[v856]
                    local v858 = v838 - v857.born
                    local v859 = -(v857.vy < 0 and 3.2 or 5.2) * p837
                    local v860 = math.exp(v859)
                    v857.vy = (v857.vy + 1300 * v855 * p837) * v860
                    v857.vx = v857.vx * v860
                    local v861 = v857.x
                    local v862 = v857.vx
                    local v863 = v858 * 3.6 + v857.phase
                    v857.x = v861 + (v862 + math.sin(v863) * 38 * v855) * p837
                    v857.y = v857.y + v857.vy * p837
                    v857.rot = v857.rot + v857.spin * p837
                    local v864 = v857.f
                    v864.Position = UDim2.fromOffset(v857.x, v857.y)
                    v864.Rotation = v857.rot
                    local v865 = UDim2.fromOffset
                    local v866 = v857.w
                    local v867 = v858 * v857.flip + v857.phase
                    local v868 = math.cos(v867)
                    local v869 = math.abs(v868)
                    v864.Size = v865(v866 * math.max(0.18, v869), v857.h)
                    local v870 = (v857.life - v858) / 0.5
                    v864.BackgroundTransparency = 1 - math.clamp(v870, 0, 1)
                    if v857.life > v858 and v857.y <= v850.Y + 30 then
                        continue
                    end
                    v864:Destroy()
                    table.remove(v_u_774, v856)
                end
            end
        end)
        local v_u_871 = 0
        local v_u_872 = nil
        local function v_u_882(p873) -- name: showBanner
            -- upvalues: (ref) v_u_16, (ref) v_u_871, (ref) v_u_872, (copy) v_u_800, (copy) v_u_801, (copy) v_u_804, (copy) v_u_806, (copy) v_u_797, (copy) v_u_799, (copy) v_u_803, (ref) v_u_7, (copy) v_u_802
            local v874 = p873.title or ""
            local v875 = p873.line or ""
            local v876 = v874 .. ((v874 == "" or v875 == "") and "" or ": ") .. v875
            if v_u_16.menuUp() then
                v_u_16.toast(v876, "gold", p873.seconds or 6)
            else
                v_u_871 = v_u_871 + 1
                local v_u_877 = v_u_871
                v_u_872 = {
                    ["text"] = v876,
                    ["ends"] = os.clock() + (p873.seconds or 6)
                }
                local v878
                if p873.wrap == true and utf8.len(p873.title or "") ~= nil then
                    v878 = utf8.len(p873.title) > 34
                else
                    v878 = false
                end
                local v879 = v878 and 68 or 44
                v_u_800.Size = UDim2.new(1, -20, 0, v879)
                v_u_801(p873.title or "")
                v_u_804.Position = UDim2.new(0.5, 0, 0, v879 + 6)
                v_u_806.Position = UDim2.new(0.5, 0, 0, v879 + 17)
                v_u_806.Text = p873.line or ""
                v_u_806.Visible = (p873.line or "") ~= ""
                v_u_797.Visible = true
                v_u_799.GroupTransparency = 1
                v_u_797.Position = UDim2.new(0.5, 0, 0, 100)
                v_u_803.Scale = 1.22
                v_u_804.Size = UDim2.fromOffset(0, 3)
                v_u_7:Create(v_u_799, TweenInfo.new(0.28, Enum.EasingStyle.Quad), {
                    ["GroupTransparency"] = 0
                }):Play()
                v_u_7:Create(v_u_797, TweenInfo.new(0.45, Enum.EasingStyle.Quint), {
                    ["Position"] = UDim2.new(0.5, 0, 0, 112)
                }):Play()
                require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_803, 0.5, 1, Enum.EasingStyle.Back)
                v_u_7:Create(v_u_804, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0.1), {
                    ["Size"] = UDim2.fromOffset(340, 3)
                }):Play()
                task.delay(0.2, function()
                    -- upvalues: (ref) v_u_871, (copy) v_u_877, (ref) v_u_802
                    if v_u_871 == v_u_877 then
                        v_u_802(0.8)
                    end
                end)
                local v880 = p873.seconds or 6
                if v880 > 4 then
                    task.delay(v880 * 0.55, function()
                        -- upvalues: (ref) v_u_871, (copy) v_u_877, (ref) v_u_802
                        if v_u_871 == v_u_877 then
                            v_u_802(0.8)
                        end
                    end)
                end
                task.delay(v880, function()
                    -- upvalues: (ref) v_u_871, (copy) v_u_877, (ref) v_u_872, (ref) v_u_7, (ref) v_u_799, (ref) v_u_797
                    if v_u_871 == v_u_877 then
                        v_u_872 = nil
                        v_u_7:Create(v_u_799, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
                            ["GroupTransparency"] = 1
                        }):Play()
                        local v881 = v_u_7:Create(v_u_797, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
                            ["Position"] = UDim2.new(0.5, 0, 0, 102)
                        })
                        v881:Play()
                        v881.Completed:Wait()
                        if v_u_871 == v_u_877 then
                            v_u_797.Visible = false
                        end
                    end
                end)
            end
        end
        v_u_8.Heartbeat:Connect(function()
            -- upvalues: (ref) v_u_872, (copy) v_u_797, (ref) v_u_16, (ref) v_u_871
            local v883 = v_u_872
            if v883 and (v_u_797.Visible and v_u_16.menuUp()) then
                v_u_872 = nil
                v_u_871 = v_u_871 + 1
                v_u_797.Visible = false
                local v884 = v883.ends - os.clock()
                if v884 > 0.6 then
                    v_u_16.toast(v883.text, "gold", v884)
                end
            end
        end)
        local v_u_947 = 0
        local v_u_886 = 0
        local function v_u_896(p_u_887) -- name: party
            -- upvalues: (ref) v_u_886, (ref) v_u_955, (ref) v_u_945, (ref) v_u_835, (ref) v_u_834, (copy) v_u_796
            v_u_886 = v_u_886 + 1
            local v_u_888 = v_u_886
            v_u_955 = os.clock()
            v_u_945 = 1
            local v889 = os.clock()
            if v_u_835 < v889 then
                v_u_834 = v889
            end
            local v890 = v_u_835
            local v891 = v889 + p_u_887
            v_u_835 = math.max(v890, v891)
            v_u_796(-1, 30, 1.2)
            v_u_796(1, 30, 1.2)
            task.spawn(function()
                -- upvalues: (copy) p_u_887, (ref) v_u_886, (copy) v_u_888, (ref) v_u_796
                local v892 = os.clock()
                local v893 = 0
                while true do
                    local v894 = p_u_887
                    if os.clock() - v892 >= math.min(v894, 14) - 1 then
                        break
                    end
                    task.wait(2.8)
                    if v_u_886 ~= v_u_888 then
                        return
                    end
                    v893 = v893 + 1
                    local v_u_895 = v893 % 2 == 0 and -1 or 1
                    v_u_796(v_u_895, 18)
                    task.delay(0.25, function()
                        -- upvalues: (ref) v_u_886, (ref) v_u_888, (ref) v_u_796, (copy) v_u_895
                        if v_u_886 == v_u_888 then
                            v_u_796(-v_u_895, 18)
                        end
                    end)
                end
            end)
        end
        v762.OnClientEvent:Connect(function(p897)
            -- upvalues: (ref) v_u_19, (copy) v_u_896, (ref) v_u_12, (ref) v_u_746, (ref) v_u_16, (ref) v_u_9, (copy) v_u_882, (ref) v_u_947, (copy) v_u_807, (copy) v_u_810, (copy) v_u_819, (copy) v_u_821, (copy) v_u_816, (copy) v_u_817, (ref) v_u_7, (ref) v_u_955, (ref) v_u_945, (copy) v_u_820, (copy) v_u_796, (ref) v_u_739
            -- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
            local v934, v935, v936, v937, v938, v939, v940, v941, v942, v_u_943, v944, v946, v948, v949, v950, v951, v952, v953, v954, v956, v957, v958, v959, v960, v961, v962, v_u_963, v964, v965, v966, v967, v968, v_u_969, v970, v971, v972
            local v934, v935, v936, v937, v938, v939, v940, v941, v942, v_u_943, v944, v_u_945, v946, v_u_947, v948, v949, v950, v951, v952, v953, v954, v_u_955, v956, v957, v958, v959, v960, v961, v962, v_u_963, v964, v965, v966, v967, v968, v_u_969, v970, v971, v972
            local v973 = 6
            while true do
                if v973 == 1 then
                    if v_u_19:GetAttribute("World") ~= 2 then
                        return
                    end
                    v973 = 3
                elseif v973 == 2 then
                    if p897.Auto == true then
                        v973 = 5
                    else
                        v973 = 4
                    end
                elseif v973 == 3 then
                    if p897.Auto == true then
                        v938, v967 = pcall(function()
                            return require(script.Parent.AutoAbuse).quiet()
                        end)
                        if v938 and v967 == true then
                            return
                        end
                    end
                    if p897.Kind == "Party" and p897.Bare == true then
                        v958 = v_u_896
                        v939 = p897.Seconds
                        v949 = tonumber(v939) or 20
                        v958((math.clamp(v949, 5, 60)))
                        v_u_12.Play("WinBig")
                        v_u_12.Play("CoinShower")
                        return
                    elseif p897.Small == true then
                        v950 = v_u_746
                        v959 = p897.Title
                        v968 = v950(type(v959) == "string" and (p897.Title or "") or "")
                        v948 = p897.Text
                        v935 = type(v948) == "string" and (p897.Text or "") or ""
                        v_u_16.toast(v968 .. (v935 == "" and "" or ("  " .. v935 or "")), "gold", 3.5, "LegendCaught")
                        return
                    else
                        v936 = p897.Kind
                        v957 = p897.Title
                        v966 = type(v957) == "string" and (p897.Title or "") or ""
                        v937 = p897.Text
                        v951 = type(v937) == "string" and (p897.Text or "") or ""
                        v_u_969 = v966 .. (v951 == "" and "" or ("  " .. v951 or ""))
                        v946 = function()
                            -- upvalues: (ref) v_u_9, (copy) v_u_969
                            local v974 = v_u_9:FindFirstChild("TextChannels")
                            if v974 then
                                v974 = v974:FindFirstChild("RBXGeneral")
                            end
                            if v974 then
                                v974:DisplaySystemMessage("<font color=\"#FFD23C\">" .. v_u_969 .. "</font>")
                            end
                        end
                        pcall(v946)
                        if v936 == "Goal" then
                            return
                        elseif v936 == "Announce" then
                            v960 = v_u_746(v966)
                            v940 = v_u_882
                            v961 = {
                                ["title"] = nil,
                                ["line"] = nil,
                                ["wrap"] = true,
                                ["seconds"] = nil,
                                ["title"] = v_u_746(v951),
                                ["line"] = v960 == "" and "" or ("Announcement from " .. v960 or "")
                            }
                            v965 = p897.Seconds
                            v962 = tonumber(v965) or 8
                            v961.seconds = math.clamp(v962, 2, 12)
                            v940(v961)
                            v_u_12.Play("Reveal")
                            return
                        elseif v936 == "Countdown" then
                            v941 = p897.Seconds
                            v942 = tonumber(v941) or 10
                            v_u_943 = math.clamp(v942, 3, 30)
                            v_u_882({
                                ["title"] = v_u_746(v966),
                                ["line"] = v_u_746(v951),
                                ["seconds"] = v_u_943 + 2.5
                            })
                            v_u_947 = v_u_947 + 1
                            v_u_963 = v_u_947
                            task.spawn(function()
                                -- upvalues: (ref) v_u_807, (ref) v_u_810, (ref) v_u_819, (ref) v_u_821, (ref) v_u_816, (ref) v_u_817, (ref) v_u_7, (copy) v_u_943, (ref) v_u_947, (copy) v_u_963, (ref) v_u_12, (ref) v_u_955, (ref) v_u_945, (ref) v_u_820, (ref) v_u_796
                                v_u_807.Visible = true
                                v_u_810.Scale = 0
                                require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_810, 0.35, 1, Enum.EasingStyle.Back)
                                local function v979(p975, p976) -- name: tick
                                    -- upvalues: (ref) v_u_819, (ref) v_u_821, (ref) v_u_816, (ref) v_u_817, (ref) v_u_7
                                    v_u_819(p975)
                                    v_u_821.Scale = p976 and 0.5 or 1.4
                                    require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_821, p976 and 0.45 or 0.3, 1, Enum.EasingStyle.Back)
                                    v_u_816.Size = UDim2.fromScale(0.82, 0.82)
                                    v_u_817.Transparency = 0
                                    local v977 = p976 and 0.8 or 0.6
                                    local v978 = p976 and 1.6 or 1.25
                                    v_u_7:Create(v_u_816, TweenInfo.new(v977, Enum.EasingStyle.Quad), {
                                        ["Size"] = UDim2.fromScale(v978, v978)
                                    }):Play()
                                    v_u_7:Create(v_u_817, TweenInfo.new(v977, Enum.EasingStyle.Quad), {
                                        ["Transparency"] = 1
                                    }):Play()
                                end
                                for v980 = v_u_943, 1, -1 do
                                    if v_u_947 ~= v_u_963 then
                                        return
                                    end
                                    v979(tostring(v980), false)
                                    v_u_12.Play(v980 <= 3 and "MeterTick" or "Tick")
                                    if v980 <= 3 then
                                        v_u_955 = os.clock()
                                        v_u_945 = 0.45
                                    end
                                    task.wait(1)
                                end
                                if v_u_947 == v_u_963 then
                                    v979("GO!", true)
                                    v_u_820(0.6)
                                    v_u_955 = os.clock()
                                    v_u_945 = 1
                                    v_u_796(-1, 32, 1.2)
                                    v_u_796(1, 32, 1.2)
                                    v_u_12.Play("Boom")
                                    v_u_12.Play("WinBig")
                                    task.wait(1.7)
                                    if v_u_947 == v_u_963 then
                                        require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_810, 0.25, 0, Enum.EasingStyle.Back, Enum.EasingDirection.In)
                                        task.wait(0.25)
                                        if v_u_947 == v_u_963 then
                                            v_u_807.Visible = false
                                        end
                                    end
                                else
                                    return
                                end
                            end)
                            return
                        elseif v936 == "Party" then
                            v_u_882({
                                ["title"] = nil,
                                ["line"] = nil,
                                ["seconds"] = 7,
                                ["title"] = v_u_746(v966),
                                ["line"] = v_u_746(v951)
                            })
                            v956 = v_u_896
                            v952 = p897.Seconds
                            v970 = tonumber(v952) or 20
                            v956((math.clamp(v970, 5, 60)))
                            v_u_12.Play("WinBig")
                            v_u_12.Play("CoinShower")
                        else
                            v953 = v_u_882
                            v944 = {
                                ["title"] = v_u_746(v966),
                                ["line"] = v_u_746(v951)
                            }
                            v971 = p897.Seconds
                            v954 = tonumber(v971) or 6
                            v944.seconds = math.clamp(v954, 2, 12)
                            v953(v944)
                            for _, v981 in ipairs(v_u_739[v936] or { "Reveal" }) do
                                v_u_12.Play(v981)
                            end
                            v_u_955 = os.clock()
                            v_u_945 = 0.8
                            v_u_796(-1, 14)
                            v_u_796(1, 14)
                        end
                    end
                    break
                elseif v973 == 4 then
                    v972 = p897.Kind
                    if type(v972) == "string" and string.find(p897.Kind, "Leviathan$") ~= nil then
                        v973 = 5
                    else
                        v973 = 3
                    end
                elseif v973 == 5 then
                    v934, v964 = pcall(function()
                        return require(script.Parent.World).away()
                    end)
                    if v934 and v964 == true then
                        return
                    end
                    v973 = 3
                else
                    if type(p897) ~= "table" then
                        return
                    end
                    if p897.Kind == "LegendLeviathan" then
                        v973 = 1
                    else
                        v973 = 2
                    end
                end
            end
        end)
    end
end
local function v_u_988(p983) -- name: commas
    local v984 = p983 + 0.5
    local v985 = math.floor(v984)
    local v986 = tostring(v985)
    repeat
        local v987
        v986, v987 = v986:gsub("^(%d+)(%d%d%d)", "%1,%2")
    until v987 == 0
    return v986
end
local function v_u_1103() -- name: setupGoal
    -- upvalues: (copy) v_u_19, (copy) v_u_761, (copy) v_u_14, (copy) v_u_740, (copy) v_u_752, (copy) v_u_741, (copy) v_u_988, (copy) v_u_7, (copy) v_u_12, (copy) v_u_8, (copy) v_u_16
    local v_u_989 = Instance.new("ScreenGui")
    v_u_989.Name = "GoalGui"
    v_u_989.DisplayOrder = 11
    v_u_989.IgnoreGuiInset = true
    v_u_989.ResetOnSpawn = false
    v_u_989.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v_u_989.Enabled = false
    v_u_989.Parent = v_u_19.PlayerGui
    local v_u_990 = Instance.new("Frame")
    v_u_990.Name = "Goal"
    v_u_990.BackgroundTransparency = 1
    v_u_990.AnchorPoint = Vector2.new(1, 0)
    v_u_990.Size = UDim2.fromOffset(236, 66)
    v_u_990.Parent = v_u_989
    local v_u_991 = Instance.new("UIScale")
    v_u_991.Parent = v_u_990
    local v_u_992 = Instance.new("CanvasGroup")
    v_u_992.Name = "Card"
    v_u_992.BackgroundTransparency = 1
    v_u_992.Size = UDim2.fromScale(1, 1)
    v_u_992.GroupTransparency = 1
    v_u_992.Parent = v_u_990
    local v993, v_u_994, v_u_995 = v_u_761(v_u_992, {
        ["Name"] = "Title",
        ["Max"] = 17,
        ["Stroke"] = 2,
        ["Size"] = nil,
        ["Size"] = UDim2.new(1, -8, 0, 19)
    })
    local v_u_996 = Instance.new("UIScale")
    v_u_996.Parent = v993
    local v997 = Instance.new("Frame")
    v997.Name = "Meter"
    v997.AnchorPoint = Vector2.new(0.5, 0)
    v997.Position = UDim2.new(0.5, 0, 0, 22)
    v997.Size = UDim2.new(1, -6, 0, 21)
    v997.BackgroundColor3 = Color3.fromRGB(18, 13, 6)
    v997.BackgroundTransparency = 0.25
    v997.ZIndex = 2
    v_u_14.corner(v997, UDim.new(0.5, 0))
    v_u_14.stroke(v997, 1.6, v_u_740, true)
    v997.Parent = v_u_992
    local v_u_998 = Instance.new("Frame")
    v_u_998.Name = "Fill"
    v_u_998.BorderSizePixel = 0
    v_u_998.BackgroundColor3 = Color3.new(1, 1, 1)
    v_u_998.Size = UDim2.fromScale(0, 1)
    v_u_998.ZIndex = 3
    v_u_14.corner(v_u_998, UDim.new(0.5, 0))
    local v999 = Instance.new("UIGradient")
    v999.Rotation = 90
    v999.Color = ColorSequence.new(Color3.fromRGB(255, 238, 150), Color3.fromRGB(240, 160, 28))
    v999.Parent = v_u_998
    v_u_998.Parent = v997
    local v1000 = Instance.new("Frame")
    v1000.Name = "Glint"
    v1000.BorderSizePixel = 0
    v1000.BackgroundColor3 = Color3.new(1, 1, 1)
    v1000.Size = UDim2.fromScale(1, 1)
    v1000.ZIndex = 4
    v_u_14.corner(v1000, UDim.new(0.5, 0))
    local v_u_1001 = Instance.new("UIGradient")
    v_u_1001.Rotation = 15
    v_u_1001.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.4, 1),
        NumberSequenceKeypoint.new(0.5, 0.35),
        NumberSequenceKeypoint.new(0.6, 1),
        NumberSequenceKeypoint.new(1, 1)
    })
    v_u_1001.Offset = Vector2.new(-1, 0)
    v_u_1001.Parent = v1000
    v1000.Parent = v_u_998
    local v_u_1002 = v_u_752(v997, {
        ["Name"] = "Count",
        ["Font"] = nil,
        ["Stroke"] = 1.6,
        ["Max"] = 14,
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["ZIndex"] = 5,
        ["Font"] = v_u_14.FontBold,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.5, 0.5),
        ["Size"] = UDim2.new(1, -16, 1, -4)
    })
    local v_u_1003 = v_u_752(v_u_992, {
        ["Name"] = "Reward",
        ["Font"] = nil,
        ["Color"] = nil,
        ["Stroke"] = 1.6,
        ["Max"] = 13,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Font"] = v_u_14.FontBold,
        ["Color"] = v_u_741,
        ["Position"] = UDim2.new(0.5, 0, 0, 47),
        ["Size"] = UDim2.new(1, -8, 0, 17)
    })
    local v_u_1004 = Instance.new("NumberValue")
    local v_u_1005 = nil
    local v_u_1006 = false
    local v_u_1007 = false
    local v_u_1008 = false
    local v_u_1009 = false
    local v_u_1010 = "goal"
    local v_u_1011 = false
    local v_u_1012 = 0
    local v_u_1013 = 0
    local v_u_1014 = os.clock()
    local function v1021() -- name: drawCount
        -- upvalues: (copy) v_u_1002, (ref) v_u_988, (copy) v_u_1004
        local v1015 = workspace
        local v1016 = tonumber(v1015:GetAttribute("GoalTarget")) or 1
        local v1017 = math.max(1, v1016)
        local v1018 = v_u_1002
        local v1019 = v_u_988
        local v1020 = v_u_1004.Value
        v1018.Text = v1019((math.min(v1020, v1017))) .. " / " .. v_u_988(v1017) .. (workspace:GetAttribute("GoalKind") == "Likes" and " LIKES" or " CASTS")
    end
    v_u_1004.Changed:Connect(v1021)
    local function v_u_1031() -- name: drawWords
        -- upvalues: (copy) v_u_994, (copy) v_u_1003, (ref) v_u_1010, (copy) v_u_1002, (ref) v_u_988, (copy) v_u_1004
        local v1022 = string.upper
        local v1023 = workspace:GetAttribute("GoalReward") or "a reward"
        local v1024 = v1022((tostring(v1023)))
        if workspace:GetAttribute("GoalDone") == true then
            v_u_994("GOAL COMPLETE!")
            v_u_1003.Text = "<font color=\"#FFD23C\">EVERYONE GOT</font>  " .. v1024
        elseif v_u_1010 == "intro" then
            v_u_994("NEW COMMUNITY GOAL!")
            v_u_1003.Text = "<font color=\"#FFD23C\">EVERYONE GETS</font>  " .. v1024
        else
            v_u_994("COMMUNITY GOAL")
            v_u_1003.Text = "<font color=\"#FFD23C\">REWARD</font>  " .. v1024
        end
        local v1025 = workspace
        local v1026 = tonumber(v1025:GetAttribute("GoalTarget")) or 1
        local v1027 = math.max(1, v1026)
        local v1028 = v_u_1002
        local v1029 = v_u_988
        local v1030 = v_u_1004.Value
        v1028.Text = v1029((math.min(v1030, v1027))) .. " / " .. v_u_988(v1027) .. (workspace:GetAttribute("GoalKind") == "Likes" and " LIKES" or " CASTS")
    end
    local function v_u_1051() -- name: dockSpot
        -- upvalues: (copy) v_u_989, (ref) v_u_19
        local v1032 = workspace.CurrentCamera.ViewportSize
        local v1033 = v1032.X / 1280
        local v1034 = v1032.Y / 720
        local v1035 = math.min(v1033, v1034)
        local v1036 = math.clamp(v1035, 0.45, 1.3)
        local v1037 = v_u_989.AbsolutePosition
        local v1038 = v_u_989.AbsoluteSize.X - 14 * v1036
        local v1039 = 64
        local function v1040()
            -- upvalues: (ref) v_u_19
            return v_u_19.PlayerGui.HUD.Hud.Right.Buttons
        end
        local v1041, v1042 = pcall(v1040)
        local v1043 = v1041 and v1042 and v1042 or nil
        local v1044
        if v1043 then
            v1044 = v1043:FindFirstChild("SettingsButton")
        else
            v1044 = v1043
        end
        if v1044 and (v1044.Visible and v1044.AbsoluteSize.X > 0) then
            v1038 = v1044.AbsolutePosition.X + v1044.AbsoluteSize.X - v1037.X
            v1039 = v1044.AbsolutePosition.Y + v1044.AbsoluteSize.Y - v1037.Y + 8 * v1036
        end
        if v1043 then
            v1043 = v1043:FindFirstChild("Buttons")
        end
        local v1045 = nil
        for _, v1046 in ipairs(v1043 and v1043:GetChildren() or {}) do
            if not v1046:IsA("GuiButton") or (not v1046.Visible or v1045 and v1046.AbsolutePosition.Y >= v1045.AbsolutePosition.Y) then
                continue
            end
            v1045 = v1046
        end
        if v1045 and v1045.AbsolutePosition.Y - v1037.Y < v1039 + 72 * v1036 then
            v1038 = v1045.AbsolutePosition.X - v1037.X - 10 * v1036
        end
        local v1047 = UDim2.fromOffset
        local v1048 = v1038 + 0.5
        local v1049 = math.floor(v1048)
        local v1050 = v1039 + 0.5
        return v1047(v1049, (math.floor(v1050))), v1036
    end
    local function v_u_1054() -- name: goAway
        -- upvalues: (ref) v_u_1013, (ref) v_u_1006, (ref) v_u_1007, (ref) v_u_7, (copy) v_u_992
        v_u_1013 = v_u_1013 + 1
        local v1052 = v_u_1013
        v_u_1006 = true
        v_u_1007 = true
        local v1053 = v_u_7:Create(v_u_992, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
            ["GroupTransparency"] = 1
        })
        v1053:Play()
        v1053.Completed:Wait()
        if v_u_1013 == v1052 then
            v_u_1007 = false
        end
    end
    local function v_u_1067(p1055) -- name: begin
        -- upvalues: (ref) v_u_1013, (ref) v_u_1006, (ref) v_u_1007, (ref) v_u_1011, (copy) v_u_992, (copy) v_u_996, (ref) v_u_1010, (ref) v_u_1008, (ref) v_u_1009, (copy) v_u_990, (copy) v_u_991, (ref) v_u_7, (copy) v_u_995, (ref) v_u_12, (copy) v_u_1031, (copy) v_u_1051
        v_u_1013 = v_u_1013 + 1
        local v_u_1056 = v_u_1013
        v_u_1006 = false
        v_u_1007 = false
        v_u_1011 = false
        v_u_992.GroupTransparency = 1
        v_u_996.Scale = 1
        if p1055 then
            v_u_1010 = "intro"
            v_u_1008 = false
            v_u_1009 = true
            local v1057 = workspace.CurrentCamera.ViewportSize
            local v1058 = v1057.X / 1280
            local v1059 = v1057.Y / 720
            local v1060 = math.min(v1058, v1059)
            local v1061 = math.clamp(v1060, 0.45, 1.3)
            v_u_990.AnchorPoint = Vector2.new(0.5, 0)
            v_u_990.Position = UDim2.new(0.5, 0, 0, 112)
            v_u_991.Scale = v1061
            v_u_7:Create(v_u_992, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                ["GroupTransparency"] = 0
            }):Play()
            require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_991, 0.55, v1061 * 1.4, Enum.EasingStyle.Back)
            task.delay(0.3, function()
                -- upvalues: (ref) v_u_1013, (copy) v_u_1056, (ref) v_u_995
                if v_u_1013 == v_u_1056 then
                    v_u_995(0.8)
                end
            end)
            v_u_12.Play("Reveal")
            v_u_12.Play("Sparkle")
            task.delay(3.4, function()
                -- upvalues: (ref) v_u_1013, (copy) v_u_1056, (ref) v_u_1010, (ref) v_u_1031, (ref) v_u_1051, (ref) v_u_7, (ref) v_u_990, (ref) v_u_991, (ref) v_u_1009, (ref) v_u_1008
                if v_u_1013 == v_u_1056 then
                    v_u_1010 = "goal"
                    v_u_1031()
                    local v1062, v1063 = v_u_1051()
                    local v1064 = TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
                    v_u_7:Create(v_u_990, v1064, {
                        ["AnchorPoint"] = Vector2.new(1, 0),
                        ["Position"] = v1062
                    }):Play()
                    require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_991, v1064.Time, v1063, v1064.EasingStyle, v1064.EasingDirection)
                    task.wait(v1064.Time)
                    if v_u_1013 == v_u_1056 then
                        v_u_1009 = false
                        v_u_1008 = true
                    end
                end
            end)
        else
            v_u_1010 = "goal"
            local v1065, v1066 = v_u_1051()
            v_u_990.AnchorPoint = Vector2.new(1, 0)
            v_u_990.Position = v1065
            v_u_991.Scale = v1066
            v_u_1008 = true
            v_u_1009 = false
            v_u_7:Create(v_u_992, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                ["GroupTransparency"] = 0
            }):Play()
        end
        v_u_1031()
    end
    local function v_u_1083(p1068) -- name: update
        -- upvalues: (copy) v_u_1004, (copy) v_u_998, (ref) v_u_7, (ref) v_u_1012, (copy) v_u_1001, (copy) v_u_1002, (ref) v_u_988, (ref) v_u_1011, (copy) v_u_1031, (copy) v_u_995, (copy) v_u_996, (ref) v_u_12, (ref) v_u_1013, (copy) v_u_1054
        local v1069 = workspace
        local v1070 = tonumber(v1069:GetAttribute("GoalCount")) or 0
        local v1071 = workspace:GetAttribute("GoalDone") == true
        local v1072
        if v1071 then
            v1072 = 1
        else
            local v1073 = workspace
            local v1074 = tonumber(v1073:GetAttribute("GoalTarget")) or 1
            local v1075 = v1070 / math.max(1, v1074)
            v1072 = math.clamp(v1075, 0, 1)
        end
        if p1068 then
            v_u_1004.Value = v1070
            v_u_998.Size = UDim2.fromScale(v1072, 1)
        else
            v_u_7:Create(v_u_1004, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ["Value"] = v1070
            }):Play()
            v_u_7:Create(v_u_998, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                ["Size"] = UDim2.fromScale(v1072, 1)
            }):Play()
            if v_u_1012 < v1070 then
                v_u_1001.Offset = Vector2.new(-1, 0)
                v_u_7:Create(v_u_1001, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    ["Offset"] = Vector2.new(1, 0)
                }):Play()
            end
        end
        v_u_1012 = v1070
        local v1076 = workspace
        local v1077 = tonumber(v1076:GetAttribute("GoalTarget")) or 1
        local v1078 = math.max(1, v1077)
        local v1079 = v_u_1002
        local v1080 = v_u_988
        local v1081 = v_u_1004.Value
        v1079.Text = v1080((math.min(v1081, v1078))) .. " / " .. v_u_988(v1078) .. (workspace:GetAttribute("GoalKind") == "Likes" and " LIKES" or " CASTS")
        if v1071 and not v_u_1011 then
            v_u_1011 = true
            v_u_1031()
            if not p1068 then
                v_u_995(0.8)
                v_u_996.Scale = 1.3
                require(game:GetService("ReplicatedStorage"):WaitForChild("UIMotion")).ScaleTo(v_u_996, 0.5, 1, Enum.EasingStyle.Back)
                v_u_12.Play("LevelUp")
            end
            local v_u_1082 = v_u_1013
            task.delay(p1068 and 8 or 15, function()
                -- upvalues: (ref) v_u_1013, (copy) v_u_1082, (ref) v_u_1054
                if v_u_1013 == v_u_1082 then
                    v_u_1054()
                end
            end)
        end
    end
    local function v1089() -- name: refresh
        -- upvalues: (ref) v_u_1005, (copy) v_u_1014, (copy) v_u_1067, (copy) v_u_1083, (ref) v_u_1006, (copy) v_u_1054
        local v1084 = workspace:GetAttribute("GoalId")
        if v1084 == v_u_1005 then
            if v1084 and not v_u_1006 then
                v_u_1083(false)
            end
            return
        else
            v_u_1005 = v1084
            if v1084 then
                local v1085 = workspace
                local v1086 = tonumber(v1085:GetAttribute("GoalStart"))
                local v1087
                if v1086 then
                    v1087 = workspace:GetServerTimeNow() - v1086 < 30
                else
                    v1087 = os.clock() - v_u_1014 > 4
                end
                local v1088 = v_u_1067
                if v1087 then
                    v1087 = workspace:GetAttribute("GoalDone") ~= true
                end
                v1088(v1087)
                v_u_1083(true)
            elseif not v_u_1006 then
                task.spawn(v_u_1054)
            end
        end
    end
    local v_u_1090 = v_u_1007
    local v_u_1091 = v_u_1006
    local v_u_1092 = v_u_1005
    local v_u_1093 = v_u_1009
    local v_u_1094 = v_u_1008
    for _, v1095 in ipairs({
        "GoalId",
        "GoalKind",
        "GoalTarget",
        "GoalCount",
        "GoalReward",
        "GoalDone"
    }) do
        workspace:GetAttributeChangedSignal(v1095):Connect(v1089)
    end
    v1089()
    v_u_8.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_19, (ref) v_u_1092, (ref) v_u_1091, (ref) v_u_1090, (copy) v_u_989, (ref) v_u_16
        local v1096 = v_u_19.PlayerGui:FindFirstChild("HUD")
        local v1097 = v_u_989
        local v1098 = (v_u_1092 ~= nil and not v_u_1091 or v_u_1090) and not v_u_16.cinematic
        if v1098 then
            v1098 = v1096 == nil and true or v1096.Enabled
        end
        v1097.Enabled = v1098
    end)
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- name: redock
        -- upvalues: (ref) v_u_1094, (ref) v_u_1093, (copy) v_u_1051, (copy) v_u_990, (copy) v_u_991
        if v_u_1094 and not v_u_1093 then
            local v1099, v1100 = v_u_1051()
            v_u_990.Position = v1099
            v_u_991.Scale = v1100
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_1094, (ref) v_u_1093, (copy) v_u_1051, (copy) v_u_990, (copy) v_u_991
        while true do
            repeat
                task.wait(1)
            until v_u_1094 and not v_u_1093
            local v1101, v1102 = v_u_1051()
            v_u_990.Position = v1101
            v_u_991.Scale = v1102
        end
    end)
end
local v1104 = {
    ["Scale"] = 4.2,
    ["HeadOut"] = 62,
    ["Z"] = 31,
    ["WaterLine"] = 3.6,
    ["Turns"] = nil,
    ["Rise"] = 4,
    ["Sink"] = 3.5,
    ["Turns"] = {
        ["Neck2"] = { 0, 5 },
        ["Neck3"] = { -4, 7 },
        ["Head"] = { -8, 8 },
        ["Tail"] = { 0, 22 },
        ["Tail3"] = { 0, -44 },
        ["Tail5"] = { 0, 40 }
    }
}
local v_u_1105 = {
    {
        ["Key"] = "Leviathan",
        ["Cfg"] = nil,
        ["Look"] = nil,
        ["Sign"] = "\240\159\140\138 LEVIATHAN",
        ["SignColor"] = nil,
        ["SignEdge"] = nil,
        ["Cfg"] = v_u_10.Leviathan,
        ["Look"] = v1104,
        ["SignColor"] = Color3.fromRGB(150, 245, 250),
        ["SignEdge"] = Color3.fromRGB(8, 22, 30)
    }
}
if v_u_10.AnomalyLeviathan then
    local v1106 = {
        ["Key"] = "AnomalyLeviathan",
        ["Cfg"] = nil,
        ["Look"] = nil,
        ["Sign"] = "ANOMALY LEVIATHAN",
        ["SignColor"] = nil,
        ["SignEdge"] = nil,
        ["Rings"] = nil,
        ["Glitch"] = true,
        ["Cfg"] = v_u_10.AnomalyLeviathan,
        ["Look"] = {
            ["Scale"] = 4.8,
            ["HeadOut"] = 62,
            ["Z"] = 31,
            ["WaterLine"] = 3.6,
            ["Turns"] = nil,
            ["Rise"] = 4.5,
            ["Sink"] = 3.5,
            ["Turns"] = v1104.Turns
        },
        ["SignColor"] = Color3.fromRGB(236, 110, 255),
        ["SignEdge"] = Color3.fromRGB(12, 6, 20),
        ["Rings"] = { Color3.fromRGB(232, 150, 255), Color3.fromRGB(150, 236, 255) }
    }
    table.insert(v_u_1105, v1106)
end
if v_u_10.PirateLeviathan then
    local v1107 = {
        ["Key"] = "PirateLeviathan",
        ["Cfg"] = nil,
        ["Look"] = nil,
        ["Alt"] = nil,
        ["Sign"] = "PIRATE BONE LEVIATHAN",
        ["SignColor"] = nil,
        ["SignEdge"] = nil,
        ["Rings"] = nil,
        ["Boom"] = true,
        ["Cfg"] = v_u_10.PirateLeviathan
    }
    local v1108 = {
        ["Scale"] = 4.2,
        ["HeadOut"] = 62,
        ["Z"] = 31,
        ["WaterLine"] = 3.6,
        ["Turns"] = nil,
        ["Rise"] = 4,
        ["Sink"] = 3.5,
        ["Turns"] = {
            ["Neck2"] = { 0, 5 },
            ["Neck3"] = { -4, 7 },
            ["Head"] = { -8, 8 },
            ["Tail"] = { 0, 12 },
            ["Tail3"] = { 0, -26 },
            ["Tail5"] = { 0, 24 }
        }
    }
    v1107.Look = v1108
    local v1109 = {
        ["Scale"] = 3.8,
        ["HeadOut"] = 100,
        ["Z"] = 60,
        ["WaterLine"] = 3.6,
        ["Turns"] = nil,
        ["Rise"] = 4,
        ["Sink"] = 3.5,
        ["Turns"] = {
            ["Neck2"] = { 0, -6 },
            ["Neck3"] = { -4, -8 },
            ["Head"] = { -8, -14 },
            ["Tail"] = { 0, -10 },
            ["Tail3"] = { 0, 22 },
            ["Tail5"] = { 0, -20 }
        }
    }
    v1107.Alt = v1109
    v1107.SignColor = Color3.fromRGB(255, 210, 96)
    v1107.SignEdge = Color3.fromRGB(34, 16, 8)
    v1107.Rings = { Color3.fromRGB(255, 226, 150), Color3.fromRGB(240, 236, 222) }
    table.insert(v_u_1105, v1107)
end
if v_u_10.InkLeviathan then
    local v1110 = {
        ["Key"] = "InkLeviathan",
        ["Cfg"] = nil,
        ["Look"] = nil,
        ["Alt"] = nil,
        ["Sign"] = "INK LEVIATHAN",
        ["SignColor"] = nil,
        ["SignEdge"] = nil,
        ["Rings"] = nil,
        ["Boom"] = true,
        ["Cfg"] = v_u_10.InkLeviathan
    }
    local v1111 = {
        ["Scale"] = 4.2,
        ["HeadOut"] = 62,
        ["Z"] = 31,
        ["WaterLine"] = 3.6,
        ["Turns"] = nil,
        ["Rise"] = 4,
        ["Sink"] = 3.5,
        ["Turns"] = {
            ["Neck2"] = { 0, 5 },
            ["Neck3"] = { -4, 7 },
            ["Head"] = { -8, 8 },
            ["Tail"] = { 0, 12 },
            ["Tail3"] = { 0, -26 },
            ["Tail5"] = { 0, 24 }
        }
    }
    v1110.Look = v1111
    local v1112 = {
        ["Scale"] = 3.8,
        ["HeadOut"] = 160,
        ["Z"] = 16,
        ["WaterLine"] = 3.6,
        ["Turns"] = nil,
        ["Rise"] = 4,
        ["Sink"] = 3.5,
        ["Turns"] = {
            ["Neck2"] = { 0, 6 },
            ["Neck3"] = { -4, 8 },
            ["Head"] = { -8, 14 },
            ["Tail"] = { 0, 10 },
            ["Tail3"] = { 0, -22 },
            ["Tail5"] = { 0, 20 }
        }
    }
    v1110.Alt = v1112
    v1110.SignColor = Color3.fromRGB(205, 160, 255)
    v1110.SignEdge = Color3.fromRGB(20, 10, 40)
    v1110.Rings = { Color3.fromRGB(222, 196, 255), Color3.fromRGB(255, 255, 255) }
    table.insert(v_u_1105, v1110)
end
if v_u_10.LegendLeviathan then
    local v1113 = {
        ["Key"] = "LegendLeviathan",
        ["Cfg"] = nil,
        ["Look"] = nil,
        ["Two"] = true,
        ["Sign"] = "LEGEND LEVIATHAN",
        ["SignColor"] = nil,
        ["SignEdge"] = nil,
        ["Rings"] = nil,
        ["Cfg"] = v_u_10.LegendLeviathan,
        ["Look"] = v1104,
        ["SignColor"] = Color3.fromRGB(242, 242, 238),
        ["SignEdge"] = Color3.fromRGB(10, 10, 12),
        ["Rings"] = { Color3.fromRGB(245, 245, 245), Color3.fromRGB(160, 160, 166) }
    }
    table.insert(v_u_1105, v1113)
end
local function v_u_1264(p_u_1114) -- name: setupLeviathan
    -- upvalues: (copy) v_u_1105, (copy) v_u_2, (copy) v_u_10, (copy) v_u_19, (copy) v_u_12, (copy) v_u_8
    local v_u_1115 = require(script.Parent.Motion)
    local v_u_1116 = require(script.Parent.Effects)
    local v_u_1117 = p_u_1114.Look
    local v_u_1118 = p_u_1114.Key
    local v_u_1119 = nil
    local v_u_1120 = nil
    local v_u_1121 = nil
    local v_u_1122 = nil
    local v_u_1123 = nil
    local v_u_1124 = nil
    local v_u_1125 = nil
    local v_u_1126 = nil
    local v_u_1127 = nil
    local v_u_1128 = 0
    local v_u_1129 = -1
    local v_u_1130 = 0
    local v_u_1131 = nil
    local v_u_1132 = nil
    local v_u_1133 = {}
    local v_u_1134 = 0
    local v_u_1135 = require(script.Parent.LeviathanChase)
    local v_u_1136 = 0
    local v_u_1137 = false
    local v_u_1138 = nil
    local v_u_1139 = nil
    local v_u_1140
    if p_u_1114.Glitch then
        v_u_1140 = v_u_1135.newGlitch() or nil
    else
        v_u_1140 = nil
    end
    local v_u_1141 = false
    local function v_u_1145() -- name: lookNow
        -- upvalues: (copy) p_u_1114, (ref) v_u_1105
        if p_u_1114.Alt then
            local v1142 = table.find(v_u_1105, p_u_1114) or 0
            for v1143, v1144 in ipairs(v_u_1105) do
                if v1144 == p_u_1114 or v1144.Alt and v1143 >= v1142 or (v1144.Two == true ~= (p_u_1114.Two == true) or workspace:GetAttribute(v1144.Key) ~= true) then
                    continue
                end
                return p_u_1114.Alt
            end
        end
        return p_u_1114.Look
    end
    local function v_u_1146() -- name: clear
        -- upvalues: (ref) v_u_1119, (ref) v_u_1125, (ref) v_u_1120, (ref) v_u_1124, (ref) v_u_1138, (ref) v_u_1139, (ref) v_u_1131, (ref) v_u_1132, (ref) v_u_1133
        if v_u_1119 then
            v_u_1119:Destroy()
        end
        if v_u_1125 then
            v_u_1125:Destroy()
        end
        v_u_1119 = nil
        v_u_1120 = nil
        v_u_1124 = nil
        v_u_1125 = nil
        v_u_1138 = nil
        v_u_1139 = nil
        v_u_1131 = nil
        v_u_1132 = nil
        v_u_1133 = {}
    end
    local function v_u_1187(p1147) -- name: build
        -- upvalues: (copy) v_u_1146, (ref) v_u_1117, (copy) v_u_1145, (ref) v_u_2, (copy) p_u_1114, (copy) v_u_1118, (ref) v_u_10, (ref) v_u_1121, (ref) v_u_1122, (ref) v_u_1123, (ref) v_u_1120, (copy) v_u_1115, (ref) v_u_1124, (ref) v_u_1133, (ref) v_u_1119, (ref) v_u_1128, (ref) v_u_1129, (ref) v_u_1125, (ref) v_u_1126, (ref) v_u_1127, (ref) v_u_19, (ref) v_u_1138, (ref) v_u_1139
        v_u_1146()
        v_u_1117 = v_u_1145()
        local v1148 = v_u_2:FindFirstChild("CreatureMeshes")
        local v1149 = not (v1148 and v1148:FindFirstChild(p_u_1114.Cfg.Beast)) and v_u_2:FindFirstChild("Creatures")
        if v1149 then
            v1149 = v_u_2.Creatures:FindFirstChild(p_u_1114.Cfg.Beast)
        end
        if not v1149 then
            return
        end
        local v1150 = v_u_1117.Scale
        local v1151, v1152 = v1149:GetBoundingBox()
        local v1153 = -(v1151.Position.Z - v1152.Z / 2)
        local v1154 = v1149:Clone()
        v1154.Name = v_u_1118 .. "Lane"
        v1154:ScaleTo(v1150)
        for _, v1155 in ipairs(v1154:GetDescendants()) do
            if not (v1155:IsA("Motor6D") and v_u_1117.Turns[v1155.Name]) then
                continue
            end
            local v1156 = v_u_1117.Turns[v1155.Name]
            local v1157 = v1155.C0
            local v1158 = CFrame.Angles
            local v1159 = v1156[1]
            local v1160 = math.rad(v1159)
            local v1161 = v1156[2]
            v1155.C0 = v1157 * v1158(v1160, math.rad(v1161), 0)
        end
        local v1162 = p_u_1114.Two and (v_u_10.Legend and v_u_10.Legend.LedgeX) or (v_u_10.Legend and v_u_10.Legend.MainLedgeX or v_u_10.LedgeX)
        local v1163 = v1162 + v_u_1117.HeadOut + v1153 * v1150
        v_u_1121 = CFrame.new(v1163, v_u_10.WaterY - v_u_1117.WaterLine * v1150, v_u_1117.Z) * CFrame.Angles(0, 1.5707963267948966, 0)
        v_u_1122 = (v1152.Y - v_u_1117.WaterLine + 4) * v1150
        local v1164 = v1152.Z * v1150
        v_u_1123 = {
            ["x0"] = v1162 + v_u_1117.HeadOut - 20,
            ["x1"] = v1162 + v_u_1117.HeadOut + v1164 + 20,
            ["y0"] = v_u_10.WaterY - 20,
            ["y1"] = v_u_10.WaterY + (v1152.Y - v_u_1117.WaterLine) * v1150 + 20,
            ["z0"] = v_u_10.LaneZ0 - 12,
            ["z1"] = v_u_10.LaneZ1 + 12
        }
        local v1165
        if p1147 then
            local v1166 = v_u_1122
            v1165 = v_u_1121 - Vector3.new(0, v1166, 0)
            if not v1165 then
                v1165 = v_u_1121
            end
        else
            v1165 = v_u_1121
        end
        v1154:PivotTo(v1165)
        v_u_1120 = v_u_1115.rig(v1154)
        v_u_1124 = {}
        for _, v1167 in ipairs(v1154:GetDescendants()) do
            if not v1167:IsA("BasePart") or v1167.Transparency >= 1 then
                continue
            end
            local v1168 = v_u_1124
            table.insert(v1168, v1167)
        end
        for _, v1169 in ipairs(v1154:GetDescendants()) do
            if not v1169:IsA("Motor6D") or (not v1169.Part1 or v1169.Name ~= "Torso" and (v1169.Name ~= "Tail2" and (v1169.Name ~= "Tail4" and v1169.Name ~= "Tail6"))) then
                continue
            end
            local v1170 = v_u_1133
            local v1171 = v1169.Part1
            table.insert(v1170, v1171)
        end
        v1154.Parent = workspace
        v_u_1119 = v1154
        v_u_1128 = 0
        v_u_1129 = -1
        local v1172 = nil
        for _, v1173 in ipairs(v1154:GetDescendants()) do
            if not v1173:IsA("Motor6D") or v1173.Name ~= "Head" then
                continue
            end
            v1172 = v1173.Part1
        end
        if v1172 then
            v_u_1125 = Instance.new("BillboardGui")
            v_u_1125.Name = v_u_1118 .. "Sign"
            v_u_1125.Adornee = v1172
            v_u_1125.Size = UDim2.fromScale(70, 17)
            local v1174 = v_u_1125
            local v1175 = 11 * v1150
            v1174.StudsOffsetWorldSpace = Vector3.new(0, v1175, 0)
            v_u_1125.MaxDistance = 4000
            v_u_1125.LightInfluence = 0
            v_u_1125.ResetOnSpawn = false
            local function v1180(p1176, p1177, p1178) -- name: label
                -- upvalues: (ref) p_u_1114, (ref) v_u_1125
                local v1179 = Instance.new("TextLabel")
                v1179.BackgroundTransparency = 1
                v1179.Position = UDim2.fromScale(0, p1176)
                v1179.Size = UDim2.fromScale(1, p1177)
                v1179.Font = Enum.Font.GothamBlack
                v1179.TextScaled = true
                v1179.TextColor3 = p1178
                v1179.TextStrokeTransparency = 0
                v1179.TextStrokeColor3 = p_u_1114.SignEdge
                v1179.Parent = v_u_1125
                return v1179
            end
            v_u_1126 = v1180(0, 0.58, p_u_1114.SignColor)
            v_u_1126.Text = p_u_1114.Sign
            v_u_1127 = v1180(0.6, 0.4, Color3.new(1, 1, 1))
            v_u_1125.Parent = v_u_19:WaitForChild("PlayerGui")
        end
        if p_u_1114.Glitch and v1172 then
            v_u_1138 = v1172
            v_u_1139 = {}
            local v1181 = { Color3.fromRGB(224, 72, 255), Color3.fromRGB(72, 226, 255), Color3.fromRGB(12, 8, 18) }
            for v1182 = 1, 6 do
                local v1183 = Instance.new("Part")
                v1183.Name = "Pixel"
                v1183.Anchored = true
                v1183.CanCollide = false
                v1183.CanQuery = false
                v1183.CanTouch = false
                v1183.CastShadow = false
                v1183.Color = v1181[(v1182 - 1) % #v1181 + 1]
                for _, v1184 in ipairs({
                    "TopSurface",
                    "BottomSurface",
                    "LeftSurface",
                    "RightSurface",
                    "FrontSurface",
                    "BackSurface"
                }) do
                    v1183[v1184] = Enum.SurfaceType.Studs
                end
                v1183.Size = Vector3.new(1, 1, 1) * (v1182 % 2 == 0 and 1.1 or 0.8) * v1150
                v1183.CFrame = v1172.CFrame
                v1183.Parent = v1154
                local v1185 = v_u_1139
                table.insert(v1185, v1183)
                local v1186 = v_u_1124
                table.insert(v1186, v1183)
            end
        end
    end
    local function v1190() -- name: sync
        -- upvalues: (copy) v_u_1118, (ref) v_u_1119, (ref) v_u_1131, (ref) v_u_1117, (copy) v_u_1187, (ref) v_u_1130, (copy) p_u_1114, (ref) v_u_19, (ref) v_u_12, (ref) v_u_1132
        local v1188 = workspace:GetAttribute(v_u_1118) == true
        if v1188 and (not v_u_1119 or v_u_1131) then
            local v1189 = workspace:GetServerTimeNow() - (workspace:GetAttribute(v_u_1118 .. "Rose") or workspace:GetServerTimeNow()) < v_u_1117.Rise + 1
            v_u_1187(v1189)
            v_u_1130 = os.clock()
            if not v1189 then
                v_u_1130 = v_u_1130 - v_u_1117.Rise
                return
            end
            if not p_u_1114.Two or v_u_19:GetAttribute("World") == 2 then
                v_u_12.Play("Rumble", {
                    ["volume"] = 1.2
                })
                task.delay(0.9, function()
                    -- upvalues: (ref) v_u_1119, (ref) v_u_12, (ref) p_u_1114
                    if v_u_1119 then
                        v_u_12.Play("BigSplash")
                        v_u_12.Play("RoarBig", {
                            ["pitch"] = p_u_1114.Glitch and 0.55 or 0.7
                        })
                        if p_u_1114.Glitch then
                            v_u_12.Play("Screech", {
                                ["pitch"] = 0.6,
                                ["volume"] = 0.8
                            })
                        end
                        if p_u_1114.Boom then
                            v_u_12.Play("Boom", {
                                ["volume"] = 0.8
                            })
                        end
                    end
                end)
                return
            end
        elseif not v1188 and (v_u_1119 and not v_u_1131) then
            v_u_1131 = os.clock()
            v_u_1132 = v_u_1119:GetPivot()
            if not p_u_1114.Two or v_u_19:GetAttribute("World") == 2 then
                v_u_12.Play("Plunge")
                v_u_12.Play("BigSplash")
            end
        end
    end
    workspace:GetAttributeChangedSignal(v_u_1118):Connect(v1190)
    v1190()
    if p_u_1114.Alt then
        local function v1191() -- name: moveAside
            -- upvalues: (ref) v_u_1119, (ref) v_u_1131, (ref) v_u_1117, (copy) v_u_1145, (ref) v_u_1132, (ref) v_u_1141, (ref) v_u_12
            if v_u_1119 and (not v_u_1131 and v_u_1117 ~= v_u_1145()) then
                v_u_1131 = os.clock()
                v_u_1132 = v_u_1119:GetPivot()
                v_u_1141 = true
                v_u_12.Play("Plunge")
            end
        end
        local v1192 = table.find(v_u_1105, p_u_1114) or 0
        for v1193, v1194 in ipairs(v_u_1105) do
            if v1194 == p_u_1114 or v1194.Alt and v1193 >= v1192 or v1194.Two == true ~= (p_u_1114.Two == true) then
                continue
            end
            workspace:GetAttributeChangedSignal(v1194.Key):Connect(v1191)
        end
    end
    v_u_8.RenderStepped:Connect(function(p1195)
        -- upvalues: (ref) v_u_1119, (ref) v_u_1120, (ref) v_u_1130, (ref) v_u_1131, (ref) v_u_1117, (ref) v_u_1132, (ref) v_u_1122, (copy) v_u_1146, (ref) v_u_1141, (copy) v_u_1118, (copy) v_u_1187, (ref) v_u_12, (ref) v_u_1121, (copy) v_u_1135, (ref) v_u_1137, (ref) v_u_1136, (copy) v_u_1140, (ref) v_u_1128, (ref) v_u_1124, (copy) v_u_1115, (ref) v_u_1139, (ref) v_u_1138, (ref) v_u_1134, (ref) v_u_1133, (ref) v_u_10, (copy) v_u_1116, (copy) p_u_1114, (ref) v_u_1123, (ref) v_u_19, (ref) v_u_1129, (ref) v_u_1125, (ref) v_u_1127
        if v_u_1119 and v_u_1120 then
            local v1196 = os.clock()
            local v1197 = v1196 - v_u_1130
            local v1198 = CFrame.new
            local v1199 = v1197 * 0.55
            local v1200 = v1198(0, math.sin(v1199) * 1.4, 0)
            local v1201 = CFrame.Angles
            local v1202 = v1197 * 0.23
            local v1203 = math.sin(v1202) * 0.025
            local v1204 = v1197 * 0.4
            local v1205 = v1200 * v1201(0, v1203, math.sin(v1204) * 0.012)
            local v1206
            if v_u_1131 then
                local v1207 = (v1196 - v_u_1131) / v_u_1117.Sink
                local v1208 = math.clamp(v1207, 0, 1)
                local v1209 = v_u_1132
                local v1210 = v_u_1122 * v1208 * v1208
                v1206 = v1209 - Vector3.new(0, v1210, 0)
                if v1208 >= 1 then
                    v_u_1146()
                    if v_u_1141 then
                        v_u_1141 = false
                        if workspace:GetAttribute(v_u_1118) == true then
                            v_u_1187(true)
                            v_u_1130 = os.clock()
                            v_u_12.Play("BigSplash")
                            v_u_12.Play("RoarBig", {
                                ["pitch"] = 0.7
                            })
                        end
                    end
                    return
                end
            else
                local v1211 = v1197 / v_u_1117.Rise
                local v1212 = v_u_1121
                local v1213 = v_u_1122 * (1 - (1 - (1 - math.clamp(v1211, 0, 1)) ^ 3))
                v1206 = (v1212 - Vector3.new(0, v1213, 0)) * v1205
            end
            local v1214 = v_u_1135.isChasing(v_u_1118)
            if v1214 ~= v_u_1137 then
                v_u_1137 = v1214
                if v1214 and not v_u_1131 then
                    v_u_12.Play("Plunge")
                    v_u_12.Play("BigSplash", {
                        ["volume"] = 0.8
                    })
                end
            end
            local v1215 = v_u_1136 + (v1214 and p1195 / 1.2 or -p1195 / v_u_1117.Rise)
            v_u_1136 = math.clamp(v1215, 0, 1)
            if v_u_1136 > 0 then
                local v1216 = v_u_1122 * v_u_1136 * v_u_1136 * (3 - v_u_1136 * 2)
                v1206 = v1206 - Vector3.new(0, v1216, 0)
            end
            if v_u_1140 and (not v_u_1131 and v_u_1136 < 1) then
                local v1217, v1218 = v_u_1135.glitchStep(v_u_1140, v1196, v_u_1117.Scale)
                v1206 = v1206 * v1217
                if v1218 and (v_u_1128 < 0.5 and #v_u_1124 > 0) then
                    v_u_1135.pixels(v_u_1124[math.random(#v_u_1124)].Position, 3, 0.9 * v_u_1117.Scale, 2 * v_u_1117.Scale)
                end
            end
            v_u_1120.root.CFrame = v1206
            v_u_1115.pose(v_u_1120, v1196, 0.2)
            if v_u_1139 and v_u_1138 then
                local v1219 = v_u_1138.Position
                local v1220 = 7.5 * v_u_1117.Scale
                local v1221 = v1219 + Vector3.new(0, v1220, 0)
                for v1222, v1223 in ipairs(v_u_1139) do
                    local v1224 = v1197 * 0.7 + v1222 * (6.283185307179586 / #v_u_1139)
                    local v1225 = 4 * v_u_1117.Scale
                    local v1226 = CFrame.new
                    local v1227 = math.cos(v1224) * v1225
                    local v1228 = v1197 * 1.3 + v1222
                    local v1229 = math.sin(v1228) * 0.6 * v_u_1117.Scale
                    local v1230 = math.sin(v1224) * v1225
                    v1223.CFrame = v1226(v1221 + Vector3.new(v1227, v1229, v1230)) * CFrame.Angles(v1197 * 0.9 + v1222, v1197 * 0.6 + v1222, 0)
                end
            end
            if v_u_1134 <= v1196 and (#v_u_1133 > 0 and v_u_1136 < 1) then
                local v1231 = v_u_1131 or (v1197 < v_u_1117.Rise and true or v_u_1136 > 0)
                v_u_1134 = v1196 + (v1231 and 0.12 or 0.7)
                local v1232 = v_u_1133[math.random(#v_u_1133)]
                local v1233 = v1232.Position.X
                local v1234 = v_u_10.WaterY + 0.1
                local v1235 = v1232.Position.Z
                local v1236 = Vector3.new(v1233, v1234, v1235)
                v_u_1116.ripple(v1236, (v1231 and 24 or 16) + math.random() * 10, v1231 and 1.6 or 2.4, p_u_1114.Rings and p_u_1114.Rings[math.random(#p_u_1114.Rings)] or nil)
                if v1231 and math.random() < 0.35 then
                    v_u_1116.splash(v1236, 3.5)
                end
            end
            local v1237 = workspace.CurrentCamera.CFrame.Position
            local v1238
            if v1237.X > v_u_1123.x0 and (v1237.X < v_u_1123.x1 and (v1237.Y > v_u_1123.y0 and (v1237.Y < v_u_1123.y1 and v1237.Z > v_u_1123.z0))) then
                v1238 = v1237.Z < v_u_1123.z1
            else
                v1238 = false
            end
            local v1239 = v_u_19:GetAttribute(v_u_1118 .. "Catch") == true and 1 or (v1238 and 0.8 or 0)
            local v1240 = v_u_1128
            local v1241 = v1239 - v_u_1128
            local v1242 = p1195 * 7
            v_u_1128 = v1240 + v1241 * math.min(1, v1242)
            local v1243 = v_u_1128 - v1239
            if math.abs(v1243) < 0.01 then
                v_u_1128 = v1239
            end
            local v1244 = v_u_1128 - v_u_1129
            if math.abs(v1244) > 0.01 then
                v_u_1129 = v_u_1128
                for _, v1245 in ipairs(v_u_1124) do
                    v1245.LocalTransparencyModifier = v_u_1128
                end
            end
            if v_u_1125 then
                local v1246 = v_u_1125
                local v1247 = not v_u_1131
                if v1247 then
                    if v1239 < 1 then
                        v1247 = v_u_1136 < 0.3
                    else
                        v1247 = false
                    end
                end
                v1246.Enabled = v1247
                local v1248 = workspace:GetAttribute(v_u_1118 .. "Left") or 0
                local v1249 = workspace:GetAttribute(v_u_1118 .. "Total") or 0
                local v1250 = (workspace:GetAttribute(v_u_1118 .. "Ends") or 0) - workspace:GetServerTimeNow()
                local v1251 = math.max(0, v1250)
                local v1252 = workspace:GetAttribute(v_u_1118 .. "By")
                if type(v1252) == "string" and v1252 ~= "" then
                    local v1253 = v_u_1127
                    local v1254 = string.format
                    local v1255 = string.upper(v1252)
                    local v1256 = v1251 / 60
                    local v1257 = math.floor(v1256)
                    local v1258 = v1251 % 60
                    v1253.Text = v1254("RAISED BY %s  \226\128\162  %d:%02d", v1255, v1257, (math.floor(v1258)))
                    return
                end
                local v1259 = v_u_1127
                local v1260 = string.format
                local v1261 = v1251 / 60
                local v1262 = math.floor(v1261)
                local v1263 = v1251 % 60
                v1259.Text = v1260("%d OF %d CAN STILL CATCH IT  \226\128\162  %d:%02d", v1248, v1249, v1262, (math.floor(v1263)))
            end
        end
    end)
end
local v_u_1265 = nil
local v_u_1266 = false
local function v_u_1273(p1267) -- name: checkGroupPop
    -- upvalues: (copy) v_u_10, (ref) v_u_1265, (ref) v_u_1266
    local v1268 = 0
    for v1269, v1271 in pairs(p1267.OwnedRods or {}) do
        if v1271 then
            local v1271 = v_u_10.RodById[v1269]
        end
        if not v1271 or v1271.Exclusive then
            continue
        end
        v1268 = v1268 + 1
    end
    if v_u_1265 and (v_u_1265 < v1268 and (v1268 // 5 > v_u_1265 // 5 and (v_u_10.GroupId ~= 0 and not p1267.GroupClaimed))) then
        local v1272 = p1267.GroupPops
        if (tonumber(v1272) or 0) == 0 then
            v_u_1266 = true
        end
    end
    v_u_1265 = v1268
end
local function v_u_1277() -- name: groupPopLoop
    -- upvalues: (copy) v_u_19, (copy) v_u_16, (ref) v_u_1266, (ref) v_u_21, (copy) v_u_13
    while true do
        repeat
            task.wait(1)
            local v1274 = v_u_19.Character
            local v1275 = v_u_16.Current ~= nil or v_u_16.cinematic or (v_u_19:GetAttribute("Tutorial") ~= 0 or v1274 and v1274:GetAttribute("Casting") or (v_u_16.autoFishing() or require(script.Parent.World).away()))
        until (v_u_1266 or v_u_19:GetAttribute("GroupPopDue") == true) and not v1275
        v_u_1266 = false
        if not v_u_21 or v_u_21.GroupClaimed then
            continue
        end
        local v1276 = v_u_21.GroupPops
        if (tonumber(v1276) or 0) >= 2 then
            continue
        end
        task.spawn(v_u_13.invoke, "Claim", "GroupPop")
        v_u_16.open("Group")
    end
end
local v_u_1278 = false
local v_u_1279 = nil
local function v_u_1293() -- name: setupOffline
    -- upvalues: (copy) v_u_16, (ref) v_u_1279, (copy) v_u_13, (copy) v_u_12, (copy) v_u_11, (copy) v_u_10, (copy) v_u_4, (copy) v_u_15, (copy) v_u_19
    local v1280 = v_u_16.Panels.Offline
    if v1280 then
        v1280 = v_u_16.Panels.Offline:FindFirstChild("Panel")
    end
    if v1280 then
        v_u_1279 = v1280.AmountLabel
        v_u_16.onClick(v1280.ClaimButton, function()
            -- upvalues: (ref) v_u_13, (ref) v_u_12, (ref) v_u_16, (ref) v_u_11
            local v1281, v1282 = v_u_13.invoke("Claim", "Offline")
            if v1281 then
                v_u_12.Play("Coin")
                v_u_16.toast("+" .. v_u_11.cash(v1282 or 0), "gold")
            end
            v_u_16.close("Offline")
        end)
        local v_u_1283 = v1280:FindFirstChild("Claim5Button")
        if v_u_1283 then
            local v_u_1284 = v_u_10.Products.OfflineX5
            if not v_u_1284 or v_u_1284 == 0 then
                v_u_1283.Visible = false
                return
            end
            task.spawn(function()
                -- upvalues: (ref) v_u_4, (copy) v_u_1284, (copy) v_u_1283
                local v1285 = v_u_4.GetProductInfo
                local v1286 = v_u_4
                local v1287 = v_u_1284
                local v1288 = Enum.InfoType.Product
                local v1289, v1290 = pcall(v1285, v1286, v1287, v1288)
                if v1289 and (v1290 and v_u_1283:FindFirstChild("PriceLabel")) then
                    local v1291 = v_u_1283.PriceLabel
                    local v1292 = v1290.PriceInRobux
                    v1291.Text = "\238\128\130 " .. tostring(v1292)
                end
            end)
            v_u_16.onClick(v_u_1283, function()
                -- upvalues: (ref) v_u_15, (ref) v_u_4, (ref) v_u_19, (copy) v_u_1284
                v_u_15.robloxWindow()
                v_u_4:PromptProductPurchase(v_u_19, v_u_1284)
            end)
        end
    end
end
local function v_u_1294() -- name: checkOffline
    -- upvalues: (ref) v_u_21, (ref) v_u_1279, (copy) v_u_11, (ref) v_u_1278, (copy) v_u_16
    if v_u_21 and (v_u_21.Offline or 0) > 0 then
        v_u_1279.Text = v_u_11.cash(v_u_21.Offline)
        if not v_u_1278 then
            v_u_1278 = true
            v_u_16.open("Offline")
            return
        end
    elseif v_u_16.isOpen("Offline") then
        v_u_16.close("Offline")
    end
end
local v_u_1295 = {
    ["Music"] = 1,
    ["SFX"] = 1,
    ["ShowOthers"] = true,
    ["ShowMine"] = true,
    ["Trades"] = true,
    ["AutoSell"] = ""
}
local v_u_1296 = {}
local v_u_1297 = {}
local v_u_1298 = false
local function v_u_1301(p1299) -- name: drawSlider
    -- upvalues: (copy) v_u_1295
    local v1300 = v_u_1295[p1299.key]
    p1299.fill.Size = UDim2.new(math.max(0.02, v1300), 0, p1299.fill.Size.Y.Scale, p1299.fill.Size.Y.Offset)
    p1299.knob.Position = UDim2.new(v1300, 0, p1299.knob.Position.Y.Scale, p1299.knob.Position.Y.Offset)
end
local function v_u_1305(p1302) -- name: drawToggle
    -- upvalues: (copy) v_u_1295
    if p1302.paint then
        p1302.paint()
    else
        local v1303 = v_u_1295[p1302.key]
        p1302.knob.Position = UDim2.new(v1303 and 0.52 or 0.06, 0, p1302.knob.Position.Y.Scale, p1302.knob.Position.Y.Offset)
        local v1304 = p1302.knob:FindFirstChildOfClass("UIGradient")
        if v1304 then
            v1304.Color = v1303 and ColorSequence.new(Color3.fromRGB(196, 255, 0), Color3.fromRGB(14, 254, 10)) or ColorSequence.new(Color3.fromRGB(255, 90, 90), Color3.fromRGB(205, 20, 20))
        end
    end
end
local function v_u_1383() -- name: setupSettings
    -- upvalues: (copy) v_u_16, (copy) v_u_12, (copy) v_u_13, (copy) v_u_1295, (copy) v_u_1301, (copy) v_u_19, (copy) v_u_5, (copy) v_u_6, (copy) v_u_1296, (copy) v_u_10, (copy) v_u_1305, (copy) v_u_18, (copy) v_u_1297, (copy) v_u_14, (copy) v_u_22
    local v1306 = v_u_16.Panels.Settings
    if v1306 then
        v1306 = v_u_16.Panels.Settings:FindFirstChild("Panel")
    end
    if v1306 then
        local v_u_1307 = v1306.SettingsList
        local v_u_1308 = nil
        local function v_u_1310() -- name: letGo
            -- upvalues: (ref) v_u_1308, (copy) v_u_1307, (ref) v_u_12, (ref) v_u_13, (ref) v_u_1295
            local v1309 = v_u_1308
            if v1309 then
                v_u_1308 = nil
                if v_u_1307:IsA("ScrollingFrame") then
                    v_u_1307.ScrollingEnabled = true
                end
                if v1309.s.key == "SFX" then
                    v_u_12.Play("Pop")
                end
                v_u_13.fire("SetSetting", v1309.s.key, v_u_1295[v1309.s.key])
            end
        end
        local v_u_1311 = v_u_1308
        for _, v1312 in ipairs({
            { "MusicRow", "Music" },
            { "SFXRow", "SFX" }
        }) do
            local v1313 = v_u_1307:FindFirstChild(v1312[1])
            local v_u_1314 = v1313
            if v_u_1314 then
                v_u_1314 = v1313:FindFirstChild("SliderTrack")
            end
            if not v_u_1314 then
                continue
            end
            local v_u_1315 = {
                ["key"] = v1312[2],
                ["track"] = v_u_1314,
                ["fill"] = v_u_1314.SliderFill,
                ["knob"] = v_u_1314.SliderKnob
            }
            v_u_1315.knob.AnchorPoint = Vector2.new(0.5, v_u_1315.knob.AnchorPoint.Y)
            function v_u_1315.set(p1316) -- name: set
                -- upvalues: (ref) v_u_1295, (copy) v_u_1315, (copy) v_u_1314, (ref) v_u_1301, (ref) v_u_19
                local v1317 = v_u_1295
                local v1318 = v_u_1315.key
                local v1319 = p1316 - v_u_1314.AbsolutePosition.X
                local v1320 = v_u_1314.AbsoluteSize.X
                local v1321 = v1319 / math.max(1, v1320)
                v1317[v1318] = math.clamp(v1321, 0, 1)
                v_u_1301(v_u_1315)
                v_u_19:SetAttribute("SfxVolume", v_u_1295.SFX)
                v_u_19:SetAttribute("MusicVolume", v_u_1295.Music)
            end
            local function v1326(p_u_1322) -- name: begin
                -- upvalues: (ref) v_u_1311, (copy) v_u_1315, (copy) v_u_1307, (copy) v_u_1310
                local v1323 = p_u_1322.UserInputType
                if (v1323 == Enum.UserInputType.MouseButton1 or v1323 == Enum.UserInputType.Touch) and not v_u_1311 then
                    v_u_1311 = {
                        ["s"] = v_u_1315,
                        ["input"] = p_u_1322
                    }
                    if v_u_1307:IsA("ScrollingFrame") then
                        v_u_1307.ScrollingEnabled = false
                    end
                    v_u_1315.set(p_u_1322.Position.X)
                    local v_u_1324 = nil
                    v_u_1324 = p_u_1322.Changed:Connect(function()
                        -- upvalues: (copy) p_u_1322, (ref) v_u_1324, (ref) v_u_1311, (ref) v_u_1310
                        local v1325 = p_u_1322.UserInputState
                        if v1325 == Enum.UserInputState.End or v1325 == Enum.UserInputState.Cancel then
                            v_u_1324:Disconnect()
                            if v_u_1311 and v_u_1311.input == p_u_1322 then
                                v_u_1310()
                            end
                        end
                    end)
                end
            end
            local v_u_1327 = v_u_16.hit(v_u_1314)
            if v_u_1327 ~= v_u_1314 then
                v_u_1327.Size = UDim2.fromScale(1, 3.2)
                v_u_1327.Position = UDim2.fromScale(0, -1.1)
            end
            v_u_1327.InputBegan:Connect(v1326)
            v_u_1314.InputBegan:Connect(v1326)
            v_u_1315.knob.InputBegan:Connect(v1326)
            if v_u_1327 ~= v_u_1314 and v_u_1327:IsA("GuiButton") then
                v_u_1327.NextSelectionLeft = v_u_1327
                v_u_1327.NextSelectionRight = v_u_1327
                v_u_5.InputBegan:Connect(function(p1328)
                    -- upvalues: (ref) v_u_6, (copy) v_u_1327, (ref) v_u_1295, (copy) v_u_1315, (ref) v_u_1301, (ref) v_u_19, (ref) v_u_12, (ref) v_u_13
                    if v_u_6.SelectedObject == v_u_1327 then
                        local v1329 = p1328.KeyCode == Enum.KeyCode.DPadRight and 0.1 or (p1328.KeyCode == Enum.KeyCode.DPadLeft and -0.1 or nil)
                        if v1329 then
                            local v1330 = v_u_1295
                            local v1331 = v_u_1315.key
                            local v1332 = ((v_u_1295[v_u_1315.key] or 0.5) + v1329) * 10 + 0.5
                            local v1333 = math.floor(v1332) / 10
                            v1330[v1331] = math.clamp(v1333, 0, 1)
                            v_u_1301(v_u_1315)
                            v_u_19:SetAttribute("SfxVolume", v_u_1295.SFX)
                            v_u_19:SetAttribute("MusicVolume", v_u_1295.Music)
                            if v_u_1315.key == "SFX" then
                                v_u_12.Play("Pop")
                            end
                            v_u_13.fire("SetSetting", v_u_1315.key, v_u_1295[v_u_1315.key])
                        end
                    end
                end)
            end
            local v1334 = v_u_1296
            table.insert(v1334, v_u_1315)
        end
        v_u_5.InputChanged:Connect(function(p1335)
            -- upvalues: (ref) v_u_1311
            local v1336 = v_u_1311
            if v1336 then
                local v1337 = p1335.UserInputType
                if v1337 == Enum.UserInputType.MouseMovement and v1336.input.UserInputType == Enum.UserInputType.MouseButton1 or v1337 == Enum.UserInputType.Touch and p1335 == v1336.input then
                    v1336.s.set(p1335.Position.X)
                end
            end
        end)
        v_u_5.InputEnded:Connect(function(p1338)
            -- upvalues: (ref) v_u_1311, (copy) v_u_1310
            local v1339 = v_u_1311
            if v1339 and (p1338 == v1339.input or p1338.UserInputType == Enum.UserInputType.MouseButton1 and v1339.input.UserInputType == Enum.UserInputType.MouseButton1) then
                v_u_1310()
            end
        end)
        local v1340 = v_u_1307:FindFirstChild("ViewYourPetsRow")
        if v1340 and (v_u_10.TradingOn and (v_u_10.TradingOn() and not v_u_1307:FindFirstChild("TradesRow"))) then
            local v1341 = v1340:Clone()
            v1341.Name = "TradesRow"
            v1341.LayoutOrder = v1340.LayoutOrder + 1
            v1341.Parent = v_u_1307
        end
        for _, v1342 in ipairs({
            { "ViewOthersPetsRow", "ShowOthers", "View Others\' " .. v_u_10.CreatureWordPlural },
            { "ViewYourPetsRow", "ShowMine", "View Your " .. v_u_10.CreatureWordPlural },
            { "TradesRow", "Trades", "Trade Requests" }
        }) do
            local v1343 = v_u_1307:FindFirstChild(v1342[1])
            local v1344
            if v1343 then
                v1344 = v1343:FindFirstChild("Toggle")
            else
                v1344 = v1343
            end
            if not v1344 then
                continue
            end
            v1343.Title.Text = v1342[3]
            local v_u_1345 = {
                ["key"] = v1342[2],
                ["knob"] = v1344.Knob
            }
            v_u_16.onClick(v1344, function()
                -- upvalues: (ref) v_u_1295, (copy) v_u_1345, (ref) v_u_1305, (ref) v_u_18, (ref) v_u_13
                v_u_1295[v_u_1345.key] = not v_u_1295[v_u_1345.key]
                v_u_1305(v_u_1345)
                v_u_18.applySettings(v_u_1295)
                v_u_13.fire("SetSetting", v_u_1345.key, v_u_1295[v_u_1345.key])
            end)
            local v1346 = v_u_1297
            table.insert(v1346, v_u_1345)
        end
        local v1347 = v_u_1307:FindFirstChild("ViewYourPetsRow")
        if v1347 and (v_u_10.AutoSellLevels and not v_u_1307:FindFirstChild("AutoSellRow")) then
            local v1348 = v1347:Clone()
            v1348.Name = "AutoSellRow"
            v1348.LayoutOrder = v1347.LayoutOrder + 2
            local v1349 = v1348:FindFirstChild("Toggle")
            if v1349 then
                v1349:Destroy()
            end
            v1348.Title.Text = "Auto Sell"
            v1348.Title.Size = UDim2.fromScale(0.25, 0.43)
            local v_u_1350 = v_u_10.AutoSellLevels
            local v1351 = v_u_14.button(v1348, "<", v_u_14.Blue, {
                ["Name"] = "AutoSellLess",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 3,
                ["Square"] = true,
                ["Size"] = UDim2.fromScale(0.09, 0.6),
                ["Position"] = UDim2.fromScale(0.3, 0.2)
            })
            local v1352 = v_u_14.button(v1348, ">", v_u_14.Blue, {
                ["Name"] = "AutoSellMore",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 3,
                ["Square"] = true,
                ["Size"] = UDim2.fromScale(0.09, 0.6),
                ["Position"] = UDim2.fromScale(0.86, 0.2)
            })
            local v_u_1353 = v_u_14.text(v1348, "", {
                ["Name"] = "AutoSellValue",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 3,
                ["Size"] = UDim2.fromScale(0.44, 0.5),
                ["Position"] = UDim2.fromScale(0.405, 0.25)
            })
            local function v1355() -- name: paint
                -- upvalues: (ref) v_u_1295, (ref) v_u_10, (copy) v_u_1353
                local v1354
                if v_u_1295.AutoSell == "" then
                    v1354 = false
                else
                    v1354 = v_u_10.RarityById[v_u_1295.AutoSell]
                end
                v_u_1353.Text = v1354 and "UP TO " .. v_u_10.RarityText(v1354, string.upper(v1354.Id)) or "OFF"
            end
            local function v_u_1362(p1356) -- name: step
                -- upvalues: (copy) v_u_1350, (ref) v_u_1295, (ref) v_u_10, (copy) v_u_1353, (ref) v_u_12, (ref) v_u_13, (ref) v_u_16
                local v1357 = (table.find(v_u_1350, v_u_1295.AutoSell) or 0) + p1356
                local v1358 = #v_u_1350
                local v1359 = math.clamp(v1357, 0, v1358)
                v_u_1295.AutoSell = v1359 > 0 and (v_u_1350[v1359] or "") or ""
                local v1360
                if v_u_1295.AutoSell == "" then
                    v1360 = false
                else
                    v1360 = v_u_10.RarityById[v_u_1295.AutoSell]
                end
                v_u_1353.Text = v1360 and "UP TO " .. v_u_10.RarityText(v1360, string.upper(v1360.Id)) or "OFF"
                v_u_12.Play("Click")
                v_u_13.fire("SetSetting", "AutoSell", v_u_1295.AutoSell)
                local v1361
                if v1359 > 0 then
                    v1361 = v_u_10.RarityById[v_u_1350[v1359]]
                else
                    v1361 = false
                end
                v_u_16.toast(v1361 and ("Auto Sell: catches showing " .. string.upper(v1361.Id) .. " or commoner are sold as they come in. Never shinies, Kaiju, Omnipotent, " .. (v_u_10.TraitById.Phantom and "Phantom, " or "") .. "Infinite, legends, locked ones or your only one of a Sea Beast." or "Auto Sell off: you keep every catch.") or "Auto Sell off: you keep every catch.", "info", 5, "autosell")
            end
            v_u_16.onClick(v1351, function()
                -- upvalues: (copy) v_u_1362
                v_u_1362(-1)
            end)
            v_u_16.onClick(v1352, function()
                -- upvalues: (copy) v_u_1362
                v_u_1362(1)
            end)
            local v1363
            if v_u_1295.AutoSell == "" then
                v1363 = false
            else
                v1363 = v_u_10.RarityById[v_u_1295.AutoSell]
            end
            v_u_1353.Text = v1363 and "UP TO " .. v_u_10.RarityText(v1363, string.upper(v1363.Id)) or "OFF"
            local v1364 = v_u_1297
            table.insert(v1364, {
                ["paint"] = v1355
            })
            v1348.Parent = v_u_1307
        end
        local v1365 = v_u_1307:FindFirstChild("ViewYourPetsRow")
        if v1365 and not v_u_1307:FindFirstChild("CodesRow") then
            local v1366 = v1365:Clone()
            v1366.Name = "CodesRow"
            v1366.LayoutOrder = 99
            local v1367 = v1366:FindFirstChild("Toggle")
            if v1367 then
                v1367:Destroy()
            end
            v1366.Title.Text = "Codes"
            v1366.Title.Size = UDim2.fromScale(0.2, 0.43)
            local v_u_1368 = Instance.new("TextBox")
            v_u_1368.Name = "CodeBox"
            v_u_1368.AnchorPoint = Vector2.new(0, 0.5)
            v_u_1368.Position = UDim2.fromScale(0.23, 0.5)
            v_u_1368.Size = UDim2.fromScale(0.46, 0.58)
            v_u_1368.BackgroundColor3 = Color3.fromRGB(30, 41, 58)
            v_u_1368.Text = ""
            v_u_1368.PlaceholderText = "Enter code"
            v_u_1368.PlaceholderColor3 = Color3.fromRGB(140, 150, 175)
            v_u_1368.TextColor3 = Color3.new(1, 1, 1)
            v_u_1368.FontFace = v_u_14.FontBold
            v_u_1368.TextScaled = true
            v_u_1368.ClearTextOnFocus = false
            v_u_1368.ZIndex = 3
            v_u_14.corner(v_u_1368, UDim.new(0.25, 0))
            v_u_14.stroke(v_u_1368, 2, Color3.fromRGB(16, 20, 28), true)
            local v1369 = Instance.new("UIPadding")
            local v1370 = UDim.new(0.05, 0)
            local v1371 = UDim.new(0.05, 0)
            v1369.PaddingLeft = v1370
            v1369.PaddingRight = v1371
            local v1372 = UDim.new(0.18, 0)
            local v1373 = UDim.new(0.18, 0)
            v1369.PaddingTop = v1372
            v1369.PaddingBottom = v1373
            v1369.Parent = v_u_1368
            v_u_1368.Parent = v1366
            local v1374 = v_u_14.button(v1366, "REDEEM", v_u_22, {
                ["Name"] = "Redeem",
                ["Size"] = nil,
                ["Position"] = nil,
                ["ZIndex"] = 3,
                ["Size"] = UDim2.fromScale(0.26, 0.6),
                ["Position"] = UDim2.fromScale(0.715, 0.2)
            })
            local v_u_1375 = false
            local function v_u_1379() -- name: redeem
                -- upvalues: (copy) v_u_1368, (ref) v_u_1375, (ref) v_u_13, (ref) v_u_12, (ref) v_u_16
                local v1376 = v_u_1368.Text:gsub("%s", "")
                if v_u_1375 or v1376 == "" then
                    return
                else
                    v_u_1375 = true
                    local v1377, v1378 = v_u_13.invoke("RedeemCode", v1376)
                    v_u_1375 = false
                    if v1377 then
                        v_u_1368.Text = ""
                        v_u_12.Play("Coin")
                        v_u_16.toast(v1378 or "Code redeemed!", "gold", 4)
                    else
                        v_u_16.toast(v1378 or "That code doesn\'t work.", "error")
                    end
                end
            end
            v_u_16.onClick(v1374, v_u_1379)
            v_u_1368.FocusLost:Connect(function(p1380)
                -- upvalues: (copy) v_u_1379
                if p1380 then
                    v_u_1379()
                end
            end)
            v1366.Parent = v_u_1307
        end
        v_u_16.onOpen("Settings", function()
            -- upvalues: (ref) v_u_1296, (ref) v_u_1301, (ref) v_u_1297, (ref) v_u_1305
            for _, v1381 in ipairs(v_u_1296) do
                v_u_1301(v1381)
            end
            for _, v1382 in ipairs(v_u_1297) do
                v_u_1305(v1382)
            end
        end)
    end
end
local function v_u_1391(p1384) -- name: loadSettings
    -- upvalues: (ref) v_u_1298, (copy) v_u_1295, (copy) v_u_19, (copy) v_u_1296, (copy) v_u_1301, (copy) v_u_1297, (copy) v_u_1305
    if not v_u_1298 and p1384 then
        v_u_1298 = true
        for v1385, v1386 in pairs(p1384) do
            if v_u_1295[v1385] == nil then
                continue
            end
            local v1387 = type(v1386)
            local v1388 = v_u_1295[v1385]
            if v1387 ~= type(v1388) then
                continue
            end
            v_u_1295[v1385] = v1386
        end
        v_u_19:SetAttribute("SfxVolume", v_u_1295.SFX)
        v_u_19:SetAttribute("MusicVolume", v_u_1295.Music)
        for _, v1389 in ipairs(v_u_1296) do
            v_u_1301(v1389)
        end
        for _, v1390 in ipairs(v_u_1297) do
            v_u_1305(v1390)
        end
    end
end
function v20.init() -- name: init
    -- upvalues: (copy) v_u_66, (copy) v_u_94, (copy) v_u_101, (copy) v_u_738, (copy) v_u_982, (copy) v_u_1103, (copy) v_u_8, (copy) v_u_1105, (copy) v_u_1264, (copy) v_u_1293, (copy) v_u_1383, (copy) v_u_19, (copy) v_u_10, (copy) v_u_16, (copy) v_u_13, (ref) v_u_21, (copy) v_u_1391, (copy) v_u_48, (ref) v_u_67, (copy) v_u_17, (copy) v_u_23, (copy) v_u_22, (copy) v_u_1273, (copy) v_u_1294, (copy) v_u_1277
    v_u_66()
    v_u_94()
    v_u_101()
    v_u_738()
    v_u_982()
    v_u_1103()
    v_u_8.RenderStepped:Connect(function()
        local v1392 = workspace:FindFirstChild("AdminChest")
        local v1393
        if v1392 then
            v1393 = v1392:GetAttribute("Rest")
        else
            v1393 = v1392
        end
        if typeof(v1393) == "CFrame" then
            local v1394 = os.clock()
            local v1395 = CFrame.new
            local v1396 = v1394 * 1.6
            local v1397 = v1393 * v1395(0, math.sin(v1396) * 0.45, 0)
            local v1398 = CFrame.Angles
            local v1399 = v1394 * 1.1
            local v1400 = math.sin(v1399) * 0.07
            local v1401 = v1394 * 0.35
            local v1402 = math.sin(v1401) * 0.25
            local v1403 = v1394 * 1.4 + 1
            v1392:PivotTo(v1397 * v1398(v1400, v1402, math.sin(v1403) * 0.09))
        end
    end)
    for _, v1404 in ipairs(v_u_1105) do
        v_u_1264(v1404)
    end
    v_u_1293()
    v_u_1383()
    local v_u_1405 = {}
    v_u_19:GetAttributeChangedSignal("LuckMaxed"):Connect(function()
        -- upvalues: (ref) v_u_19, (ref) v_u_10, (copy) v_u_1405, (ref) v_u_16
        local v1406 = v_u_19:GetAttribute("LuckMaxed")
        local v_u_1407
        if type(v1406) == "string" then
            v_u_1407 = v_u_10.BiomeById[v1406]
        else
            v_u_1407 = false
        end
        if v_u_1407 and not v_u_1405[v1406] then
            v_u_1405[v1406] = true
            task.spawn(function()
                -- upvalues: (ref) v_u_19, (ref) v_u_16, (copy) v_u_1407
                local v1408 = os.clock()
                repeat
                    task.wait(1)
                until os.clock() - v1408 > 40 or (not v_u_19.Character or v_u_19.Character:GetAttribute("Casting") ~= true)
                task.wait(1.5)
                v_u_16.toast("Your luck is maxed in " .. v_u_1407.Name .. "! More luck there won\'t change rarities, only mutations and sizes.", "info", 6, "luckmax")
            end)
        end
    end)
    v_u_13.onState(function(p1409)
        -- upvalues: (ref) v_u_21, (ref) v_u_1391, (ref) v_u_16, (ref) v_u_48, (ref) v_u_67, (ref) v_u_17, (ref) v_u_23, (ref) v_u_22, (ref) v_u_1273, (ref) v_u_1294
        v_u_21 = p1409
        v_u_1391(p1409.Settings)
        if v_u_16.isOpen("Gifts") then
            v_u_48()
        end
        if v_u_67 and v_u_21 then
            if v_u_21.GroupClaimed then
                v_u_17.set(v_u_67, "Claimed", v_u_23)
            else
                v_u_17.set(v_u_67, "Claim", v_u_22)
            end
        end
        v_u_1273(p1409)
        v_u_1294()
    end)
    task.spawn(v_u_1277)
end
return v20
