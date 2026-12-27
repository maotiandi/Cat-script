local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/maotiandi/Cat-script/refs/heads/main/CatUI.lua"))()
local VirtualUser = game:GetService("VirtualUser")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
Players.LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)
local Window = WindUI:CreateWindow({
    Title = "猫脚本",
    Author = "猫天帝制作",
    Folder = "猫脚本",
    Size = UDim2.fromOffset(390, 460),
    Transparent = false,
    Theme = "Dark",
    SideBarWidth = 150,
    ScrollBarEnabled = true,
    HideSearchBar = false,
    Background = "https://raw.githubusercontent.com/maotiandi/Cat-script/1b4e700e090744abe044153ca0f461baf61f6c5c/image_download_1785427315889.jpg",
    BackgroundImageTransparency = 0.5,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 165, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 192, 203))
    }),
    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function() end
    },
})
Window:EditOpenButton({
    Title = "猫脚本",
    CornerRadius = UDim.new(0, 10),
    StrokeThickness = 2.5,
    Color = ColorSequence.new(Color3.fromRGB(255, 100, 100)),
    Draggable = true,
    OnlyMobile = false,
})
Window.ToggleKey = Enum.KeyCode.RightShift
local GameTag = Window:Tag({
    Title = "交易广场",
    Color = Color3.fromRGB(255, 255, 0),
    Radius = 12
})
local TimeTag = Window:Tag({
    Title = os.date("%H:%M"),
    Color = Color3.fromRGB(0, 255, 0),
    Radius = 12
})
local TimerTag = Window:Tag({
    Title = "00:00:00",
    Color = Color3.fromRGB(178, 34, 34),
    Radius = 12
})
local SessionTag = Window:Tag({
    Title = "00:00:00",
    Color = Color3.fromRGB(0, 100, 255),
    Radius = 12
})
local saveFolder = "猫脚本"
local saveFile = saveFolder .. "/total_time.json"
local function loadTotalTime()
    pcall(function()
        if not isfolder(saveFolder) then makefolder(saveFolder) end
    end)
    local saved = 0
    pcall(function()
        if isfile(saveFile) then
            local data = readfile(saveFile)
            saved = tonumber(data) or 0
        end
    end)
    return saved
end
local function saveTotalTime(total)
    pcall(function()
        if not isfolder(saveFolder) then makefolder(saveFolder) end
        writefile(saveFile, tostring(total))
    end)
end
local historyTime = loadTotalTime()
local sessionStartTime = tick()
local currentSessionStartTime = tick()
local function formatTime(seconds)
    local h = math.floor(seconds / 3600)
    local m = math.floor((seconds % 3600) / 60)
    local s = math.floor(seconds % 60)
    return string.format("%02d:%02d:%02d", h, m, s)
end
if TimerTag and TimerTag.SetTitle then
    TimerTag:SetTitle(formatTime(historyTime))
end
task.spawn(function()
    while TimerTag do
        task.wait(1)
        if TimeTag and TimeTag.SetTitle then
            TimeTag:SetTitle(os.date("%H:%M"))
        end
        if TimerTag and TimerTag.SetTitle then
            local sessionElapsed = tick() - sessionStartTime
            local totalElapsed = historyTime + sessionElapsed
            TimerTag:SetTitle(formatTime(totalElapsed))
            saveTotalTime(totalElapsed)
        end
        if SessionTag and SessionTag.SetTitle then
            local currentSessionElapsed = tick() - currentSessionStartTime
            SessionTag:SetTitle(formatTime(currentSessionElapsed))
        end
    end
end)
local Tabs = {}
function Tabs:Create(name, icon)
    return Window:Tab({ Title = name, Icon = icon })
end
Tabs.Announce = Tabs:Create("公告", "megaphone")
Tabs.Announce:Paragraph({
    Title = "猫脚本制作不易勿喷",
    Desc = "",
    Image = "heart",
    ImageSize = 26,
})
Tabs.Announce:Paragraph({
    Title = "感谢支持",
    Desc = "",
    Image = "heart",
    ImageSize = 26,
})
local announcePara = Tabs.Announce:Paragraph({
    Title = "猫脚本：1065455988",
    Desc = "",
    Image = "heart",
    ImageSize = 26,
})
task.spawn(function()
    task.wait(0.3)
    pcall(function()
        local frame = announcePara.Frame or announcePara.Instance or announcePara.Main or announcePara.Container
        if not frame then
            for _, v in pairs(announcePara) do
                if typeof(v) == "Instance" and v:IsA("GuiObject") then
                    frame = v
                    break
                end
            end
        end
        if frame and frame:IsA("GuiObject") then
            frame.Active = true
            frame.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    pcall(function()
                        if setclipboard then
                            setclipboard("猫脚本：1065455988")
                        end
                        game:GetService("StarterGui"):SetCore("SendNotification", {
                            Title = "猫脚本",
                            Text = "猫脚本QQ群号已复制到剪贴板！",
                            Duration = 3
                        })
                    end)
                end
            end)
        end
    end)
end)
Tabs.Announce:Paragraph({
    Title = "猫脚本建立时间2026年2月28日",
    Desc = "",
    Image = "heart",
    ImageSize = 26,
})
local imageUrl = "https://raw.githubusercontent.com/maotiandi/Cat-script/96f1ace604ec54b29f67af16229b9e7d5c86cbce/Image_1790320338642_423.jpg"
local localAssetId = nil
task.spawn(function()
    pcall(function()
        local folder = "猫脚本"
        if not isfolder(folder) then makefolder(folder) end
        local filename = folder .. "/sponsor_img.png"
        local data = game:HttpGet(imageUrl)
        writefile(filename, data)
        local ok, asset = pcall(getcustomasset, filename)
        if ok then
            localAssetId = asset
        end
    end)
end)
local imagePara = Tabs.Announce:Paragraph({
    Title = "点击放大",
    Thumbnail = imageUrl,
    ThumbnailSize = 250,
})
local isEnlarged = false
task.spawn(function()
    task.wait(0.5)
    pcall(function()
        local function waitForAsset()
            local waited = 0
            while not localAssetId and waited < 10 do
                task.wait(0.5)
                waited = waited + 0.5
            end
            return localAssetId
        end
        local frame = imagePara.Frame or imagePara.Instance or imagePara.Main or imagePara.Container
        if not frame then
            for _, v in pairs(imagePara) do
                if typeof(v) == "Instance" and v:IsA("GuiObject") then
                    frame = v
                    break
                end
            end
        end
        if frame and frame:IsA("GuiObject") then
            frame.Active = true
            frame.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    pcall(function()
                        local asset = waitForAsset()
                        if not asset then return end
                        local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
                        if not PlayerGui then return end
                        if isEnlarged then
                            local overlay = PlayerGui:FindFirstChild("CatImageOverlay")
                            if overlay then
                                local img = overlay:FindFirstChild("EnlargedImage")
                                if img then
                                    local ts = game:GetService("TweenService")
                                    local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                    local goal = {Size = UDim2.new(0, 260, 0, 260)}
                                    local tween = ts:Create(img, ti, goal)
                                    tween:Play()
                                    tween.Completed:Connect(function()
                                        overlay:Destroy()
                                    end)
                                end
                            end
                            isEnlarged = false
                            return
                        end
                        local overlay = Instance.new("ScreenGui")
                        overlay.Name = "CatImageOverlay"
                        overlay.Parent = PlayerGui
                        local bg = Instance.new("Frame")
                        bg.Size = UDim2.new(1, 0, 1, 0)
                        bg.BackgroundTransparency = 1
                        bg.Active = true
                        bg.Parent = overlay
                        local img = Instance.new("ImageLabel")
                        img.Name = "EnlargedImage"
                        img.AnchorPoint = Vector2.new(0.5, 0.5)
                        img.Position = UDim2.new(0.5, 0, 0.5, 0)
                        img.Size = UDim2.new(0, 260, 0, 260)
                        img.BackgroundTransparency = 1
                        img.Image = asset
                        img.ScaleType = Enum.ScaleType.Fit
                        img.Parent = overlay
                        local targetSize = UDim2.new(0, 320, 0, 320)
                        local ts = game:GetService("TweenService")
                        local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                        local goal = {Size = targetSize}
                        local tween = ts:Create(img, ti, goal)
                        tween:Play()
                        isEnlarged = true
                        bg.InputBegan:Connect(function(inp, gp)
                            if gp then return end
                            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                                local ts2 = game:GetService("TweenService")
                                local ti2 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                local goal2 = {Size = UDim2.new(0, 260, 0, 260)}
                                local tween2 = ts2:Create(img, ti2, goal2)
                                tween2:Play()
                                tween2.Completed:Connect(function()
                                    overlay:Destroy()
                                end)
                                isEnlarged = false
                            end
                        end)
                    end)
                end
            end)
        end
    end)
end)
Tabs.General = Tabs:Create("通用", "zap")
do
    local Tab = Tabs.General
    Tab:Button({
        Title = "加载通用脚本",
        Callback = function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/maotiandi/Cat-script/refs/heads/main/be%20in%20common%20use.lua"))("猫脚本")
        end
    })
