local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local BlueLib = {}

function BlueLib:CreateWindow(title)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BlueLib"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("CoreGui")

    local Main = Instance.new("Frame")
    Main.Size = UDim2.fromOffset(550, 350)
    Main.Position = UDim2.fromScale(0.5, 0.5)
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.BackgroundColor3 = Color3.fromRGB(18,18,24)
    Main.BorderSizePixel = 0
    Main.Parent = ScreenGui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,12)
    Corner.Parent = Main

    local Topbar = Instance.new("Frame")
    Topbar.Size = UDim2.new(1,0,0,40)
    Topbar.BackgroundColor3 = Color3.fromRGB(30,90,255)
    Topbar.BorderSizePixel = 0
    Topbar.Parent = Main

    local TopCorner = Instance.new("UICorner")
    TopCorner.CornerRadius = UDim.new(0,12)
    TopCorner.Parent = Topbar

    local Title = Instance.new("TextLabel")
    Title.BackgroundTransparency = 1
    Title.Size = UDim2.new(1,-50,1,0)
    Title.Position = UDim2.new(0,10,0,0)
    Title.Text = title or "Blue Lib"
    Title.TextColor3 = Color3.new(1,1,1)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 18
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Topbar

    local Close = Instance.new("TextButton")
    Close.Size = UDim2.fromOffset(30,30)
    Close.Position = UDim2.new(1,-35,0.5,-15)
    Close.Text = "-"
    Close.Font = Enum.Font.GothamBold
    Close.TextColor3 = Color3.new(1,1,1)
    Close.BackgroundTransparency = 1
    Close.Parent = Topbar

    local Container = Instance.new("Frame")
    Container.Size = UDim2.new(1,-20,1,-60)
    Container.Position = UDim2.new(0,10,0,50)
    Container.BackgroundTransparency = 1
    Container.Parent = Main

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0,8)
    Layout.Parent = Container

    local minimized = false

    Close.MouseButton1Click:Connect(function()
        minimized = not minimized

        if minimized then
            TweenService:Create(
                Main,
                TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                {Size = UDim2.fromOffset(550,40)}
            ):Play()

            Container.Visible = false
            Close.Text = "+"
        else
            Container.Visible = true

            TweenService:Create(
                Main,
                TweenInfo.new(0.25, Enum.EasingStyle.Quint),
                {Size = UDim2.fromOffset(550,350)}
            ):Play()

            Close.Text = "-"
        end
    end)

    local dragging = false
    local dragStart
    local startPos

    Topbar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart

            TweenService:Create(
                Main,
                TweenInfo.new(0.05),
                {
                    Position = UDim2.new(
                        startPos.X.Scale,
                        startPos.X.Offset + delta.X,
                        startPos.Y.Scale,
                        startPos.Y.Offset + delta.Y
                    )
                }
            ):Play()
        end
    end)

    local Window = {}

    function Window:AddButton(text, callback)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1,0,0,40)
        Button.BackgroundColor3 = Color3.fromRGB(35,35,45)
        Button.TextColor3 = Color3.new(1,1,1)
        Button.Font = Enum.Font.Gotham
        Button.TextSize = 14
        Button.Text = text
        Button.Parent = Container

        local BC = Instance.new("UICorner")
        BC.CornerRadius = UDim.new(0,8)
        BC.Parent = Button

        Button.MouseButton1Click:Connect(function()
            TweenService:Create(
                Button,
                TweenInfo.new(0.1),
                {BackgroundColor3 = Color3.fromRGB(50,120,255)}
            ):Play()

            task.wait(.1)

            TweenService:Create(
                Button,
                TweenInfo.new(0.1),
                {BackgroundColor3 = Color3.fromRGB(35,35,45)}
            ):Play()

            if callback then
                callback()
            end
        end)
    end

    return Window
end

return BlueLib
