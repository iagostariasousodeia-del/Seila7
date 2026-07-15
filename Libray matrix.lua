-- ============================================
-- MATRIX LIBRARY - BASE UI (LOADSTRING READY)
-- ============================================

local Configs_HUB = {
    Cor_Hub = Color3.fromRGB(5, 5, 5),
    Cor_Options = Color3.fromRGB(10, 10, 10),
    Cor_Stroke = Color3.fromRGB(0, 255, 65),
    Cor_Text = Color3.fromRGB(0, 255, 65),
    Cor_DarkText = Color3.fromRGB(0, 180, 45),
    Corner_Radius = UDim.new(0, 4),
    Text_Font = Enum.Font.Code
}

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local function MakeDraggable(dragPart, object)
    local dragging = false
    local dragInput, mousePos, framePos

    dragPart.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            mousePos = input.Position
            framePos = object.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    dragPart.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - mousePos
            object.Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)
        end
    end)
end

local function Create(instance, parent, props)
    local new = Instance.new(instance, parent)
    if props then table.foreach(props, function(prop, value) new[prop] = value end) end
    return new
end

local function SetProps(instance, props)
    if instance and props then table.foreach(props, function(prop, value) instance[prop] = value end) end
    return instance
end

local function Corner(parent, props)
    local new = Create("UICorner", parent); new.CornerRadius = Configs_HUB.Corner_Radius
    if props then SetProps(new, props) end; return new
end

local function Stroke(parent, props)
    local new = Create("UIStroke", parent); new.Color = Configs_HUB.Cor_Stroke; new.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    if props then SetProps(new, props) end; return new
end

local function CreateTween(instance, prop, value, time, tweenWait)
    local tween = TweenService:Create(instance, TweenInfo.new(time, Enum.EasingStyle.Linear), {[prop] = value})
    tween:Play(); if tweenWait then tween.Completed:Wait() end
end

local oldGui = CoreGui:FindFirstChild("MATRIX_HUB"); if oldGui then oldGui:Destroy() end
local ScreenGui = Create("ScreenGui", CoreGui, {Name = "MATRIX_HUB", ZIndexBehavior = Enum.ZIndexBehavior.Sibling})

local Menu_Notifi = Create("Frame", ScreenGui, {Size = UDim2.new(0, 320, 1, 0), Position = UDim2.new(1, 0, 0, 0), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, ZIndex = 100})
Create("UIPadding", Menu_Notifi, {PaddingLeft = UDim.new(0, 25), PaddingTop = UDim.new(0, 25), PaddingBottom = UDim.new(0, 50)})
Create("UIListLayout", Menu_Notifi, {Padding = UDim.new(0, 15), VerticalAlignment = Enum.VerticalAlignment.Bottom})

