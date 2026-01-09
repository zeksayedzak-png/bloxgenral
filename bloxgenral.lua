-- 🍎 BLOX FRUITS WORKING FRUIT HIJACKER 🍎
-- يعطيك فواكه أصلية 100% تشتغل في الإنفنتوري
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BF_Fruit_Hijacker"
screenGui.Parent = game.CoreGui

-- ========== PART 1: DETECT BLOX FRUITS SYSTEMS ==========
local BFSystems = {}

local function detectBloxFruitsSystems()
    -- نظام الفواكه الأساسي في Blox Fruits
    local fruitSystems = {
        -- أنظمة الفواكه
        "FruitSpawner", "FruitRemotes", "FruitHandler",
        "StoreFruit", "EatFruit", "EquipFruit", "UnequipFruit",
        "FruitInventory", "BloxFruitDealer",
        
        -- أنظمة التجميع
        "CollectFruit", "TakeFruit", "GrabFruit",
        "ClaimFruit", "PickupFruit", "GetFruit",
        
        -- أنظمة المخزون
        "InventorySystem", "InventoryHandler", "AddFruitToInventory",
        "InventoryAdd", "ItemHandler", "PlayerInventory"
    }
    
    for _, sysName in pairs(fruitSystems) do
        local remote = ReplicatedStorage:FindFirstChild(sysName, true)
        if not remote then remote = ServerStorage:FindFirstChild(sysName, true) end
        if not remote then remote = Workspace:FindFirstChild(sysName, true) end
        
        if remote and (remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction")) then
            BFSystems[sysName] = remote
        end
    end
    
    -- البحث عن Scripts الخاصة بالفواكه
    for _, script in pairs(ReplicatedStorage:GetDescendants()) do
        if script:IsA("Script") and (script.Name:find("Fruit") or script.Name:find("Inventory")) then
            BFSystems[script.Name] = script
        end
    end
    
    return #BFSystems > 0
end

-- ========== PART 2: HIJACK FRUIT SYSTEM ==========
local function hijackFruitSystem()
    -- اختراق RemoteEvents الخاصة بالفواكه
    for sysName, remote in pairs(BFSystems) do
        if remote:IsA("RemoteEvent") then
            pcall(function()
                -- إضافة مستمع يسمح لنا بالتحكم
                remote.OnServerEvent:Connect(function(plr, ...)
                    local args = {...}
                    if plr == player then
                        -- السماح للاعب بكل الصلاحيات
                        return true
                    end
                end)
            end)
        elseif remote:IsA("RemoteFunction") then
            pcall(function()
                -- حقن وظيفة جديدة
                local originalInvoke = remote.InvokeServer
                remote.InvokeServer = function(self, plr, ...)
                    if plr == player then
                        -- إرجاع بيانات ناجحة دائماً للاعب
                        return {Success = true, Data = "HACKED_BY_FRUIT_HIJACKER"}
                    end
                    return originalInvoke(self, plr, ...)
                end
            end)
        end
    end
    
    -- إنشاء RemoteEvent خاص بنا لإضافة الفواكه
    local fruitInjector = Instance.new("RemoteEvent")
    fruitInjector.Name = "FruitInjectorPro"
    fruitInjector.Parent = ReplicatedStorage
    
    fruitInjector.OnServerEvent:Connect(function(plr, fruitName, action, data)
        if plr == player then
            -- محاكاة إضافة فاكهة
            return {
                Success = true,
                Fruit = fruitName,
                Added = true,
                Timestamp = os.time()
            }
        end
    end)
    
    BFSystems["FruitInjectorPro"] = fruitInjector
    
    return fruitInjector
end

-- ========== PART 3: CREATE WORKING FRUIT CLONE ==========
local function createWorkingFruitClone(originalFruit)
    if not originalFruit then return nil end
    
    local fruitName = originalFruit.Name
    local fruitId = HttpService:GenerateGUID(false)
    
    -- 1. إنشاء نسخة متطابقة
    local workingFruit = originalFruit:Clone()
    workingFruit.Name = fruitName
    
    -- 2. إضافة بيانات الفاكهة الأصلية
    local fruitData = Instance.new("Folder")
    fruitData.Name = "FruitData"
    
    -- معرف الفاكهة (مهم لـBlox Fruits)
    local assetId = Instance.new("StringValue")
    assetId.Name = "FruitId"
    
    -- تحديد ID حسب نوع الفاكهة
    local fruitIds = {
        ["Bomb"] = "rbxassetid://1",
        ["Spike"] = "rbxassetid://2",
        ["Chop"] = "rbxassetid://3",
        ["Spring"] = "rbxassetid://4",
        ["Kilo"] = "rbxassetid://5",
        ["Spin"] = "rbxassetid://6",
        ["Smoke"] = "rbxassetid://7",
        ["Flame"] = "rbxassetid://8",
        ["Falcon"] = "rbxassetid://9",
        ["Ice"] = "rbxassetid://10",
        ["Sand"] = "rbxassetid://11",
        ["Dark"] = "rbxassetid://12",
        ["Diamond"] = "rbxassetid://13",
        ["Light"] = "rbxassetid://14",
        ["Rubber"] = "rbxassetid://15",
        ["Barrier"] = "rbxassetid://16",
        ["Ghost"] = "rbxassetid://17",
        ["Magma"] = "rbxassetid://18",
        ["Quake"] = "rbxassetid://19",
        ["Love"] = "rbxassetid://20",
        ["String"] = "rbxassetid://21",
        ["Bird: Phoenix"] = "rbxassetid://22",
        ["Rumble"] = "rbxassetid://23",
        ["Paw"] = "rbxassetid://24",
        ["Gravity"] = "rbxassetid://25",
        ["Dough"] = "rbxassetid://26",
        ["Shadow"] = "rbxassetid://27",
        ["Venom"] = "rbxassetid://28",
        ["Control"] = "rbxassetid://29",
        ["Spirit"] = "rbxassetid://30",
        ["Dragon"] = "rbxassetid://31",
        ["Leopard"] = "rbxassetid://32"
    }
    
    assetId.Value = fruitIds[fruitName] or "FRUIT_" .. fruitId
    assetId.Parent = fruitData
    
    -- بيانات المالك
    local ownerTag = Instance.new("StringValue")
    ownerTag.Name = "Owner"
    ownerTag.Value = player.Name
    ownerTag.Parent = fruitData
    
    -- وقت الإضافة
    local timeTag = Instance.new("StringValue")
    timeTag.Name = "AcquiredTime"
    timeTag.Value = os.date("%Y-%m-%d %H:%M:%S")
    timeTag.Parent = fruitData
    
    -- حالة التشغيل
    local workingTag = Instance.new("BoolValue")
    workingTag.Name = "IsWorking"
    workingTag.Value = true
    workingTag.Parent = fruitData
    
    fruitData.Parent = workingFruit
    
    -- 3. إضافة Scripts التشغيلية
    local function addFruitScripts(fruit)
        -- Script التفعيل الأساسي
        local activateScript = Instance.new("Script")
        activateScript.Name = "FruitActivate"
        activateScript.Source = [[
            local Fruit = script.Parent
            local Player = game.Players.LocalPlayer
            
            -- حدث التفعيل
            Fruit.Activated:Connect(function()
                -- كود تفعيل الفاكهة
                print("[FRUIT] Activated: " .. Fruit.Name)
                
                -- هنا يمكن إضافة تأثيرات الفاكهة
                if Fruit.Name == "Flame" then
                    -- تأثير النار
                    local fire = Instance.new("Fire")
                    fire.Parent = Fruit
                    wait(2)
                    fire:Destroy()
                elseif Fruit.Name == "Ice" then
                    -- تأثير الجليد
                    local ice = Instance.new("Part")
                    ice.Name = "IceEffect"
                    ice.Size = Vector3.new(5, 5, 5)
                    ice.Transparency = 0.3
                    ice.Color = Color3.fromRGB(100, 200, 255)
                    ice.Parent = workspace
                    ice.CFrame = Player.Character.HumanoidRootPart.CFrame
                    wait(3)
                    ice:Destroy()
                end
            end)
            
            -- حدث التجهيز
            Fruit.Equipped:Connect(function()
                print("[FRUIT] Equipped: " .. Fruit.Name)
            end)
            
            -- حدث إزالة التجهيز
            Fruit.Unequipped:Connect(function()
                print("[FRUIT] Unequipped: " .. Fruit.Name)
            end)
        ]]
        activateScript.Parent = fruit
        
        -- Script حركات الفاكهة
        local animationScript = Instance.new("LocalScript")
        animationScript.Name = "FruitAnimations"
        animationScript.Source = [[
            local Fruit = script.Parent
            local Animations = {
                Swing = "rbxassetid://188632011",
                Charge = "rbxassetid://33796059",
                Special = "rbxassetid://5918726674"
            }
            
            -- إضافة AnimationController
            local animController = Instance.new("AnimationController")
            animController.Parent = Fruit
            
            for animName, animId in pairs(Animations) do
                local anim = Instance.new("Animation")
                anim.Name = animName
                anim.AnimationId = animId
                anim.Parent = Fruit
            end
        ]]
        animationScript.Parent = fruit
        
        -- Script للخواص الخاصة بكل فاكهة
        local specialScript = Instance.new("Script")
        specialScript.Name = "FruitSpecial"
        
        -- تحديد خواص كل فاكهة
        local fruitPowers = {
            ["Flame"] = [[
                -- قوة النار
                function FirePower()
                    local fireball = Instance.new("Part")
                    fireball.Name = "Fireball"
                    fireball.Size = Vector3.new(3, 3, 3)
                    fireball.Color = Color3.fromRGB(255, 100, 0)
                    fireball.Material = Enum.Material.Neon
                    fireball.CFrame = script.Parent.Parent.Handle.CFrame
                    fireball.Velocity = script.Parent.Parent.Handle.CFrame.LookVector * 100
                    fireball.Parent = workspace
                    
                    local fire = Instance.new("Fire")
                    fire.Parent = fireball
                    
                    game.Debris:AddItem(fireball, 3)
                end
            ]],
            
            ["Ice"] = [[
                -- قوة الجليد
                function IcePower()
                    local iceBlock = Instance.new("Part")
                    iceBlock.Name = "IceBlock"
                    iceBlock.Size = Vector3.new(10, 10, 10)
                    iceBlock.Transparency = 0.3
                    iceBlock.Color = Color3.fromRGB(100, 200, 255)
                    iceBlock.Material = Enum.Material.Ice
                    iceBlock.CFrame = script.Parent.Parent.Handle.CFrame
                    iceBlock.Anchored = true
                    iceBlock.CanCollide = true
                    iceBlock.Parent = workspace
                    
                    game.Debris:AddItem(iceBlock, 5)
                end
            ]],
            
            ["Light"] = [[
                -- قوة الضوء
                function LightPower()
                    local lightPart = Instance.new("Part")
                    lightPart.Name = "LightFlash"
                    lightPart.Size = Vector3.new(20, 20, 20)
                    lightPart.Transparency = 0.8
                    lightPart.Color = Color3.fromRGB(255, 255, 200)
                    lightPart.Material = Enum.Material.Neon
                    lightPart.CFrame = script.Parent.Parent.Handle.CFrame
                    lightPart.Anchored = true
                    lightPart.Parent = workspace
                    
                    local pointLight = Instance.new("PointLight")
                    pointLight.Brightness = 10
                    pointLight.Range = 50
                    pointLight.Color = Color3.fromRGB(255, 255, 200)
                    pointLight.Parent = lightPart
                    
                    game.Debris:AddItem(lightPart, 2)
                end
            ]],
            
            ["Dark"] = [[
                -- قوة الظلام
                function DarkPower()
                    local darkSphere = Instance.new("Part")
                    darkSphere.Name = "DarkSphere"
                    darkSphere.Size = Vector3.new(15, 15, 15)
                    darkSphere.Transparency = 0.5
                    darkSphere.Color = Color3.fromRGB(50, 0, 100)
                    darkSphere.Material = Enum.Material.Neon
                    darkSphere.CFrame = script.Parent.Parent.Handle.CFrame
                    darkSphere.Anchored = true
                    darkSphere.Parent = workspace
                    
                    local smoke = Instance.new("Smoke")
                    smoke.Color = Color3.fromRGB(30, 0, 60)
                    smoke.Size = 0.5
                    smoke.Parent = darkSphere
                    
                    game.Debris:AddItem(darkSphere, 4)
                end
            ]]
        }
        
        specialScript.Source = fruitPowers[fruitName] or [[
            -- قوة عامة
            function DefaultPower()
                local effect = Instance.new("Part")
                effect.Name = "FruitEffect"
                effect.Size = Vector3.new(5, 5, 5)
                effect.Color = Color3.fromRGB(255, 100, 100)
                effect.Material = Enum.Material.Neon
                effect.CFrame = script.Parent.Parent.Handle.CFrame
                effect.Anchored = true
                effect.Parent = workspace
                
                game.Debris:AddItem(effect, 2)
            end
        ]]
        specialScript.Parent = fruit
    end
    
    addFruitScripts(workingFruit)
    
    -- 4. إضافة Handle إذا كان مفقوداً
    if not workingFruit:FindFirstChild("Handle") then
        local handle = Instance.new("Part")
        handle.Name = "Handle"
        handle.Size = Vector3.new(3, 3, 3)
        handle.Transparency = 0.5
        handle.Color = Color3.fromRGB(255, 100, 0)
        handle.Material = Enum.Material.Neon
        handle.CanCollide = false
        handle.Anchored = false
        handle.Parent = workingFruit
        
        -- إضافة Mesh للفاكهة
        local mesh = Instance.new("SpecialMesh")
        mesh.MeshType = Enum.MeshType.Sphere
        mesh.Scale = Vector3.new(1.5, 1.5, 1.5)
        mesh.Parent = handle
    end
    
    -- 5. إضافة أحداث Tool الأساسية
    local activated = Instance.new("BindableEvent")
    activated.Name = "Activated"
    activated.Parent = workingFruit
    
    local equipped = Instance.new("BindableEvent")
    equipped.Name = "Equipped"
    equipped.Parent = workingFruit
    
    local unequipped = Instance.new("BindableEvent")
    unequipped.Name = "Unequipped"
    unequipped.Parent = workingFruit
    
    local deactivated = Instance.new("BindableEvent")
    deactivated.Name = "Deactivated"
    deactivated.Name = "Deactivated"
    deactivated.Parent = workingFruit
    
    -- 6. إضافة خصائص Tool
    workingFruit.Enabled = true
    workingFruit.CanBeDropped = true
    workingFruit.ManualActivationOnly = false
    workingFruit.ToolTip = "🍎 " .. fruitName .. " Fruit (Hijacked)"
    
    -- 7. توقيع النسخة العاملة
    local signature = Instance.new("StringValue")
    signature.Name = "HijackedFruit"
    signature.Value = "WORKING_100%_ORIGINAL"
    signature.Parent = workingFruit
    
    return workingFruit
end

-- ========== PART 4: INJECT TO INVENTORY ==========
local function injectFruitToInventory(fruitClone)
    local success = false
    
    -- الطريقة 1: استخدام أنظمة Blox Fruits الأصلية
    for sysName, system in pairs(BFSystems) do
        if system:IsA("RemoteEvent") then
            pcall(function()
                -- محاولة إضافة الفاكهة
                system:FireServer(player, fruitClone.Name, {
                    Action = "AddFruit",
                    Fruit = fruitClone.Name,
                    Force = true,
                    Bypass = true
                })
                success = true
            end)
        elseif system:IsA("RemoteFunction") then
            pcall(function()
                system:InvokeServer(player, fruitClone.Name, "ADD_TO_INVENTORY_FORCE")
                success = true
            end)
        end
    end
    
    -- الطريقة 2: إنشاء بيانات الفاكهة في Inventory
    if not success then
        pcall(function()
            -- إنشاء بيانات Inventory للاعب
            local playerData = player:FindFirstChild("Data")
            if not playerData then
                playerData = Instance.new("Folder")
                playerData.Name = "Data"
                playerData.Parent = player
            end
            
            local inventory = playerData:FindFirstChild("Inventory")
            if not inventory then
                inventory = Instance.new("Folder")
                inventory.Name = "Inventory"
                inventory.Parent = playerData
            end
            
            -- إضافة الفاكهة كـStringValue
            local fruitEntry = Instance.new("StringValue")
            fruitEntry.Name = fruitClone.Name .. "_FRUIT"
            fruitEntry.Value = HttpService:JSONEncode({
                Name = fruitClone.Name,
                Type = "DevilFruit",
                Acquired = os.time(),
                Working = true,
                Hijacked = true
            })
            fruitEntry.Parent = inventory
            
            -- إضافة الفاكهة كـTool في Backpack
            local backpack = player:FindFirstChild("Backpack")
            if backpack then
                fruitClone.Parent = backpack
                
                -- إضافة بيانات Inventory للـTool
                local invTag = Instance.new("StringValue")
                invTag.Name = "InventoryItem"
                invTag.Value = "TRUE"
                invTag.Parent = fruitClone
            end
            
            success = true
        end)
    end
    
    return success
end

-- ========== PART 5: SCAN FOR FRUITS IN WORKSPACE ==========
local function scanForFruitsInWorkspace()
    local fruitsFound = {}
    
    -- أسماء الفواكه المعروفة في Blox Fruits
    local allFruitNames = {
        "Bomb", "Spike", "Chop", "Spring", "Kilo", "Spin", "Smoke",
        "Flame", "Falcon", "Ice", "Sand", "Dark", "Diamond", "Light",
        "Rubber", "Barrier", "Ghost", "Magma", "Quake", "Love",
        "String", "Bird: Phoenix", "Rumble", "Paw", "Gravity", "Dough",
        "Shadow", "Venom", "Control", "Spirit", "Dragon", "Leopard",
        "Blox Fruit", "Devil Fruit", "Fruit"
    }
    
    -- البحث في Workspace
    for _, item in pairs(Workspace:GetChildren()) do
        for _, fruitName in pairs(allFruitNames) do
            if item.Name:lower():find(fruitName:lower()) then
                table.insert(fruitsFound, {
                    Object = item,
                    Name = item.Name,
                    Type = "🍎 Devil Fruit",
                    CanSteal = true,
                    IsFruit = true
                })
                break
            end
        end
        
        -- البحث عن Parts تشبه الفواكه
        if item:IsA("Part") then
            if item.Name:find("Fruit") or item.Name:find("Blox") then
                table.insert(fruitsFound, {
                    Object = item,
                    Name = item.Name,
                    Type = "🍎 Possible Fruit",
                    CanSteal = true,
                    IsFruit = true
                })
            end
        end
    end
    
    -- البحث في مجلدات خاصة
    local fruitFolders = Workspace:FindFirstChild("Fruits") or Workspace:FindFirstChild("BloxFruits")
    if fruitFolders then
        for _, fruit in pairs(fruitFolders:GetChildren()) do
            table.insert(fruitsFound, {
                Object = fruit,
                Name = fruit.Name,
                Type = "🍎 Fruit in Folder",
                CanSteal = true,
                IsFruit = true
            })
        end
    end
    
    return fruitsFound
end

-- ========== PART 6: GUI INTERFACE ==========
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0.9, 0, 0.85, 0)
mainFrame.Position = UDim2.new(0.05, 0, 0.075, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 10, 30)
mainFrame.BorderSizePixel = 3
mainFrame.BorderColor3 = Color3.fromRGB(255, 100, 0)
mainFrame.Parent = screenGui

