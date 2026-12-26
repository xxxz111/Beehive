local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local GET_KEY_LINK = "https://beeiive.com/get-key?slug=Beehive-Shop"
local genv = (typeof(getgenv) == "function" and getgenv()) or _G

pcall(function()
    if genv._BEEHIVE_KEY_GUI and typeof(genv._BEEHIVE_KEY_GUI.Destroy) == "function" then
        genv._BEEHIVE_KEY_GUI:Destroy()
    end
end)

local guiParent = nil
pcall(function()
    if typeof(gethui) == "function" then
        guiParent = gethui()
    end
end)
if not guiParent then
    pcall(function()
        local cg = game:GetService("CoreGui")
        if cloneref and typeof(cloneref) == "function" then
            cg = cloneref(cg)
        end
        local probe = Instance.new("Folder")
        probe.Parent = cg
        probe:Destroy()
        guiParent = cg
    end)
end
if not guiParent and LocalPlayer then
    guiParent = LocalPlayer:WaitForChild("PlayerGui")
end

local function setFont(obj, fallback, family, weight)
    obj.Font = fallback
    pcall(function()
        obj.FontFace = Font.new(family, weight, Enum.FontStyle.Normal)
    end)
end

local C_CARD = Color3.fromRGB(17, 17, 17)
local C_HEADER = Color3.fromRGB(10, 10, 10)
local C_INPUT = Color3.fromRGB(5, 5, 5)
local C_RAISED = Color3.fromRGB(23, 23, 23)
local C_RAISED_HOVER = Color3.fromRGB(34, 34, 34)
local C_BORDER = Color3.fromRGB(38, 38, 38)
local C_BORDER_FOCUS = Color3.fromRGB(237, 237, 237)
local C_TEXT = Color3.fromRGB(237, 237, 237)
local C_MUTED = Color3.fromRGB(161, 161, 161)
local C_DIM = Color3.fromRGB(102, 102, 102)
local C_WHITE = Color3.fromRGB(255, 255, 255)
local C_WHITE_HOVER = Color3.fromRGB(224, 224, 224)
local C_GREEN = Color3.fromRGB(34, 197, 94)
local C_RED = Color3.fromRGB(239, 68, 68)

local a = {}

a.gui = Instance.new("ScreenGui", guiParent)
genv._BEEHIVE_KEY_GUI = a.gui
a.gui.IgnoreGuiInset = true
a.gui.DisplayOrder = 2147483647
a.gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
a.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
a.gui.ResetOnSpawn = false

a.card = Instance.new("Frame", a.gui)
a.card.ZIndex = 10
a.card.BorderSizePixel = 0
a.card.BackgroundColor3 = C_CARD
a.card.AnchorPoint = Vector2.new(0.5, 0.5)
a.card.Size = UDim2.new(0, 368, 0, 254)
a.card.Position = UDim2.new(0.5, 0, 0.5, 0)
a.card.ClipsDescendants = true
a.card.Active = true

a.cardStroke = Instance.new("UIStroke", a.card)
a.cardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
a.cardStroke.Thickness = 1
a.cardStroke.Color = C_BORDER

a.header = Instance.new("Frame", a.card)
a.header.BorderSizePixel = 0
a.header.BackgroundColor3 = C_HEADER
a.header.Size = UDim2.new(1, 0, 0, 42)
a.header.Position = UDim2.new(0, 0, 0, 0)
a.header.Active = true

