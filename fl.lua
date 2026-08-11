local RunService, updateCFrameFlag, data, number, playerCallback, window, subPage, section

do
    local capturedValue, capturedEspTransparencyOptionValue, text
    local clearAllEspOptionData, toggleData, toggleCallback, secondarySubPage, label, secondarySection

    do
        local createBillboardGuiData

        do
            local section

            do
                local capturedEnabled
                local Players, clearAllEspOptionCallback, secondarySection, toggle

                do
                    local source = loadstring(
                        game:HttpGet(
                            "https://raw.githubusercontent.com/NIcoGabrielRealYtr/Avilon-Library/refs/heads/main/Source"
                        )
                    )()

                    Players = game:GetService("Players")
                    RunService = game:GetService("RunService")

                    local UserInputService, createHighlight, Heartbeat, capturedData, updateCFrame

                    do
                        local flag
                        local CurrentCamera, capturedLocalPlayer

                        do
                            local LocalPlayer = Players.LocalPlayer

                            UserInputService = game:GetService("UserInputService")
                            CurrentCamera = workspace.CurrentCamera
                            LocalPlayer:GetMouse()
                            capturedEnabled = false
                            capturedValue = Color3.fromRGB(255, 0, 0)
                            capturedEspTransparencyOptionValue = 0.4
                            clearAllEspOptionData = {}
                            toggleData = {
                                BoxESP = true,
                                ChamsESP = true,
                                Tracers = false,
                                NameTags = true,
                                Distance = true,
                                HealthBar = true,
                                Skeleton = false,
                                HeadDot = false,
                                TeamCheck = false,
                                VisibleCheck = false,
                                ShowTeam = true,
                                ShowEnemies = true,
                                MaxDistance = 500,
                            }
                            createBillboardGuiData = {
                                NameTagTransparency = 0,
                                NameTagStroke = false,
                                NameTagStrokeColor = Color3.fromRGB(0, 0, 0),
                                NameTagStrokeTransparency = 0.5,
                                NameTagCorner = 0,
                                NameTagSize = 1,
                                DistanceTransparency = 0,
                                DistanceStroke = false,
                                DistanceStrokeColor = Color3.fromRGB(0, 0, 0),
                                DistanceStrokeTransparency = 0.5,
                                DistanceCorner = 0,
                                DistanceSize = 0.8,
                                HealthBarTransparency = 0,
                                HealthBarStroke = false,
                                HealthBarStrokeColor = Color3.fromRGB(0, 0, 0),
                                HealthBarStrokeTransparency = 0.5,
                                HealthBarCorner = 0,
                                HealthBarWidth = 50,
                                HealthBarHeight = 10,
                            }
                            updateCFrameFlag = false
                            data = {
                                SilentAim = false,
                                Triggerbot = false,
                                AimSmoothness = 5,
                                AimFOV = 200,
                                AimPart = "Head",
                                TeamCheck = false,
                                VisibleCheck = false,
                                TriggerKey = Enum.UserInputType.MouseButton2,
                                TriggerDelay = 0.1,
                                RandomizeAim = false,
                                RandomAmount = 3,
                            }
                            flag = false
                            number = 50
                            text = "Closest"

                            local createHighlightData = {}

                            do
                                local capturedData, capturedLocalPlayer, capturedToggleData, createBoxHandleAdornment, createSkeletonEsp, createBillboardGui

                                do
                                    local capturedCreateBillboardGuiData = createBillboardGuiData
                                    local heartbeat = RunService.Heartbeat
                                    local capturedClearAllEspOptionData = clearAllEspOptionData

                                    heartbeat:Connect(function()
                                        if capturedEnabled then
                                            for _, item in pairs(capturedClearAllEspOptionData) do
                                                if item.healthBar and item.healthBar.Player then
                                                    local Character =
                                                        item.healthBar.Player.Character

                                                    if Character then
                                                        local Humanoid =
                                                            Character:FindFirstChild("Humanoid")

                                                        if Humanoid and item.healthBar.Fill then
                                                            local quotient = Humanoid.Health
                                                                / Humanoid.MaxHealth

                                                            item.healthBar.Fill.Size =
                                                                UDim2.new(quotient, 0, 1, 0)

                                                            if not (quotient > 0.5) then
                                                                if not (quotient > 0.25) then
                                                                    item.healthBar.Fill.BackgroundColor3 =
                                                                        Color3.new(1, 0, 0)
                                                                else
                                                                    item.healthBar.Fill.BackgroundColor3 =
                                                                        Color3.new(1, 0.8, 0)
                                                                end
                                                            else
                                                                item.healthBar.Fill.BackgroundColor3 =
                                                                    Color3.new(0, 1, 0)
                                                            end
                                                        end
                                                    end
                                                end
                                            end

                                            return
                                        end
                                    end)
                                    capturedData = createBillboardGuiData
                                    capturedLocalPlayer = LocalPlayer
                                    capturedToggleData = toggleData

                                    function createBoxHandleAdornment(_, parent)
                                        if parent and parent:FindFirstChild("HumanoidRootPart") then
                                            local BoxHandleAdornment =
                                                Instance.new("BoxHandleAdornment")

                                            BoxHandleAdornment.Size = Vector3.new(4, 6, 2)
                                            BoxHandleAdornment.CFrame =
                                                parent.HumanoidRootPart.CFrame
                                            BoxHandleAdornment.Color3 = capturedValue
                                            BoxHandleAdornment.Transparency =
                                                capturedEspTransparencyOptionValue
                                            BoxHandleAdornment.ZIndex = 0
                                            BoxHandleAdornment.AlwaysOnTop = true
                                            BoxHandleAdornment.Adornee = parent.HumanoidRootPart
                                            BoxHandleAdornment.Parent = parent

                                            return BoxHandleAdornment
                                        end
                                    end
                                    function createSkeletonEsp(_, parent)
                                        if parent then
                                            local Model = Instance.new("Model")

                                            Model.Name = "SkeletonESP"
                                            Model.Parent = parent

                                            local createSkeletonEspData = {}
                                            local data = {
                                                "Head",
                                                "UpperTorso",
                                            }
                                            local secondaryCreateSkeletonEspData = {
                                                "UpperTorso",
                                                "LowerTorso",
                                            }
                                            local alternateCreateSkeletonEspData = {
                                                "UpperTorso",
                                                "LeftUpperArm",
                                            }
                                            local additionalCreateSkeletonEspData = {
                                                "LeftUpperArm",
                                                "LeftLowerArm",
                                            }
                                            local fallbackCreateSkeletonEspData = {
                                                "UpperTorso",
                                                "RightUpperArm",
                                            }
                                            local nestedCreateSkeletonEspData = {
                                                "RightUpperArm",
                                                "RightLowerArm",
                                            }
                                            local innerCreateSkeletonEspData = {
                                                "LowerTorso",
                                                "LeftUpperLeg",
                                            }
                                            local outerCreateSkeletonEspData = {
                                                "LeftUpperLeg",
                                                "LeftLowerLeg",
                                            }
                                            local previousCreateSkeletonEspData = {
                                                "LowerTorso",
                                                "RightUpperLeg",
                                            }
                                            local currentCreateSkeletonEspData = {
                                                "RightUpperLeg",
                                                "RightLowerLeg",
                                            }

                                            createSkeletonEspData[1] = data
                                            createSkeletonEspData[2] =
                                                secondaryCreateSkeletonEspData
                                            createSkeletonEspData[3] =
                                                alternateCreateSkeletonEspData
                                            createSkeletonEspData[4] =
                                                additionalCreateSkeletonEspData
                                            createSkeletonEspData[5] = fallbackCreateSkeletonEspData
                                            createSkeletonEspData[6] = nestedCreateSkeletonEspData
                                            createSkeletonEspData[7] = innerCreateSkeletonEspData
                                            createSkeletonEspData[8] = outerCreateSkeletonEspData
                                            createSkeletonEspData[9] = previousCreateSkeletonEspData
                                            createSkeletonEspData[10] = currentCreateSkeletonEspData

                                            for _, item in pairs(createSkeletonEspData) do
                                                local firstChild = parent:FindFirstChild(item[1])
                                                local secondaryFirstChild =
                                                    parent:FindFirstChild(item[2])

                                                if firstChild and secondaryFirstChild then
                                                    local LineHandleAdornment =
                                                        Instance.new("LineHandleAdornment")

                                                    LineHandleAdornment.Thickness = 2
                                                    LineHandleAdornment.Color3 = capturedValue
                                                    LineHandleAdornment.Transparency = 0.3
                                                    LineHandleAdornment.AlwaysOnTop = true
                                                    LineHandleAdornment.Parent = Model
                                                end
                                            end

                                            return Model
                                        end
                                    end
                                    function createBillboardGui(player, headContainer)
                                        if
                                            headContainer and headContainer:FindFirstChild("Head")
                                        then
                                            local Head = headContainer.Head
                                            local BillboardGui = Instance.new("BillboardGui")

                                            BillboardGui.Size = UDim2.new(
                                                0,
                                                capturedCreateBillboardGuiData.HealthBarWidth,
                                                0,
                                                capturedCreateBillboardGuiData.HealthBarHeight
                                            )
                                            BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
                                            BillboardGui.AlwaysOnTop = true
                                            BillboardGui.Parent = Head
                                            BillboardGui.Player = player

                                            local Frame = Instance.new("Frame")

                                            Frame.Size = UDim2.new(1, 0, 1, 0)
                                            Frame.BackgroundColor3 = Color3.new(0, 0, 0)
                                            Frame.BackgroundTransparency =
                                                capturedCreateBillboardGuiData.HealthBarTransparency
                                            Frame.Parent = BillboardGui

                                            local UICorner = Instance.new("UICorner")

                                            UICorner.CornerRadius = UDim.new(
                                                0,
                                                capturedCreateBillboardGuiData.HealthBarCorner
                                            )
                                            UICorner.Parent = Frame

                                            if capturedCreateBillboardGuiData.HealthBarStroke then
                                                local UIStroke = Instance.new("UIStroke")

                                                UIStroke.Color =
                                                    capturedCreateBillboardGuiData.HealthBarStrokeColor
                                                UIStroke.Transparency =
                                                    capturedCreateBillboardGuiData.HealthBarStrokeTransparency
                                                UIStroke.Thickness = 1
                                                UIStroke.Parent = Frame
                                            end

                                            local fill = Instance.new("Frame")

                                            fill.Size = UDim2.new(1, 0, 1, 0)
                                            fill.BackgroundColor3 = Color3.new(0, 1, 0)
                                            fill.BackgroundTransparency =
                                                capturedCreateBillboardGuiData.HealthBarTransparency
                                            fill.Parent = Frame

                                            local uiCorner = Instance.new("UICorner")

                                            uiCorner.CornerRadius = UDim.new(
                                                0,
                                                capturedCreateBillboardGuiData.HealthBarCorner
                                            )
                                            uiCorner.Parent = fill
                                            BillboardGui.Fill = fill
                                            BillboardGui.BarFrame = Frame

                                            return BillboardGui
                                        end
                                    end
                                end

                                local function secondaryCreateBillboardGui(player, headContainer)
                                    if headContainer and headContainer:FindFirstChild("Head") then
                                        local Head = headContainer.Head
                                        local BillboardGui = Instance.new("BillboardGui")

                                        BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                                        BillboardGui.StudsOffset = Vector3.new(0, 3.5, 0)
                                        BillboardGui.AlwaysOnTop = true
                                        BillboardGui.Parent = Head

                                        local TextLabel = Instance.new("TextLabel")

                                        TextLabel.Size = UDim2.new(1, 0, 1, 0)
                                        TextLabel.BackgroundTransparency =
                                            capturedData.NameTagTransparency
                                        TextLabel.TextColor3 = player.TeamColor
                                                and player.TeamColor.Color
                                            or Color3.new(1, 1, 1)
                                        TextLabel.TextScaled = true
                                        TextLabel.Text = player.Name
                                        TextLabel.Parent = BillboardGui

                           