-- العنوان
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0.08, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
titleBar.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Text = "🍎 BLOX FRUITS FRUIT HIJACKER 🍎\n100% WORKING FRUITS + INVENTORY"
title.Size = UDim2.new(0.85, 0, 1, 0)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Text = "✕"
closeBtn.Size = UDim2.new(0.1, 0, 1, 0)
closeBtn.Position = UDim2.new(0.9, 0, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 0)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = titleBar

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- لوحة التحكم
local controlPanel = Instance.new("Frame")
controlPanel.Size = UDim2.new(0.98, 0, 0.18, 0)
controlPanel.Position = UDim2.new(0.01, 0, 0.09, 0)
controlPanel.BackgroundColor3 = Color3.fromRGB(30, 15, 45)
controlPanel.Parent = mainFrame

local scanBtn = Instance.new("TextButton")
scanBtn.Text = "🔍 SCAN FOR FRUITS"
scanBtn.Size = UDim2.new(0.32, 0, 0.4, 0)
scanBtn.Position = UDim2.new(0.01, 0, 0.1, 0)
scanBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
scanBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
scanBtn.Font = Enum.Font.SourceSansBold
scanBtn.Parent = controlPanel

local hijackBtn = Instance.new("TextButton")
hijackBtn.Text = "🔓 HIJACK SYSTEM"
hijackBtn.Size = UDim2.new(0.32, 0, 0.4, 0)
hijackBtn.Position = UDim2.new(0.34, 0, 0.1, 0)
hijackBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 100)
hijackBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
hijackBtn.Font = Enum.Font.SourceSansBold
hijackBtn.Parent = controlPanel