a.brand = Instance.new("TextLabel", a.header)
a.brand.BorderSizePixel = 0
a.brand.BackgroundTransparency = 1
a.brand.RichText = true
a.brand.Text = [[BEEIIVE<font color="#3b82f6">.COM</font>]]
a.brand.TextColor3 = C_TEXT
a.brand.TextSize = 15
a.brand.TextXAlignment = Enum.TextXAlignment.Left
a.brand.Size = UDim2.new(0, 180, 1, 0)
a.brand.Position = UDim2.new(0, 18, 0, 0)
setFont(a.brand, Enum.Font.GothamBold, [[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold)

a.badge = Instance.new("Frame", a.header)
a.badge.BorderSizePixel = 0
a.badge.BackgroundColor3 = C_RAISED
a.badge.AnchorPoint = Vector2.new(1, 0.5)
a.badge.Size = UDim2.new(0, 86, 0, 22)
a.badge.Position = UDim2.new(1, -16, 0.5, 0)

a.badgeStroke = Instance.new("UIStroke", a.badge)
a.badgeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
a.badgeStroke.Thickness = 1
a.badgeStroke.Color = C_BORDER

a.badgeDot = Instance.new("Frame", a.badge)
a.badgeDot.BorderSizePixel = 0
a.badgeDot.BackgroundColor3 = C_GREEN
a.badgeDot.AnchorPoint = Vector2.new(0, 0.5)
a.badgeDot.Size = UDim2.new(0, 6, 0, 6)
a.badgeDot.Position = UDim2.new(0, 8, 0.5, 0)

a.badgeTxt = Instance.new("TextLabel", a.badge)
a.badgeTxt.BorderSizePixel = 0
a.badgeTxt.BackgroundTransparency = 1
a.badgeTxt.Text = [[KEY GATE]]
a.badgeTxt.TextColor3 = C_MUTED
a.badgeTxt.TextSize = 10
a.badgeTxt.TextXAlignment = Enum.TextXAlignment.Left
a.badgeTxt.Size = UDim2.new(1, -20, 1, 0)
a.badgeTxt.Position = UDim2.new(0, 20, 0, 0)
setFont(a.badgeTxt, Enum.Font.Code, [[rbxasset://fonts/families/RobotoMono.json]], Enum.FontWeight.Medium)

a.divider = Instance.new("Frame", a.card)
a.divider.BorderSizePixel = 0
a.divider.BackgroundColor3 = C_BORDER
a.divider.Size = UDim2.new(1, 0, 0, 1)
a.divider.Position = UDim2.new(0, 0, 0, 42)

a.title = Instance.new("TextLabel", a.card)
a.title.BorderSizePixel = 0
a.title.BackgroundTransparency = 1
a.title.Text = [[Enter your key]]
a.title.TextColor3 = C_TEXT
a.title.TextSize = 18
a.title.TextXAlignment = Enum.TextXAlignment.Left
a.title.Size = UDim2.new(1, -40, 0, 22)
a.title.Position = UDim2.new(0, 20, 0, 56)
setFont(a.title, Enum.Font.GothamBold, [[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold)

a.status = Instance.new("TextLabel", a.card)
a.status.BorderSizePixel = 0
a.status.BackgroundTransparency = 1
a.status.TextWrapped = true
a.status.TextYAlignment = Enum.TextYAlignment.Top
a.status.TextXAlignment = Enum.TextXAlignment.Left
a.status.TextSize = 12
a.status.TextColor3 = C_MUTED
a.status.Text = [[Enter your key to access the script.]]
a.status.Size = UDim2.new(1, -40, 0, 28)
a.status.Position = UDim2.new(0, 20, 0, 81)
setFont(a.status, Enum.Font.Gotham, [[rbxasset://fonts/families/Roboto.json]], Enum.FontWeight.Regular)

a.fieldLabel = Instance.new("TextLabel", a.card)
a.fieldLabel.BorderSizePixel = 0
a.fieldLabel.BackgroundTransparency = 1
a.fieldLabel.Text = [[LICENSE KEY]]
a.fieldLabel.TextColor3 = C_DIM
a.fieldLabel.TextSize = 10
a.fieldLabel.TextXAlignment = Enum.TextXAlignment.Left
a.fieldLabel.Size = UDim2.new(1, -40, 0, 14)
a.fieldLabel.Position = UDim2.new(0, 20, 0, 114)
setFont(a.fieldLabel, Enum.Font.Code, [[rbxasset://fonts/families/RobotoMono.json]], Enum.FontWeight.Medium)

a.inputBox = Instance.new("Frame", a.card)
a.inputBox.BorderSizePixel = 0
a.inputBox.BackgroundColor3 = C_INPUT
a.inputBox.Size = UDim2.new(1, -40, 0, 38)
a.inputBox.Position = UDim2.new(0, 20, 0, 132)

a.inputStroke = Instance.new("UIStroke", a.inputBox)
a.inputStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
a.inputStroke.Thickness = 1
a.inputStroke.Color = C_BORDER

a.input = Instance.new("TextBox", a.inputBox)
a.input.BorderSizePixel = 0
a.input.BackgroundTransparency = 1
a.input.CursorPosition = -1
a.input.ClearTextOnFocus = false
a.input.TextXAlignment = Enum.TextXAlignment.Left
a.input.TextTruncate = Enum.TextTruncate.AtEnd
a.input.TextSize = 13
a.input.TextColor3 = C_TEXT
a.input.PlaceholderColor3 = C_DIM
a.input.PlaceholderText = [[Paste your key here...]]
a.input.Text = [[]]
a.input.Size = UDim2.new(1, 0, 1, 0)
setFont(a.input, Enum.Font.Code, [[rbxasset://fonts/families/RobotoMono.json]], Enum.FontWeight.Regular)

a.inputPad = Instance.new("UIPadding", a.input)
a.inputPad.PaddingLeft = UDim.new(0, 11)
a.inputPad.PaddingRight = UDim.new(0, 11)

a.btnRow = Instance.new("Frame", a.card)
a.btnRow.BorderSizePixel = 0
a.btnRow.BackgroundTransparency = 1
a.btnRow.Size = UDim2.new(1, -40, 0, 36)
a.btnRow.Position = UDim2.new(0, 20, 0, 182)

a.verifyBtn = Instance.new("TextButton", a.btnRow)
a.verifyBtn.BorderSizePixel = 0
a.verifyBtn.AutoButtonColor = false
a.verifyBtn.BackgroundColor3 = C_WHITE
a.verifyBtn.TextColor3 = C_HEADER
a.verifyBtn.TextSize = 13
a.verifyBtn.Text = [[Verify Key]]
a.verifyBtn.Size = UDim2.new(0.58, -4, 1, 0)
a.verifyBtn.Position = UDim2.new(0, 0, 0, 0)
setFont(a.verifyBtn, Enum.Font.GothamBold, [[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold)

a.getKeyBtn = Instance.new("TextButton", a.btnRow)
a.getKeyBtn.BorderSizePixel = 0
a.getKeyBtn.AutoButtonColor = false
a.getKeyBtn.BackgroundColor3 = C_RAISED
a.getKeyBtn.TextColor3 = C_TEXT
a.getKeyBtn.TextSize = 13
a.getKeyBtn.Text = [[Get Key]]
a.getKeyBtn.Size = UDim2.new(0.42, -4, 1, 0)
a.getKeyBtn.Position = UDim2.new(0.58, 4, 0, 0)
setFont(a.getKeyBtn, Enum.Font.GothamMedium, [[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Medium)

a.getKeyStroke = Instance.new("UIStroke", a.getKeyBtn)
a.getKeyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
a.getKeyStroke.Thickness = 1
a.getKeyStroke.Color = C_BORDER

a.footLeft = Instance.new("TextLabel", a.card)
a.footLeft.BorderSizePixel = 0
a.footLeft.BackgroundTransparency = 1
a.footLeft.Text = [[beeiive.com]]
a.footLeft.TextColor3 = C_DIM
a.footLeft.TextSize = 10
a.footLeft.TextXAlignment = Enum.TextXAlignment.Left
a.footLeft.Size = UDim2.new(0.5, -20, 0, 16)
a.footLeft.Position = UDim2.new(0, 20, 0, 228)
setFont(a.footLeft, Enum.Font.Code, [[rbxasset://fonts/families/RobotoMono.json]], Enum.FontWeight.Regular)

a.footRight = Instance.new("TextLabel", a.card)
a.footRight.BorderSizePixel = 0
a.footRight.BackgroundTransparency = 1
a.footRight.Text = [[HWID Protected]]
a.footRight.TextColor3 = C_DIM
a.footRight.TextSize = 10
a.footRight.TextXAlignment = Enum.TextXAlignment.Right
a.footRight.Size = UDim2.new(0.5, -20, 0, 16)
a.footRight.Position = UDim2.new(0.5, 0, 0, 228)
setFont(a.footRight, Enum.Font.Code, [[rbxasset://fonts/families/RobotoMono.json]], Enum.FontWeight.Regular)

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

a.header.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inp.Position
        startPos = a.card.Position
        inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

a.header.InputChanged:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
        dragInput = inp
    end
end)

local dragConn = UserInputService.InputChanged:Connect(function(inp)
    if dragging and inp == dragInput and dragStart and startPos then
        local delta = inp.Position - dragStart
        a.card.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

a.gui.Destroying:Connect(function()
    if dragConn then
        pcall(function() dragConn:Disconnect() end)
        dragConn = nil
    end
end)

a.input.Focused:Connect(function()
    a.inputStroke.Color = C_BORDER_FOCUS
end)

a.verifyBtn.MouseEnter:Connect(function()
    a.verifyBtn.BackgroundColor3 = C_WHITE_HOVER
end)
a.verifyBtn.MouseLeave:Connect(function()
    a.verifyBtn.BackgroundColor3 = C_WHITE
end)

a.getKeyBtn.MouseEnter:Connect(function()
    a.getKeyBtn.BackgroundColor3 = C_RAISED_HOVER
    a.getKeyStroke.Color = Color3.fromRGB(64, 64, 64)
end)
a.getKeyBtn.MouseLeave:Connect(function()
    a.getKeyBtn.BackgroundColor3 = C_RAISED
    a.getKeyStroke.Color = C_BORDER
end)

local function submitKey()
    if not a then return end
    local entered = tostring(a.input.Text or ""):gsub("[\r\n]", ""):gsub("^%s*(.-)%s*$", "%1")
    if entered == "" or entered == "KEY" or entered == "Key here" or entered == "PUT KEY HERE" then
        a.status.Text = "Please enter a valid key."
        a.status.TextColor3 = C_RED
        a.inputStroke.Color = C_RED
        return
    end
    genv.script_key = entered
    genv.BEEIIVE_KEY = entered
    script_key = entered
    genv._BEEHIVE_KEY_GUI = nil
    a.gui:Destroy()
    a = nil
end

a.verifyBtn.MouseButton1Click:Connect(submitKey)
a.input.FocusLost:Connect(function(enterPressed)
    if a and a.inputStroke then
        a.inputStroke.Color = C_BORDER
    end
    if enterPressed then
        submitKey()
    end
end)

a.getKeyBtn.MouseButton1Click:Connect(function()
    local link = GET_KEY_LINK
    local clipFn = (typeof(setclipboard) == "function" and setclipboard)
        or (typeof(toclipboard) == "function" and toclipboard)

    if clipFn then
        local success = pcall(function()
            clipFn(link)
        end)
        if success then
            a.getKeyBtn.Text = "Copied!"
            task.wait(2)
            if a and a.getKeyBtn and a.getKeyBtn.Parent then
                a.getKeyBtn.Text = "Get Key"
            end
            return
        end
    end

    a.input.Text = link
    a.getKeyBtn.Text = "Link in box"
    task.wait(3)
    if a and a.getKeyBtn and a.getKeyBtn.Parent then
        a.getKeyBtn.Text = "Get Key"
    end
end)

for _, d in pairs(a) do
    d.Name = HttpService:GenerateGUID(false):lower()
end
