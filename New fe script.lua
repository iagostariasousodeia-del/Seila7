-- Bloqueia execuções duplas
if _G.XAttackCarregado then return end
_G.XAttackCarregado = true

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Variáveis que atualizam a cada respawn
local character, humanoid, rootPart, hipHeightOriginal
local maoDireita, maoEsquerda
local ombroDir, ombroEsq, rootJoint
local trailDir, ventoDir, trailEsq, ventoEsq
local atacando = false
local prontoParaAtacar = true
local cooldown = 1.5

local tentarAtacar = function() end

-- ==========================================
-- EFEITOS VISUAIS
-- ==========================================
local function criarFlashTela()
    local cc = Instance.new("ColorCorrectionEffect")
    cc.Brightness = 1
    cc.Contrast = 2
    cc.TintColor = Color3.fromRGB(255, 255, 255)
    cc.Parent = camera
    local tween = TweenService:Create(cc, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Brightness = 0, Contrast = 0})
    tween:Play()
    Debris:AddItem(cc, 0.5)
end

local function criarCorteXGigante(cframeBase)
    local modeloX = Instance.new("Model")
    modeloX.Name = "CorteX"
    local cortes = {}
    
    for i = 1, 2 do
        local corte = Instance.new("Part")
        corte.Size = Vector3.new(0.5, 25, 3)
        corte.CanCollide = false
        corte.Anchored = true
        corte.Material = Enum.Material.Neon
        corte.Color = (i == 1) and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(0, 150, 255)
        corte.Transparency = 0.2
        corte.Parent = modeloX
        local mesh = Instance.new("SpecialMesh", corte)
        mesh.MeshType = Enum.MeshType.Wedge
        table.insert(cortes, corte)
    end
    
    cortes[1].CFrame = cframeBase * CFrame.new(0, 0, -5) * CFrame.Angles(0, 0, math.rad(45))
    cortes[2].CFrame = cframeBase * CFrame.new(0, 0, -5) * CFrame.Angles(0, 0, math.rad(-45))
    modeloX.Parent = character

    task.spawn(function()
        for i = 1, 10 do
            for _, c in ipairs(cortes) do
                c.Size = c.Size + Vector3.new(0, 3, 0.5)
                c.Transparency = c.Transparency + 0.08
            end
            task.wait(0.02)
        end
    end)
    Debris:AddItem(modeloX, 0.5)
end

local function criarOndaDeChoque(posicao, cor)
    local onda = Instance.new("Part")
    onda.Shape = Enum.PartType.Cylinder
    onda.Size = Vector3.new(0.2, 1, 1)
    onda.CFrame = CFrame.new(posicao) * CFrame.Angles(0, 0, math.rad(90))
    onda.CanCollide = false
    onda.Anchored = true
    onda.Material = Enum.Material.Neon
    onda.Color = cor
    onda.Transparency = 0.5
    onda.Parent = character

    local mesh = Instance.new("SpecialMesh", onda)
    mesh.MeshType = Enum.MeshType.Brick
    mesh.Scale = Vector3.new(0.1, 1, 1)

    task.spawn(function()
        for i = 1, 12 do
            mesh.Scale = mesh.Scale + Vector3.new(0, 3.5, 3.5)
            onda.Transparency = onda.Transparency + 0.04
            task.wait(0.02)
        end
    end)
    Debris:AddItem(onda, 0.4)
end

-- ==========================================
-- SISTEMA DE ESPADAS
-- ==========================================
local function criarEspada(nome, mao, offsetC0, cor)
    local espada = Instance.new("Part")
    espada.Name = nome
    espada.Size = Vector3.new(1.434, 4.589, 0.587)
    espada.CanCollide = false
    espada.Parent = character

    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = "rbxassetid://104326053194471"
    mesh.TextureId = "rbxassetid://125743155088716"
    mesh.Scale = Vector3.new(10, 10, 10)
    mesh.Parent = espada

    local att0 = Instance.new("Attachment", espada)
    att0.Position = Vector3.new(0, 3, 0)
    local att1 = Instance.new("Attachment", espada)
    att1.Position = Vector3.new(0, -3, 0)
    
    local trail = Instance.new("Trail", espada)
    trail.Attachment0 = att0
    trail.Attachment1 = att1
    trail.Lifetime = 0.3
    trail.Color = ColorSequence.new(cor)
    trail.Transparency = NumberSequence.new(0, 1)
    trail.Enabled = false

    local vento = Instance.new("ParticleEmitter", espada)
    vento.Texture = "rbxassetid://243660364"
    vento.Color = ColorSequence.new(cor)
    vento.Size = NumberSequence.new(0.5, 0)
    vento.Lifetime = NumberRange.new(0.2, 0.4)
    vento.Speed = NumberRange.new(2, 4)
    vento.Rate = 0

    local weld = Instance.new("Weld", mao)
    weld.Part0 = mao
    weld.Part1 = espada
    weld.C0 = offsetC0

    return espada, trail, vento