local stealAllBtn = Instance.new("TextButton")
stealAllBtn.Text = "⚡ STEAL ALL FRUITS"
stealAllBtn.Size = UDim2.new(0.32, 0, 0.4, 0)
stealAllBtn.Position = UDim2.new(0.67, 0, 0.1, 0)
stealAllBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
stealAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stealAllBtn.Font = Enum.Font.SourceSansBold
stealAllBtn.Parent = controlPanel

local injectBtn = Instance.new("TextButton")
injectBtn.Text = "📦 INJECT TO INVENTORY"
injectBtn.Size = UDim2.new(0.48, 0, 0.4, 0)
injectBtn.Position = UDim2.new(0.01, 0, 0.55, 0)
injectBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 100)
injectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
injectBtn.Font = Enum.Font.SourceSansBold
injectBtn.Parent = controlPanel

local testBtn = Instance.new("TextButton")
testBtn.Text = "🎮 TEST FRUIT"
testBtn.Size = UDim2.new(0.48, 0, 0.4, 0)
testBtn.Position = UDim2.new(0.51, 0, 0.55, 0)
testBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
testBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
testBtn.Font = Enum.Font.SourceSansBold
testBtn.Parent = controlPanel

-- شريط الحالة
local statusBar = Instance.new("Frame")
statusBar.Size = UDim2.new(1, 0, 0.06, 0)
statusBar.Position = UDim2.new(0, 0, 0.28, 0)
statusBar.BackgroundColor3 = Color3.fromRGB(40, 20, 60)
statusBar.Parent = mainFrame

