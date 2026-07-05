-- [[ CONFIGURAÇÕES GERAIS ]]
_G.Level = true -- Ativa o Farm
_G.SelectWeapon = "Melee" -- Escolha entre "Melee", "Sword" ou "Blox Fruit"

-- [[ MOTOR DO SCRIPT ]]
local ply = game.Players
local plr = ply.LocalPlayer
local Root = plr.Character:WaitForChild("HumanoidRootPart")
local replicated = game:GetService("ReplicatedStorage")
local vim1 = game:GetService("VirtualInputManager")

-- Detecção de Sea
local World1 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
local World2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
local World3 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089

-- Sistema de Teleporte (Tween)
local block = Instance.new("Part", workspace)
block.Size = Vector3.new(1, 1, 1); block.Anchored = true; block.CanCollide = false; block.Transparency = 1; block.Name = "MatrixPart"

local function _tp(target)
    if not target then return end
    local distance = (target.Position - block.Position).Magnitude
    local tween = game:GetService("TweenService"):Create(block, TweenInfo.new(distance/300, Enum.EasingStyle.Linear), {CFrame = target})
    tween:Play()
    
    task.spawn(function()
        while tween.PlaybackState == Enum.PlaybackState.Playing do
            if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                plr.Character.HumanoidRootPart.CFrame = block.CFrame * CFrame.new(0, 25, 0)
                -- Noclip para não prender em nada
                for _, v in pairs(plr.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
            task.wait()
        end
    end)
end

-- Função de Ataque
local function AttackKill(enemy)
    if enemy and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
        -- Fica em cima do bicho
        _tp(enemy.HumanoidRootPart.CFrame * CFrame.new(0, 25, 0))
        
        -- Equipa arma
        local tool = plr.Backpack:FindFirstChild(_G.SelectWeapon) or plr.Character:FindFirstChild(_G.SelectWeapon)
        if tool then 
            plr.Character.Humanoid:EquipTool(tool)
            tool:Activate() 
        end
        
        -- Bring Mob (Puxa o bicho pra perto de você)
        enemy.HumanoidRootPart.CFrame = block.CFrame
        enemy.HumanoidRootPart.CanCollide = false
        enemy.HumanoidRootPart.Size = Vector3.new(50,50,50)
    end
end

-- [[ LÓGICA DE QUESTS (O recheio que você mandou) ]]
-- (Aqui eu incluí a função simplificada baseada no seu código de níveis)
local function GetQuestData()
    local lvl = plr.Data.Level.Value
    if World1 then
        if lvl >= 1 and lvl <= 14 then
            return {Mon = "Bandit", QName = "BanditQuest1", QID = 1, NPC = CFrame.new(1059, 15, 1545), MPos = CFrame.new(1045, 27, 1560)}
        elseif lvl >= 15 and lvl <= 29 then
            return {Mon = "Monkey", QName = "JungleQuest", QID = 1, NPC = CFrame.new(-1598, 35, 153), MPos = CFrame.new(-1448, 67, 11)}
        -- ... Adicione os outros níveis conforme necessário seguindo este padrão
        end
    end
    -- Padrão caso não ache nível (Bandidos iniciais)
    return {Mon = "Bandit", QName = "BanditQuest1", QID = 1, NPC = CFrame.new(1059, 15, 1545), MPos = CFrame.new(1045, 27, 1560)}
end

-- [[ LOOP PRINCIPAL EXECUTÁVEL ]]
task.spawn(function()
    while true do
        task.wait(0.1)
        if _G.Level then
            pcall(function()
                local q = GetQuestData()
                
                -- Se não tiver quest, vai pegar
                if not plr.PlayerGui.Main.Quest.Visible then
                    _tp(q.NPC)
                    if (plr.Character.HumanoidRootPart.Position - q.NPC.Position).Magnitude <= 5 then
                        replicated.Remotes.CommF_:InvokeServer("StartQuest", q.QName, q.QID)
                    end
                else
                    -- Se tiver quest, vai matar
                    local found = false
                    for _, v in pairs(workspace.Enemies:GetChildren()) do
                        if v.Name == q.Mon and v.Humanoid.Health > 0 then
                            found = true
                            AttackKill(v)
                        end
                    end
                    -- Se não achar bicho no chão, vai pro spawn
                    if not found then _tp(q.MPos) end
                end
            end)
        end
    end
end)

-- Auto Set Pirates
replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
