-- Rixer X Library V2
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local SoundService = game:GetService("SoundService")

local Library = {}
Library.__index = Library

local Theme = {
    WindowWidth = 580,
    WindowHeight = 400,
    Background = Color3.fromRGB(19,20,28),
    Panel = Color3.fromRGB(13,14,20),
    Accent = Color3.fromRGB(88,152,255),
    Text = Color3.fromRGB(240,242,250),
    Button = Color3.fromRGB(26,28,38),
    ButtonHover = Color3.fromRGB(35,38,52),
    Stroke = Color3.fromRGB(42,45,60),
    Corner = 14,
    AccentAlt = Color3.fromRGB(146,106,255),
    TextDim = Color3.fromRGB(136,142,162),
    Danger = Color3.fromRGB(238,78,94),
    HeaderHeight = 58
}

local InfoFast = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local InfoPress = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local InfoSmooth = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local InfoSweep = TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local InfoIntro = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

local function new(class, props)
    local ins = Instance.new(class)
    if props then
        for k,v in pairs(props) do
            pcall(function() ins[k] = v end)
        end
    end
    return ins
end

local function tween(obj, info, goal)
    local t = TweenService:Create(obj, info, goal)
    t:Play()
    return t
end

local function animate(obj, info, goal)
    if info then
        tween(obj, info, goal)
    else
        for k,v in pairs(goal) do
            pcall(function() obj[k] = v end)
        end
    end
end

local function createScreenGui(name)
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")
    local sg = new("ScreenGui", {Name = name or "DestroyersXHub", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = playerGui})
    return sg
end

local function getScreenSize(sg)
    local size = sg.AbsoluteSize
    if size.X < 2 or size.Y < 2 then
        local camera = workspace.CurrentCamera
        size = camera and camera.ViewportSize or Vector2.new(1280, 720)
    end
    return size
end

local clickSound = new("Sound", {Parent = SoundService, SoundId = "rbxassetid://16208317412", Volume = 5})