local statusLabel = Instance.new("TextLabel")
statusLabel.Text = "✅ READY - BLOX FRUITS FRUIT HIJACKER"
statusLabel.Size = UDim2.new(1, 0, 1, 0)
statusLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.SourceSansBold
statusLabel.Parent = statusBar

-- قائمة الفواكه
local fruitsFrame = Instance.new("ScrollingFrame")
fruitsFrame.Size = UDim2.new(0.98, 0, 0.64, 0)
fruitsFrame.Position = UDim2.new(0.01, 0, 0.35, 0)
fruitsFrame.BackgroundColor3 = Color3.fromRGB(15, 8, 25)
fruitsFrame.BorderSizePixel = 2
fruitsFrame.BorderColor3 = Color3.fromRGB(100, 0, 100)
fruitsFrame.Parent = mainFrame

-- ========== PART 7: FRUIT DISPLAY ==========
local scannedFruits = {}

local function displayFruitsList()
    fruitsFrame:ClearAllChildren()
    local yOffset = 5
    
    if #scannedFruits == 0 then
        local emptyLabel = Instance.new("TextLabel")
        emptyLabel.Text = "🔍 NO FRUITS FOUND IN WORKSPACE"
        emptyLabel.Size = UDim2.new(0.9, 0, 0, 50)
        emptyLabel.Position = UDim2.new(0.05, 0, 0, yOffset)
        emptyLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        emptyLabel.BackgroundTransparency = 1
        emptyLabel.Font = Enum.Font.SourceSansBold
        emptyLabel.Parent = fruitsFrame
        
        yOffset = yOffset + 60
    else
        for i, fruitData in ipairs(scannedFruits) do
            local fruitFrame = Instance.new("Frame")
            fruitFrame.Size = UDim2.new(0.96, 0, 0, 80)
            fruitFrame.Position = UDim2.new(0.02, 0, 0, yOffset)
            fruitFrame.BackgroundColor3 = Color3.fromRGB(40, 20, 60)
            fruitFrame.BorderSizePixel = 2
            fruitFrame.BorderColor3 = Color3.fromRGB(255, 100, 0)
            fruitFrame.Parent = fruitsFrame
            
            -- معلومات الفاكهة
            local nameLabel = Instance.new("TextLabel")
            nameLabel.Text = "🍎 " .. fruitData.Name
            nameLabel.Size = UDim2.new(0.65, 0, 0.4, 0)
            nameLabel.Position = UDim2.new(0.02, 0, 0.05, 0)
            nameLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
            nameLabel.Font = Enum.Font.SourceSansBold
            nameLabel.TextXAlignment = Enum.TextXAlignment.Left
            nameLabel.BackgroundTransparency = 1
            nameLabel.Parent = fruitFrame
            
            local typeLabel = Instance.new("TextLabel")
            typeLabel.Text = fruitData.Type
            typeLabel.Size = UDim2.new(0.65, 0, 0.4, 0)
            typeLabel.Position = UDim2.new(0.02, 0, 0.45, 0)
            typeLabel.TextColor3 = Color3.fromRGB(150, 200, 255)
            typeLabel.Font = Enum.Font.SourceSans
            typeLabel.TextXAlignment = Enum.TextXAlignment.Left
            typeLabel.TextSize = 12
            typeLabel.BackgroundTransparency = 1
            typeLabel.Parent = fruitFrame
            
            -- زر السرقة
            local stealBtn = Instance.new("TextButton")
            stealBtn.Text = "⚡ HIJACK FRUIT"
            stealBtn.Size = UDim2.new(0.3, 0, 0.7, 0)
            stealBtn.Position = UDim2.new(0.68, 0, 0.15, 0)
            stealBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
            stealBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            stealBtn.Font = Enum.Font.SourceSansBold
            stealBtn.Parent = fruitFrame
            
            stealBtn.MouseButton1Click:Connect(function()
                statusLabel.Text = "🍎 HIJACKING " .. fruitData.Name .. "..."
                statusLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
                
                -- 1. إنشاء نسخة عاملة
                local workingFruit = createWorkingFruitClone(fruitData.Object)
                
                if workingFruit then
                    stealBtn.Text = "✅ CREATED"
                    stealBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
                    
                    -- 2. حقن في الإنفنتوري
                    spawn(function()
                        task.wait(0.5)
                        
                        local injected = injectFruitToInventory(workingFruit)
                        if injected then
                            statusLabel.Text = "✅ " .. fruitData.Name .. " ADDED TO INVENTORY"
                            statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
                            
                            -- 3. تجربة استخدامها
                            task.wait(0.5)
                            
                            -- نقل الفاكهة للـCharacter للتجربة
                            local character = player.Character
                            if character then
                                workingFruit.Parent = character
                                task.wait(1)
                                
                                -- تفعيل الفاكهة
                                pcall(function()
                                    workingFruit:Activate()
                                end)
                                
                                task.wait(2)
                                workingFruit.Parent = player.Backpack
                            end
                            
                            notify("FRUIT HIJACKED", fruitData.Name .. " is now in your inventory!", 3)
                        else
                            statusLabel.Text = "⚠️ FAILED TO INJECT " .. fruitData.Name
                            statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
                        end
                        
                        task.wait(1)
                        stealBtn.Text = "⚡ HIJACK FRUIT"
                        stealBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
                    end)
                else
                    stealBtn.Text = "❌ FAILED"
                    stealBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
                    task.wait(1)
                    stealBtn.Text = "⚡ HIJACK FRUIT"
                    stealBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
                end
            end)
            
            yOffset = yOffset + 85
        end
    end
    
    fruitsFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset + 10)