end
Tabs.Auto = Tabs:Create("自动", "play")
do
    local Tab = Tabs.Auto
    local claimThread = nil
    local listingThread = nil
    local removeThread = nil
    local capturedListingIds = {}
    local listingIdByKey = {}
    local lastOwnedStallId = nil
    local function nameMatches(text, player)
        if not text or text == "" then return false end
        local low = text:lower()
        local pName = player.Name and player.Name:lower() or ""
        local pDisp = player.DisplayName and player.DisplayName:lower() or ""
        if pName ~= "" and low:find(pName, 1, true) then return true end
        if pDisp ~= "" and low:find(pDisp, 1, true) then return true end
        return false
    end
    local function scanStalls()
        local tradePlaza = workspace:FindFirstChild("TradePlaza")
        if not tradePlaza then return nil end
        local stalls = tradePlaza:FindFirstChild("Stalls")
        if not stalls then return nil end
        local player = Players.LocalPlayer
        local freeMap, occupiedMap, stallById = {}, {}, {}
        local ownedId = nil
        for _, stall in ipairs(stalls:GetChildren()) do
            local id = tonumber(stall.Name:match("%d+"))
            if id then
                local texts = {}
                local anchor = stall:FindFirstChild("Anchor")
                local promptPoint = anchor and anchor:FindFirstChild("BoothPromptPoint")
                local prompt = promptPoint and promptPoint:FindFirstChild("BoothPrompt")
                if prompt and prompt:IsA("ProximityPrompt") then
                    table.insert(texts, tostring(prompt.ObjectText or ""))
                    table.insert(texts, tostring(prompt.ActionText or ""))
                end
                for _, d in ipairs(stall:GetDescendants()) do
                    if d:IsA("TextLabel") or d:IsA("TextButton") then
                        table.insert(texts, tostring(d.Text or ""))
                    elseif d:IsA("StringValue") and d.Value ~= "" then
                        table.insert(texts, tostring(d.Value))
                    end
                end
                local isFree, isOccupied, ownerName = false, false, nil
                for _, txt in ipairs(texts) do
                    local low = txt:lower()
                    if low ~= "" then
                        if nameMatches(txt, player) and (low:find("booth", 1, true) or low:find("展位", 1, true) or low:find("摊位", 1, true) or low:find("stall", 1, true)) then
                            isOccupied = true
                            ownerName = player.Name
                        end
                        if low:find("free booth", 1, true) or low:find("免费展位", 1, true) or low:find("claim this booth", 1, true) or low:find("占领这个摊位", 1, true) or low:find("认领", 1, true) then
                            isFree = true
                        elseif low == "claim" or low == "领取" or low == "认领" then
                            isFree = true
                        end
                        if low:find("'s booth", 1, true) or low:find("的展位", 1, true) or low:find("的摊位", 1, true) then
                            isOccupied = true
                            if not ownerName then
                                ownerName = txt:match("^(.-)'s Booth$") or txt:match("^(.-)的展位$") or txt:match("^(.-)的摊位$") or txt
                            end
                        end
                        if low == "view" or low == "查看" or low == "manage" or low == "管理" then
                            isOccupied = true
                        end
                    end
                end
                stallById[id] = stall
                if isOccupied then
                    occupiedMap[id] = ownerName or "未知玩家"
                    if ownerName and nameMatches(ownerName, player) then
                        ownedId = id
                    end
                elseif isFree then
                    freeMap[id] = true
                end
            end
        end
        if ownedId then
            lastOwnedStallId = ownedId
        elseif lastOwnedStallId and occupiedMap[lastOwnedStallId] and nameMatches(occupiedMap[lastOwnedStallId], player) then
            ownedId = lastOwnedStallId
        end
        local freeIds = {}
        for id in pairs(freeMap) do
            if not occupiedMap[id] then table.insert(freeIds, id) end
        end
        table.sort(freeIds)
        return { freeIds = freeIds, occupiedMap = occupiedMap, ownedId = ownedId, stallById = stallById }
    end
    local function getTradeEvent()
        local rEvents = ReplicatedStorage:FindFirstChild("rEvents") or ReplicatedStorage:WaitForChild("rEvents", 3)
        if not rEvents then return nil end
        return rEvents:FindFirstChild("tradePlazaFunction") or rEvents:WaitForChild("tradePlazaFunction", 3)
    end
    local function responseHasText(res, keyword)
        if type(res) == "table" then
            for _, v in pairs(res) do
                if type(v) == "string" and v:lower():find(keyword:lower(), 1, true) then return true end
            end
        elseif type(res) == "string" then
            if res:lower():find(keyword:lower(), 1, true) then return true end
        end
        return false
    end
    local function teleportToPos(pos, waitTime)
        local player = Players.LocalPlayer
        local char = player.Character
        if not char then
            pcall(function() char = player.CharacterAdded:Wait() end)
        end
        if not char then return false end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return false end
        root.CFrame = CFrame.new(pos)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        task.wait(waitTime or 0.3)
        return true
    end
    local function teleportToStall(stall)
        if not stall then return false end
        local anchor = stall:FindFirstChild("Anchor")
        local promptPoint = anchor and anchor:FindFirstChild("BoothPromptPoint")
        local anchorPos = anchor and anchor:IsA("BasePart") and anchor.Position or nil
        local promptPos = promptPoint and promptPoint:IsA("Attachment") and promptPoint.WorldPosition or nil
        local pivotPos = nil
        pcall(function() pivotPos = stall:GetPivot().Position end)
        local basePos = nil
        if anchorPos and pivotPos then basePos = (anchorPos + pivotPos) * 0.5
        elseif anchorPos then basePos = anchorPos
        elseif pivotPos then basePos = pivotPos
        elseif promptPos then basePos = promptPos end
        if not basePos then return false end
        local targetPos = basePos + Vector3.new(0, 3, 0)
        local player = Players.LocalPlayer
        for _ = 1, 2 do
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = CFrame.new(targetPos)
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end
            task.wait(0.15)
        end
        return true
    end
    local function runClaim()
        teleportToPos(Vector3.new(23997.5996, 16.1270065, 23886.4336), 0.35)
        local dataInit = scanStalls()
        if not dataInit or dataInit.ownedId then return end
        local deadline = os.clock() + 35
        local lastTarget, lastTargetTime = nil, 0
        while os.clock() < deadline do
            local data = scanStalls()
            if not data then task.wait(0.8) continue end
            if data.ownedId then return end
            local targetId = nil
            for _, id in ipairs(data.freeIds) do
                if not data.occupiedMap[id] then targetId = id break end
            end
            if not targetId then task.wait(0.8) continue end
            local stall = data.stallById[targetId]
            local now = os.clock()
            if lastTarget == targetId and now - lastTargetTime < 0.8 then task.wait(0.15) continue end
            lastTarget, lastTargetTime = targetId, now
            teleportToStall(stall)
            task.wait(0.25)
            teleportToStall(stall)
            task.wait(0.35)
            local ev = getTradeEvent()
            if not ev then task.wait(0.8) continue end
            local ok, res = pcall(function() return ev:InvokeServer("ClaimStall", { StallId = targetId }) end)
            if not ok then task.wait(0.8) continue end
            if responseHasText(res, "already have") or responseHasText(res, "已经拥有") then
                task.wait(0.6)
                lastOwnedStallId = targetId
                return
            end
            if responseHasText(res, "stand closer") or responseHasText(res, "靠近") then
                local retryOk = false
                for _ = 1, 4 do
                    teleportToStall(stall)
                    task.wait(0.3)
                    local ok2, res2 = pcall(function() return ev:InvokeServer("ClaimStall", { StallId = targetId }) end)
                    if ok2 then
                        if responseHasText(res2, "already have") or responseHasText(res2, "已经拥有") then
                            task.wait(0.5)
                            lastOwnedStallId = targetId
                            return
                        end
                        if not responseHasText(res2, "stand closer") and not responseHasText(res2, "靠近") then
                            res = res2
                            retryOk = true
                            break
                        end
                    end
                    task.wait(0.3)
                end
                if not retryOk then task.wait(0.8) continue end
            end
            task.wait(0.6)
            local dataAfter = scanStalls()
            if dataAfter and dataAfter.ownedId then
                lastOwnedStallId = dataAfter.ownedId
                return
            end
            task.wait(0.8)
        end
    end
    Tab:Button({
        Title = "自动领取摊位",
        Callback = function()
            if claimThread then pcall(task.cancel, claimThread) claimThread = nil end
            claimThread = task.spawn(runClaim)
        end
    })
    local petFolders = { "Unique", "Rare", "Epic", "Basic", "Advanced" }
    local auraFolders = { "Unique", "Rare", "Epic", "Basic", "Advanced" }
    local skinFolders = { "Unique", "Rare", "Legendary", "Epic", "Common", "Admin" }
    local translationMap = {
        ["Orange Hedgehog"] = "橙色刺猬", ["Blue Birdie"] = "蓝色小鸟", ["Blue Bunny"] = "蓝色小兔", ["Red Kitty"] = "红色小猫",
        ["Dark Vampy"] = "黑暗德古拉", ["Dark Golem"] = "黑暗魔像", ["Silver Dog"] = "银色小狗", ["Green Butterfly"] = "绿色蝴蝶",
        ["Crimson Falcon"] = "赤红猎鹰", ["Yellow Butterfly"] = "黄色蝴蝶", ["Purple Dragon"] = "紫色龙", ["Orange Pegasus"] = "橙色飞马",
        ["Blue Pheonix"] = "蓝色凤凰", ["Red Dragon"] = "红色龙", ["Purple Falcon"] = "紫色猎鹰", ["Blue Firecaster"] = "蓝色释火者",
        ["Golden Pheonix"] = "金色凤凰", ["Red Firecaster"] = "红色释火者", ["White Pegasus"] = "白色飞马", ["Infernal Dragon"] = "地狱火龙",
        ["Green Firecaster"] = "绿色释火者", ["White Pheonix"] = "白色凤凰", ["Magic Butterfly"] = "魔法蝴蝶", ["Ultra Birdie"] = "超级小鸟",
        ["Frostwave Legends Penguin"] = "冰波传奇企鹅", ["Phantom Genesis Dragon"] = "幻影创世龙", ["Dark Legends Manticore"] = "黑暗蝎尾怪传奇",
        ["Ultimate Supernova Pegasus"] = "终极超新星飞马", ["Aether Spirit Bunny"] = "以太仙灵小兔", ["Cybernetic Showdown Dragon"] = "赛博对决龙",
        ["Eternal Strike Leviathan"] = "永恒打击巨兽", ["Lightning Strike Phantom"] = "雷击幻影", ["Darkstar Hunter"] = "暗星猎人",
        ["Golden Viking"] = "黄金维京人", ["Muscle Sensei"] = "肌肉宗师", ["Neon Guardian"] = "霓虹守护者", ["Core Pup"] = "核心幼崽",
        ["Volt Talon"] = "雷电利爪", ["Reactor Beast"] = "反应炉怪兽", ["Plasma Ravager"] = "等离子掠夺者", ["Titan Reactor"] = "泰坦反应堆",
        ["Apex Overlord"] = "巅峰霸主", ["Smiley"] = "笑脸", ["Mr. Serious"] = "严肃先生", ["A. Gnatomy"] = "解剖学",
        ["Mask Of Gold"] = "黄金面具", ["Sir Flame"] = "火焰先生", ["Sky Hawk"] = "天空猎鹰", ["Alien Girl"] = "外星女孩",
        ["Green-Fly"] = "绿蝇", ["Ice Ice"] = "冰冰", ["Slitherman"] = "蛇人", ["Hank"] = "汉克", ["Gold Warrior"] = "黄金战士",
        ["Boy Wonder"] = "神奇少年", ["Chops"] = "砍击", ["Masked Marksman"] = "蒙面神射手", ["Screaming Bones"] = "尖叫的骨头",
        ["Cool Guy Larry"] = "酷哥拉里", ["Spore Beast"] = "孢子兽", ["Rift Hydra"] = "裂缝九头蛇", ["Phase Mantis"] = "相位螳螂",
        ["Nebula Moth"] = "星云之蛾", ["Orbit Jelly"] = "轨道凝胶", ["Eclipse Wyrm"] = "日蚀巨龙", ["Haunted Lantern"] = "闹鬼灯笼",
        ["Candy Cube"] = "糖果立方体", ["Cursed Candle"] = "被诅咒的蜡烛", ["Jack o Block"] = "杰克方块", ["Bone Block"] = "骨头块",
        ["Coffin Crawler"] = "棺材爬行者", ["Volt Wolf"] = "闪电狼", ["Core Golem"] = "核心魔像", ["Plasma Jelly"] = "等离子凝胶",
        ["Surge Tiger"] = "狂潮虎", ["Shard Dragon"] = "碎片龙", ["Nova Phoenix"] = "新星凤凰", ["Rime Fox"] = "霜雪狐",
        ["Tuskfrost"] = "獠牙冰霜", ["Polaris Owl"] = "波拉里斯猫头鹰", ["Glacier Lynx"] = "冰川山猫", ["Tricefrost Hydra"] = "冰霜九头蛇",
        ["Aurora Sovereign"] = "极光之王", ["Snowcap Penguin"] = "雪帽企鹅", ["Gingerbread Bear"] = "姜饼熊", ["Peppermint Fox"] = "薄荷狐狸",
        ["Sleighrunner Cub"] = "雪橇跑手幼崽", ["Holly Reindeer"] = "冬青驯鹿", ["Giftbox Mimic"] = "礼品盒模仿者", ["Snowball Yeti"] = "雪球雪人",
        ["Frostbite Dragon"] = "冻伤之龙", ["North Star Leviathan"] = "北极之星巨兽", ["Common Boss Pet"] = "普通BOSS宠物",
        ["Rare Boss Pet"] = "稀有BOSS宠物", ["Epic Boss Pet"] = "史诗级BOSS宠物", ["Legendary Boss Pet"] = "传奇BOSS宠物",
        ["Mythic Boss Pet"] = "神话级BOSS宠物", ["Rainbow Boss Pet"] = "彩虹BOSS宠物", ["Marshmallow Mouse"] = "棉花糖老鼠",
        ["Frosted Cookie Fox"] = "冰霜饼干狐狸", ["Polar Owl"] = "极地猫头鹰", ["Glacier Wyrm"] = "冰川巨蟒", ["Wind-up Stag"] = "发条雄鹿",
        ["Peppermint Griffin"] = "薄荷狮鹫", ["Shadow Ram"] = "暗影公羊", ["Chainfang Wyvern"] = "链牙飞龙", ["Astral Starlion"] = "星界星狮",
        ["Winter Seraph"] = "冬季炽天使", ["Peppermint Pup"] = "薄荷小狗", ["Royal Icing Drake"] = "皇家糖霜巨龙", ["Sugarplum Phoenix"] = "糖梅凤凰",
        ["Gingerbread Sovereign"] = "姜饼之王", ["Inferno Pumpkin"] = "地狱南瓜", ["Chained Spirit"] = "被锁链束缚的灵魂",
        ["Shadow Bat"] = "暗影蝙蝠", ["Venom Pumpkin"] = "毒液南瓜", ["Soul Reaper"] = "灵魂收割者", ["Doom Raven"] = "末日乌鸦",
        ["Catwitch"] = "猫巫师", ["Eye of Torment"] = "折磨之眼", ["Cosmic Invader"] = "宇宙入侵者", ["Alien Slime"] = "外星史莱姆",
        ["UFO Bot"] = "不明飞行物机器人", ["Galactic Overlord"] = "银河霸主", ["Lunar Slug"] = "月球蜗牛", ["UFO Axolotl"] = "不明飞行物蝾螈",
        ["Hercules Cub"] = "大力神幼崽", ["Atlas Titan"] = "阿特拉斯泰坦", ["Hades Ember"] = "哈迪斯之焰", ["Ares Ironfang"] = "阿瑞斯铁牙",
        ["Poseidon Tide"] = "波塞冬之潮", ["Zeus Spark"] = "宙斯之火花", ["Dark Kitty"] = "黑暗小猫", ["Blazestone"] = "炽焰石",
        ["Champion Eagle"] = "冠军之鹰", ["Champion Lion"] = "冠军狮子", ["Holoway Dragon"] = "霍洛威龙", ["Infernal Steed"] = "地狱坐骑",
        ["Overcharged Golem"] = "超充魔像", ["Leaf Chameleon"] = "叶子变色龙", ["Moonlight Fox"] = "月光狐狸", ["Prismcore Hound"] = "棱镜核心猎犬",
        ["Radio Rat"] = "无线电老鼠", ["Sludge Croc"] = "污泥鳄鱼", ["Toxic Hound"] = "剧毒犬", ["Biohazard Ape"] = "生化猿",
        ["Nuclear Hydra"] = "核能九头蛇", ["Biohazard Overlord"] = "生化霸主", ["Solar Cub"] = "太阳小熊", ["Nebula Lion"] = "星云狮子",
        ["Orbital Hawk"] = "轨道猎鹰", ["Planet Bull"] = "星球公牛", ["Solar Dragon"] = "太阳龙", ["Eclipse Overlord"] = "日蚀之王",
        ["Alien Buddy"] = "外星伙伴", ["Voidling"] = "虚空幼灵", ["Meteor Beast"] = "流星兽", ["Cosmic Overlord"] = "宇宙霸主",
        ["Galactic Guardian"] = "银河守护者", ["UFO Drone"] = "UFO无人机", ["Ethereal Emperor"] = "虚幻皇帝", ["Wind-Up Buddy"] = "发条伙伴",
        ["Patchwork Teddy"] = "拼布泰迪熊", ["Arcade Overlord"] = "街机霸主", ["Toy Trooper"] = "玩具战士", ["Jack-in-the-Box"] = "盒子里的杰克",
        ["Mummy Chest"] = "木乃伊宝箱", ["Shadow Spider"] = "暗影蜘蛛", ["Nex Chest"] = "Nex宝箱", ["Ghost Brick"] = "幽灵砖块",
        ["Cherry Bear"] = "樱桃熊", ["Peach Ring Bunny"] = "桃环兔子", ["Cola Tiger"] = "可乐老虎", ["Sour Gator"] = "酸味鳄鱼",
        ["Blueberry Shark"] = "蓝莓鲨鱼", ["Grape Jelly Bat"] = "葡萄果冻棒", ["Rainbow Gummy Unicorn"] = "彩虹软糖独角兽",
        ["Charge Bull"] = "冲锋公牛", ["Party Burro"] = "派对小驴", ["Confetti Chameleon"] = "彩屑变色龙", ["Sugarfin Shark"] = "糖鳍鲨",
        ["Prism Pea"] = "棱镜豌豆", ["Emperor Dragon"] = "皇帝龙", ["Cranberry Ram"] = "蔓越莓公羊", ["Piecrust Turtle"] = "饼皮龟",
        ["Cornbread Hamster"] = "玉米面包仓鼠", ["Mapleback Stag"] = "枫背雄鹿", ["Cornucopia Drake"] = "丰饶之龙", ["Iron Gobbler"] = "钢铁吞噬者",
        ["Inferno Drake"] = "炼狱飞龙", ["Omega Emperor"] = "欧米茄皇帝", ["Prism Exchange Hydra"] = "棱镜交换九头蛇",
        ["Glacial Krampus"] = "冰川克拉姆巴斯", ["Frostfire Reindeer"] = "冰火驯鹿", ["Gingerbread Titan"] = "姜饼泰坦",
        ["Celestial Christmas Dragon"] = "天界圣诞之龙", ["Chaos Sorcerer"] = "混沌术士", ["Coffin Sovereign"] = "棺材之王",
        ["Eclipse Devourer"] = "日蚀吞噬者", ["Electro Bunny"] = "电光小兔", ["Flame Lord"] = "火焰之王", ["Flaming Hedgehog"] = "烈焰刺猬",
        ["Gilded Trade Dragon"] = "镀金贸易龙", ["Inferno Unicorn"] = "炼狱独角兽", ["Jungle Captain"] = "丛林队长",
        ["Magical Pegasus"] = "魔法飞马", ["Mighty Monster"] = "强力怪物", ["Omega Overlord"] = "终极霸主", ["Powercore Hound"] = "能量核心猎犬",
        ["Sarge"] = "巨人", ["Small Fry"] = "小家伙", ["Speedy Sally"] = "疾速莎莉", ["Spooky Cauldron"] = "诡异坩埚",
        ["Swift Samurai"] = "迅捷武士", ["Titanium Hydra"] = "钛金九头蛇", ["Tribal Overlord"] = "部落霸主", ["Tundra Dragon"] = "冰原龙",
        ["Voltaic Falcon"] = "电流猎鹰", ["Wild Wizard"] = "狂野巫师", ["Jelly Egg"] = "果冻蛋", ["Thanksgiving Exclusive Egg"] = "感恩节限定蛋",
        ["Blue Hedgehog"] = "蓝色刺猬", ["Candy Wisp"] = "糖果精灵", ["Dark Squeak"] = "黑暗尖叫声", ["Green Bunny"] = "绿色兔子",
        ["Green Hedgehog"] = "绿色刺猬", ["Mushroom Sprout"] = "蘑菇幼苗", ["Orange Birdie"] = "橙色小鸟", ["Pebble Dragon"] = "鹅卵石龙",
        ["Purple Birdie"] = "紫色小鸟", ["Purple Dog"] = "紫色小狗", ["Purple Kitty"] = "紫色小猫", ["Red Bunny"] = "红色兔子",
        ["Tan Dog"] = "棕褐色狗", ["White Squeak"] = "白色吱吱声", ["Yellow Squeak"] = "黄色尖叫声", ["Crimson Vampy"] = "猩红吸血鬼",
        ["Green Golem"] = "绿色魔像", ["Green Vampy"] = "绿色吸血鬼", ["Pink Butterfly"] = "粉色蝴蝶", ["Red Golem"] = "红色魔像",
        ["Blue Falcon"] = "蓝色猎鹰", ["Golden Angel"] = "金色天使", ["Light Angel"] = "光天使", ["Orange Dragon"] = "橙色龙",
        ["Orange Falcon"] = "橙色猎鹰", ["Purple Angel"] = "紫色天使", ["Purple Pegasus"] = "紫色飞马", ["Griffin"] = "狮鹫",
        ["Prismatic Chimera"] = "棱镜奇美拉", ["Red Pheonix"] = "红色凤凰", ["Venom Bloom"] = "毒液花朵", ["Crowned Glory Seraph"] = "加冕荣耀炽天使",
        ["Crystal Unicorn"] = "水晶独角兽", ["Eclipse Sovereign"] = "日蚀君王", ["Electro Golem"] = "电魔像", ["Golden Champion Phoenix"] = "黄金冠军凤凰",
        ["Moonlight"] = "月光", ["Quantum Dragon"] = "量子龙", ["Void Dragon"] = "虚空之龙", ["Blue Aura"] = "蓝色光环",
        ["Green Aura"] = "绿色光环", ["Purple Aura"] = "紫色光环", ["Red Aura"] = "红色光环", ["Yellow Aura"] = "黄色光环",
        ["Common Aura"] = "普通光环", ["Electro"] = "电光", ["Purple Nova"] = "紫色新星", ["Astral Electro"] = "星界电光",
        ["Dark Electro"] = "黑暗电光", ["Frostfire Aura"] = "冰火光环", ["Nature's Wrath"] = "大自然之怒", ["Power Lightning"] = "能量闪电",
        ["Rare Aura"] = "稀有光环", ["Supernova"] = "超新星", ["Ultra Inferno"] = "终极炼狱", ["Ultra Mirage"] = "超级幻影",
        ["Astral Vortex"] = "星界漩涡", ["Aurora Crown"] = "极光王冠", ["Azure Tundra"] = "蔚蓝冰原", ["Celestial Ascension"] = "天界晋升",
        ["Cookie Crumble"] = "饼干碎屑", ["Cursed Chains"] = "被诅咒的锁链", ["Enchanted Mirage"] = "附魔幻影", ["Frozen Halo"] = "冰冻光环",
        ["Grand Supernova"] = "伟大超新星", ["Ice Sculptor's Halo"] = "冰雕塑师的光环", ["Lightning"] = "闪电",
        ["Peppermint Parade"] = "薄荷花车盛大游行", ["Peppermint Vortex"] = "薄荷漩涡", ["Sugar Rush"] = "糖分狂潮",
        ["Unstable Mirage"] = "不稳定幻影", ["Blizzard Titan"] = "暴风雪泰坦", ["Dark Lightning"] = "黑暗闪电", ["Dark Storm"] = "黑暗风暴",
        ["Entropic Blast"] = "熵能爆裂", ["Epic Aura"] = "史诗光环", ["Eternal Megastrike"] = "永恒巨击",
        ["Hades Soulfire"] = "哈迪斯灵魂之火", ["Harvest Breeze"] = "丰收之风", ["Harvest Crown"] = "丰收王冠",
        ["Haunted Overlord Aura"] = "灵异霸主光环", ["Inferno"] = "地狱火", ["Legendary Aura"] = "传奇光环",
        ["Mothership Reactor"] = "母舰反应堆", ["Muscle King"] = "肌肉之王", ["Mythic Aura"] = "神话光环",
        ["North Star Ascension"] = "北极之星升天", ["Olympian Champion"] = "奥林匹克冠军", ["Omega Ascension"] = "欧米茄之升",
        ["Overdrive Aura"] = "超载光环", ["Poseidon's Wrath"] = "波塞冬之怒", ["Prism Exchange"] = "棱镜兑换",
        ["Pumpkin Aura"] = "南瓜光环", ["Rainbow Aura"] = "彩虹光环", ["Spooky Aura"] = "恐怖光环",
        ["Sugar Star Ascension"] = "糖果之星的崛起", ["Vampire Aura"] = "吸血鬼光环", ["Voltage Aura"] = "电能光环",
        ["Zeus Thunderstorm"] = "宙斯雷暴", ["GoldenBarbell"] = "黄金杠铃", ["PurplePullups"] = "紫色引体向上",
        ["Concrete Barbell"] = "混凝土哑铃", ["Gingerbread Barbell"] = "姜饼杠铃", ["Halloween Barbell"] = "万圣节杠铃",
        ["Harvest Feast Barbell"] = "丰收集宴杠铃", ["Hell Barbell"] = "地狱杠铃", ["Permafrost Barbell"] = "永久冻土杠铃",
        ["Sleigh Barbell"] = "雪橇杠铃", ["Heavenly Dumbbell"] = "天界哑铃", ["Alien Bar"] = "外星酒吧",
        ["Apollo Sunforge Barbell"] = "阿波罗太阳熔炼杠铃", ["Ares Warforge Barbell"] = "阿瑞斯战争锻造杠铃",
        ["Cookie Crunch Dumbbell"] = "曲奇脆化哑铃", ["Crystal Handweight"] = "水晶哑铃", ["Frostforged Dumbbell"] = "冰霜锻造哑铃",
        ["Halloween Weight"] = "万圣节重量", ["Peppermint Dumbbell"] = "薄荷哑铃", ["Snowglobe Dumbbell"] = "雪景球哑铃",
        ["Hercules Lionbells"] = "大力神狮铃铛", ["Plasma Dumbbell"] = "等离子哑铃", ["Poseidon Tideweight"] = "波塞冬潮汐之重",
        ["Gem Treadmill"] = "宝石跑步机", ["Halloween Treadmill"] = "万圣节跑步机", ["Reindeer Express"] = "驯鹿快车",
        ["Toy Soldier Treadmill"] = "玩具士兵跑步机", ["Alien Treadmill"] = "外星跑步机", ["Hades Infernal Track"] = "哈迪斯地狱赛道",
        ["Zeus Stormrunner Treadmill"] = "宙斯风暴跑者跑步机", ["Lava Treadmill"] = "熔岩跑步机",
        ["Enchanted Pullup Bar"] = "魔法引体向上杠", ["Halloween Pullups"] = "万圣节引体向上", ["Obsidian Pull-Up"] = "黑曜石引体杆",
        ["Alien Pull-Up Bar"] = "外星人引体杆", ["Atlas Titan Pull-Up Bar"] = "阿特拉斯泰坦引体杆",
        ["Hermes Skyframe Pull-Up Bar"] = "赫尔墨斯天空框架引体杆", ["Celestial Bench Press"] = "天界卧推",
        ["Gilded Gingerbread Bench"] = "镀金姜饼长椅", ["The aura of a supernatural lord"] = "灵异霸主光环",
        ["Cookie Crumble Aura"] = "饼干碎屑光环", ["Sugar Star Ascension Aura"] = "糖果之星晋阶光环",
        ["Protein Bar"] = "蛋白棒", ["Energy Bar"] = "能量棒", ["TOUGH Bar"] = "健壮条", ["Protein Shake"] = "蛋白质奶昔",
        ["Energy Shake"] = "能量奶昔", ["ULTRA Shake"] = "超级奶昔", ["Protein Egg"] = "蛋白质蛋", ["Tropical Shake"] = "热带奶昔",
        ["Gingerbread Protein Cookie"] = "姜饼蛋白饼干", ["Candy Cane Energy Drink"] = "拐杖糖能量饮料",
        ["Santa Strength Shake"] = "圣诞老人力量奶昔", ["Snowberry Shake"] = "雪莓奶昔", ["Muscle Mints"] = "肌肉薄荷糖",
        ["Coal Protein"] = "煤炭蛋白", ["Starlight Shake"] = "星光之舞", ["Cinnamon Strength Shake"] = "肉桂能量奶昔",
        ["CookieCrumbleDumbbell"] = "曲奇脆化哑铃", ["GingerbreadBarbell"] = "姜饼杠铃",
    }
    local compactMap = nil
    local function lookupTranslation(name)
        if not name then return nil end
        local v = translationMap[name]
        if v then return v end
        if not compactMap then
            compactMap = {}
            for k, val in pairs(translationMap) do
                compactMap[(k:lower():gsub("[^%w]", ""))] = val
            end
        end
        return compactMap[(name:lower():gsub("[^%w]", ""))]
    end
    local function isEvolved(item)
        if not item then return false end
        local ev = item:FindFirstChild("evolved")
        return ev ~= nil and ev:IsA("BoolValue") and ev.Value == true
    end
    local itemNameCache = {}
    local function toChinese(name, itemType)
        local cacheKey = (itemType or "pet") .. "_" .. name
        local cached = itemNameCache[cacheKey]
        if cached then return cached end
        local translated = lookupTranslation(name)
        if translated then
            itemNameCache[cacheKey] = translated
            return translated
        end
        itemNameCache[cacheKey] = name
        return name
    end
    local function getAllItems()
        local allPets, allAuras = {}, {}
        local petCounts, auraCounts, skinCounts, itemCounts = {}, {}, {}, {}
        pcall(function()
            local plr = Players.LocalPlayer
            local pf = plr:FindFirstChild("petsFolder")
            if pf then
                for _, fn in ipairs(petFolders) do
                    local folder = pf:FindFirstChild(fn)
                    if folder then
                        for _, pet in ipairs(folder:GetChildren()) do
                            local name = pet.Name
                            table.insert(allPets, { name = name, instance = pet, folder = fn })
                            petCounts[name] = (petCounts[name] or 0) + 1
                        end
                    end
                end
            end
        end)
        pcall(function()
            local plr = Players.LocalPlayer
            local af = plr:FindFirstChild("powerUpsFolder")
            if af then
                for _, fn in ipairs(auraFolders) do
                    local folder = af:FindFirstChild(fn)
                    if folder then
                        for _, aura in ipairs(folder:GetChildren()) do
                            local name = aura.Name
                            table.insert(allAuras, { name = name, instance = aura, folder = fn })
                            auraCounts[name] = (auraCounts[name] or 0) + 1
                        end
                    end
                end
            end
        end)
        pcall(function()
            local plr = Players.LocalPlayer
            local sf = plr:FindFirstChild("machineSkinsFolder")
            if sf then
                for _, fn in ipairs(skinFolders) do
                    local folder = sf:FindFirstChild(fn)
                    if folder then
                        for _, skin in ipairs(folder:GetChildren()) do
                            local name = skin.Name
                            skinCounts[name] = (skinCounts[name] or 0) + 1
                        end
                    end
                end
            end
        end)
        pcall(function()
            local plr = Players.LocalPlayer
            local cf = plr:FindFirstChild("consumablesFolder")
            if cf then
                for _, inst in ipairs(cf:GetChildren()) do
                    local name = inst.Name
                    local cnt = 1
                    local v = inst:FindFirstChild("Count") or inst:FindFirstChild("count") or inst:FindFirstChild("Amount")
                    if v and v:IsA("ValueBase") then
                        cnt = tonumber(v.Value) or 1
                    elseif inst:IsA("ValueBase") then
                        local n = tonumber(inst.Value)
                        if n and n > 0 then cnt = n end
                    end
                    itemCounts[name] = (itemCounts[name] or 0) + cnt
                end
            end
        end)
        return allPets, allAuras, petCounts, auraCounts, skinCounts, itemCounts
    end
    local function getStatsText()
        local allPets, allAuras, _, _, skinCounts, itemCounts = getAllItems()
        local lines = {}
        local petMap, auraMap = {}, {}
        for _, p in ipairs(allPets) do
            local t = petMap[p.name] or { total = 0, evolved = 0 }
            t.total = t.total + 1
            if isEvolved(p.instance) then t.evolved = t.evolved + 1 end
            petMap[p.name] = t
        end
        for _, a in ipairs(allAuras) do
            local t = auraMap[a.name] or { total = 0, evolved = 0 }
            t.total = t.total + 1
            if isEvolved(a.instance) then t.evolved = t.evolved + 1 end
            auraMap[a.name] = t
        end
        for name, t in pairs(petMap) do
            table.insert(lines, "[宠]" .. toChinese(name, "pet") .. " x" .. t.total .. " (已进化 " .. t.evolved .. " / 未进化 " .. (t.total - t.evolved) .. ")")
        end
        for name, t in pairs(auraMap) do
            table.insert(lines, "[环]" .. toChinese(name, "aura") .. " x" .. t.total .. " (已进化 " .. t.evolved .. " / 未进化 " .. (t.total - t.evolved) .. ")")
        end
        for name, count in pairs(skinCounts) do
            table.insert(lines, "[皮]" .. toChinese(name, "skin") .. " x" .. count)
        end
        for name, count in pairs(itemCounts) do
            table.insert(lines, "[物]" .. toChinese(name, "item") .. " x" .. count)
        end
        if #lines == 0 then return "暂无宠物/光环/皮肤/物品" end
        table.sort(lines)
        return table.concat(lines, "\n")
    end
    local statsPara = Tab:Paragraph({
        Title = "拥有物品统计",
        Desc = "检测中...",
    })
    task.spawn(function()
        while Tab do
            pcall(function()
                statsPara:SetDesc(getStatsText())
            end)
            task.wait(0.5)
        end
    end)
    local listingMap = {}
    local function buildListingValues()
        local _, _, petCounts, auraCounts, skinCounts, itemCounts = getAllItems()
        local list = {}
        listingMap = {}
        for name, count in pairs(petCounts) do
            local text = "[宠]" .. toChinese(name, "pet") .. " (x" .. count .. ")"
            table.insert(list, text)
            listingMap[text] = { type = "pet", name = name, count = count }
        end
        for name, count in pairs(auraCounts) do
            local text = "[环]" .. toChinese(name, "aura") .. " (x" .. count .. ")"
            table.insert(list, text)
            listingMap[text] = { type = "aura", name = name, count = count }
        end
        for name, count in pairs(skinCounts) do
            local text = "[皮]" .. toChinese(name, "skin") .. " (x" .. count .. ")"
            table.insert(list, text)
            listingMap[text] = { type = "skin", name = name, count = count }
        end
        for name, count in pairs(itemCounts) do
            local text = "[物]" .. toChinese(name, "item") .. " (x" .. count .. ")"
            table.insert(list, text)
            listingMap[text] = { type = "item", name = name, count = count }
        end
        if #list == 0 then
            table.insert(list, "无可上架物品")
        end
        table.sort(list)
        return list
    end
    local ListingSection = Tab:Section({ Title = "摊位上架", Opened = true })
    local slotDropdowns = {}
    local slotSelected = {}
    local slotData = {}
    local slotPrices = { 1, 1, 1, 1 }
    local slotCounts = { 1, 1, 1, 1 }
    local initListingVals = buildListingValues()
    for i = 1, 4 do
        slotSelected[i] = ""
        slotData[i] = nil
        slotDropdowns[i] = ListingSection:Dropdown({
            Title = "槽位" .. i .. " 选择物品",
            Values = initListingVals,
            Default = "",
            Callback = function(val)
                slotSelected[i] = val
                slotData[i] = listingMap[val]
            end
        })
        ListingSection:Input({
            Title = "槽位" .. i .. " 价格",
            Placeholder = "1",
            Default = "1",
            Callback = function(val)
                local n = tonumber(val)
                if n and n > 0 then slotPrices[i] = math.floor(n) end
            end
        })
        ListingSection:Input({
            Title = "槽位" .. i .. " 数量(仅物品)",
            Placeholder = "1",
            Default = "1",
            Callback = function(val)
                local n = tonumber(val)
                if n and n > 0 then slotCounts[i] = math.floor(n) end
            end
        })
    end
    local function findAvailableInstance(itemType, name)
        local plr = Players.LocalPlayer
        if itemType == "pet" then
            local pf = plr:FindFirstChild("petsFolder")
            if pf then
                for _, fn in ipairs(petFolders) do
                    local f = pf:FindFirstChild(fn)
                    if f then
                        local inst = f:FindFirstChild(name) or f:FindFirstChild(name, true)
                        if inst then return inst end
                    end
                end
            end
        elseif itemType == "aura" then
            local af = plr:FindFirstChild("powerUpsFolder")
            if af then
                for _, fn in ipairs(auraFolders) do
                    local f = af:FindFirstChild(fn)
                    if f then
                        local inst = f:FindFirstChild(name) or f:FindFirstChild(name, true)
                        if inst then return inst end
                    end
                end
            end
        elseif itemType == "skin" then
            local sf = plr:FindFirstChild("machineSkinsFolder")
            if sf then
                for _, fn in ipairs(skinFolders) do
                    local f = sf:FindFirstChild(fn)
                    if f then
                        local inst = f:FindFirstChild(name) or f:FindFirstChild(name, true)
                        if inst then return inst end
                    end
                end
            end
        end
        return nil
    end
    local function extractListingId(res)
        if type(res) == "string" then
            local id = res:match("[%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+")
            if id then return id end
        elseif type(res) == "table" then
            for _, v in pairs(res) do
                if type(v) == "string" then
                    local id = v:match("[%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+")
                    if id then return id end
                end
            end
        end
        return nil
    end
    ListingSection:Button({
        Title = "上架选中商品",
        Callback = function()
            if listingThread then pcall(task.cancel, listingThread) listingThread = nil end
            listingThread = task.spawn(function()
                local ev = getTradeEvent()
                if not ev then return end
                for i = 1, 4 do
                    local info = slotData[i]
                    if not info and slotSelected[i] ~= "" then
                        info = listingMap[slotSelected[i]]
                    end
                    if info then
                        local price = slotPrices[i]
                        local key = info.type .. "_" .. info.name
                        if info.type == "pet" or info.type == "aura" or info.type == "skin" then
                            local inst = findAvailableInstance(info.type, info.name)
                            if inst then
                                local ok, res = pcall(function()
                                    return ev:InvokeServer("CreateListing", { Item = inst, Price = price })
                                end)
                                if ok then
                                    local lid = extractListingId(res)
                                    if lid then
                                        capturedListingIds[lid] = true
                                        listingIdByKey[key] = lid
                                    end
                                end
                                task.wait(0.3)
                            end
                        elseif info.type == "item" then
                            local ok, res = pcall(function()
                                return ev:InvokeServer("CreateListing", { Price = price, Consumable = info.name, Count = slotCounts[i] })
                            end)
                            if ok then
                                local lid = extractListingId(res)
                                if lid then
                                    capturedListingIds[lid] = true
                                    listingIdByKey[key] = lid
                                end
                            end
                            task.wait(0.3)
                        end
                        slotSelected[i] = ""
                        slotData[i] = nil
                    end
                end
            end)
        end
    })
    ListingSection:Button({
        Title = "刷新下拉菜单",
        Callback = function()
            local vals = buildListingValues()
            for i = 1, 4 do
                slotSelected[i] = ""
                slotData[i] = nil
                local dd = slotDropdowns[i]
                if dd then
                    pcall(function()
                        if dd.Set then dd:Set("") end
                    end)
                    pcall(function()
                        if dd.SetValue then dd:SetValue("") end
                    end)
                    pcall(function()
                        if dd.SetSelected then dd:SetSelected("") end
                    end)
                    pcall(function()
                        if dd.Clear then dd:Clear() end
                    end)
                    pcall(function()
                        if dd.Refresh then
                            dd:Refresh(vals)
                        elseif dd.SetValues then
                            dd:SetValues(vals)
                        elseif dd.Update then
                            dd:Update({ Values = vals, Default = "" })
                        end
                    end)
                    pcall(function()
                        if dd.Set then dd:Set("") end
                    end)
                    pcall(function()
                        if dd.SetValue then dd:SetValue("") end
                    end)
                end
            end
        end
    })
    local function addIdFromString(str, out)
        if type(str) ~= "string" or str == "" then return end
        for id in str:gmatch("[%x]+%-[%x]+%-[%x]+%-[%x]+%-[%x]+") do
            out[id] = true
        end
    end
    local function scanListingIdsFromObj(obj, out)
        if not obj then return end
        pcall(function()
            for k, v in pairs(obj:GetAttributes()) do
                addIdFromString(tostring(v), out)
            end
        end)
        pcall(function()
            addIdFromString(obj.Name, out)
        end)
        local ok, descendants = pcall(function()
            return obj:GetDescendants()
        end)
        if not ok then return end
        for _, d in ipairs(descendants) do
            pcall(function()
                addIdFromString(d.Name, out)
            end)
            pcall(function()
                if d:IsA("ValueBase") then
                    addIdFromString(tostring(d.Value), out)
                elseif d:IsA("ObjectValue") and d.Value then
                    addIdFromString(d.Value.Name, out)
                elseif d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                    addIdFromString(tostring(d.Text), out)
                end
            end)
        end
    end
    ListingSection:Button({
        Title = "下架选中物品",
        Callback = function()
            if removeThread then pcall(task.cancel, removeThread) removeThread = nil end
            removeThread = task.spawn(function()
                local ev = getTradeEvent()
                if not ev then return end
                local idsToRemove = {}
                local hasSelected = false
                for i = 1, 4 do
                    local info = slotData[i]
                    if not info and slotSelected[i] ~= "" then
                        info = listingMap[slotSelected[i]]
                    end
                    if info then
                        hasSelected = true
                        local key = info.type .. "_" .. info.name
                        local lid = listingIdByKey[key]
                        if lid then
                            idsToRemove[lid] = true
                            listingIdByKey[key] = nil
                        end
                    end
                end
                if not hasSelected then
                    for id in pairs(capturedListingIds) do
                        idsToRemove[id] = true
                    end
                end
                if next(idsToRemove) == nil then
                    local data = scanStalls()
                    if data and data.ownedId and data.stallById[data.ownedId] then
                        scanListingIdsFromObj(data.stallById[data.ownedId], idsToRemove)
                    end
                    local plr = Players.LocalPlayer
                    scanListingIdsFromObj(plr, idsToRemove)
                    local pg = plr:FindFirstChild("PlayerGui")
                    if pg then scanListingIdsFromObj(pg, idsToRemove) end
                end
                for id in pairs(idsToRemove) do
                    pcall(function()
                        ev:InvokeServer("RemoveListing", { ListingId = id })
                    end)
                    capturedListingIds[id] = nil
                    task.wait(0.25)
                end
                for i = 1, 4 do
                    slotSelected[i] = ""
                    slotData[i] = nil
                end
            end)
        end
    })