end

local corDir = Color3.fromRGB(0, 255, 150)
local corEsq = Color3.fromRGB(0, 150, 255)

-- ==========================================
-- UI E INPUT (Roda apenas uma vez)
-- ==========================================
local playerGui = player:WaitForChild("PlayerGui")
local gui = playerGui:FindFirstChild("AvisoAtaqueGui")
if gui then gui:Destroy() end

gui = Instance.new("ScreenGui")
gui.Name = "AvisoAtaqueGui"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local botaoAtacar = Instance.new("TextButton")
botaoAtacar.Size = UDim2.new(0, 80, 0, 80)
botaoAtacar.Position = UDim2.new(1, -100, 1, -100)
botaoAtacar.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
botaoAtacar.BackgroundTransparency = 0.2
botaoAtacar.Text = "⚔️X"
botaoAtacar.TextColor3 = Color3.fromRGB(255, 255, 255)
botaoAtacar.Font = Enum.Font.GothamBlack
botaoAtacar.TextScaled = true
botaoAtacar.Parent = gui
local cornerBtn = Instance.new("UICorner", botaoAtacar)
cornerBtn.CornerRadius = UDim.new(1, 0)

if not UserInputService.TouchEnabled then
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 200, 0, 45)
    label.Position = UDim2.new(1, -220, 1, -60)
    label.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    label.BackgroundTransparency = 0.3
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Text = "[F] ou Clique p/ Atacar"
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Parent = gui
    local corner = Instance.new("UICorner", label)
    corner.CornerRadius = UDim.new(0, 8)
end

botaoAtacar.MouseButton1Down:Connect(function()
    tentarAtacar()
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end 
    if input.KeyCode == Enum.KeyCode.F or input.UserInputType == Enum.UserInputType.MouseButton1 then
        tentarAtacar()
    end
end)

UserInputService.TouchTap:Connect(function(position, processed)
    if processed then return end
    tentarAtacar()
end)