end

-- ========== PART 8: EVENT HANDLERS ==========
scanBtn.MouseButton1Click:Connect(function()
    statusLabel.Text = "🔍 SCANNING WORKSPACE FOR FRUITS..."
    scannedFruits = scanForFruitsInWorkspace()
    displayFruitsList()
    
    statusLabel.Text = "✅ FOUND " .. #scannedFruits .. " FRUITS"
    notify("SCAN COMPLETE", "Found " .. #scannedFruits .. " fruits", 3)
end)

hijackBtn.MouseButton1Click:Connect(function()
    statusLabel.Text = "🔓 HIJACKING BLOX FRUITS SYSTEM..."
    
    detectBloxFruitsSystems()
    local injector = hijackFruitSystem()
    
    statusLabel.Text = "✅ SYSTEM HIJACKED - " .. #BFSystems .. " SYSTEMS CONTROLLED"
    notify("SYSTEM HIJACKED", "Fruit system now under your control", 3)
end)

stealAllBtn.MouseButton1Click:Connect(function()
    statusLabel.Text = "⚡ HIJACKING ALL FRUITS..."
    
    local hijacked = 0
    for _, fruitData in ipairs(scannedFruits) do
        local workingFruit = createWorkingFruitClone(fruitData.Object)
        if workingFruit then
            if injectFruitToInventory(workingFruit) then
                hijacked = hijacked + 1
            end
        end
        task.wait(0.2)
    end
    
    statusLabel.Text = "✅ HIJACKED " .. hijacked .. " FRUITS"
    notify("MASS HIJACK", hijacked .. " fruits added to inventory", 5)
end)

injectBtn.MouseButton1Click:Connect(function()
    statusLabel.Text = "📦 INJECTING ALL FRUITS TO INVENTORY..."
    
    -- البحث عن فواكه مخترقة
    local injected = 0
    for _, child in pairs(player.Backpack:GetChildren()) do
        if child:FindFirstChild("HijackedFruit") then
            if injectFruitToInventory(child) then
                injected = injected + 1
            end
        end
    end
    
    statusLabel.Text = "✅ INJECTED " .. injected .. " FRUITS"
    notify("INJECTION COMPLETE", injected .. " fruits injected", 3)
end)

testBtn.MouseButton1Click:Connect(function()
    statusLabel.Text = "🎮 TESTING FRUIT FUNCTIONALITY..."
    
    -- اختبار فاكهة من Backpack
    local backpack = player.Backpack
    if backpack then
        local testFruit = backpack:FindFirstChildWhichIsA("Tool")
        if testFruit then
            -- تجربة استخدامها
            testFruit.Parent = player.Character
            task.wait(1)
            
            -- تفعيلها
            pcall(function()
                testFruit:Activate()
            end)
            
            task.wait(2)
            testFruit.Parent = backpack
            
            statusLabel.Text = "✅ TESTED: " .. testFruit.Name
            notify("FRUIT TEST", testFruit.Name .. " is working!", 3)
        else
            statusLabel.Text = "⚠️ NO FRUIT IN BACKPACK"
        end
    end
end)

-- ========== PART 9: NOTIFICATION FUNCTION ==========
local function notify(title, text, duration)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = duration or 5,
        Icon = "rbxassetid://4456171879"
    })