end
local RunService = game:GetService("RunService")
local FastTrain
do
    local lp = Players.LocalPlayer
    local muscleEvent
    local Strength
    task.spawn(function()
        muscleEvent = lp:WaitForChild("muscleEvent")
    end)
    task.spawn(function()
        local ls = lp:WaitForChild("leaderstats")
        Strength = ls:WaitForChild("Strength")
    end)
    local CONFIG = {
        Rate = 500,
        TokenBurst = 20,
    }
    local state = {
        running = false,
        tokens = 0,
        lastTick = os.clock(),
        sendRate = CONFIG.Rate,
        lastControlAt = 0,
        lastStrength = 0,
        stalledCount = 0,
    }
    local function unlockTools()
        local tools = {
            { name = "Weight", prop = "repTime" },
            { name = "Pushups", prop = "repTime" },
            { name = "Situps", prop = "repTime" },
            { name = "Handstands", prop = "repTime" },
        }
        local function process(container)
            for _, toolData in ipairs(tools) do
                local tool = container:FindFirstChild(toolData.name)
                if tool then
                    local timeObj = tool:FindFirstChild(toolData.prop)
                    if timeObj then
                        timeObj.Value = 0
                    end
                end
            end
        end
        local backpack = lp:FindFirstChild("Backpack")
        if backpack then process(backpack) end
        local char = lp.Character
        if char then process(char) end
    end
    RunService.Heartbeat:Connect(unlockTools)
    local function updateRate(now)
        if now - state.lastControlAt < 0.5 then return end
        state.lastControlAt = now
        if not Strength then return end
        local currentStr = Strength.Value
        if currentStr > state.lastStrength then
            state.stalledCount = 0
            state.sendRate = math.min(CONFIG.Rate, state.sendRate + 50)
        else
            state.stalledCount = state.stalledCount + 1
        end
        if state.stalledCount >= 2 then
            state.sendRate = math.max(100, state.sendRate - 100)
            state.stalledCount = 0
            state.tokens = 0
        end
        state.lastStrength = currentStr
    end
    RunService.Heartbeat:Connect(function()
        if not state.running then return end
        if not muscleEvent then return end
        local now = os.clock()
        local dt = now - state.lastTick
        state.lastTick = now
        updateRate(now)
        state.tokens = math.min(CONFIG.TokenBurst, state.tokens + state.sendRate * dt)
        local char = lp.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health > 0 then
            local sent = 0
            while state.tokens >= 1 do
                muscleEvent:FireServer("rep")
                state.tokens = state.tokens - 1
                sent = sent + 1
                if sent >= CONFIG.TokenBurst then break end
            end
        else
            state.tokens = 0
        end
    end)
    FastTrain = {}
    function FastTrain.SetRate(rate)
        local n = tonumber(rate)
        if n and n > 0 then
            CONFIG.Rate = math.floor(n)
            if state.sendRate > CONFIG.Rate then
                state.sendRate = CONFIG.Rate
            end
        end
    end
    function FastTrain.Start()
        if state.running then return end
        state.running = true
        state.lastTick = os.clock()
        state.lastControlAt = os.clock()
        state.sendRate = CONFIG.Rate
        state.tokens = 0
        if Strength then
            state.lastStrength = Strength.Value
        end
    end
    function FastTrain.Stop()
        state.running = false
        state.tokens = 0
    end
    function FastTrain.IsRunning()
        return state.running
    end