function Library:MakeWindow(opts)
    opts = opts or {}
    local name = opts.Name or "Destroyers X Hub"

    local screenGui = createScreenGui("DestroyersXHub")
    local screenSize = getScreenSize(screenGui)
    local winW = math.min(Theme.WindowWidth, math.max(screenSize.X - 24, 280))
    local winH = math.min(Theme.WindowHeight, math.max(screenSize.Y - 24, 240))
    local tabsW = winW < 480 and 120 or 156

    local main = new("Frame", {
        Name = "Main",
        Size = UDim2.new(0, winW, 0, winH),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0.5, -math.floor(winH/2)),
        BackgroundColor3 = Theme.Background,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = screenGui
    })
    local mainScale = new("UIScale", {Scale = 0.94, Parent = main})
    tween(mainScale, InfoIntro, {Scale = 1})

    local shadow = new("Frame", {
        Name = "Shadow",
        Size = UDim2.new(1,0,1,0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        Parent = main
    })
    for i = 1, 7 do
        local grow = i * 6
        local layer = new("Frame", {
            Name = "Layer"..i,
            AnchorPoint = Vector2.new(0.5,0.5),
            Position = UDim2.new(0.5,0,0.5,10),
            Size = UDim2.new(1,grow,1,grow),
            BackgroundColor3 = Color3.new(0,0,0),
            BackgroundTransparency = 0.955,
            BorderSizePixel = 0,
            ZIndex = 1,
            Parent = shadow
        })
        new("UICorner", {CornerRadius = UDim.new(0, Theme.Corner + grow/2), Parent = layer})
    end

    local body = new("Frame", {
        Name = "Body",
        Size = UDim2.new(1,0,1,0),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = main
    })
    new("UICorner", {CornerRadius = UDim.new(0, Theme.Corner), Parent = body})
    new("UIGradient", {
        Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(165,167,180)),
        Rotation = 90,
        Parent = body
    })
    local bodyStroke = new("UIStroke", {
        Color = Color3.fromRGB(255,255,255),
        Thickness = 1,
        Transparency = 0.35,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = body
    })
    new("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.Accent),
            ColorSequenceKeypoint.new(0.3, Theme.Stroke),
            ColorSequenceKeypoint.new(0.7, Theme.Stroke),
            ColorSequenceKeypoint.new(1, Theme.AccentAlt)
        }),
        Rotation = 45,
        Parent = bodyStroke
    })
    local topGlow = new("Frame", {
        Name = "TopGlow",
        AnchorPoint = Vector2.new(0.5,0),
        Position = UDim2.new(0.5,0,0,0),
        Size = UDim2.new(0.6,0,0,2),
        BackgroundColor3 = Color3.fromRGB(255,255,255),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = body
    })
    new("UIGradient", {
        Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0.1),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = topGlow
    })

    local header = new("Frame", {
        Name = "Header",
        Size = UDim2.new(1,0,0,Theme.HeaderHeight),
        BackgroundTransparency = 1,
        ZIndex = 3,
        Parent = main
    })

    local divider = new("Frame", {
        Name = "Divider",
        AnchorPoint = Vector2.new(0.5,1),
        Position = UDim2.new(0.5,0,1,0),
        Size = UDim2.new(1,-28,0,1),
        BackgroundColor3 = Theme.Stroke,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        Parent = header
    })
    new("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.15, 0),
            NumberSequenceKeypoint.new(0.85, 0),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = divider
    })

    -- Logo avatar dynamique en haut
    local logo = new("ImageLabel", {
        Name = "LogoAvatar",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId="..LocalPlayer.UserId.."&width=420&height=420&format=png",
        BackgroundColor3 = Theme.Button,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 36, 0, 36),
        Position = UDim2.new(0, 14, 0.5, -18),
        Parent = header
    })
    new("UICorner", {CornerRadius = UDim.new(1,0), Parent = logo})
    local logoStroke = new("UIStroke", {
        Color = Color3.fromRGB(255,255,255),
        Thickness = 2,
        Transparency = 0.1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = logo
    })
    new("UIGradient", {
        Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt),
        Rotation = 45,
        Parent = logoStroke
    })

    local title = new("TextLabel", {
        Name = "Title",
        Text = name,
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 17,
        BackgroundTransparency = 1,
        Position = UDim2.new(0,62,0,11),
        Size = UDim2.new(1,-164,0,20),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = header
    })

    local subtitle = new("TextLabel", {
        Name = "Subtitle",
        Text = "Rixer X Library V2",
        TextColor3 = Color3.fromRGB(255,255,255),
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        BackgroundTransparency = 1,
        Position = UDim2.new(0,62,0,31),
        Size = UDim2.new(1,-164,0,14),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = header
    })
    new("UIGradient", {Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt), Parent = subtitle})

    local toggleBtn = new("TextButton", {
        Name = "Toggle",
        Size = UDim2.new(0,34,0,34),
        Position = UDim2.new(1,-90,0.5,-17),
        BackgroundColor3 = Theme.Button,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Parent = header
    })
    new("UICorner", {CornerRadius=UDim.new(0,10), Parent=toggleBtn})
    local toggleStroke = new("UIStroke", {
        Color = Theme.Stroke,
        Thickness = 1,
        Transparency = 0.35,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = toggleBtn
    })
    local toggleBarH = new("Frame", {
        Name = "BarH",
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(0.5,0,0.5,0),
        Size = UDim2.new(0,12,0,2),
        BackgroundColor3 = Theme.TextDim,
        BorderSizePixel = 0,
        Parent = toggleBtn
    })
    new("UICorner", {CornerRadius=UDim.new(1,0), Parent=toggleBarH})
    local toggleBarV = new("Frame", {
        Name = "BarV",
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(0.5,0,0.5,0),
        Size = UDim2.new(0,2,0,12),
        BackgroundColor3 = Theme.TextDim,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = toggleBtn
    })
    new("UICorner", {CornerRadius=UDim.new(1,0), Parent=toggleBarV})

    local closeBtn = new("TextButton", {
        Name = "Close",
        Size = UDim2.new(0,34,0,34),
        Position = UDim2.new(1,-48,0.5,-17),
        BackgroundColor3 = Theme.Button,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Parent = header
    })
    new("UICorner", {CornerRadius=UDim.new(0,10), Parent=closeBtn})
    local closeStroke = new("UIStroke", {
        Color = Theme.Stroke,
        Thickness = 1,
        Transparency = 0.35,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = closeBtn
    })
    local closeBarA = new("Frame", {
        Name = "BarA",
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(0.5,0,0.5,0),
        Size = UDim2.new(0,14,0,2),
        Rotation = 45,
        BackgroundColor3 = Theme.TextDim,
        BorderSizePixel = 0,
        Parent = closeBtn
    })
    new("UICorner", {CornerRadius=UDim.new(1,0), Parent=closeBarA})
    local closeBarB = new("Frame", {
        Name = "BarB",
        AnchorPoint = Vector2.new(0.5,0.5),
        Position = UDim2.new(0.5,0,0.5,0),
        Size = UDim2.new(0,14,0,2),
        Rotation = -45,
        BackgroundColor3 = Theme.TextDim,
        BorderSizePixel = 0,
        Parent = closeBtn
    })
    new("UICorner", {CornerRadius=UDim.new(1,0), Parent=closeBarB})

    toggleBtn.MouseEnter:Connect(function()
        tween(toggleBtn, InfoFast, {BackgroundColor3 = Theme.ButtonHover})
        tween(toggleStroke, InfoFast, {Color = Theme.Accent, Transparency = 0.4})
        tween(toggleBarH, InfoFast, {BackgroundColor3 = Theme.Accent})
        tween(toggleBarV, InfoFast, {BackgroundColor3 = Theme.Accent})
    end)
    toggleBtn.MouseLeave:Connect(function()
        tween(toggleBtn, InfoFast, {BackgroundColor3 = Theme.Button})
        tween(toggleStroke, InfoFast, {Color = Theme.Stroke, Transparency = 0.35})
        tween(toggleBarH, InfoFast, {BackgroundColor3 = Theme.TextDim})
        tween(toggleBarV, InfoFast, {BackgroundColor3 = Theme.TextDim})
    end)
    closeBtn.MouseEnter:Connect(function()
        tween(closeBtn, InfoFast, {BackgroundColor3 = Theme.Danger})
        tween(closeStroke, InfoFast, {Color = Theme.Danger, Transparency = 0.3})
        tween(closeBarA, InfoFast, {BackgroundColor3 = Color3.fromRGB(255,255,255), Rotation = 135})
        tween(closeBarB, InfoFast, {BackgroundColor3 = Color3.fromRGB(255,255,255), Rotation = 45})
    end)
    closeBtn.MouseLeave:Connect(function()
        tween(closeBtn, InfoFast, {BackgroundColor3 = Theme.Button})
        tween(closeStroke, InfoFast, {Color = Theme.Stroke, Transparency = 0.35})
        tween(closeBarA, InfoFast, {BackgroundColor3 = Theme.TextDim, Rotation = 45})
        tween(closeBarB, InfoFast, {BackgroundColor3 = Theme.TextDim, Rotation = -45})
    end)

    local content = new("Frame", {
        Name = "Content",
        Position = UDim2.new(0,14,0,Theme.HeaderHeight+6),
        Size = UDim2.new(1,-28,1,-(Theme.HeaderHeight+20)),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 3,
        Parent = main
    })

    local tabsColumn = new("ScrollingFrame", {
        Name = "TabsColumn",
        Position = UDim2.new(0,1,0,1),
        Size = UDim2.new(0,tabsW-2,1,-2),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.Accent,
        ScrollBarImageTransparency = 0.35,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Parent = content,
        CanvasSize = UDim2.new(0,0,0,0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    })
    new("UICorner", {CornerRadius=UDim.new(0,12), Parent=tabsColumn})
    new("UIStroke", {
        Color = Theme.Stroke,
        Thickness = 1,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = tabsColumn
    })
    new("UIPadding", {
        PaddingTop = UDim.new(0,8),
        PaddingBottom = UDim.new(0,8),
        PaddingLeft = UDim.new(0,8),
        PaddingRight = UDim.new(0,8),
        Parent = tabsColumn
    })
    local tabsLayout = new("UIListLayout",{Parent=tabsColumn, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})

    local pages = new("Frame", {
        Name = "Pages",
        Position = UDim2.new(0,tabsW+7,0,1),
        Size = UDim2.new(1,-(tabsW+8),1,-2),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        Parent = content
    })
    new("UICorner", {CornerRadius=UDim.new(0,12), Parent=pages})
    new("UIStroke", {
        Color = Theme.Stroke,
        Thickness = 1,
        Transparency = 0.3,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = pages
    })
    new("UIPadding", {
        PaddingTop = UDim.new(0,10),
        PaddingBottom = UDim.new(0,10),
        PaddingLeft = UDim.new(0,10),
        PaddingRight = UDim.new(0,10),
        Parent = pages
    })
    local pagesLayout = new("UIListLayout",{Parent=pages, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,8)})

    local pageHeader = new("Frame", {
        Name = "PageHeader",
        Size = UDim2.new(1,0,0,30),
        BackgroundTransparency = 1,
        LayoutOrder = -1,
        Visible = false,
        Parent = pages
    })
    local pageAccent = new("Frame", {
        Name = "Accent",
        Position = UDim2.new(0,0,0,5),
        Size = UDim2.new(0,3,0,16),
        BackgroundColor3 = Color3.fromRGB(255,255,255),
        BorderSizePixel = 0,
        Parent = pageHeader
    })
    new("UICorner", {CornerRadius=UDim.new(1,0), Parent=pageAccent})
    new("UIGradient", {Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt), Rotation = 90, Parent = pageAccent})
    local pageTitle = new("TextLabel", {
        Name = "PageTitle",
        Text = "",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        BackgroundTransparency = 1,
        Position = UDim2.new(0,12,0,0),
        Size = UDim2.new(1,-12,0,26),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = pageHeader
    })
    local pageDivider = new("Frame", {
        Name = "Divider",
        Position = UDim2.new(0,0,1,-1),
        Size = UDim2.new(1,0,0,1),
        BackgroundColor3 = Theme.Stroke,
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Parent = pageHeader
    })

    -- Drag window
    do
        local dragging, dragInput, dragStart, startPos
        local function update(input)
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+delta.X, startPos.Y.Scale, startPos.Y.Offset+delta.Y)
        end
        header.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                dragging=true
                dragStart=input.Position
                startPos=main.Position
                input.Changed:Connect(function()
                    if input.UserInputState==Enum.UserInputState.End then dragging=false end
                end)
            end
        end)
        header.InputChanged:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch then
                dragInput=input
            end
        end)
        RunService.Heartbeat:Connect(function()
            if dragging and dragInput then
                pcall(function() update(dragInput) end)
            end
        end)
    end

    local Window = {}
    Window._screenGui = screenGui
    Window._main = main
    Window._tabs = {}
    Window._active = nil
    Window._content = content
    Window._tabsColumn = tabsColumn
    Window._pages = pages

    -- Minimisation
    local minimized = false
    local savedSize = main.Size
    toggleBtn.MouseButton1Click:Connect(function()
        clickSound:Play()
        minimized = not minimized
        if minimized then
            for _,obj in ipairs(content:GetChildren()) do
                if obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                    TweenService:Create(obj, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
                end
            end
            tween(toggleBarV, InfoFast, {BackgroundTransparency = 0})
            tween(divider, InfoFast, {BackgroundTransparency = 1})
            TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(savedSize.X.Scale, savedSize.X.Offset, 0, Theme.HeaderHeight)}):Play()
            task.wait(0.3)
            if minimized then
                content.Visible = false
            end
        else
            content.Visible = true
            tween(toggleBarV, InfoFast, {BackgroundTransparency = 1})
            tween(divider, InfoFast, {BackgroundTransparency = 0.35})
            TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = savedSize}):Play()
            for _,obj in ipairs(content:GetChildren()) do
                if obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
                    TweenService:Create(obj, TweenInfo.new(0.25), {BackgroundTransparency = 0}):Play()
                end
            end
        end
    end)

    closeBtn.MouseButton1Click:Connect(function()
        clickSound:Play()
        screenGui:Destroy()
    end)

    local tabVisuals = {}
    local function setTabVisual(t, active, instant)
        local v = tabVisuals[t]
        if not v then return end
        local info = nil
        if not instant then info = InfoSmooth end
        if active then
            animate(v.Button, info, {BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.84, TextColor3 = Theme.Text})
            animate(v.Stroke, info, {Transparency = 0.6})
            animate(v.Indicator, info, {Size = UDim2.new(0,3,0,18)})
            if v.Icon then animate(v.Icon, info, {ImageTransparency = 0}) end
        else
            animate(v.Button, info, {BackgroundColor3 = Theme.Button, BackgroundTransparency = 1, TextColor3 = Theme.TextDim})
            animate(v.Stroke, info, {Transparency = 1})
            animate(v.Indicator, info, {Size = UDim2.new(0,3,0,0)})
            if v.Icon then animate(v.Icon, info, {ImageTransparency = 0.45}) end
        end
    end

    -- MakeTab
    function Window:MakeTab(tabInfo)
        tabInfo = tabInfo or {}
        local tabName = tabInfo.Name or "Tab"
        local tabIcon = tabInfo.Icon or ""
        local tabBtn = new("TextButton", {
            Name = "TabBtn_"..tabName,
            Size = UDim2.new(1,0,0,44),
            BackgroundColor3 = Theme.Button,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = tabName,
            TextColor3 = Theme.TextDim,
            Font = Enum.Font.GothamMedium,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            AutoButtonColor = false,
            Parent = tabsColumn
        })
        new("UICorner",{CornerRadius=UDim.new(0,10),Parent=tabBtn})
        new("UIPadding",{
            PaddingLeft = UDim.new(0,16),
            PaddingRight = UDim.new(0, tabIcon ~= "" and 40 or 12),
            Parent = tabBtn
        })
        local tabStroke = new("UIStroke",{
            Color = Theme.Accent,
            Thickness = 1,
            Transparency = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = tabBtn
        })
        local indicator = new("Frame",{
            Name = "Indicator",
            AnchorPoint = Vector2.new(0,0.5),
            Position = UDim2.new(0,-12,0.5,0),
            Size = UDim2.new(0,3,0,0),
            BackgroundColor3 = Color3.fromRGB(255,255,255),
            BorderSizePixel = 0,
            Parent = tabBtn
        })
        new("UICorner",{CornerRadius=UDim.new(1,0),Parent=indicator})
        new("UIGradient",{Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt), Rotation = 90, Parent = indicator})

        local tabIconLabel = nil
        -- Icon à la fin du bouton
        if tabIcon ~= "" then
            local icon = new("ImageLabel",{
                Name="Icon",
                Image=tabIcon,
                BackgroundTransparency=1,
                Size=UDim2.new(0,22,0,22),
                AnchorPoint=Vector2.new(1,0.5),
                Position=UDim2.new(1,30,0.5,0),
                ImageTransparency=0.45,
                Parent=tabBtn
            })
            tabIconLabel = icon
        end

        local page = new("ScrollingFrame",{
            Name = "Page_"..tabName,
            Size=UDim2.new(1,0,1,-38),
            BackgroundTransparency=1,
            BorderSizePixel=0,
            Parent=pages,
            ScrollBarThickness=3,
            ScrollBarImageColor3=Theme.Accent,
            ScrollBarImageTransparency=0.3,
            VerticalScrollBarInset=Enum.ScrollBarInset.ScrollBar,
            ScrollingDirection=Enum.ScrollingDirection.Y,
            CanvasSize=UDim2.new(0,0,0,0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y
        })
        new("UIListLayout",{Parent=page, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,8)})
        local pagePad = new("UIPadding",{
            PaddingTop = UDim.new(0,2),
            PaddingBottom = UDim.new(0,4),
            PaddingLeft = UDim.new(0,2),
            PaddingRight = UDim.new(0,3),
            Parent = page
        })

        local tabObj = {Name=tabName,Button=tabBtn,Page=page,Elements={}}
        tabVisuals[tabObj] = {Button=tabBtn, Stroke=tabStroke, Indicator=indicator, Icon=tabIconLabel}

        tabBtn.MouseEnter:Connect(function()
            if Window._active ~= tabObj then
                tween(tabBtn, InfoFast, {BackgroundColor3 = Theme.ButtonHover, BackgroundTransparency = 0.55, TextColor3 = Theme.Text})
                if tabIconLabel then tween(tabIconLabel, InfoFast, {ImageTransparency = 0.15}) end
            end
        end)
        tabBtn.MouseLeave:Connect(function()
            if Window._active ~= tabObj then
                tween(tabBtn, InfoFast, {BackgroundColor3 = Theme.Button, BackgroundTransparency = 1, TextColor3 = Theme.TextDim})
                if tabIconLabel then tween(tabIconLabel, InfoFast, {ImageTransparency = 0.45}) end
            end
        end)

        local function activate()
            clickSound:Play()
            local instant = #Window._tabs == 0
            for _,t in pairs(Window._tabs) do
                t.Page.Visible=false
                setTabVisual(t, false)
            end
            page.Visible=true
            setTabVisual(tabObj, true, instant)
            Window._active=tabObj
            pageTitle.Text = tabName
            pageHeader.Visible = true
            if instant then
                pagePad.PaddingTop = UDim.new(0,2)
            else
                pageTitle.TextTransparency = 1
                pageTitle.Position = UDim2.new(0,24,0,0)
                pagePad.PaddingTop = UDim.new(0,16)
                tween(pageTitle, InfoSmooth, {TextTransparency = 0, Position = UDim2.new(0,12,0,0)})
                tween(pagePad, InfoSmooth, {PaddingTop = UDim.new(0,2)})
            end
        end

        if #Window._tabs==0 then activate() else page.Visible=false end
        tabBtn.MouseButton1Click:Connect(activate)

        function tabObj:AddButton(opts)
            opts = opts or {}
            local btn = new("TextButton",{
                Name="Btn_"..(opts.Name or "Button"),
                Size=UDim2.new(1,0,0,48),
                BackgroundColor3=Theme.Button,
                BorderSizePixel=0,
                Text="",
                AutoButtonColor=false,
                Parent=page
            })
            new("UICorner",{CornerRadius=UDim.new(0,10),Parent=btn})
            local btnStroke = new("UIStroke",{
                Color=Theme.Stroke,
                Thickness=1,
                Transparency=0.3,
                ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
                Parent=btn
            })
            new("UIGradient",{
                Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(196,198,210)),
                Rotation=90,
                Parent=btn
            })

            local chip = new("Frame",{
                Name="IconChip",
                AnchorPoint=Vector2.new(0.5,0.5),
                Position=UDim2.new(0,25,0.5,0),
                Size=UDim2.new(0,34,0,34),
                BackgroundColor3=Theme.Accent,
                BackgroundTransparency=0.86,
                BorderSizePixel=0,
                ZIndex=1,
                Parent=btn
            })
            new("UICorner",{CornerRadius=UDim.new(0,8),Parent=chip})
            new("UIStroke",{
                Color=Theme.Accent,
                Thickness=1,
                Transparency=0.72,
                ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
                Parent=chip
            })

            -- Logo fixe sur tous les boutons
            local icon = new("ImageLabel",{
                Name="Icon",
                Image="rbxassetid://9468220156",
                BackgroundTransparency=1,
                Size=UDim2.new(0,20,0,20),
                AnchorPoint=Vector2.new(0.5,0.5),
                Position=UDim2.new(0,25,0.5,0),
                ZIndex=2,
                Parent=btn
            })

            local label = new("TextLabel",{
                Name="Label",
                Text=opts.Name or "Button",
                TextColor3=Theme.Text,
                Font=Enum.Font.GothamMedium,
                TextSize=14,
                BackgroundTransparency=1,
                Position=UDim2.new(0,54,0,0),
                Size=UDim2.new(1,-84,1,0),
                TextXAlignment=Enum.TextXAlignment.Left,
                TextTruncate=Enum.TextTruncate.AtEnd,
                ZIndex=2,
                Parent=btn
            })

            local chevron = new("TextLabel",{
                Name="Chevron",
                Text="›",
                TextColor3=Theme.TextDim,
                TextTransparency=0.35,
                Font=Enum.Font.GothamBold,
                TextSize=22,
                BackgroundTransparency=1,
                AnchorPoint=Vector2.new(1,0.5),
                Position=UDim2.new(1,-12,0.5,-1),
                Size=UDim2.new(0,16,0,24),
                ZIndex=2,
                Parent=btn
            })

            local sheen = new("Frame",{
                Name="Sheen",
                Size=UDim2.new(1,0,1,0),
                BackgroundColor3=Color3.fromRGB(255,255,255),
                BorderSizePixel=0,
                ZIndex=3,
                Parent=btn
            })
            new("UICorner",{CornerRadius=UDim.new(0,10),Parent=sheen})
            local sheenGradient = new("UIGradient",{
                Rotation=20,
                Offset=Vector2.new(-1,0),
                Transparency=NumberSequence.new({
                    NumberSequenceKeypoint.new(0,1),
                    NumberSequenceKeypoint.new(0.38,1),
                    NumberSequenceKeypoint.new(0.5,0.9),
                    NumberSequenceKeypoint.new(0.62,1),
                    NumberSequenceKeypoint.new(1,1)
                }),
                Parent=sheen
            })

            local flash = new("Frame",{
                Name="Flash",
                Size=UDim2.new(1,0,1,0),
                BackgroundColor3=Color3.fromRGB(255,255,255),
                BackgroundTransparency=1,
                BorderSizePixel=0,
                ZIndex=4,
                Parent=btn
            })
            new("UICorner",{CornerRadius=UDim.new(0,10),Parent=flash})

            local hovered = false

            btn.MouseEnter:Connect(function()
                hovered = true
                TweenService:Create(btn,TweenInfo.new(0.12,Enum.EasingStyle.Quad),{BackgroundColor3=Theme.ButtonHover}):Play()
                tween(btnStroke, InfoFast, {Color=Theme.Accent, Transparency=0.45})
                tween(chip, InfoFast, {BackgroundTransparency=0.72})
                tween(chevron, InfoFast, {TextColor3=Theme.Accent, TextTransparency=0, Position=UDim2.new(1,-8,0.5,-1)})
                sheenGradient.Offset = Vector2.new(-1,0)
                tween(sheenGradient, InfoSweep, {Offset=Vector2.new(1,0)})
            end)
            btn.MouseLeave:Connect(function()
                hovered = false
                TweenService:Create(btn,TweenInfo.new(0.12,Enum.EasingStyle.Quad),{BackgroundColor3=Theme.Button}):Play()
                tween(btnStroke, InfoFast, {Color=Theme.Stroke, Transparency=0.3})
                tween(chip, InfoFast, {BackgroundTransparency=0.86, Size=UDim2.new(0,34,0,34)})
                tween(icon, InfoFast, {Size=UDim2.new(0,20,0,20)})
                tween(chevron, InfoFast, {TextColor3=Theme.TextDim, TextTransparency=0.35, Position=UDim2.new(1,-12,0.5,-1)})
                tween(flash, InfoFast, {BackgroundTransparency=1})
            end)
            btn.MouseButton1Down:Connect(function()
                tween(flash, InfoPress, {BackgroundTransparency=0.9})
                tween(chip, InfoPress, {Size=UDim2.new(0,30,0,30)})
                tween(icon, InfoPress, {Size=UDim2.new(0,17,0,17)})
                tween(btnStroke, InfoPress, {Color=Theme.Accent, Transparency=0.1})
            end)
            btn.MouseButton1Up:Connect(function()
                tween(flash, InfoFast, {BackgroundTransparency=1})
                tween(chip, InfoFast, {Size=UDim2.new(0,34,0,34)})
                tween(icon, InfoFast, {Size=UDim2.new(0,20,0,20)})
                tween(btnStroke, InfoFast, {Color=hovered and Theme.Accent or Theme.Stroke, Transparency=hovered and 0.45 or 0.3})
            end)
            btn.MouseButton1Click:Connect(function()
                clickSound:Play()
                pcall(function()
                    if opts.Callback then opts.Callback() end
                end)
            end)

            table.insert(tabObj.Elements,btn)
            return btn
        end

        table.insert(Window._tabs,tabObj)
        return tabObj
    end

    return Window
end

return Library