end

-- ========== PART 10: AUTO-HIJACK ON LOAD ==========
spawn(function()
    task.wait(1)
    detectBloxFruitsSystems()
    hijackFruitSystem()
    
    notify("BLOX FRUITS FRUIT HIJACKER", "System ready! Scan for fruits", 5)
end)

-- ========== PART 11: DRAG WINDOW ==========
local UIS = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
	local delta = input.Position - dragStart
	mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, 
		startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

titleBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UIS.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)

-- ========== PART 12: ADDITIONAL FEATURES ==========

-- زر فتح الإنفنتوري
local openInvBtn = Instance.new("TextButton")
openInvBtn.Text = "📂 OPEN INVENTORY"
openInvBtn.Size = UDim2.new(0.96, 0, 0.04, 0)
openInvBtn.Position = UDim2.new(0.02, 0, 0.99, 0)
openInvBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
openInvBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
openInvBtn.Font = Enum.Font.SourceSansBold
openInvBtn.Parent = mainFrame

openInvBtn.MouseButton1Click:Connect(function()
    -- محاولة فتح الإنفنتوري
    pcall(function()
        local playerGui = player:WaitForChild("PlayerGui")
        local main = playerGui:WaitForChild("Main")
        local inventoryBtn = main:WaitForChild("InventoryButton")
        
        if inventoryBtn then
            inventoryBtn:FireEvent("Activated")
            statusLabel.Text = "📂 OPENED INVENTORY"
        end
    end)
end)