end
Tabs.BossExclusive = Tabs:Create("头目专属", "crown")
do
    local Tab = Tabs.BossExclusive
    local statusPara_strength = Tab:Paragraph({
        Title = "力量 & 重生",
        Desc = "计算中...",
    })
    local autoRebirthCallback
    Tab:Toggle({
        Title = "自动重生",
        Default = false,
        Callback = function(state)
            autoRebirthCallback(state)
        end
    })
    local rebirthEstimatePara = Tab:Paragraph({
        Title = "重生",
        Desc = "自动重生未开启",
    })
    local autoRebirthEnabled = false
    local autoRebirthThread = nil
    local rebirthStats = { count = 0, startTime = 0 }
    local function calculateRequiredStrength()
        local player = Players.LocalPlayer
        local rebirths = player.leaderstats.Rebirths.Value
        local baseRequired = 10000 + 5000 * rebirths
        return math.max(1, math.floor(baseRequired * 0.5))
    end
    task.spawn(function()
        while true do
            task.wait(0.5)
            pcall(function()
                local player = Players.LocalPlayer
                local requiredStrength = calculateRequiredStrength()
                local currentStrength = player.leaderstats.Strength.Value
                statusPara_strength:SetDesc("当前力量: " .. math.floor(currentStrength) .. " | 重生需要: " .. math.floor(requiredStrength))
            end)
        end
    end)
    autoRebirthCallback = function(state)
        autoRebirthEnabled = state
        if autoRebirthThread then
            task.cancel(autoRebirthThread)
            autoRebirthThread = nil
        end
        if state then
            rebirthStats.count = 0
            rebirthStats.startTime = 0
            autoRebirthThread = task.spawn(function()
                while autoRebirthEnabled do
                    local ok, err = pcall(function()
                        local player = Players.LocalPlayer
                        local leaderstats = player:FindFirstChild("leaderstats")
                        if not leaderstats then return end
                        local strengthStat = leaderstats:FindFirstChild("Strength")
                        local rebirthsStat = leaderstats:FindFirstChild("Rebirths")
                        if not strengthStat or not rebirthsStat then return end
                        local required = calculateRequiredStrength()
                        local current = strengthStat.Value
                        local rEvents = ReplicatedStorage:WaitForChild("rEvents")
                        if current < required then
                            for i = 1, 15 do
                                player.muscleEvent:FireServer("rep")
                            end
                        else
                            task.wait(1)
                            rEvents.rebirthRemote:InvokeServer("rebirthRequest")
                            rebirthStats.count = rebirthStats.count + 1
                            if rebirthStats.count == 1 then
                                rebirthStats.startTime = os.clock()
                            end
                            task.wait(2)
                        end
                    end)
                    if not ok then
                        print("[自动重生] 错误: " .. tostring(err))
                    end
                    task.wait()
                end
            end)
        end
    end
    task.spawn(function()
        while true do
            task.wait(1)
            pcall(function()
                if not autoRebirthEnabled then
                    rebirthEstimatePara:SetDesc("自动重生未开启")
                    return
                end
                local player = Players.LocalPlayer
                local leaderstats = player:FindFirstChild("leaderstats")
                if not leaderstats then return end
                local rebirthsStat = leaderstats:FindFirstChild("Rebirths")
                if not rebirthsStat then return end
                local currentRebirths = rebirthsStat.Value
                if rebirthStats.count > 0 and rebirthStats.startTime > 0 then
                    local elapsed = os.clock() - rebirthStats.startTime
                    local avgInterval = elapsed / rebirthStats.count
                    local perDay = math.floor(86400 / avgInterval)
                    rebirthEstimatePara:SetDesc("当前重生: " .. currentRebirths .. "\n今天约 " .. perDay .. " 次")
                else
                    rebirthEstimatePara:SetDesc("当前重生: " .. currentRebirths .. " | 计算中...")
                end
            end)
        end
    end)
    local fastWorkCallback
    Tab:Input({
        Title = "自定义锻炼倍数",
        Placeholder = "500",
        Default = "500",
        Callback = function(v)
            FastTrain.SetRate(v)
        end
    })
    Tab:Toggle({
        Title = "快速锻炼",
        Desc = "开启前自己装备宠物",
        Default = false,
        Callback = function(state)
            fastWorkCallback(state)
        end
    })
    local strengthEstimatePara = Tab:Paragraph({
        Title = "力量",
        Desc = "快速锻炼未开启",
    })
    local fastWorkEnabled = false
    local strengthStats = { startTime = 0, startStrength = 0 }
    fastWorkCallback = function(state)
        fastWorkEnabled = state
        if state then
            local player = Players.LocalPlayer
            strengthStats.startTime = os.clock()
            strengthStats.startStrength = player.leaderstats.Strength.Value
            FastTrain.Start()
        else
            FastTrain.Stop()
        end
    end
    task.spawn(function()
        while true do
            task.wait(1)
            pcall(function()
                if not fastWorkEnabled then
                    strengthEstimatePara:SetDesc("快速锻炼未开启")
                    return
                end
                local player = Players.LocalPlayer
                local leaderstats = player:FindFirstChild("leaderstats")
                if not leaderstats then return end
                local strengthStat = leaderstats:FindFirstChild("Strength")
                if not strengthStat then return end
                local currentStrength = strengthStat.Value
                if strengthStats.startTime > 0 then
                    local elapsed = os.clock() - strengthStats.startTime
                    local gained = currentStrength - strengthStats.startStrength
                    if elapsed > 3 and gained > 0 then
                        local perSecond = gained / elapsed
                        local perDay = math.floor(perSecond * 86400)
                        strengthEstimatePara:SetDesc("当前力量: " .. math.floor(currentStrength) .. "\n今天约 " .. perDay .. " 力量")
                    else
                        strengthEstimatePara:SetDesc("当前力量: " .. math.floor(currentStrength) .. " | 计算中...")
                    end
                else
                    strengthEstimatePara:SetDesc("当前力量: " .. math.floor(currentStrength) .. " | 计算中...")
                end
            end)
        end
    end)
    local autoEatEggCallback
    Tab:Toggle({
        Title = "自动吃蛋",
        Default = false,
        Callback = function(s)
            autoEatEggCallback(s)
        end
    })
    local autoEatEgg = false
    autoEatEggCallback = function(s)
        autoEatEgg = s
        if s then
            task.spawn(function()
                while autoEatEgg do
                    pcall(function()
                        local player = Players.LocalPlayer
                        local hasBuff = false
                        local boostFolder = player:FindFirstChild("boostTimersFolder")
                        if boostFolder and boostFolder:FindFirstChild("Protein Egg") then
                            hasBuff = true
                        end
                        if hasBuff then return end
                        local char = player.Character
                        if not char then return end
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if not hum then return end
                        local egg = player.Backpack:FindFirstChild("Protein Egg")
                        if not egg and getnilinstances then
                            for _, obj in ipairs(getnilinstances()) do
                                if obj.Name == "Protein Egg" and obj:IsA("Tool") then
                                    egg = obj
                                    break
                                end
                            end
                        end
                        if not egg then return end
                        hum:EquipTool(egg)
                        task.wait(0.2)
                        if player:FindFirstChild("muscleEvent") then
                            player.muscleEvent:FireServer("proteinEgg", egg)
                        end
                        task.wait(0.1)
                        if egg.Parent == char then
                            pcall(function() egg:Activate() end)
                        end
                        task.wait(0.1)
                        local consumables = player:FindFirstChild("consumablesFolder")
                        if consumables then
                            local eggEntry = consumables:FindFirstChild("Protein Egg")
                            if eggEntry and player:FindFirstChild("muscleEvent") then
                                player.muscleEvent:FireServer("proteinEgg", eggEntry)
                            end
                        end
                    end)
                    task.wait(1)
                end
            end)
        end
    end
    local customSpeedValue = 16
    local autoLockSpeed = false
    Tab:Input({
        Title = "自定义锁定速度",
        Placeholder = "默认16",
        Default = "16",
        Callback = function(val)
            local num = tonumber(val)
            if num then customSpeedValue = num end
        end
    })
    Tab:Toggle({
        Title = "自动锁定自定义速度",
        Default = false,
        Callback = function(state)
            autoLockSpeed = state
            if state then
                task.spawn(function()
                    while autoLockSpeed do
                        pcall(function()
                            local char = Players.LocalPlayer.Character
                            if char and char:FindFirstChild("Humanoid") then
                                char.Humanoid.WalkSpeed = customSpeedValue
                            end
                        end)
                        task.wait()
                    end
                end)
            end
        end
    })