function MakeNotifi(Configs)
    local Title = Configs.Title or "MATRIX"; local text = Configs.Text or "..."; local timewait = Configs.Time or 5
    local Frame1 = Create("Frame", Menu_Notifi, {Size = UDim2.new(2, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y})
    local Frame2 = Create("Frame", Frame1, {Size = UDim2.new(0, Menu_Notifi.Size.X.Offset - 50, 0, 0), BackgroundColor3 = Color3.fromRGB(5, 5, 5), Position = UDim2.new(0, Menu_Notifi.Size.X.Offset, 0, 0), AutomaticSize = Enum.AutomaticSize.Y})
    Corner(Frame2); Stroke(Frame2, {Thickness = 1, Color = Color3.fromRGB(0, 255, 65)})
    Create("TextLabel", Frame2, {Size = UDim2.new(1, 0, 0, 25), Font = Enum.Font.Code, BackgroundTransparency = 1, Text = "> " .. Title, TextSize = 16, Position = UDim2.new(0, 10, 0, 5), TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Color3.fromRGB(0, 255, 65)})
    local closeBtn = Create("TextButton", Frame2, {Text = "X", Font = Enum.Font.Code, TextSize = 18, BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(255, 0, 0), Position = UDim2.new(1, -5, 0, 5), AnchorPoint = Vector2.new(1, 0), Size = UDim2.new(0, 25, 0, 25)})
    Create("TextLabel", Frame2, {Size = UDim2.new(1, -20, 0, 0), Position = UDim2.new(0, 10, 0, 35), TextSize = 13, TextColor3 = Color3.fromRGB(0, 180, 45), TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, AutomaticSize = Enum.AutomaticSize.Y, Text = text, Font = Enum.Font.Code, BackgroundTransparency = 1, TextWrapped = true})
    local barra = Create("Frame", Frame2, {Size = UDim2.new(1, -4, 0, 2), BackgroundColor3 = Color3.fromRGB(0, 255, 65), Position = UDim2.new(0, 2, 0, 30), BorderSizePixel = 0})
    Corner(barra)
    task.spawn(function() CreateTween(barra, "Size", UDim2.new(0, 0, 0, 2), timewait, true) end)
    closeBtn.MouseButton1Click:Connect(function() CreateTween(Frame2, "Position", UDim2.new(0, Menu_Notifi.Size.X.Offset, 0, 0), 0.5, true); Frame1:Destroy() end)
    task.spawn(function()
        CreateTween(Frame2, "Position", UDim2.new(0, -20, 0, 0), 0.5, true)
        CreateTween(Frame2, "Position", UDim2.new(), 0.1, true)
        task.wait(timewait)
        if Frame2 and Frame2.Parent then CreateTween(Frame2, "Position", UDim2.new(0, Menu_Notifi.Size.X.Offset, 0, 0), 0.5, true); Frame1:Destroy() end
    end)
end

-- ============================================
-- JANELA PRINCIPAL (CANTO INFERIOR ESQUERDO)
-- ============================================
local Menu = Create("Frame", ScreenGui, {BackgroundColor3 = Color3.fromRGB(5, 5, 5), Position = UDim2.new(0, 15, 1, -365), ZIndex = 10, ClipsDescendants = true})
Corner(Menu); Stroke(Menu, {Thickness = 2, Color = Color3.fromRGB(0, 255, 65)})

local matrixBg = Create("Frame", Menu, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 9, Name = "MatrixRain"})
task.spawn(function()
    local chars = "01アイウエオカキクケコ0123456789"
    while Menu and Menu.Parent do
        local col = Create("TextLabel", matrixBg, {Size = UDim2.new(0, 15, 0, 20), Position = UDim2.new(0, math.random(0, 560), 0, -25), BackgroundTransparency = 1, Text = string.sub(chars, math.random(1, #chars), math.random(1, #chars)), TextColor3 = Color3.fromRGB(0, math.random(100, 200), 0), Font = Enum.Font.Code, TextSize = math.random(12, 16), TextTransparency = math.random(7, 9) / 10, ZIndex = 9})
        task.spawn(function()
            for i = 1, 40 do
                if not col or not col.Parent then break end
                col.Position = col.Position + UDim2.new(0, 0, 0, 8); col.TextTransparency = col.TextTransparency + 0.02
                col.Text = string.sub(chars, math.random(1, #chars), math.random(1, #chars)); task.wait(0.05)
            end
            if col and col.Parent then col:Destroy() end
        end)
        task.wait(0.1)
    end
end)

local TopBar = Create("Frame", Menu, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28), ZIndex = 11})
MakeDraggable(TopBar, Menu)

local Title = Create("TextLabel", TopBar, {Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 15, 0, 0), TextColor3 = Color3.fromRGB(0, 255, 65), Font = Enum.Font.Code, TextXAlignment = Enum.TextXAlignment.Left, Text = "> MATRIX_LIBRARY", TextSize = 16, BackgroundTransparency = 1, ZIndex = 11})
task.spawn(function()
    local cursor = true
    while Menu and Menu.Parent do
        Title.Text = cursor and "> MATRIX_LIBRARY █" or "> MATRIX_LIBRARY"
        cursor = not cursor; task.wait(0.5)
    end
end)

local ButtonsFrame = Create("Frame", TopBar, {Size = UDim2.new(0, 50, 1, -5), Position = UDim2.new(1, -10, 0, 2.5), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, ZIndex = 12})
local Minimize_BTN = Create("TextButton", ButtonsFrame, {Text = "-", TextColor3 = Color3.fromRGB(0, 255, 65), Size = UDim2.new(0.5, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 22, ZIndex = 12})
local Close_Button = Create("TextButton", ButtonsFrame, {Text = "×", TextColor3 = Color3.fromRGB(255, 0, 0), Size = UDim2.new(0.5, 0, 1, 0), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 22, ZIndex = 12})

local IsMinimized = false
Minimize_BTN.MouseButton1Click:Connect(function()
    Minimize_BTN.Text = not IsMinimized and "+" or "-"
    if IsMinimized then IsMinimized = false; CreateTween(Menu, "Size", UDim2.new(0, 560, 0, 350), 0.15, false)
    else IsMinimized = true; CreateTween(Menu, "Size", UDim2.new(0, 560, 0, 28), 0.15, true) end
end)

Close_Button.MouseButton1Click:Connect(function()
    CreateTween(Menu, "Size", UDim2.new(0, 0, 0, 0), 0.3, true); ScreenGui:Destroy()
end)

local line_Containers = Create("Frame", Menu, {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 11})
Create("Frame", line_Containers, {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 28), BackgroundColor3 = Color3.fromRGB(0, 255, 65), BorderSizePixel = 0, ZIndex = 11})
Create("Frame", line_Containers, {Size = UDim2.new(0, 1, 1, -29), Position = UDim2.new(0, 150, 0, 28), BackgroundColor3 = Color3.fromRGB(0, 255, 65), BorderSizePixel = 0, ZIndex = 11})

local ScrollBar = Create("ScrollingFrame", Menu, {Size = UDim2.new(0, 150, 1, -30), Position = UDim2.new(0, 0, 1, 0), AnchorPoint = Vector2.new(0, 1), CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.fromRGB(0, 255, 65), ZIndex = 11})
Create("UIPadding", ScrollBar, {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)})
Create("UIListLayout", ScrollBar, {Padding = UDim.new(0, 3)})

local Containers = Create("Frame", Menu, {Size = UDim2.new(1, -152, 1, -30), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 11})
Corner(Containers)

CreateTween(Menu, "Size", UDim2.new(0, 560, 0, 28), 0.4, true); task.wait(0.1)
CreateTween(Menu, "Size", UDim2.new(0, 560, 0, 350), 0.3, true)

local MinBtn = Create("TextButton", ScreenGui, {Size = UDim2.new(0, 40, 0, 40), Position = UDim2.new(0, 580, 1, -50), BackgroundColor3 = Color3.fromRGB(5, 5, 5), Text = "M", TextColor3 = Color3.fromRGB(0, 255, 65), Font = Enum.Font.Code, TextSize = 20, ZIndex = 20})
Corner(MinBtn); Stroke(MinBtn, {Thickness = 1, Color = Color3.fromRGB(0, 255, 65)}); MakeDraggable(MinBtn, MinBtn)

local menuOculto = false
MinBtn.MouseButton1Click:Connect(function()
    if menuOculto then
        menuOculto = false; Menu.Visible = true
        CreateTween(Menu, "Size", IsMinimized and UDim2.new(0, 560, 0, 28) or UDim2.new(0, 560, 0, 350), 0.3, false)
    else
        menuOculto = true; CreateTween(Menu, "Size", UDim2.new(0, 560, 0, 0), 0.3, true); Menu.Visible = false
    end
end)

Menu:GetPropertyChangedSignal("Size"):Connect(function()
    local vis = Menu.Size.Y.Offset > 70
    ScrollBar.Visible = vis; Containers.Visible = vis; line_Containers.Visible = vis
end)

-- ============================================
-- SISTEMA DE TABS E COMPONENTES
-- ============================================
local firstVisible = true

function MakeTab(Configs)
    local TabName = Configs.Name or "Tab"
    local Frame = Create("Frame", ScrollBar, {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, ZIndex = 12})
    Corner(Frame); Stroke(Frame, {Thickness = 1, Color = Color3.fromRGB(0, 255, 65)})
    local tabBtn = Create("TextButton", Frame, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 13})
    local TextLabel = Create("TextLabel", Frame, {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.Code, TextColor3 = firstVisible and Color3.fromRGB(0, 255, 65) or Color3.fromRGB(0, 180, 45), TextSize = firstVisible and 14 or 12, Text = "> " .. TabName, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 5, 0, 0), ZIndex = 12})
    local Container = Create("ScrollingFrame", Containers, {Size = UDim2.new(1, 0, 1, 0), ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), BackgroundTransparency = 1, ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.fromRGB(0, 255, 65), Visible = firstVisible, ZIndex = 11})
    Create("UIPadding", Container, {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)})
    Create("UIListLayout", Container, {Padding = UDim.new(0, 3)})

    tabBtn.MouseButton1Click:Connect(function()
        for _, c in pairs(Containers:GetChildren()) do if c:IsA("ScrollingFrame") then c.Visible = false end end
        for _, f in pairs(ScrollBar:GetChildren()) do
            if f:IsA("Frame") and f:FindFirstChild("TextLabel") then
                CreateTween(f.TextLabel, "TextColor3", Color3.fromRGB(0, 180, 45), 0.3, false); f.TextLabel.TextSize = 12
            end
        end
        Container.Visible = true
        CreateTween(TextLabel, "TextColor3", Color3.fromRGB(0, 255, 65), 0.3, false); TextLabel.TextSize = 14
    end)
    firstVisible = false; return Container