-- ==========================================
-- SISTEMA DE MONTAGEM DO BONECO (Roda no spawn e respawn)
-- ==========================================
local function montarPersonagem(char)
    character = char
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
    hipHeightOriginal = humanoid.HipHeight

    local function WaitForLimb(name1, name2)
        local limb = character:FindFirstChild(name1) or character:FindFirstChild(name2)
        local timeout = 0
        while not limb and timeout < 10 do
            task.wait(0.1)
            limb = character:FindFirstChild(name1) or character:FindFirstChild(name2)
            timeout += 0.1
        end
        return limb
    end

    maoDireita = WaitForLimb("RightHand", "Right Arm")
    maoEsquerda = WaitForLimb("LeftHand", "Left Arm")

    if not maoDireita or not maoEsquerda then return end

    -- Limpa espadas antigas se existirem
    local oldDir = character:FindFirstChild("EspadaDireita")
    local oldEsq = character:FindFirstChild("EspadaEsquerda")
    if oldDir then oldDir:Destroy() end
    if oldEsq then oldEsq:Destroy() end

    _, trailDir, ventoDir = criarEspada("EspadaDireita", maoDireita, CFrame.new(-0.7, 1.5, -1.5) * CFrame.fromEulerAnglesYXZ(math.rad(-28.5), math.rad(97), math.rad(-32.6)), corDir)
    _, trailEsq, ventoEsq = criarEspada("EspadaEsquerda", maoEsquerda, CFrame.new(0.7, 1.5, -1.5) * CFrame.fromEulerAnglesXYZ(math.rad(6.3), math.rad(76.6), math.rad(-43.5)), corEsq)

    ombroDir = character:FindFirstChild("RightShoulder", true)
    ombroEsq = character:FindFirstChild("LeftShoulder", true)
    rootJoint = character:FindFirstChild("RootJoint", true) or character:FindFirstChild("Root", true)

    -- Sons
    local somSwoosh = character:FindFirstChild("SomSwoosh") or Instance.new("Sound", character)
    somSwoosh.Name = "SomSwoosh"
    somSwoosh.SoundId = "rbxassetid://611472288"
    somSwoosh.Volume = 1
    somSwoosh.PlaybackSpeed = 0.8

    local somCarga = character:FindFirstChild("SomCarga") or Instance.new("Sound", character)
    somCarga.Name = "SomCarga"
    somCarga.SoundId = "rbxassetid://9121043162"
    somCarga.Volume = 0.8

    local somImpacto = character:FindFirstChild("SomImpacto") or Instance.new("Sound", character)
    somImpacto.Name = "SomImpacto"
    somImpacto.SoundId = "rbxassetid://9119101946"
    somImpacto.Volume = 2.5
    somImpacto.PlaybackSpeed = 0.9

    atacando = false
    prontoParaAtacar = true
    if botaoAtacar then botaoAtacar.Text = "⚔️X" end

    -- Atualiza a função global de ataque para este boneco
    tentarAtacar = function()
        if atacando or not prontoParaAtacar then return end
        if not ombroDir or not ombroEsq or not rootPart then return end
        atacando = true
        prontoParaAtacar = false
        if botaoAtacar then botaoAtacar.Text = "Carregando..." end

        -- 1. CARGA
        trailDir.Enabled = true
        trailEsq.Enabled = true
        ventoDir.Rate = 80
        ventoEsq.Rate = 80
        somCarga:Play()

        local c0OriDir = ombroDir.C0
        local c0OriEsq = ombroEsq.C0
        local c0OriRoot = rootJoint and rootJoint.C0 or nil

        local poseSubirDir = c0OriDir * CFrame.new(-0.5, 0.5, -0.5) * CFrame.Angles(math.rad(-120), math.rad(-30), math.rad(-45))
        local poseSubirEsq = c0OriEsq * CFrame.new(0.5, 0.5, -0.5) * CFrame.Angles(math.rad(-120), math.rad(30), math.rad(45))

        TweenService:Create(ombroDir, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {C0 = poseSubirDir}):Play()
        TweenService:Create(ombroEsq, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {C0 = poseSubirEsq}):Play()
        TweenService:Create(humanoid, TweenInfo.new(0.25), {HipHeight = hipHeightOriginal + 3}):Play()
        
        task.wait(0.25)

        -- 2. IMPACTO E DASH
        somSwoosh:Play()
        TweenService:Create(humanoid, TweenInfo.new(0.1), {HipHeight = hipHeightOriginal}):Play()

        local poseCortarDir = c0OriDir * CFrame.new(0.5, -0.5, -1) * CFrame.Angles(math.rad(60), math.rad(0), math.rad(90))
        local poseCortarEsq = c0OriEsq * CFrame.new(-0.5, -0.5, -1) * CFrame.Angles(math.rad(60), math.rad(0), math.rad(-90))

        TweenService:Create(ombroDir, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.In), {C0 = poseCortarDir}):Play()
        TweenService:Create(ombroEsq, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.In), {C0 = poseCortarEsq}):Play()
        
        if c0OriRoot and rootJoint then
            TweenService:Create(rootJoint, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {C0 = c0OriRoot * CFrame.Angles(math.rad(20), 0, 0)}):Play()
        end

        -- Dash Físico (Travado no Eixo Y para não dar bug de chão)
        local moveDir = rootPart.CFrame.LookVector
        moveDir = Vector3.new(moveDir.X, 0, moveDir.Z).Unit
        
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(1e5, 0, 1e5)
        bv.Velocity = moveDir * 80
        bv.Parent = rootPart
        Debris:AddItem(bv, 0.15)

        -- EFEITOS
        task.delay(0.05, function()
            if not character or not character.Parent then return end
            somImpacto:Play()
            criarFlashTela()
            criarCorteXGigante(rootPart.CFrame)
            criarOndaDeChoque(rootPart.Position - Vector3.new(0, 2.8, 0), corDir)
            criarOndaDeChoque(rootPart.Position - Vector3.new(0, 2.8, 0), corEsq)
            
            local fovOriginal = camera.FieldOfView
            TweenService:Create(camera, TweenInfo.new(0.05), {FieldOfView = 100}):Play()
            task.delay(0.1, function()
                TweenService:Create(camera, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = fovOriginal}):Play()
            end)
            
            -- Shake sem travar a câmera
            task.spawn(function()
                local tempoShake = 0.3
                local inicioShake = os.clock()
                while os.clock() - inicioShake < tempoShake do
                    local decorrido = os.clock() - inicioShake
                    local intensidade = (1 - decorrido/tempoShake) * 1.5
                    camera.CFrame = camera.CFrame * CFrame.Angles(math.rad(math.random(-20,20)*intensidade), math.rad(math.random(-20,20)*intensidade), math.rad(math.random(-5,5)*intensidade))
                    RunService.RenderStepped:Wait()
                end
            end)
        end)

        task.wait(0.15)

        trailDir.Enabled = false
        trailEsq.Enabled = false
        ventoDir.Rate = 0
        ventoEsq.Rate = 0

        -- 3. RECUPERAÇÃO
        if c0OriRoot and rootJoint then
            TweenService:Create(rootJoint, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {C0 = c0OriRoot}):Play()
        end
        TweenService:Create(ombroDir, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {C0 = c0OriDir}):Play()
        TweenService:Create(ombroEsq, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {C0 = c0OriEsq}):Play()
        
        task.wait(0.5)
        atacando = false
        
        task.wait(cooldown - 0.5)
        prontoParaAtacar = true
        if botaoAtacar then botaoAtacar.Text = "⚔️X" end
    end
end

-- ==========================================
-- LOOP DE RESPAWN
-- ==========================================
if player.Character then
    task.spawn(montarPersonagem, player.Character)
end

player.CharacterAdded:Connect(function(newChar)
    task.wait(0.5) -- Pequeno delay para o boneco carregar
    montarPersonagem(newChar)
end)