end
Tabs.Bao = Tabs:Create("包功能", "package")
do
    local Tab = Tabs.Bao
    local statusPara_strength = Tab:Paragraph({
        Title = "力量 & 重生",
        Desc = "计算中...",
    })
    local statusPara_pets = Tab:Paragraph({
        Title = "宠物槽位",
        Desc = "计算中...",
    })
    local statusPara_equip = Tab:Paragraph({
        Title = "装备详情",
        Desc = "检测中...",
    })
    local autoRebirthCallback
    Tab:Toggle({
        Title = "自动重生",
        Default = false,
        Callback = function(state)
            autoRebirthCallback(state)
        end
    })
    local rebirthEstimatePara = Tab:Paragraph({
        Title = "重生",
        Desc = "自动重生未开启",
    })
    local TRIBAL_NAME = "Tribal Overlord"
    local SWIFT_NAME = "Swift Samurai"
    local autoRebirthEnabled = false
    local autoRebirthThread = nil
    local rebirthStats = { count = 0, startTime = 0 }
    local statusData = {
        requiredStrength = 0,
        maxSlots = 0,
        tribalCount = 0,
        swiftCount = 0,
        currentStrength = 0,
        equipList = {},
    }
    local function calculateRequiredStrength()
        local player = Players.LocalPlayer
        local rebirths = player.leaderstats.Rebirths.Value
        local baseRequired = 10000 + 5000 * rebirths
        return math.max(1, math.floor(baseRequired * 0.5))
    end
    local function getEquippedMaxSlots()
        local equipped = Players.LocalPlayer:FindFirstChild("equippedPets")
        if not equipped then return 0 end
        local count = 0
        for _, child in ipairs(equipped:GetChildren()) do
            if child:IsA("ValueBase") and child.Name:match("^pet%d+$") then
                count = count + 1
            end
        end
        return count
    end
    local function getEquippedPetName(slotIndex)
        local equipped = Players.LocalPlayer:FindFirstChild("equippedPets")
        if not equipped then return "" end
        local slot = equipped:FindFirstChild("pet" .. slotIndex)
        if slot and slot:IsA("ValueBase") then
            local val = slot.Value
            if val == nil then return "" end
            return tostring(val)
        end
        return ""
    end
    local function countUniquePets(petName)
        local player = Players.LocalPlayer
        local petsFolder = player:FindFirstChild("petsFolder")
        if not petsFolder then return 0 end
        local unique = petsFolder:FindFirstChild("Unique")
        if not unique then return 0 end
        local count = 0
        for _, pet in ipairs(unique:GetChildren()) do
            if pet.Name == petName then
                count = count + 1
            end
        end
        return count
    end
    local function findAllPets(name)
        local result = {}
        local folder = Players.LocalPlayer:FindFirstChild("petsFolder")
        if not folder then return result end
        for _, child in ipairs(folder:GetDescendants()) do
            if child.Name == name then
                table.insert(result, child)
            end
        end
        return result
    end
    local function unequipAllPets()
        pcall(function()
            local player = Players.LocalPlayer
            local eq = player:FindFirstChild("equippedPets")
            if not eq then return end
            local rEvents = ReplicatedStorage:WaitForChild("rEvents")
            for _, slot in ipairs(eq:GetChildren()) do
                if slot:IsA("ValueBase") and slot.Value then
                    local petName = tostring(slot.Value)
                    if petName ~= "nil" and petName ~= "" and petName ~= "Instance" then
                        for _, pet in ipairs(findAllPets(petName)) do
                            rEvents.equipPetEvent:FireServer("unequipPet", pet)
                        end
                    end
                end
            end
        end)
    end
    local function equipAllPets(petName)
        local pets = findAllPets(petName)
        local rEvents = ReplicatedStorage:WaitForChild("rEvents")
        for i, pet in ipairs(pets) do
            rEvents.equipPetEvent:FireServer("equipPet", pet)
            if i % 3 == 0 then task.wait() end
        end
    end
    task.spawn(function()
        while true do
            task.wait(0.5)
            pcall(function()
                local player = Players.LocalPlayer
                statusData.requiredStrength = calculateRequiredStrength()
                statusData.maxSlots = getEquippedMaxSlots()
                statusData.tribalCount = countUniquePets(TRIBAL_NAME)
                statusData.swiftCount = countUniquePets(SWIFT_NAME)
                statusData.currentStrength = player.leaderstats.Strength.Value
                local equipList = {}
                for i = 1, statusData.maxSlots do
                    local slotName = getEquippedPetName(i)
                    equipList[i] = (slotName ~= "" and slotName ~= "nil") and slotName or "空"
                end
                statusData.equipList = equipList
                statusPara_strength:SetDesc(
                    "当前力量: " .. math.floor(statusData.currentStrength) ..
                    " | 重生需要: " .. math.floor(statusData.requiredStrength)
                )
                statusPara_pets:SetDesc(
                    "槽位数量: " .. statusData.maxSlots ..
                    " | Unique中 Tribal: " .. statusData.tribalCount ..
                    " | Swift: " .. statusData.swiftCount
                )
                local equipStr = ""
                for i = 1, statusData.maxSlots do
                    equipStr = equipStr .. "pet" .. i .. "=" .. equipList[i]
                    if i < statusData.maxSlots then equipStr = equipStr .. " | " end
                end
                statusPara_equip:SetDesc(equipStr)
            end)
        end
    end)
    autoRebirthCallback = function(state)
        autoRebirthEnabled = state
        if autoRebirthThread then
            task.cancel(autoRebirthThread)
            autoRebirthThread = nil
        end
        if state then
            rebirthStats.count = 0
            rebirthStats.startTime = 0
            autoRebirthThread = task.spawn(function()
                while autoRebirthEnabled do
                    local ok, err = pcall(function()
                        local player = Players.LocalPlayer
                        local leaderstats = player:FindFirstChild("leaderstats")
                        if not leaderstats then return end
                        local strengthStat = leaderstats:FindFirstChild("Strength")
                        local rebirthsStat = leaderstats:FindFirstChild("Rebirths")
                        if not strengthStat or not rebirthsStat then return end
                        local required = calculateRequiredStrength()
                        local current = strengthStat.Value
                        local rEvents = ReplicatedStorage:WaitForChild("rEvents")
                        local equippedNames = {}
                        pcall(function()
                            local eq = player:FindFirstChild("equippedPets")
                            if eq then
                                for _, slot in ipairs(eq:GetChildren()) do
                                    if slot:IsA("ValueBase") and slot.Value then
                                        local name = tostring(slot.Value)
                                        if name ~= "nil" and name ~= "" and name ~= "Instance" then
                                            table.insert(equippedNames, name)
                                        end
                                    end
                                end
                            end
                        end)
                        local function allEquipped(targetName)
                            if #equippedNames == 0 then return false end
                            for _, name in ipairs(equippedNames) do
                                if name ~= targetName then return false end
                            end
                            return true
                        end
                        if current < required then
                            if not allEquipped(SWIFT_NAME) then
                                unequipAllPets()
                                task.wait()
                                equipAllPets(SWIFT_NAME)
                            end
                            for i = 1, 15 do
                                player.muscleEvent:FireServer("rep")
                            end
                        else
                            if not allEquipped(TRIBAL_NAME) then
                                unequipAllPets()
                                task.wait()
                                equipAllPets(TRIBAL_NAME)
                            end
                            rEvents.rebirthRemote:InvokeServer("rebirthRequest")
                            rebirthStats.count = rebirthStats.count + 1
                            if rebirthStats.count == 1 then
                                rebirthStats.startTime = os.clock()
                            end
                        end
                    end)
                    if not ok then
                        print("[自动重生] 错误: " .. tostring(err))
                    end
                    task.wait()
                end
            end)
        end
    end
    task.spawn(function()
        while true do
            task.wait(1)
            pcall(function()
                if not autoRebirthEnabled then
                    rebirthEstimatePara:SetDesc("自动重生未开启")
                    return
                end
                local player = Players.LocalPlayer
                local leaderstats = player:FindFirstChild("leaderstats")
                if not leaderstats then return end
                local rebirthsStat = leaderstats:FindFirstChild("Rebirths")
                if not rebirthsStat then return end
                local currentRebirths = rebirthsStat.Value
                if rebirthStats.count > 0 and rebirthStats.startTime > 0 then
                    local elapsed = os.clock() - rebirthStats.startTime
                    local avgInterval = elapsed / rebirthStats.count
                    local perDay = math.floor(86400 / avgInterval)
                    rebirthEstimatePara:SetDesc("当前重生: " .. currentRebirths .. "\n今天约 " .. perDay .. " 次")
                else
                    rebirthEstimatePara:SetDesc("当前重生: " .. currentRebirths .. " | 计算中...")
                end
            end)
        end
    end)
    local fastWorkCallback
    Tab:Input({
        Title = "自定义锻炼倍数",
        Placeholder = "500",
        Default = "500",
        Callback = function(v)
            FastTrain.SetRate(v)
        end
    })
    Tab:Toggle({
        Title = "快速锻炼",
        Desc = "开启前自己装备宠物",
        Default = false,
        Callback = function(state)
            fastWorkCallback(state)
        end
    })
    local strengthEstimatePara = Tab:Paragraph({
        Title = "力量",
        Desc = "快速锻炼未开启",
    })
    local fastWorkEnabled = false
    local strengthStats = { startTime = 0, startStrength = 0 }
    fastWorkCallback = function(state)
        fastWorkEnabled = state
        if state then
            local player = Players.LocalPlayer
            strengthStats.startTime = os.clock()
            strengthStats.startStrength = player.leaderstats.Strength.Value
            pcall(function()
                local eq = player:FindFirstChild("equippedPets")
                local allSwift = true
                local hasSlot = false
                if eq then
                    for _, slot in ipairs(eq:GetChildren()) do
                        if slot:IsA("ValueBase") and slot.Name:match("^pet%d+$") then
                            hasSlot = true
                            local val = slot.Value
                            if val then
                                local name = tostring(val)
                                if name ~= "nil" and name ~= "" and name ~= "Instance" and name ~= "Swift Samurai" then
                                    allSwift = false
                                    break
                                end
                            else
                                allSwift = false
                                break
                            end
                        end
                    end
                end
                if not hasSlot then allSwift = false end
                if not allSwift then
                    local eq2 = player:FindFirstChild("equippedPets")
                    if eq2 then
                        local rEvents = ReplicatedStorage:WaitForChild("rEvents")
                        for _, slot in ipairs(eq2:GetChildren()) do
                            if slot:IsA("ValueBase") and slot.Value then
                                local petName = tostring(slot.Value)
                                if petName ~= "nil" and petName ~= "" and petName ~= "Instance" then
                                    local folder = player:FindFirstChild("petsFolder")
                                    if folder then
                                        for _, child in ipairs(folder:GetDescendants()) do
                                            if child.Name == petName then
                                                rEvents.equipPetEvent:FireServer("unequipPet", child)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait()
                    local folder = player:FindFirstChild("petsFolder")
                    if folder then
                        local rEvents = ReplicatedStorage:WaitForChild("rEvents")
                        local pets = {}
                        for _, child in ipairs(folder:GetDescendants()) do
                            if child.Name == "Swift Samurai" then
                                table.insert(pets, child)
                            end
                        end
                        for i, pet in ipairs(pets) do
                            rEvents.equipPetEvent:FireServer("equipPet", pet)
                            if i % 3 == 0 then task.wait() end
                        end
                    end
                end
            end)
            FastTrain.Start()
        else
            FastTrain.Stop()
        end
    end
    task.spawn(function()
        while true do
            task.wait(1)
            pcall(function()
                if not fastWorkEnabled then
                    strengthEstimatePara:SetDesc("快速锻炼未开启")
                    return
                end
                local player = Players.LocalPlayer
                local leaderstats = player:FindFirstChild("leaderstats")
                if not leaderstats then return end
                local strengthStat = leaderstats:FindFirstChild("Strength")
                if not strengthStat then return end
                local currentStrength = strengthStat.Value
                if strengthStats.startTime > 0 then
                    local elapsed = os.clock() - strengthStats.startTime
                    local gained = currentStrength - strengthStats.startStrength
                    if elapsed > 3 and gained > 0 then
                        local perSecond = gained / elapsed
                        local perDay = math.floor(perSecond * 86400)
                        strengthEstimatePara:SetDesc("当前力量: " .. math.floor(currentStrength) .. "\n今天约 " .. perDay .. " 力量")
                    else
                        strengthEstimatePara:SetDesc("当前力量: " .. math.floor(currentStrength) .. " | 计算中...")
                    end
                else
                    strengthEstimatePara:SetDesc("当前力量: " .. math.floor(currentStrength) .. " | 计算中...")
                end
            end)
        end
    end)
    local fpsCallback
    Tab:Button({
        Title = "减少延迟",
        Callback = function()
            fpsCallback()
        end
    })
    fpsCallback = function()
        pcall(function()
            local Lighting = game:GetService("Lighting")
            local Players = game:GetService("Players")
            local localPlayer = Players.LocalPlayer
            settings().Rendering.QualityLevel = 0
            settings().Physics.PhysicsEnvironmentalThrottle = 3
            Lighting.Brightness = 0
            Lighting.Ambient = Color3.new(0, 0, 0)
            Lighting.OutdoorAmbient = Color3.new(0, 0, 0)
            Lighting.GlobalShadows = false
            Lighting.ClockTime = 0
            Lighting.FogEnd = 30
            Lighting.FogStart = 0
            for _, child in ipairs(Lighting:GetChildren()) do
                pcall(function()
                    child:Destroy()
                end)
            end
            for _, desc in ipairs(workspace:GetDescendants()) do
                if desc:IsA("BasePart") then
                    desc.Transparency = 1
                    desc.CanCollide = false
                    desc.CastShadow = false
                else
                    pcall(function()
                        if desc.Name ~= localPlayer.Name then
                            desc:Destroy()
                        end
                    end)
                end
            end
            for _, otherPlayer in ipairs(Players:GetPlayers()) do
                if otherPlayer ~= localPlayer and otherPlayer.Character then
                    pcall(function()
                        otherPlayer.Character:Destroy()
                    end)
                end
            end
            if localPlayer.PlayerGui then
                for _, desc in ipairs(localPlayer.PlayerGui:GetDescendants()) do
                    pcall(function()
                        desc:Destroy()
                    end)
                end
            end
            if localPlayer.Character then
                for _, desc in ipairs(localPlayer.Character:GetDescendants()) do
                    if desc:IsA("BasePart") then
                        desc.Transparency = 1
                    end
                end
            end
        end)
    end
    local fpsCallback2
    Tab:Button({
        Title = "减少延迟②",
        Callback = function()
            fpsCallback2()
        end
    })
    fpsCallback2 = function()
        if getgenv().ReduceLag2_Active then
            getgenv().ReduceLag2_Active = false
            return
        end
        getgenv().ReduceLag2_Active = true
        pcall(function()
            game:GetService("Lighting").ClockTime = 0
            for _, d in pairs(game:GetDescendants()) do
                if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
                    d.Enabled = false
                elseif d:IsA("Decal") or d:IsA("Texture") then
                    d.Transparency = 1
                elseif d:IsA("PointLight") or d:IsA("SurfaceLight") or d:IsA("SpotLight") then
                    d.Enabled = false
                elseif d:IsA("Sound") then
                    d.Stop()
                    d.Volume = 0
                elseif d:IsA("Accessory") or d:IsA("Clothing") then
                    d:Destroy()
                elseif d:IsA("Explosion") then
                    d:Destroy()
                end
            end
            local L = game:GetService("Lighting")
            L.GlobalShadows = false
            L.FogEnd = 10000000000
            L.Brightness = 0
            L.EnvironmentDiffuseScale = 0
            L.EnvironmentSpecularScale = 0
            for _, c in pairs(L:GetChildren()) do
                if c:IsA("BlurEffect") or c:IsA("SunRaysEffect") or c:IsA("ColorCorrectionEffect") or c:IsA("BloomEffect") or c:IsA("DepthOfFieldEffect") then
                    c.Enabled = false
                end
            end
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
            settings().Rendering.EagerBulkExecution = true
            settings().Rendering.ReloadAssets = false
            for _, d in pairs(workspace:GetDescendants()) do
                if d:IsA("BasePart") and not d.Parent:FindFirstChild("Humanoid") then
                    d.Material = Enum.Material.SmoothPlastic
                    d.Reflectance = 0
                    d.CastShadow = false
                elseif d:IsA("MeshPart") or d:IsA("SpecialMesh") then
                    d.Enabled = false
                end
            end
        end)
    end
    local autoEatEggCallback
    Tab:Toggle({
        Title = "自动吃蛋",
        Default = false,
        Callback = function(s)
            autoEatEggCallback(s)
        end
    })
    local autoEatEgg = false
    autoEatEggCallback = function(s)
        autoEatEgg = s
        if s then
            task.spawn(function()
                while autoEatEgg do
                    pcall(function()
                        local player = Players.LocalPlayer
                        local hasBuff = false
                        local boostFolder = player:FindFirstChild("boostTimersFolder")
                        if boostFolder and boostFolder:FindFirstChild("Protein Egg") then
                            hasBuff = true
                        end
                        if hasBuff then return end
                        local char = player.Character
                        if not char then return end
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if not hum then return end
                        local egg = player.Backpack:FindFirstChild("Protein Egg")
                        if not egg and getnilinstances then
                            for _, obj in ipairs(getnilinstances()) do
                                if obj.Name == "Protein Egg" and obj:IsA("Tool") then
                                    egg = obj
                                    break
                                end
                            end
                        end
                        if not egg then return end
                        hum:EquipTool(egg)
                        task.wait(0.2)
                        if player:FindFirstChild("muscleEvent") then
                            player.muscleEvent:FireServer("proteinEgg", egg)
                        end
                        task.wait(0.1)
                        if egg.Parent == char then
                            pcall(function() egg:Activate() end)
                        end
                        task.wait(0.1)
                        local consumables = player:FindFirstChild("consumablesFolder")
                        if consumables then
                            local eggEntry = consumables:FindFirstChild("Protein Egg")
                            if eggEntry and player:FindFirstChild("muscleEvent") then
                                player.muscleEvent:FireServer("proteinEgg", eggEntry)
                            end
                        end
                    end)
                    task.wait(1)
                end
            end)
        end
    end
    local customSpeedValue = 16
    local autoLockSpeed = false
    Tab:Input({
        Title = "自定义锁定速度",
        Placeholder = "默认16",
        Default = "16",
        Callback = function(val)
            local num = tonumber(val)
            if num then customSpeedValue = num end
        end
    })
    Tab:Toggle({
        Title = "自动锁定自定义速度",
        Default = false,
        Callback = function(state)
            autoLockSpeed = state
            if state then
                task.spawn(function()
                    while autoLockSpeed do
                        pcall(function()
                            local char = Players.LocalPlayer.Character
                            if char and char:FindFirstChild("Humanoid") then
                                char.Humanoid.WalkSpeed = customSpeedValue
                            end
                        end)
                        task.wait()
                    end
                end)
            end
        end
    })
end
Window:SelectTab(1)
print("猫脚本由猫天帝制作")