end

function AddToggle(parent, Configs)
    local name = Configs.Name or "Toggle"; local Default = Configs.Default or false; local Callback = Configs.Callback or function() end
    local btn = Create("TextButton", parent, {Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Color3.fromRGB(10, 10, 10), Text = "", AutoButtonColor = false, ZIndex = 12})
    Corner(btn); Stroke(btn, {Thickness = 1, Color = Color3.fromRGB(0, 100, 30)})
    Create("TextLabel", btn, {TextSize = 12, TextColor3 = Color3.fromRGB(0, 255, 65), Text = name, Size = UDim2.new(1, -45, 1, 0), Position = UDim2.new(0, 38, 0, 0), BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Code, ZIndex = 12, TextTruncate = Enum.TextTruncate.AtEnd})
    local tFrame = Create("Frame", btn, {Size = UDim2.new(0, 26, 0, 14), Position = UDim2.new(0, 5, 0, 6), BackgroundTransparency = 1, ZIndex = 12})
    Corner(tFrame, {CornerRadius = UDim.new(1, 0)}); local tStroke = Stroke(tFrame, {Thickness = 2, Color = Color3.fromRGB(0, 100, 30)})
    local ball = Create("Frame", tFrame, {Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(0, 2, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = Color3.fromRGB(0, 100, 30), ZIndex = 13})
    Corner(ball, {CornerRadius = UDim.new(1, 0)})

    local OnOff = Default
    if Default then ball.Position = UDim2.new(0, 14, 0.5, 0); ball.BackgroundColor3 = Color3.fromRGB(0, 255, 65); tStroke.Color = Color3.fromRGB(0, 255, 65) end
    Callback(OnOff)

    btn.MouseButton1Click:Connect(function()
        OnOff = not OnOff
        if OnOff then
            CreateTween(ball, "Position", UDim2.new(0, 14, 0.5, 0), 0.2, false); CreateTween(ball, "BackgroundColor3", Color3.fromRGB(0, 255, 65), 0.2, false); CreateTween(tStroke, "Color", Color3.fromRGB(0, 255, 65), 0.2, false)
        else
            CreateTween(ball, "Position", UDim2.new(0, 2, 0.5, 0), 0.2, false); CreateTween(ball, "BackgroundColor3", Color3.fromRGB(0, 100, 30), 0.2, false); CreateTween(tStroke, "Color", Color3.fromRGB(0, 100, 30), 0.2, false)
        end
        Callback(OnOff)
    end)
end

function AddButton(parent, Configs)
    local name = Configs.Name or "Button"; local Callback = Configs.Callback or function() end
    local btn = Create("TextButton", parent, {Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Color3.fromRGB(10, 10, 10), Text = "", AutoButtonColor = false, ZIndex = 12})
    Corner(btn); Stroke(btn, {Thickness = 1, Color = Color3.fromRGB(0, 100, 30)})
    local icon = Create("TextLabel", btn, {Text = ">>", Font = Enum.Font.Code, TextSize = 13, TextColor3 = Color3.fromRGB(0, 255, 65), Size = UDim2.new(0, 25, 1, 0), Position = UDim2.new(0, 5, 0, 0), BackgroundTransparency = 1, ZIndex = 12})
    Create("TextLabel", btn, {TextSize = 12, TextColor3 = Color3.fromRGB(0, 255, 65), Text = name, Size = UDim2.new(1, -35, 1, 0), Position = UDim2.new(0, 32, 0, 0), BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Code, ZIndex = 12, TextTruncate = Enum.TextTruncate.AtEnd})
    btn.MouseButton1Click:Connect(function()
        Callback()
        CreateTween(icon, "TextColor3", Color3.fromRGB(255, 255, 255), 0.1, true); CreateTween(icon, "TextColor3", Color3.fromRGB(0, 255, 65), 0.2, false)
    end)
end

function AddSlider(parent, Configs)
    local name = Configs.Name or "Slider"; local MinValue = Configs.MinValue or 0; local MaxValue = Configs.MaxValue or 100
    local Default = math.clamp(Configs.Default or MinValue, MinValue, MaxValue); local Callback = Configs.Callback or function() end
    local frame = Create("TextButton", parent, {Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Color3.fromRGB(10, 10, 10), Text = "", AutoButtonColor = false, ZIndex = 12})
    Corner(frame); Stroke(frame, {Thickness = 1, Color = Color3.fromRGB(0, 100, 30)})
    local numLabel = Create("TextLabel", frame, {Font = Enum.Font.Code, Size = UDim2.new(0, 30, 1, 0), Text = tostring(Default), Position = UDim2.new(0, 5, 0, 0), TextSize = 12, TextColor3 = Color3.fromRGB(0, 255, 65), BackgroundTransparency = 1, ZIndex = 12})
    Create("TextLabel", frame, {TextSize = 12, TextColor3 = Color3.fromRGB(0, 180, 45), Text = name, Size = UDim2.new(1, -145, 1, 0), Position = UDim2.new(0, 140, 0, 0), BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Code, ZIndex = 12, TextTruncate = Enum.TextTruncate.AtEnd})
    local bg = Create("Frame", frame, {Size = UDim2.new(0, 95, 0, 5), Position = UDim2.new(0, 38, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = Color3.fromRGB(0, 60, 20), ZIndex = 12})
    Corner(bg); local fill = Create("Frame", bg, {BackgroundColor3 = Color3.fromRGB(0, 255, 65), Size = UDim2.new(0, 0, 1, 0), ZIndex = 13}); Corner(fill)
    local slider = Create("TextButton", bg, {BackgroundColor3 = Color3.fromRGB(0, 255, 65), Size = UDim2.new(0, 8, 0, 14), Position = UDim2.new(0, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), Text = "", AutoButtonColor = false, ZIndex = 14})
    Corner(slider)

    local function updateVisuals(val)
        local percent = (val - MinValue) / (MaxValue - MinValue)
        fill.Size = UDim2.new(percent, 0, 1, 0); slider.Position = UDim2.new(percent, 0, 0.5, 0); numLabel.Text = tostring(math.floor(val))
    end
    local function getValueFromMouse()
        local relX = UserInputService:GetMouseLocation().X - bg.AbsolutePosition.X
        return MinValue + (MaxValue - MinValue) * math.clamp(relX / bg.AbsoluteSize.X, 0, 1)
    end
    updateVisuals(Default); Callback(Default)

    local dragging = false
    frame.MouseButton1Down:Connect(function() dragging = true; local val = getValueFromMouse(); updateVisuals(val); Callback(val) end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local val = getValueFromMouse(); if tostring(math.floor(val)) ~= numLabel.Text then updateVisuals(val); Callback(val) end
        end
    end)
    UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
end

function AddSection(parent, Configs)
    local name = Configs.Name or Configs[1] or "Section"
    Create("TextLabel", parent, {Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, TextSize = 11, TextColor3 = Color3.fromRGB(0, 120, 30), Text = "── " .. name .. " ──", Font = Enum.Font.Code, ZIndex = 12})
end

function AddParagraph(parent, Configs)
    local title = Configs.Title or Configs[1] or "Info"; local text = Configs.Text or Configs[2] or "..."
    local frame = Create("Frame", parent, {Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = Color3.fromRGB(10, 10, 10), AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 12})
    Corner(frame); Stroke(frame, {Thickness = 1, Color = Color3.fromRGB(0, 100, 30)})
    Create("UIPadding", frame, {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)})
    Create("UIListLayout", frame)
    Create("TextLabel", frame, {TextSize = 13, TextColor3 = Color3.fromRGB(0, 255, 65), Text = "> " .. title, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Code, TextWrapped = true, ZIndex = 12})
    Create("TextLabel", frame, {TextSize = 11, TextColor3 = Color3.fromRGB(0, 180, 45), Text = text, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Font = Enum.Font.Code, TextWrapped = true, ZIndex = 12})
end

function AddDropdown(parent, Configs)
    local name = Configs.Name or "Dropdown"; local Options = Configs.Options or {}; local Default = Configs.Default or ""; local Callback = Configs.Callback or function() end
    local mainBtn = Create("TextButton", parent, {Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Color3.fromRGB(10, 10, 10), Text = "", AutoButtonColor = false, ZIndex = 12, ClipsDescendants = true})
    Corner(mainBtn); Stroke(mainBtn, {Thickness = 1, Color = Color3.fromRGB(0, 100, 30)})
    Create("TextLabel", mainBtn, {TextSize = 12, TextColor3 = Color3.fromRGB(0, 255, 65), Text = name, Size = UDim2.new(0.5, 0, 0, 26), Position = UDim2.new(0, 30, 0, 0), BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Code, ZIndex = 12})
    local arrow = Create("TextLabel", mainBtn, {Text = "▼", Font = Enum.Font.Code, TextSize = 11, TextColor3 = Color3.fromRGB(0, 255, 65), Size = UDim2.new(0, 20, 0, 26), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, ZIndex = 12})
    local selLabel = Create("TextLabel", mainBtn, {BackgroundColor3 = Color3.fromRGB(5, 5, 5), BackgroundTransparency = 0.3, Position = UDim2.new(1, -8, 0, 3), AnchorPoint = Vector2.new(1, 0), Size = UDim2.new(0, 80, 0, 20), TextColor3 = Color3.fromRGB(0, 180, 45), TextSize = 11, Font = Enum.Font.Code, Text = Default ~= "" and Default or "...", ZIndex = 12, TextTruncate = Enum.TextTruncate.AtEnd})
    Corner(selLabel)
    local dropScroll = Create("ScrollingFrame", mainBtn, {Size = UDim2.new(1, -4, 0, 0), Position = UDim2.new(0, 2, 0, 26), CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, BackgroundColor3 = Color3.fromRGB(8, 8, 8), ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.fromRGB(0, 255, 65), Visible = false, ZIndex = 15})
    Corner(dropScroll)
    Create("UIPadding", dropScroll, {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3)})
    Create("UIListLayout", dropScroll, {Padding = UDim.new(0, 2)})

    local function addOpt(optName)
        local optBtn = Create("TextButton", dropScroll, {Size = UDim2.new(1, 0, 0, 18), Text = "> " .. optName, Font = Enum.Font.Code, TextSize = 11, TextColor3 = Color3.fromRGB(0, 150, 40), BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 16})
        if optName == Default then optBtn.TextColor3 = Color3.fromRGB(0, 255, 65); selLabel.Text = optName; Callback(optName) end
        optBtn.MouseButton1Click:Connect(function()
            for _, v in pairs(dropScroll:GetChildren()) do if v:IsA("TextButton") then v.TextColor3 = Color3.fromRGB(0, 150, 40) end end
            optBtn.TextColor3 = Color3.fromRGB(0, 255, 65); selLabel.Text = optName; Callback(optName)
        end)
    end
    for _, v in pairs(Options) do addOpt(v) end

    local dropOpen = false
    mainBtn.MouseButton1Click:Connect(function()
        dropOpen = not dropOpen
        if dropOpen then
            local count = math.min(#Options, 5); local h = math.max(count * 20 + 10, 30)
            dropScroll.Visible = true; CreateTween(mainBtn, "Size", UDim2.new(1, 0, 0, 26 + h), 0.2, false); arrow.Text = "▲"
        else
            CreateTween(mainBtn, "Size", UDim2.new(1, 0, 0, 26), 0.2, true); dropScroll.Visible = false; arrow.Text = "▼"
        end
    end)

    local function updateOpts(newOpts)
        for _, v in pairs(dropScroll:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
        Options = newOpts; for _, v in pairs(newOpts) do addOpt(v) end
    end
    return {dropScroll, Default, Callback, selLabel, updateOpts}
end

function UpdateDropdown(dropdown, newOptions)
    if dropdown and dropdown[5] then dropdown[5](newOptions) end
end

-- ============================================
-- RETORNAR A LIBRARY (PARA LOADSTRING)
-- ============================================
task.wait(1)
MakeNotifi({Title = "MATRIX ONLINE", Text = "> Library carregada com sucesso.", Time = 5})

return {
    MakeTab = MakeTab,
    AddButton = AddButton,
    AddToggle = AddToggle,
    AddSlider = AddSlider,
    AddSection = AddSection,
    AddParagraph = AddParagraph,
    AddDropdown = AddDropdown,
    UpdateDropdown = UpdateDropdown,
    Notifi = MakeNotifi
}