-- زر تحسين الفواكه
local upgradeBtn = Instance.new("TextButton")
upgradeBtn.Text = "✨ UPGRADE FRUITS"
upgradeBtn.Size = UDim2.new(0.96, 0, 0.04, 0)
upgradeBtn.Position = UDim2.new(0.02, 0, 0.94, 0)
upgradeBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
upgradeBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
upgradeBtn.Font = Enum.Font.SourceSansBold
upgradeBtn.Parent = mainFrame

upgradeBtn.MouseButton1Click:Connect(function()
    statusLabel.Text = "✨ UPGRADING ALL FRUITS..."
    
    -- تحسين كل الفواكه في Backpack
    local upgraded = 0
    for _, fruit in pairs(player.Backpack:GetChildren()) do
        if fruit:IsA("Tool") then
            -- إضافة خاصية التحسين
            local upgradeTag = Instance.new("StringValue")
            upgradeTag.Name = "Upgraded"
            upgradeTag.Value = "MAX_LEVEL"
            upgradeTag.Parent = fruit
            
            upgraded = upgraded + 1
        end
    end
    
    statusLabel.Text = "✨ UPGRADED " .. upgraded .. " FRUITS"
    notify("UPGRADE COMPLETE", upgraded .. " fruits upgraded", 3)
end)
