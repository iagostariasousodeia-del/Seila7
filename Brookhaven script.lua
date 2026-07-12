

local success, err = pcall(function()
    -- Tenta carregar a UI. Se o link estiver off, avisa na tela.
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/DETERDsl/Spacey-xploits/refs/heads/main/Spacey%20RedzLib.txt"))() end)
    
    if not MakeWindow then 
        game.StarterGui:SetCore("SendNotification", {Title="MatrixHub Erro", Text="Biblioteca UI não carregou. Tente novamente.", Duration=10})
        return 
    end

    MakeWindow({
      Hub = {
        Title = "MATRIXHUB | BROOKHAVEN RP",
        Animation = "By : Shelby & Sukuna"
      },
        Key = {
        KeySystem = false,
        Title = "Key System",
        Description = "Wolfpaq",
        KeyLink = "Wolfpaq",
        Keys = {"Wolfpaq"},
        Notifi = {
          Notifications = true,
          CorrectKey = "Running the Script...",
          Incorrectkey = "The key is incorrect",
          CopyKeyLink = "Copied to Clipboard"
        }
      }
    })

    MinimizeButton({
      Image = "rbxassetid://17802167990",
      Size = {42, 42},
      Color = Color3.fromRGB(0, 0, 0),
      Corner = true,
      Stroke = true,
      StrokeColor = Color3.fromRGB(255, 255, 255)
    })

    function MakeNotifi(notification)
        pcall(function()
            game.StarterGui:SetCore("SendNotification", {
                Title = notification.Title;
                Text = notification.Text;
                Duration = notification.Time;
            })
        end)
    end

    local soundId = "rbxassetid://1836973601"
    local function playSound()
        local sound = Instance.new("Sound")
        sound.SoundId = soundId
        sound.Parent = game.Workspace
        sound:Play()
        task.delay(5, function() sound:Destroy() end)
    end
    playSound()

    local playerService = game:GetService('Players')
    local runService = game:GetService('RunService')
    local localPlayer = playerService.LocalPlayer
    local backpack = localPlayer:FindFirstChildOfClass('Backpack')

    -- ================= WELCOME TAB =================
    local Main = MakeTab({Name = "Welcome"})
    local playerCountLabel = AddTextLabel(Main, "Jogadores No Servidor: " .. #playerService:GetPlayers())
    local function updatePlayerCount()
        playerCountLabel.Text = "Jogadores No Servidor: " .. #playerService:GetPlayers()
    end
    playerService.PlayerAdded:Connect(updatePlayerCount)
    playerService.PlayerRemoving:Connect(updatePlayerCount)
    updatePlayerCount()

    local timeLabel = AddTextLabel(Main, "")
    task.spawn(function()
        while true do
            timeLabel.Text = "Hora atual: " .. os.date("%H:%M:%S")
            task.wait(1)
        end
    end)

    AddTextLabel(Main, "Welcome To MatrixHub")
    AddTextLabel(Main, "Team | Shnmaxscripts")
    AddTextLabel(Main, "Script Development Helpers: XXXTENTACION The Lucca")
    AddTextLabel(Main, "Code Developed By: Shnmaxscripts Owner")
    AddTextLabel(Main, "Use Responsibly")
    AddTextLabel(Main, "Have a Great Experience!")
    MakeNotifi({Title = "MatrixHub Notification", Text = "Welcome To MatrixHub", Time = 10})

    -- ================= TROLLING TAB =================
    Main = MakeTab({Name = "Trolling"})
    AddTextLabel(Main, "Aviso [!] Use Conforme Sua Responsabilidade")
    local section = AddSection(Main, {"Selecione um Método de Fling"})

    AddDropdown(Main, {
        Name = "Selecionar Método De Kill",
        Default = "Couch",
        Options = {"Nenhum", "Couch"},
        Callback = function(value)
            if value == "Couch" then
                local args = {[1] = "PickingTools", [2] = "Couch"}
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
            end
        end
    })

    local section = AddSection(Main, {"Matar Jogadores"})
    local connection
    local bodyThrust

    local function disableCollisions(character)
        if character then
            for _, v in pairs(character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end

    local function resetCollisions(character)
        if character then
            for _, v in pairs(character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = true end
            end
        end
    end

    local function onCharacterAdded(character)
        if connection then connection:Disconnect() end
        connection = runService.Stepped:Connect(function() disableCollisions(character) end)
    end
    localPlayer.CharacterAdded:Connect(onCharacterAdded)
    if localPlayer.Character then onCharacterAdded(localPlayer.Character) end

    local function activateSpinFling(power)
        local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        if bodyThrust then bodyThrust:Destroy() end
        bodyThrust = Instance.new("BodyThrust")
        bodyThrust.Parent = character.HumanoidRootPart
        bodyThrust.Force = Vector3.new(power, power, power)
        bodyThrust.Location = character.HumanoidRootPart.Position
        if connection then connection:Disconnect() end
        connection = runService.Stepped:Connect(function() disableCollisions(character) end)
    end

    local function deactivateSpinFling()
        local character = localPlayer.Character
        if connection then connection:Disconnect(); connection = nil end
        if bodyThrust then bodyThrust:Destroy(); bodyThrust = nil end
        resetCollisions(character)
    end

    AddToggle(Main, {Name = "Spin Fling [V6]", Default = false, Callback = function(Value) if Value then activateSpinFling(280) else deactivateSpinFling() end end})
    AddToggle(Main, {Name = "Spin Fling [V7]", Default = false, Callback = function(Value) if Value then activateSpinFling(350) else deactivateSpinFling() end end})

    local isToggleActive = false
    AddToggle(Main, {
        Name = "Equipar/Desequipar Couch [V2]",
        Default = false,
        Callback = function(Value)
            isToggleActive = Value
            task.spawn(function()
                while isToggleActive do
                    for _, item in pairs(localPlayer.Backpack:GetChildren()) do
                        if string.find(item.Name:lower(), "couch") then item.Parent = localPlayer.Character end
                    end
                    task.wait(0.01)
                    for _, item in pairs(localPlayer.Character:GetChildren()) do
                        if string.find(item.Name:lower(), "couch") then item.Parent = localPlayer.Backpack end
                    end
                    task.wait(0.01)
                end
            end)
        end
    })

    local section = AddSection(Main, {"Fling [V13] Old"})
    local selectedPlayer = nil
    local function getPlayerList()
        local list = {}
        for _, p in ipairs(playerService:GetPlayers()) do
            if p ~= localPlayer then table.insert(list, p.Name) end
        end
        return list
    end

    local playerDropdownV13 = AddDropdown(Main, {
        Name = "Selecione o Jogador para Fling [V13]",
        Default = "",
        Options = getPlayerList(),
        Callback = function(value) selectedPlayer = value end
    })
    playerService.PlayerAdded:Connect(function() UpdateDropdown(playerDropdownV13, getPlayerList()) end)
    playerService.PlayerRemoving:Connect(function() UpdateDropdown(playerDropdownV13, getPlayerList()) end)

    AddButton(Main, {
        Name = "Fling [V13]",
        Callback = function()
            if selectedPlayer then
                local Target = playerService:FindFirstChild(selectedPlayer)
                if Target and Target.Character then
                    local Thrust = Instance.new('BodyThrust', localPlayer.Character.HumanoidRootPart)
                    Thrust.Force = Vector3.new(999, 999, 999)
                    Thrust.Name = "FlingForce"
                    task.spawn(function()
                        repeat
                            localPlayer.Character.HumanoidRootPart.CFrame = Target.Character.HumanoidRootPart.CFrame
                            Thrust.Location = Target.Character.HumanoidRootPart.Position
                            runService.Heartbeat:Wait()
                        until not Target.Character:FindFirstChild("Head")
                        Thrust:Destroy()
                    end)
                end
            end
        end
    })

    local section = AddSection(Main, {"Opções Em Geral"})
    AddButton(Main, {Name = "Bring All", Callback = function() pcall(function() loadstring(game:HttpGet("https://pastebin.com/raw/zqyDSUWX"))() end) end})

    local flingAllActive = false
    AddToggle(Main, {
        Name = "Fling All [V0.2]",
        Default = false,
        Callback = function(value)
            flingAllActive = value
            if value then
                task.spawn(function()
                    local players = playerService:GetPlayers()
                    local idx = 1
                    while flingAllActive do
                        while players[idx] == localPlayer do
                            idx = idx + 1
                            if idx > #players then idx = 1 players = playerService:GetPlayers() end
                        end
                        local target = players[idx]
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and localPlayer.Character then
                            localPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
                            if target.Character:FindFirstChild("Humanoid") and target.Character.Humanoid.SeatPart then
                                localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-58, 54, -183)
                                task.wait(5)
                                idx = idx + 1
                                if idx > #players then idx = 1 players = playerService:GetPlayers() end
                            end
                        else
                            idx = idx + 1
                            if idx > #players then idx = 1 players = playerService:GetPlayers() end
                        end
                        runService.Heartbeat:Wait()
                    end
                end)
            end
        end
    })

    local originalPosition
    AddButton(Main, {
        Name = "AlarmGun",
        Callback = function()
            if localPlayer.Character then originalPosition = localPlayer.Character.HumanoidRootPart.CFrame end
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Sniper")
            local sniper = backpack:FindFirstChild("Sniper") or localPlayer.Character:FindFirstChild("Sniper")
            if sniper then
                localPlayer.Character.Humanoid:EquipTool(sniper)
                localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(315, 5, 42)
                task.wait(2)
                if originalPosition then localPlayer.Character.HumanoidRootPart.CFrame = originalPosition end
            end
        end
    })

    local section = AddSection(Main, {"Protection Section"})
    AddToggle(Main, {Name = "Void Protection [V9]", Default = false, Callback = function(val) if val then workspace.FallenPartsDestroyHeight = -500000 else workspace.FallenPartsDestroyHeight = -9999999999999 end end})
    AddToggle(Main, {Name = "Anti Sit", Default = false, Callback = function(Value) local humanoid = localPlayer.Character and localPlayer.Character.Humanoid if humanoid then humanoid:SetStateEnabled("Seated", not Value) end end})

    local section = AddSection(Main, {"View"})
    local viewEnabled = false
    local selectedViewPlayer = nil
    local characterAddedConnection = nil

    local function toggleView(enabled)
        if enabled then
            if selectedViewPlayer then
                viewEnabled = true
                workspace.CurrentCamera.CameraSubject = selectedViewPlayer.Character
                if characterAddedConnection then characterAddedConnection:Disconnect() end
                characterAddedConnection = selectedViewPlayer.CharacterAdded:Connect(function(char) workspace.CurrentCamera.CameraSubject = char end)
                MakeNotifi({Title = "Visualizando " .. selectedViewPlayer.Name, Text = "Você está visualizando o jogador: " .. selectedViewPlayer.Name, Time = 6})
            else viewEnabled = false end
        else
            viewEnabled = false
            if characterAddedConnection then characterAddedConnection:Disconnect(); characterAddedConnection = nil end
            workspace.CurrentCamera.CameraSubject = localPlayer.Character
        end
    end

    AddTextBox(Main, {Name = "Digite o Nome ou Apelido do Jogador", Default = "", PlaceholderText = "Digite aqui para view", ClearText = true, Callback = function(value)
        if value == "" then if viewEnabled then toggleView(false) end return end
        selectedViewPlayer = nil
        for _, p in ipairs(playerService:GetPlayers()) do
            if p.Name:lower():find(value:lower(), 1, true) or (p.DisplayName and p.DisplayName:lower():find(value:lower(), 1, true)) then selectedViewPlayer = p break end
        end
        if selectedViewPlayer then if viewEnabled then toggleView(false) toggleView(true) end else MakeNotifi({Title = "Erro", Text = "Nenhum jogador encontrado.", Time = 7}) end
    end})

    AddToggle(Main, {Name = "View", Default = false, Callback = function(enabled) toggleView(enabled) end})
    playerService.PlayerRemoving:Connect(function(player) if selectedViewPlayer == player then selectedViewPlayer = nil if viewEnabled then toggleView(false) end end end)

    -- ================= TELEPORTES TAB =================
    local TeleportTab = MakeTab({Name = "Teleportes"})
    local function tpTo(cframe) local hrp = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") if hrp then hrp.CFrame = cframe end end
    AddButton(TeleportTab, {Name = "Atrás dos Prédios", Callback = function() tpTo(CFrame.new(192, 4, 272)) end})
    AddButton(TeleportTab, {Name = "Centro", Callback = function() tpTo(CFrame.new(136, 4, 117)) end})
    AddButton(TeleportTab, {Name = "Criminal", Callback = function() tpTo(CFrame.new(-119, -28, 235)) end})
    AddButton(TeleportTab, {Name = "Casa Abandonada", Callback = function() tpTo(CFrame.new(986, 4, 63)) end})
    AddButton(TeleportTab, {Name = "Portal da Agência", Callback = function() tpTo(CFrame.new(672, 4, -296)) end})
    AddButton(TeleportTab, {Name = "Escola", Callback = function() tpTo(CFrame.new(-312, 4, 211)) end})
    AddButton(TeleportTab, {Name = "Hospital", Callback = function() tpTo(CFrame.new(-309, 4, 71)) end})
    AddButton(TeleportTab, {Name = "Agência", Callback = function() tpTo(CFrame.new(179, 4, -464)) end})

    -- ================= GET ITEMS TAB =================
    local ItemsTab = MakeTab({Name = "Get Items"})
    local function getItem(itemName) game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", itemName) end
    AddButton(ItemsTab, {Name = "Cartão Da Agência", Callback = function() getItem("KeyCardDarkGreen") end})
    AddButton(ItemsTab, {Name = "Cartão da elétrica", Callback = function() getItem("PowerKeyCard") end})
    AddButton(ItemsTab, {Name = "Arco", Callback = function() getItem("Arch") end})
    AddButton(ItemsTab, {Name = "Crystal 1", Callback = function() getItem("Crystals") end})
    AddButton(ItemsTab, {Name = "Agência Book", Callback = function() getItem("AgencyBook") end})
    AddButton(ItemsTab, {Name = "Arma De Assalto", Callback = function() getItem("Assault") end})
    AddButton(ItemsTab, {Name = "Shotgun", Callback = function() getItem("Shotgun") end})
    AddButton(ItemsTab, {Name = "Couch", Callback = function() getItem("Couch") end})

    -- ================= CAR TAB =================
    local CarTab = MakeTab({Name = "Car"})
    local musicId = ""
    AddTextBox(CarTab, {Name = "Music ID", Default = "", PlaceholderText = "Insira o ID da música", ClearText = true, Callback = function(val) musicId = val end})
    AddButton(CarTab, {Name = "Play Music", Callback = function() if musicId ~= "" then local args = {[1] = "PickingCarMusicText", [2] = musicId} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Player1sCa1r"):FireServer(unpack(args)) end end})
    local carSpeed = 0
    AddTextBox(CarTab, {Name = "Speed Car", Default = "", PlaceholderText = "Insira a velocidade", ClearText = true, Callback = function(val) carSpeed = tonumber(val) end})
    AddButton(CarTab, {Name = "Apply Speed Car", Callback = function() if carSpeed and carSpeed > 0 then local args = {[1] = "PlayerGiveSpeedLower", [2] = tostring(carSpeed)} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Player1sCa1r"):FireServer(unpack(args)) end end})
    AddButton(CarTab, {Name = "Spawn School Bus", Callback = function() local args = {[1] = "PickingCar", [2] = "SchoolBus"} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args)) end})

    -- ================= HOUSE TAB =================
    local HouseTab = MakeTab({Name = "House"})
    local houseBioMessage = ""
    AddTextBox(HouseTab, {Name = "Insira a bio da casa", Default = "", PlaceholderText = "Digite a mensagem", ClearText = true, Callback = function(val) houseBioMessage = val end})
    AddButton(HouseTab, {Name = "Adicionar Bio", Callback = function() if houseBioMessage ~= "" then local args = {[1] = "BusinessName", [2] = houseBioMessage} game:GetService("ReplicatedStorage").RE:FindFirstChild("1RPHous1eEven1t"):FireServer(unpack(args)) end end})
    AddButton(HouseTab, {Name = "Abrir/Fechar Portas", Callback = function() local args = {[1] = "LockDoors"} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Player1sHous1e"):FireServer(unpack(args)) end})
    AddButton(HouseTab, {Name = "Fogo ON", Callback = function() local args = {[1] = "PlayerWantsFireOnFirePassNotShowingAnyone"} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Player1sHous1e"):FireServer(unpack(args)) end})

    -- ================= AVATAR TAB =================
    local AvatarTab = MakeTab({Name = "Avatar"})

    local sectionRig = AddSection(AvatarTab, {"Mudança de Rig"})
    AddButton(AvatarTab, {
        Name = "Transformar em R6",
        Callback = function()
            local player = game:GetService("Players").LocalPlayer
            local char = player.Character
            if not char then MakeNotifi({Title = "MatrixHub", Text = "Personagem não encontrado.", Time = 5}) return end
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if not humanoid then return end
            if humanoid.RigType == Enum.RigType.R6 then MakeNotifi({Title = "MatrixHub", Text = "Você já está em R6!", Time = 5}) return end
            MakeNotifi({Title = "MatrixHub", Text = "Transformando em R6...", Time = 3})
            local success, err = pcall(function()
                local oldCFrame = char.PrimaryPart and char:GetPrimaryPartCFrame() or CFrame.new()
                local oldWalkSpeed = humanoid.WalkSpeed
                local oldJumpPower = humanoid.JumpPower
                local desc = player:GetAppliedDescription()
                local newModel = player:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R6)
                newModel.Name = player.Name
                local tools = {}
                for _, item in pairs(player.Backpack:GetChildren()) do if item:IsA("Tool") then table.insert(tools, item) end end
                for _, item in pairs(char:GetChildren()) do if item:IsA("Tool") then table.insert(tools, item) end end
                
                -- [PATCH CORREÇÃO ERRO TIMEDOUT] Desconecta prompts antes de destruir
                pcall(function()
                    for _, prompt in ipairs(char:GetDescendants()) do
                        if prompt:IsA("ProximityPrompt") then prompt.Enabled = false end
                    end
                end)
                task.wait(0.2) -- delay de segurança para evitar race condition
                
                char:Destroy()
                player.Character = newModel
                newModel.Parent = workspace
                newModel:SetPrimaryPartCFrame(oldCFrame)
                local newHum = newModel:FindFirstChildOfClass("Humanoid")
                if newHum then newHum.WalkSpeed = oldWalkSpeed; newHum.JumpPower = oldJumpPower; newHum.BreakJointsOnDeath = true end
                for _, tool in pairs(tools) do tool.Parent = newModel end
            end)
            if success then MakeNotifi({Title = "MatrixHub", Text = "Transformação R6 concluída!", Time = 4}) else MakeNotifi({Title = "MatrixHub Erro", Text = "Erro: " .. tostring(err), Time = 5}) end
        end
    })

    local sectionVisual = AddSection(AvatarTab, {"Visuais"})
    local isAutoColorEnabled = false
    AddToggle(AvatarTab, {Name = "Rainbow Skin", Default = false, Callback = function(Value) isAutoColorEnabled = Value task.spawn(function() local colors = {"Earth green", "Magenta", "Maroon", "Toothpaste", "Institutional white"} local index = 1 while isAutoColorEnabled do local args = {[1] = "skintone", [2] = colors[index]} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args)) index = index % #colors + 1 task.wait(2) end end) end})

    local function avatarToggle(name, id)
        AddToggle(AvatarTab, {Name = name, Default = false, Callback = function(val) local args = {[1] = "wear", [2] = val and id or 0} game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args)) end})
    end

    avatarToggle("Ametista Etéreo Dominus", 16573494434)
    avatarToggle("Dominus Formidulosus", 4255053867)
    avatarToggle("Dominus Branco", 21070012)
    avatarToggle("Violet-Valkyrie", 17569661551)
    avatarToggle("Midnight-Valkyrie", 14833429879)

    -- ================= SCRIPTS TAB + VERITY AI + NAOYA + HAT SCRIPTS =================
    local ScriptsTab = MakeTab({Name = "Scripts"})
    AddTextLabel(ScriptsTab, "Execute Scripts")

    local shiftLockEnabled = false
    local shiftLockConnection
    AddToggle(ScriptsTab, {
        Name = "Trava Shift",
        Default = false,
        Callback = function(value)
            shiftLockEnabled = value
            local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
            local humanoid = character:WaitForChild("Humanoid")
            local camera = workspace.CurrentCamera
            if shiftLockEnabled then
                humanoid.AutoRotate = false
                if shiftLockConnection then shiftLockConnection:Disconnect() end
                shiftLockConnection = runService.RenderStepped:Connect(function()
                    if not shiftLockEnabled then return end
                    local char = localPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local lookVector = camera.CFrame.LookVector
                        local newCFrame = CFrame.new(char.HumanoidRootPart.Position, char.HumanoidRootPart.Position + Vector3.new(lookVector.X, 0, lookVector.Z))
                        char.HumanoidRootPart.CFrame = newCFrame
                    end
                end)
            else
                if shiftLockConnection then shiftLockConnection:Disconnect() end
                if humanoid then humanoid.AutoRotate = true end
            end
        end
    })

    AddButton(ScriptsTab, {Name = "Fly Mobile", Callback = function() pcall(function() loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Mobile-vfly-by-Warrior-roberr-8993"))() end) end})

    -- VERITY AI SLIME PULANTE
    local verityStarted = false
    AddButton(ScriptsTab, {
        Name = "Ativar Verity AI (Slime)",
        Callback = function()
            if verityStarted then return end
            verityStarted = true

            local HttpService = game:GetService("HttpService")
            local MarketplaceService = game:GetService("MarketplaceService")
            local TextChatService = game:GetService("TextChatService")
            local ReplicatedStorage = game:GetService("ReplicatedStorage")

            local NORMAL_FACE = "rbxthumb://type=Asset&id=92199556445583&w=420&h=420"
            local TALKING_FACE = "rbxthumb://type=Asset&id=123653679412459&w=420&h=420"
            local SINISTER_FACE = "rbxthumb://type=Asset&id=16136334487&w=420&h=420"
            local BORED_FACE = "rbxthumb://type=Asset&id=16136336685&w=420&h=420"
            local ANGRY_FACE = "rbxthumb://type=Asset&id=16136337712&w=420&h=420"

            local API_KEY = "sk-or-v1-"
            local SOUND_ID = "rbxassetid://71231208892767"
            local COLOR_VERITY = Color3.fromRGB(255, 220, 0)
            local CHAT_RADIUS = 30
            local BASE_SIZE = 3

            local gameInfo = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
            local gameName = type(gameInfo) == "table" and gameInfo.Name or "Unknown Game"

            local verityPart, verityMesh, verityGui, verityFace, verityGuiText, veritySound
            local hasIntroduced = false
            local isAutoChatEnabled = false
            local isVerityBusy = false
            local faseVerity = 1

            local hopState = "idle"
            local stateTime = 0
            local jumpStartPos = Vector3.zero
            local jumpEndPos = Vector3.zero
            local jumpDuration = 0.5
            local jumpHeight = 8

            local systemPrompt = string.format("Você é a Verity, uma bola assistente gigante que se move pulando como um slime. Seja direta, um pouco sarcástica e breve. Sempre olhe para o usuário. Você está no jogo: %s.", gameName)
            local conversationHistory = {
                {role = "system", content = systemPrompt},
                {role = "user", content = "Ei, você está acordada?"},
                {role = "assistant", content = "Estou acordada e monitorando tudo por aqui."}
            }

            local screenGui = Instance.new("ScreenGui", localPlayer.PlayerGui)
            screenGui.ResetOnSpawn = false
            local dialogueScreen = Instance.new("TextLabel", screenGui)
            dialogueScreen.Size = UDim2.new(0.6,0, 0.1, 0)
            dialogueScreen.Position = UDim2.new(0.2, 0, 0.05, 0)
            dialogueScreen.BackgroundTransparency = 1
            dialogueScreen.TextScaled = true
            dialogueScreen.TextColor3 = Color3.new(1, 1, 1)
            dialogueScreen.TextStrokeTransparency = 0
            dialogueScreen.Text = ""

            local chatFrame = Instance.new("Frame", screenGui)
            chatFrame.Size = UDim2.new(0, 580, 0, 45)
            chatFrame.Position = UDim2.new(0.5, -290, 1, -60)
            chatFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            chatFrame.BackgroundTransparency = 0.2
            Instance.new("UICorner", chatFrame)
            
            local chatInput = Instance.new("TextBox", chatFrame)
            chatInput.Size = UDim2.new(1, -240, 1, 0)
            chatInput.BackgroundTransparency = 1
            chatInput.PlaceholderText = "Pergunte para a Verity..."
            chatInput.TextColor3 = Color3.new(1, 1, 1)
            chatInput.TextSize = 16
            
            local sendButton = Instance.new("TextButton", chatFrame)
            sendButton.Size = UDim2.new(0, 50, 0, 30)
            sendButton.Position = UDim2.new(1, -230, 0.5, -15)
            sendButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
            sendButton.TextColor3 = Color3.new(1, 1, 1)
            sendButton.Text = "Enviar"
            Instance.new("UICorner", sendButton)
            
            local autoChatBtn = Instance.new("TextButton", chatFrame)
            autoChatBtn.Size = UDim2.new(0, 100, 0, 30)
            autoChatBtn.Position = UDim2.new(1, -105, 0.5, -15)
            autoChatBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
            autoChatBtn.TextColor3 = Color3.new(1, 1, 1)
            autoChatBtn.Text = "Auto: DESL"
            Instance.new("UICorner", autoChatBtn)

            local function mudarRosto(tipo)
                if not verityFace then return end
                if tipo == "normal" then verityFace.Texture = NORMAL_FACE
                elseif tipo == "falando" then verityFace.Texture = TALKING_FACE
                elseif tipo == "sinistro" then verityFace.Texture = SINISTER_FACE; faseVerity = 2
                elseif tipo == "entediado" then verityFace.Texture = BORED_FACE
                elseif tipo == "raiva" then verityFace.Texture = ANGRY_FACE; faseVerity = 4
                end
            end

            local function askVerity(msg)
                table.insert(conversationHistory, {role = "user", content = msg})
                if #conversationHistory > 20 then table.remove(conversationHistory, 2); table.remove(conversationHistory, 2) end
                local requestFunc = (syn and syn.request) or http_request or request or (fluxus and fluxus.request)
                local success, response = pcall(function()
                    return requestFunc({
                        Url = "https://openrouter.ai/api/v1/chat/completions", Method = "POST",
                        Headers = {["Content-Type"] = "application/json", ["Authorization"] = "Bearer " .. API_KEY},
                        Body = HttpService:JSONEncode({model = "openrouter/free", messages = conversationHistory})
                    })
                end)
                if not success then table.remove(conversationHistory) return "Erro: Requisição bloqueada." end
                local data = HttpService:JSONDecode(response.Body)
                if data.error then table.remove(conversationHistory) return "Erro: " .. tostring(data.error.message or "Sobrecarregado") end
                local reply = data.choices and data.choices[1].message.content or "..."
                if reply == "..." or reply == "." then table.remove(conversationHistory) return "A IA está ocupada." end
                table.insert(conversationHistory, {role = "assistant", content = reply})
                return reply
            end

            local function getSpeakerDistance(senderName)
                if not verityPart then return math.huge end
                local targetPart = nil
                local player = playerService:FindFirstChild(senderName)
                if player and player.Character then targetPart = player.Character:FindFirstChild("HumanoidRootPart") or player.Character:FindFirstChild("Head") end
                if not targetPart then local npc = workspace:FindFirstChild(senderName) if npc and npc:IsA("Model") then targetPart = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head") end end
                return targetPart and (verityPart.Position - targetPart.Position).Magnitude or math.huge
            end

            local function sendToPublicChat(text)
                if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                    local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
                    if channel then channel:SendAsync(text) end
                else
                    local sayMsg = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
                    if sayMsg and sayMsg:FindFirstChild("SayMessageRequest") then sayMsg.SayMessageRequest:FireServer(text, "All") end
                end
            end

            local function onPublicMessage(message, senderName)
                if not isAutoChatEnabled or senderName == localPlayer.Name or isVerityBusy then return end
                if getSpeakerDistance(senderName) > CHAT_RADIUS then return end
                isVerityBusy = true
                verityGuiText.Text = "..."
                dialogueScreen.Text = "Verity: Ouvindo..."
                mudarRosto("normal")
                task.spawn(function()
                    local reply = askVerity("["..senderName.."]: "..message)
                    verityGuiText.Text = reply
                    dialogueScreen.Text = "Verity: " .. reply
                    mudarRosto("falando")
                    sendToPublicChat(reply)
                    task.wait(4)
                    if verityPart then
                        verityGuiText.Text = ""
                        dialogueScreen.Text = ""
                        mudarRosto(faseVerity == 1 and "normal" or "sinistro")
                    end
                    isVerityBusy = false
                end)
            end

            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                TextChatService.MessageReceived:Connect(function(m) if m.TextSource then onPublicMessage(m.Text, m.TextSource.Name) end end)
            else
                local chatEvents = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents", 2)
                if chatEvents then chatEvents.OnMessageDoneFiltering.OnClientEvent:Connect(function(d) onPublicMessage(d.Message, d.FromSpeaker) end) end
            end

            local function getGroundY(x, z)
                local rayOrigin = Vector3.new(x, 100, z)
                local rayDirection = Vector3.new(0, -200, 0)
                local raycastParams = RaycastParams.new()
                raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
                raycastParams.FilterDescendantsInstances = {verityPart}
                local result = workspace:Raycast(rayOrigin, rayDirection, raycastParams)
                if result then return result.Position.Y + (BASE_SIZE/2) else return localPlayer.Character.HumanoidRootPart.Position.Y end
            end

            local function spawnVerity(pos)
                if verityPart and verityPart.Parent then verityPart:Destroy() end
                verityPart = Instance.new("Part", workspace)
                verityPart.Name = "VerityHead"
                verityPart.Shape = Enum.PartType.Ball
                verityPart.Size = Vector3.new(BASE_SIZE, BASE_SIZE, BASE_SIZE)
                verityPart.Color = COLOR_VERITY
                verityPart.Position = pos
                verityPart.Material = Enum.Material.SmoothPlastic
                verityPart.Anchored = true
                verityPart.CanCollide = false
                
                verityMesh = Instance.new("SpecialMesh", verityPart)
                verityMesh.MeshType = Enum.MeshType.Sphere
                verityFace = Instance.new("Decal", verityPart)
                verityFace.Texture = NORMAL_FACE
                veritySound = Instance.new("Sound", verityPart)
                veritySound.SoundId = SOUND_ID
                verityGui = Instance.new("BillboardGui", verityPart)
                verityGui.Size = UDim2.new(12, 0, 4, 0)
                verityGui.AlwaysOnTop = true
                verityGuiText = Instance.new("TextLabel", verityGui)
                verityGuiText.Size = UDim2.new(1, 0, 1, 0)
                verityGuiText.BackgroundTransparency = 1
                verityGuiText.TextScaled = true
                verityGuiText.TextColor3 = Color3.new(1, 1, 0)
            end

            runService.RenderStepped:Connect(function(dt)
                if not verityPart or not verityPart.Parent then return end
                local char = localPlayer.Character
                if not char then return end
                local root = char:FindFirstChild("HumanoidRootPart")
                local head = char:FindFirstChild("Head")
                if not root then return end
                local targetLookPos = head and head.Position or root.Position
                
                if hopState == "idle" then
                    local breathe = math.sin(tick() * 3) * 0.08
                    verityMesh.Scale = Vector3.new(1 + breathe, 1 - breathe, 1 + breathe)
                    verityPart.CFrame = CFrame.new(verityPart.Position, targetLookPos)
                    local dist = (verityPart.Position - root.Position).Magnitude
                    if dist > 6 then hopState = "charge"; stateTime = 0 end
                    
                elseif hopState == "charge" then
                    stateTime = stateTime + dt
                    local p = math.clamp(stateTime / 0.2, 0, 1)
                    verityMesh.Scale = Vector3.new(1 + p*0.4, 1 - p*0.4, 1 + p*0.4)
                    verityPart.CFrame = CFrame.new(verityPart.Position, targetLookPos)
                    if p >= 1 then
                        hopState = "jump"; stateTime = 0
                        local startPos = verityPart.Position
                        local dirXZ = Vector3.new(root.Position.X - startPos.X, 0, root.Position.Z - startPos.Z)
                        local dist = dirXZ.Magnitude
                        local hopDist = math.min(dist, 25)
                        local landDist = math.max(0, hopDist - 4)
                        local hopDir = dist > 0.1 and dirXZ.Unit or Vector3.new(0,0,0)
                        local landPos = startPos + hopDir * landDist
                        local groundY = getGroundY(landPos.X, landPos.Z)
                        jumpStartPos = startPos
                        jumpEndPos = Vector3.new(landPos.X, groundY, landPos.Z)
                        jumpDuration = math.clamp(hopDist * 0.05, 0.3, 0.7)
                        jumpHeight = math.clamp(hopDist * 0.5, 5, 15)
                    end
                    
                elseif hopState == "jump" then
                    stateTime = stateTime + dt
                    local p = math.clamp(stateTime / jumpDuration, 0, 1)
                    local arc = math.sin(p * math.pi)
                    local currentPos = jumpStartPos:Lerp(jumpEndPos, p) + Vector3.new(0, arc * jumpHeight, 0)
                    verityPart.CFrame = CFrame.new(currentPos, Vector3.new(targetLookPos.X, currentPos.Y, targetLookPos.Z))
                    verityMesh.Scale = Vector3.new(1 - arc*0.3, 1 + arc*0.4, 1 - arc*0.3)
                    if p >= 1 then hopState = "land"; stateTime = 0 end
                    
                elseif hopState == "land" then
                    stateTime = stateTime + dt
                    local p = math.clamp(stateTime / 0.2, 0, 1)
                    verityMesh.Scale = Vector3.new(1.3 - p*0.3, 0.5 + p*0.5, 1.3 - p*0.3)
                    verityPart.CFrame = CFrame.new(jumpEndPos, targetLookPos)
                    if p >= 1 then verityMesh.Scale = Vector3.new(1, 1, 1); hopState = "idle"; stateTime = 0 end
                end
                
                if not hasIntroduced then
                    hasIntroduced = true
                    local intro = "Estou acordada e monitorando tudo por aqui."
                    mudarRosto("falando")
                    verityGuiText.Text = intro
                    dialogueScreen.Text = "Verity: "..intro
                    veritySound:Play()
                    task.delay(5, function()
                        if verityPart then
                            mudarRosto("normal")
                            verityGuiText.Text = ""
                            dialogueScreen.Text = ""
                        end
                    end)
                end
            end)

            localPlayer.CharacterAdded:Connect(function(c)
                local root = c:WaitForChild("HumanoidRootPart")
                if verityPart then verityPart.Position = root.Position + Vector3.new(0, 3, 5) end
            end)

            sendButton.MouseButton1Click:Connect(function()
                if chatInput.Text == "" or isVerityBusy then return end
                local msg = chatInput.Text
                chatInput.Text = ""
                isVerityBusy = true
                verityGuiText.Text = "..."
                dialogueScreen.Text = "Verity: Pensando..."
                mudarRosto("normal")
                task.spawn(function()
                    local reply = askVerity(msg)
                    verityGuiText.Text = reply
                    dialogueScreen.Text = "Verity: "..reply
                    mudarRosto("falando")
                    task.wait(4)
                    if verityPart then
                        verityGuiText.Text = ""
                        dialogueScreen.Text = ""
                        mudarRosto(faseVerity==1 and "normal" or "sinistro")
                    end
                    isVerityBusy = false
                end)
            end)

            autoChatBtn.MouseButton1Click:Connect(function()
                isAutoChatEnabled = not isAutoChatEnabled
                autoChatBtn.Text = isAutoChatEnabled and "Auto: LIG" or "Auto: DESL"
                autoChatBtn.BackgroundColor3 = isAutoChatEnabled and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(150, 50, 50)
            end)

            local char = localPlayer.Character or localPlayer.CharacterAdded:Wait()
            spawnVerity(char.HumanoidRootPart.Position + Vector3.new(0, 3, 5))
        end
    })

    -- NAOYA GLASSWALL SPEED
    local naoyaStarted = false
    AddButton(ScriptsTab, {
        Name = "Ativar Naoya [GlassWall Speed]",
        Callback = function()
            if naoyaStarted then MakeNotifi({Title="MatrixHub", Text="Naoya já está ativo!", Time=5}) return end
            naoyaStarted = true
            MakeNotifi({Title="MatrixHub", Text="Naoya Ativado!", Time=6})
            local UserInputService = game:GetService("UserInputService")
            local TweenService = game:GetService("TweenService")
            local Debris = game:GetService("Debris")
            local Lighting = game:GetService("Lighting")
            local Player = localPlayer

            local naoyaUI = Instance.new("ScreenGui"); naoyaUI.Name="NaoyaControlUI"; naoyaUI.ResetOnSpawn=false; naoyaUI.Parent = Player:WaitForChild("PlayerGui")
            local dragBtn = Instance.new("Frame"); dragBtn.Size=UDim2.new(0,65,0,65); dragBtn.Position=UDim2.new(1,-90,1,-120); dragBtn.BackgroundColor3=Color3.fromRGB(15,15,25); dragBtn.BackgroundTransparency=0.2; dragBtn.Active=true; dragBtn.Parent=naoyaUI
            local corner = Instance.new("UICorner", dragBtn); corner.CornerRadius=UDim.new(1,0)
            local stroke = Instance.new("UIStroke", dragBtn); stroke.Color=Color3.fromRGB(200,230,255); stroke.Thickness=2; stroke.Transparency=0.5
            local btnText = Instance.new("TextLabel", dragBtn); btnText.Size=UDim2.new(1,0,1,0); btnText.BackgroundTransparency=1; btnText.Text="WALL"; btnText.TextColor3=Color3.fromRGB(255,255,255); btnText.Font=Enum.Font.GothamBold; btnText.TextSize=16

            local isHoldingNaoya = false
            local dragToggle, dragStart, startPos = false, nil, nil

            dragBtn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragToggle = true; dragStart = input.Position; startPos = dragBtn.Position; isHoldingNaoya = true; stroke.Transparency = 0
                    TweenService:Create(dragBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 40, 60)}):Play()
                    input.Changed:Connect(function()
                        if input.UserInputState == Enum.UserInputState.End then
                            dragToggle = false; isHoldingNaoya = false; stroke.Transparency = 0.5
                            TweenService:Create(dragBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(15, 15, 25)}):Play()
                        end
                    end)
                end
            end)
            dragBtn.InputChanged:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and dragToggle then
                    local delta = input.Position - dragStart
                    dragBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                end
            end)

            local character, hrp, humanoid, animator, animateScript, Camera
            local slowActive, slowEndTime, shakeActive = false, 0, false

            local function bindCharacter()
                character = Player.Character or Player.CharacterAdded:Wait()
                hrp = character:WaitForChild("HumanoidRootPart", 10)
                humanoid = character:WaitForChild("Humanoid", 10)
                animator = humanoid:FindFirstChildOfClass("Animator") or humanoid:WaitForChild("Animator", 10)
                animateScript = character:FindFirstChild("Animate")
                Camera = workspace.CurrentCamera
                return hrp and humanoid and animator and true or false
            end

            local GLASS_COLOR = Color3.fromRGB(200, 230, 255)
            local DEFAULT_SPAWN_COOLDOWN, FAST_SPAWN_COOLDOWN, HYPER_SPAWN_COOLDOWN = 0.15, 0.08, 0.03
            local SPEED_THRESHOLD_SPAWN, SPEED_THRESHOLD_HYPER_SPAWN = 1500, 10000
            local WIND_THRESHOLD, ROCK_THRESHOLD, SUPERSONIC_THRESHOLD = 400, 600, 1000

            local activeWalls = {}
            local fovOriginal = 70

            local depthOfField = Instance.new("DepthOfFieldEffect"); depthOfField.Enabled=false; depthOfField.Parent=Lighting
            local colorCorrection = Instance.new("ColorCorrectionEffect"); colorCorrection.Enabled=false; colorCorrection.Parent=Lighting
            local hyperColorCorrection = Instance.new("ColorCorrectionEffect"); hyperColorCorrection.Enabled=false; hyperColorCorrection.Parent=Lighting

            local speedLinesGui = Instance.new("ScreenGui"); speedLinesGui.Name="NaoyaSpeedLines"; speedLinesGui.ResetOnSpawn=false; speedLinesGui.Enabled=false; speedLinesGui.Parent=Player:WaitForChild("PlayerGui")
            for i = 1, 12 do
                local line = Instance.new("Frame", speedLinesGui)
                line.AnchorPoint=Vector2.new(0.5,0.5); line.Size=UDim2.new(4,0,0.05,0); line.Position=UDim2.new(0.5,0,0.5,0); line.BackgroundColor3=Color3.new(1,1,1); line.BackgroundTransparency=0.8; line.Rotation=i*30
            end

            local charHighlight = Instance.new("Highlight"); charHighlight.Enabled=false; charHighlight.FillColor=Color3.fromRGB(255,255,255); charHighlight.OutlineColor=Color3.fromRGB(255,255,255); charHighlight.Parent=character
            local hyperHighlight = Instance.new("Highlight"); hyperHighlight.Enabled=false; hyperHighlight.FillColor=Color3.fromRGB(50,100,255); hyperHighlight.OutlineColor=Color3.fromRGB(100,180,255); hyperHighlight.Parent=character

            local lastWindTime, lastRockTime, lastSupersonicTime, lastAfterImageTime = 0, 0, 0, 0

            local function spawnAfterImage()
                if not character then return end
                local clone = character:Clone()
                for _, desc in ipairs(clone:GetDescendants()) do
                    if desc:IsA("BasePart") then
                        desc.CanCollide=false; desc.Anchored=true; desc.Transparency=0.5; desc.Material=Enum.Material.Neon; desc.Color=Color3.fromRGB(200,230,255)
                    elseif desc:IsA("Decal") then desc.Transparency=1
                    elseif desc:IsA("Motor6D") or desc:IsA("Script") or desc:IsA("LocalScript") then desc:Destroy() end
                end
                clone.Name = "AfterImage"; clone.Parent = workspace
                TweenService:Create(clone, TweenInfo.new(0.3), {Transparency = 1}):Play()
                task.delay(0.3, function() if clone then clone:Destroy() end end)
            end

            local function spawnWindEffects()
                local speed = humanoid.WalkSpeed; local intensity = math.min(1, (speed - WIND_THRESHOLD) / 1500); local count = math.floor(8 + intensity * 12)
                for i = 1, count do
                    local p = Instance.new("Part")
                    p.Anchored=true; p.CanCollide=false; p.Transparency=0.5; p.Color=Color3.new(1,1,1); p.Material=Enum.Material.Neon; p.Size=Vector3.new(0.1,0.1,math.random(40,90))
                    p.CFrame = hrp.CFrame * CFrame.new(math.random(-80,80), math.random(-50,50), math.random(-110,30))
                    p.Parent = workspace
                    TweenService:Create(p, TweenInfo.new(0.05), {Transparency = 1, Size = Vector3.new(0,0,0)}):Play()
                    Debris:AddItem(p, 0.06)
                end
            end

            local function spawnSupersonicRing()
                local p = Instance.new("Part")
                p.Anchored=true; p.CanCollide=false; p.Material=Enum.Material.ForceField; p.Color=Color3.fromRGB(200,230,255); p.Transparency=0.4; p.Shape=Enum.PartType.Cylinder; p.Size=Vector3.new(0.2,3,3)
                p.CFrame = hrp.CFrame * CFrame.new(0,0,-2) * CFrame.Angles(0,0,math.rad(90))
                p.Parent = workspace
                TweenService:Create(p, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(0.2,30,30), Transparency = 1}):Play()
                Debris:AddItem(p, 0.5)
            end

            local function spawnGroundRocks()
                local leftLeg = character:FindFirstChild("Left Foot") or character:FindFirstChild("Left Leg")
                local rightLeg = character:FindFirstChild("Right Foot") or character:FindFirstChild("Right Leg")
                local speed = humanoid.WalkSpeed; local intensity = math.min(1, (speed - ROCK_THRESHOLD) / 1500); local rockCount = math.floor(3 + intensity * 6)
                for _, limb in ipairs({leftLeg, rightLeg}) do
                    if limb then
                        local checkPos = limb.Position + Vector3.new(math.random(-40,40), 0, math.random(-40,40))
                        local rayParams = RaycastParams.new(); rayParams.FilterDescendantsInstances = {character}; rayParams.FilterType = Enum.RaycastFilterType.Exclude
                        local ray = workspace:Raycast(checkPos + Vector3.new(0,10,0), Vector3.new(0,-20,0), rayParams)
                        if ray then
                            for i = 1, rockCount do
                                local rock = Instance.new("Part")
                                local size = math.random(15,35)/10; rock.Size = Vector3.new(size,size,size)
                                rock.CFrame = CFrame.new(ray.Position) * CFrame.Angles(math.rad(math.random(0,360)), math.rad(math.random(0,360)), math.rad(math.random(0,360)))
                                if i < 3 then rock.Color=Color3.fromRGB(35,35,35); rock.Material=Enum.Material.Slate else rock.Color=ray.Instance.Color; rock.Material=ray.Instance.Material end
                                rock.CanCollide=false; rock.Parent=workspace
                                rock.AssemblyLinearVelocity = Vector3.new(math.random(-30,30), math.random(80,140), math.random(-30,30))
                                rock.AssemblyAngularVelocity = Vector3.new(math.random(-20,20), math.random(-20,20), math.random(-20,20))
                                task.delay(0.3, function() if rock then TweenService:Create(rock, TweenInfo.new(0.2), {Transparency=1, Size=Vector3.new(0,0,0)}):Play() end end)
                                Debris:AddItem(rock, 0.5)
                            end
                        end
                    end
                end
            end

            local lastSpawnTime = 0
            local isSpecialActive, hasPlayedSpecialSound, specialSequenceFinished, isBoostActive = false, false, false, false
            local isHyperActive, hasPlayedHyperSound = false, false
            local specialStackLoop, hyperStackLoop = nil, nil
            local hasTriggered400, hasTriggered1000 = false, false
            local fovPulseActive, lastWallHitTime = false, 0
            local FOV_HOLD_DURATION, FOV_TWEEN_DURATION = 0.65, 0.3

            local function safeEnable(obj, val) if obj then pcall(function() obj.Enabled = val end) end end
            local function resetVisuals() safeEnable(colorCorrection, false); safeEnable(depthOfField, false); safeEnable(charHighlight, false); speedLinesGui.Enabled = false end
            local function resetHyperVisuals() safeEnable(hyperColorCorrection, false); safeEnable(hyperHighlight, false) end
            local function resetAnimations() if animator then pcall(function() if animateScript then animateScript.Disabled = false end for _, t in pairs(animator:GetPlayingAnimationTracks()) do t:AdjustSpeed(1) end end) end end
            local function getSlowMoSpeed() local s = humanoid.WalkSpeed; if s >= 3100 then return 0.8 elseif s >= 1000 then return 0.2 elseif s >= 500 then return 0.05 else return 0.0001 end end
            local function startSlowMo() slowActive = true; slowEndTime = tick() + 0.70; local animSpeed = getSlowMoSpeed(); pcall(function() for _, t in pairs(animator:GetPlayingAnimationTracks()) do t:AdjustSpeed(animSpeed) end end) end
            local function playFullSound(sId, vol, pitch) local s = Instance.new("Sound"); s.SoundId=sId; s.Volume=vol or 1; s.PlaybackSpeed=pitch or 1; s.Parent=game:GetService("SoundService"); s:Play(); s.Stopped:Connect(function() s:Destroy() end); return s end

            local function stopSpecialStackLoop() if specialStackLoop then task.cancel(specialStackLoop); specialStackLoop = nil end end
            local function startSpecialStackLoop() stopSpecialStackLoop(); local inc = 5; specialStackLoop = task.spawn(function() while isBoostActive and not isHyperActive do task.wait(0.1) if isBoostActive and not isHyperActive then inc = humanoid.WalkSpeed >= 3100 and math.min(70, inc + 10) or math.min(15, inc + 2); humanoid.WalkSpeed = humanoid.WalkSpeed + inc end end end) end
            local function triggerSpecial() if hasPlayedSpecialSound then return end; isSpecialActive, hasPlayedSpecialSound = true, true; TweenService:Create(Camera, TweenInfo.new(2.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = 160}):Play(); colorCorrection.Saturation=-0.5; colorCorrection.Brightness=-0.2; colorCorrection.Enabled=true; safeEnable(charHighlight, true); speedLinesGui.Enabled=true; depthOfField.FocusDistance=10; depthOfField.InFocusRadius=140; depthOfField.FarIntensity=0.8; depthOfField.Enabled=true; playFullSound("rbxassetid://127098574170194", 1, 1); task.delay(1.8, function() resetVisuals(); humanoid.WalkSpeed = 3100; specialSequenceFinished, isBoostActive = true, true; startSpecialStackLoop(); task.delay(1.0, function() isSpecialActive = false end) end) end

            local function stopHyperStackLoop() if hyperStackLoop then task.cancel(hyperStackLoop); hyperStackLoop = nil end end
            local function startHyperStackLoop() stopHyperStackLoop(); hyperStackLoop = task.spawn(function() while isHyperActive do task.wait(0.1) if isHyperActive and humanoid.MoveDirection.Magnitude > 0 then humanoid.WalkSpeed = humanoid.WalkSpeed + 2000 end end end) end
            local function triggerHyperdrive() if hasPlayedHyperSound then return end; isHyperActive, hasPlayedHyperSound = true, true; stopSpecialStackLoop(); TweenService:Create(Camera, TweenInfo.new(2.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = 250}):Play(); hyperColorCorrection.TintColor=Color3.fromRGB(80,140,255); hyperColorCorrection.Brightness=0.15; hyperColorCorrection.Saturation=0.3; hyperColorCorrection.Contrast=0.2; hyperColorCorrection.Enabled=true; safeEnable(hyperHighlight, true); speedLinesGui.Enabled=true; depthOfField.FocusDistance=10; depthOfField.InFocusRadius=140; depthOfField.FarIntensity=0.8; depthOfField.Enabled=true; playFullSound("rbxassetid://121345182892700", 1, 1); startHyperStackLoop(); task.delay(1.8, function() resetHyperVisuals(); safeEnable(depthOfField, false) end) end

            local function fullReset() humanoid.WalkSpeed = 16; hasPlayedSpecialSound, specialSequenceFinished, isBoostActive = false, false, false; isHyperActive, hasPlayedHyperSound = false, false; hasTriggered400, hasTriggered1000 = false, false; stopSpecialStackLoop(); stopHyperStackLoop(); resetHyperVisuals(); resetVisuals(); TweenService:Create(Camera, TweenInfo.new(1.5), {FieldOfView = fovOriginal}):Play() end
            local wallContactTimer = nil
            local function resetWallContactTimer() if wallContactTimer then task.cancel(wallContactTimer) end; wallContactTimer = task.delay(3.2, function() if not isHyperActive then fullReset() end end) end

            local function createShards(wall, lifetime)
                local wallCFrame, wallSize, wallColor = wall.CFrame, wall.Size, wall.Color
                for i = 1, 36 do
                    pcall(function()
                        local shard = Instance.new("Part")
                        local finalSize = math.max(0.15, math.min(2.0, (math.random(3, 8) / 10) * (math.random(5, 25) / 10)))
                        shard.Size = Vector3.new(finalSize, finalSize, 0.06)
                        local offset = Vector3.new((math.random() - 0.5) * wallSize.X * 0.8, (math.random() - 0.5) * wallSize.Y * 0.8, (math.random() - 0.5) * 0.3)
                        shard.CFrame = wallCFrame * CFrame.new(offset.X, offset.Y, offset.Z) * CFrame.Angles(math.rad(math.random(-30,30)), math.rad(math.random(-30,30)), math.rad(math.random(0,360)))
                        shard.Color, shard.Transparency, shard.Reflectance, shard.Material = wallColor, 0.6, 1.0, Enum.Material.Glass
                        shard.CanCollide = false
                        local h = Instance.new("Highlight", shard); h.FillColor, h.OutlineColor, h.FillTransparency = wallColor, Color3.fromRGB(255,255,255), 0.6
                        shard.AssemblyLinearVelocity = Vector3.new((math.random() - 0.5) * 2, (math.random() - 0.5) * 2, (math.random() - 0.5) * 2).Unit * math.random(15, 30)
                        shard.AssemblyAngularVelocity = Vector3.new((math.random() - 0.5) * 2, (math.random() - 0.5) * 2, (math.random() - 0.5) * 2).Unit * math.random(10, 30)
                        shard.Parent = workspace
                        Debris:AddItem(shard, lifetime or 2.0)
                    end)
                end
            end

            local function triggerHit(wall)
                startSlowMo(); shakeActive = true; task.delay(0.2, function() shakeActive = false end)
                if not wall or not wall.Parent or wall:GetAttribute("IsDestroying") then return end
                wall:SetAttribute("IsDestroying", true)
                for i = #activeWalls, 1, -1 do if activeWalls[i] == wall then table.remove(activeWalls, i); break end end
                local burst = isHyperActive and 500 or (humanoid.WalkSpeed >= 1000 and 24 or (humanoid.WalkSpeed >= 500 and 18 or 8))
                humanoid.WalkSpeed = humanoid.WalkSpeed + burst
                lastWallHitTime = tick()
                if not fovPulseActive then fovOriginal = Camera.FieldOfView; fovPulseActive = true; TweenService:Create(Camera, TweenInfo.new(FOV_TWEEN_DURATION, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = 121}):Play() end
                createShards(wall, 2.0); wall:Destroy(); playFullSound("rbxassetid://131281723570576", 0.8, 1); resetWallContactTimer()
            end

            local function spawnCracks(wall)
                if not wall or not wall.Parent or wall:GetAttribute("IsCracking") then return end
                wall:SetAttribute("IsCracking", true); humanoid:ChangeState(Enum.HumanoidStateType.Running)
                pcall(function()
                    local center, halfX, halfY = wall.CFrame, wall.Size.X * 0.45, wall.Size.Y * 0.45
                    for i = 1, 12 do
                        local sx, sy, ca = math.random(-halfX*8, halfX*8) / 10, math.random(-halfY*8, halfY*8) / 10, math.rad(math.random(0, 360))
                        for s = 1, 3 do
                            local seg = math.random(8, 15) / 10
                            for _, side in ipairs({-0.26, 0.26}) do
                                local crack = Instance.new("Part")
                                crack.Size, crack.Color, crack.Material, crack.Transparency, crack.CanCollide, crack.Anchored = Vector3.new(seg, 0.04, 0.02), GLASS_COLOR, Enum.Material.Neon, 0.3, false, true
                                crack.CFrame = center * CFrame.new(sx,sy,0) * CFrame.Angles(0,0,ca) * CFrame.new(0,0,side)
                                crack.Parent = wall
                            end
                            sx = sx + (math.cos(ca) * seg); sy = sy + (math.sin(ca) * seg)
                        end
                    end
                end)
            end

            local function createGlassWall()
                local wall = Instance.new("Part"); wall.Name = "GlassWall"
                local charSize = character:GetExtentsSize(); local wallWidth, wallHeight = charSize.X + 0.6, charSize.Y + 0.6
                wall.Size = Vector3.new(wallWidth, wallHeight, 0.3); wall.Material, wall.Transparency, wall.Reflectance, wall.Color = Enum.Material.Glass, 0.75, 0.9, GLASS_COLOR; wall.Anchored, wall.CanCollide = true, false
                local hl = Instance.new("Highlight", wall); hl.FillColor, hl.OutlineColor, hl.FillTransparency, hl.OutlineTransparency = GLASS_COLOR, Color3.fromRGB(255,255,255), 0.8, 0.0
                local dist = 22 + (((humanoid.WalkSpeed - 16) / 50) * 20)
                local fwdPos = (hrp.CFrame * CFrame.new(0, 0, -dist)).Position
                local charBottomY = hrp.Position.Y - (charSize.Y / 2); local wallCenterY = charBottomY + (wallHeight / 2)
                wall.CFrame = CFrame.lookAt(Vector3.new(fwdPos.X, wallCenterY, fwdPos.Z), hrp.Position + Vector3.new(0, wallCenterY - hrp.Position.Y, 0))
                wall.Parent = workspace; table.insert(activeWalls, wall)
                task.delay(7.5, function()
                    if not wall or not wall.Parent or wall:GetAttribute("IsDestroying") then return end
                    wall:SetAttribute("IsDestroying", true)
                    for i = #activeWalls, 1, -1 do if activeWalls[i] == wall then table.remove(activeWalls, i); break end end
                    if wall:GetAttribute("IsCracking") then createShards(wall, 2.0); playFullSound("rbxassetid://131281723570576", 0.6, 1); wall:Destroy()
                    else
                        for _, child in ipairs(wall:GetChildren()) do if child:IsA("Highlight") then TweenService:Create(child, TweenInfo.new(2.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FillTransparency = 1, OutlineTransparency = 1}):Play() end end
                        TweenService:Create(wall, TweenInfo.new(2.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Transparency = 1}):Play()
                        task.delay(2.1, function() if wall and wall.Parent then wall:Destroy() end end)
                    end
                end)
            end

            local prevPos = hrp and hrp.Position or Vector3.new()

            local function onCharacterAdded(newChar)
                character = newChar
                if not bindCharacter() then return end
                charHighlight.Parent = character; hyperHighlight.Parent = character
                for i = #activeWalls, 1, -1 do if activeWalls[i] and activeWalls[i].Parent then activeWalls[i]:Destroy() end; table.remove(activeWalls, i) end
                hasPlayedSpecialSound, isBoostActive, isHyperActive, hasPlayedHyperSound = false, false, false, false
                hasTriggered400, hasTriggered1000 = false, false
                stopSpecialStackLoop(); stopHyperStackLoop(); fovPulseActive, lastWallHitTime = false, 0
                TweenService:Create(Camera, TweenInfo.new(0.5), {FieldOfView = fovOriginal}):Play()
            end

            if not bindCharacter() then Player.CharacterAdded:Wait(); bindCharacter() end
            fovOriginal = Camera.FieldOfView

            runService.Heartbeat:Connect(function(dt)
                if not character or not character.Parent then return end
                if shakeActive then local shakeOffset = CFrame.new(math.random(-10,10)/100, math.random(-10,10)/100, math.random(-10,10)/100) * CFrame.Angles(math.random(-5,5)/100, math.random(-5,5)/100, 0); Camera.CFrame = Camera.CFrame * shakeOffset end
                if slowActive then if tick() < slowEndTime then local animSpeed = getSlowMoSpeed(); for _, t in pairs(animator:GetPlayingAnimationTracks()) do t:AdjustSpeed(animSpeed) end else slowActive = false; resetAnimations() end end

                local speed = humanoid.WalkSpeed; local currentPos = hrp.Position
                if speed >= 3100 and not hasPlayedSpecialSound then triggerSpecial() end
                if speed >= 20000 and not hasPlayedHyperSound then triggerHyperdrive() end
                if speed >= 400 and not hasTriggered400 then hasTriggered400 = true; humanoid.WalkSpeed = speed + 20 end
                if speed >= 1000 and not hasTriggered1000 then hasTriggered1000 = true; humanoid.WalkSpeed = speed + 40 end

                local now = tick()
                if speed > WIND_THRESHOLD then local cd = math.max(0.02, 0.12 - (speed - WIND_THRESHOLD) / 30000); if now - lastWindTime > cd then spawnWindEffects(); lastWindTime = now end if speed > 1000 and now - lastAfterImageTime > 0.05 then spawnAfterImage(); lastAfterImageTime = now end end
                if speed > ROCK_THRESHOLD then local cd = math.max(0.05, 0.2 - (speed - ROCK_THRESHOLD) / 20000); if now - lastRockTime > cd then spawnGroundRocks(); if speed > SUPERSONIC_THRESHOLD then spawnGroundRocks() end; lastRockTime = now end end
                if speed > SUPERSONIC_THRESHOLD then local cd = math.max(0.03, 0.15 - (speed - SUPERSONIC_THRESHOLD) / 40000); if now - lastSupersonicTime > cd then spawnSupersonicRing(); lastSupersonicTime = now end end

                local pos = currentPos
                for i = #activeWalls, 1, -1 do
                    local w = activeWalls[i]
                    if not w or not w.Parent then table.remove(activeWalls, i)
                    else
                        local d = (pos - w.Position).Magnitude
                        local dir = currentPos - prevPos
                        local hitWall = false
                        if dir.Magnitude > 0 then
                            local rayParams = RaycastParams.new(); rayParams.FilterDescendantsInstances = {character}; rayParams.FilterType = Enum.RaycastFilterType.Exclude
                            local hit = workspace:Raycast(prevPos, dir, rayParams)
                            if hit and hit.Instance == w then triggerHit(w); hitWall = true end
                        end
                        if not hitWall then if d < 4 then triggerHit(w) elseif d < 8 and not w:GetAttribute("IsCracking") then spawnCracks(w) end end
                    end
                end

                local spawnCooldown = DEFAULT_SPAWN_COOLDOWN
                if speed >= SPEED_THRESHOLD_HYPER_SPAWN then spawnCooldown = HYPER_SPAWN_COOLDOWN elseif speed >= SPEED_THRESHOLD_SPAWN then spawnCooldown = FAST_SPAWN_COOLDOWN end
                if (isHoldingNaoya or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)) and tick() - lastSpawnTime > spawnCooldown then createGlassWall(); lastSpawnTime = tick() end

                if fovPulseActive and (tick() - lastWallHitTime) > FOV_HOLD_DURATION then fovPulseActive = false; TweenService:Create(Camera, TweenInfo.new(FOV_TWEEN_DURATION, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {FieldOfView = fovOriginal}):Play() end
                if humanoid.MoveDirection.Magnitude > 0 and animateScript and animateScript.Disabled then animateScript.Disabled = false end
                prevPos = currentPos
            end)

            Player.CharacterAdded:Connect(onCharacterAdded)
        end
    })

    -- MATRIX REANIMATE & HAT SCRIPTS ADICIONADOS (COM CORREÇÃO DE AMBIENTE)
    local Global = (getgenv and getgenv()) or shared
    Global.GelatekHubConfig = {
        ["Permanent Death"] = false,
        ["Torso Fling"] = false,
        ["Bullet Enabled"] = false,
        ["Enable Collisions"] = false,
        ["Keep Hats On Head"] = false,
        ["Headless On Perma"] = false,
        ["Anti Void"] = false,
        ["Anti Void Offset"] = 75
    }

    -- Carregar FunctionPack com segurança
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/packages/FunctionPack.lua"))() end)

    local function BetterStopScript()
        if StopScript then
            pcall(function() StopScript() end)
            task.wait(0.25)
            pcall(function() StopScript() end)
        else
            MakeNotifi({Title="MatrixHub", Text="Nenhum script carregado para parar.", Time=4})
        end
    end

    local function SafeLoad(url)
        pcall(function() loadstring(game:HttpGet(url))() end)
    end

    local sectionReanim = AddSection(ScriptsTab, {"Matrix Reanimate System"})
    AddButton(ScriptsTab, {Name = "Executar Matrix Reanimate (Obrigatório p/ Hats)", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/lib/Reanimate.lua") end})
    AddButton(ScriptsTab, {Name = " - [ Stop Hat Script ] - ", Callback = BetterStopScript})

    AddSection(ScriptsTab, {"Hat Scripts"})
    AddButton(ScriptsTab, {Name = "Dual Ultima", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/DualUltima.lua") end})
    AddButton(ScriptsTab, {Name = "The Hotline", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/TheHotline.lua") end})
    AddButton(ScriptsTab, {Name = "Attack Rifle", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/AttackRifle.lua") end})
    AddButton(ScriptsTab, {Name = "Carnage", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/TheCarnage.lua") end})
    AddButton(ScriptsTab, {Name = "Neptunian V", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/NeptunianV.lua") end})
    AddButton(ScriptsTab, {Name = "Zenith Battle Rifle-70", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/ZenithAttackRifle.lua") end})
    AddButton(ScriptsTab, {Name = "Chips", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/TheChips.lua") end})
    AddButton(ScriptsTab, {Name = "Void Scythe", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/VoidScythe.lua") end})
    AddButton(ScriptsTab, {Name = "Blue-Black Sniper", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/TheSniper.lua") end})
    AddButton(ScriptsTab, {Name = "Banzai Bazooka", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/BanzaiBazooka.lua") end})
    AddButton(ScriptsTab, {Name = "Voodoo Doll", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/VoodooDoll.lua") end})
    AddButton(ScriptsTab, {Name = "Quenox", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/Quenox.lua") end})
    AddButton(ScriptsTab, {Name = "Goner", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/Goner.lua") end})

    AddSection(ScriptsTab, {"Free Scripts"})
    AddButton(ScriptsTab, {Name = "Gale Fighter", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/GaleFighter.lua") end})
    AddButton(ScriptsTab, {Name = "Ender.", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/Ender.lua") end})
    AddButton(ScriptsTab, {Name = "Cadacus.", Callback = function() SafeLoad("https://raw.githubusercontent.com/Gelatekussy/GelatekHub/main/src/scripts/Cadacus.lua") end})

    -- NOVAS SEÇÕES ADICIONADAS DO GELATEK HUB
    AddSection(ScriptsTab, {"Animações"})
    AddButton(ScriptsTab, {Name = " - [ Stop Animation ] - ", Callback = BetterStopScript})
    AddTextBox(ScriptsTab, {Name = "Custom Anim ID", Default = "", PlaceholderText = "ID da Anim", ClearText = true, Callback = function(val) if val ~= "" then pcall(function() PlayAnimation(val) end) end end})
    AddButton(ScriptsTab, {Name = "Freestylin'", Callback = function() pcall(function() PlayAnimation(4432024917, "GelatekHub/Animations/Freestylin.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Floss", Callback = function() pcall(function() PlayAnimation(4812941481, "GelatekHub/Animations/Floss.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Smooth Moves", Callback = function() pcall(function() PlayAnimation(4900539662, "GelatekHub/Animations/Smooth Moves.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Aerostepping", Callback = function() pcall(function() PlayAnimation(4776588732, "GelatekHub/Animations/Aerostepping.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Electro Swing", Callback = function() pcall(function() PlayAnimation(3485013176, "GelatekHub/Animations/Electro Swing.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Minecraft Parrot", Callback = function() pcall(function() PlayAnimation(4300228160, "GelatekHub/Animations/Parrot.mp3") end) end})
    AddButton(ScriptsTab, {Name = "CaramellDansen", Callback = function() pcall(function() PlayAnimation(6607554805, "GelatekHub/Animations/CaramellDansen.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Breakdown", Callback = function() pcall(function() PlayAnimation(4558409610, "GelatekHub/Animations/Breakdown.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Orange Justice", Callback = function() pcall(function() PlayAnimation(3262592866, "GelatekHub/Animations/Orange Justice.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Smug", Callback = function() pcall(function() PlayAnimation(3450125501, "GelatekHub/Animations/Smug.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Crabby", Callback = function() pcall(function() PlayAnimation(3643129020, "GelatekHub/Animations/Crabby.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Conga", Callback = function() pcall(function() PlayAnimation(4572096542, "GelatekHub/Animations/Conga.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Dream Feet", Callback = function() pcall(function() PlayAnimation(4300218011, "GelatekHub/Animations/Dream Feet.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Kazotsky Kick", Callback = function() pcall(function() PlayAnimation(4846209506) end) end})
    AddButton(ScriptsTab, {Name = "Radical", Callback = function() pcall(function() PlayAnimation(4686555525) end) end})
    AddButton(ScriptsTab, {Name = "Take The L", Callback = function() pcall(function() PlayAnimation(4827299133, "GelatekHub/Animations/Take The L.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Laughing", Callback = function() pcall(function() PlayAnimation(4846000379, "GelatekHub/Animations/Laughing.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Drip", Callback = function() pcall(function() PlayAnimation(4959380041, "GelatekHub/Animations/Drip.mp3") end) end})
    AddButton(ScriptsTab, {Name = "Pushups", Callback = function() pcall(function() PlayAnimation(4966881089) end) end})

    AddSection(ScriptsTab, {"Copiar IDs de Hats"})
    local function copyHat(name, ids)
        AddButton(ScriptsTab, {Name = name, Callback = function() 
            if setclipboard then 
                setclipboard(ids) 
                MakeNotifi({Title="MatrixHub", Text="IDs Copiados!", Time=4}) 
            else 
                MakeNotifi({Title="MatrixHub Erro", Text="Executor sem suporte a cópia.", Time=5}) 
            end 
        end})
    end

    copyHat("Copy R6 Bullet Hat", "48474313")
    copyHat("Copy R15 Bullet Hat", "5973840187")
    copyHat("Copy Dual Ultima Hats", "4524991457,4820152700")
    copyHat("Copy The Hotline Hat", "4962455546")
    copyHat("Copy Attack Rifle Hat", "6202087882")
    copyHat("Copy Carnage Hats", "5134896593,5410674378")
    copyHat("Copy Neptunian V Hat", "4506945409")
    copyHat("Copy Zenith Rifle Hats", "4962510729,4962455546")
    copyHat("Copy Chips Hat", "4964938812")
    copyHat("Copy Blue-Black Sniper Hat", "5063578607")
    copyHat("Copy Void Scythe Hat", "5414429551")
    copyHat("Copy Banzai Bazooka Hat", "4466171123")
    copyHat("Copy Voodoo Doll Hats", "7218265043,7170689370")
    copyHat("Copy Quenox Hats", "4820152700,4794315940,4524991457,4315489767,4458601937,4506945409")
    copyHat("Copy Goner Hat", "6869866014")

    -- ================= ADMIN CMDS TAB =================
    local CmdsTab = MakeTab({Name = "Admin CMDS"})
    local sliderSpeed = AddSlider(CmdsTab, {Name = "Slider Speed", MinValue = 10, MaxValue = 500, Default = 25, Increase = 1, Callback = function(value) local char = localPlayer.Character if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").WalkSpeed = value end end})
    local sliderJumpPower = AddSlider(CmdsTab, {Name = "Slider JumpPower", MinValue = 50, MaxValue = 500, Default = 100, Increase = 5, Callback = function(value) local char = localPlayer.Character if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").JumpPower = value end end})
    AddButton(CmdsTab, {Name = "Restaurar Sliders", Callback = function() local char = localPlayer.Character if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").WalkSpeed = 16 char:FindFirstChildOfClass("Humanoid").JumpPower = 50 end pcall(function() sliderSpeed:SetValue(25) end) pcall(function() sliderJumpPower:SetValue(100) end) end})
    AddButton(CmdsTab, {Name = "Walkspeed Tool", Callback = function() local tool = Instance.new("Tool") tool.RequiresHandle = false tool.Name = "Ativar o Speed" tool.Equipped:Connect(function() if localPlayer.Character then localPlayer.Character.Humanoid.WalkSpeed = 200 end tool.Name = "Desligar o Speed" end) tool.Unequipped:Connect(function() if localPlayer.Character then localPlayer.Character.Humanoid.WalkSpeed = 16 end tool.Name = "Ativar o Speed" end) tool.Parent = localPlayer.Backpack end})
    AddButton(CmdsTab, {Name = "Abrir console Dev", Callback = function() game:GetService("StarterGui"):SetCore("DevConsoleVisible", true) end})
    AddButton(CmdsTab, {Name = "Tptool", Callback = function() local mouse = localPlayer:GetMouse() local function createTeleportTool() local tool = Instance.new("Tool") tool.RequiresHandle = false tool.Name = "Teleport Tool" tool.Activated:Connect(function() local hitPos = mouse.Hit.p + Vector3.new(0, 2.5, 0) if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(hitPos) end end) tool.Parent = localPlayer.Backpack end createTeleportTool() localPlayer.CharacterAdded:Connect(function() task.wait(0.1) createTeleportTool() end) end})

    local infiniteJumpEnabled = false
    AddToggle(CmdsTab, {Name = "Infinite Jump", Default = false, Callback = function(value) infiniteJumpEnabled = value end})
    game:GetService("UserInputService").JumpRequest:Connect(function() if infiniteJumpEnabled and localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid") then localPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end end)

    local noclipEnabled = false
    local noclipLoop
    AddToggle(CmdsTab, {Name = "Noclip", Default = false, Callback = function(value) noclipEnabled = value local char = localPlayer.Character if noclipEnabled then noclipLoop = runService.Stepped:Connect(function() if char then for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end end) else if noclipLoop then noclipLoop:Disconnect() end if char then for _, part in ipairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = true end end end end end})

    -- ================= OTIMIZADOR DE MEMÓRIA / GARBAGE COLLECTOR =================
    -- [NOVO] Sistema de limpeza automática para evitar memory leak e lag no mobile
    task.spawn(function()
        while true do
            task.wait(20)
            pcall(function()
                -- Força coleta de lixo do Lua
                collectgarbage("collect")

                -- Limpa partes órfãs que sobraram de efeitos (shards, walls, etc)
                for _, obj in ipairs(workspace:GetChildren()) do
                    if obj.Name == "GlassWall" and obj:GetAttribute("IsDestroying") then
                        obj:Destroy()
                    elseif obj.Name == "AfterImage" then
                        obj:Destroy()
                    end
                end

                -- Limpa sons órfãos que não estão mais tocando
                for _, s in ipairs(game:GetService("SoundService"):GetChildren()) do
                    if s:IsA("Sound") and not s.IsPlaying then
                        s:Destroy()
                    end
                end
            end)
        end
    end)

    -- Monitor de Memória (Avisa se passar de 900MB)
    task.spawn(function()
        local Stats = game:GetService("Stats")
        while true do
            task.wait(30)
            pcall(function()
                local memMB = Stats:GetTotalMemoryUsageMb()
                if memMB > 900 then
                    MakeNotifi({Title = "MatrixHub Aviso", Text = "Memória alta ("..math.floor(memMB).."MB). Considere reiniciar o jogo.", Time = 8})
                end
            end)
        end
    end)

    -- Auto Execute Final (Protegido)
    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Xtentacion178/Iys/main/Dbbd"))() end)
end)

if not success then
    warn("ERRO CRÍTICO NO MATRIX HUB: " .. tostring(err))
    pcall(function()
        game.StarterGui:SetCore("SendNotification", {
            Title = "Matrix Hub Erro Crítico";
            Text = "O script falhou ao carregar. Erro: " .. tostring(err);
            Duration = 15;
        })
    end)
end
