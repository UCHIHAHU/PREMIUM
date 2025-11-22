--[[
  CustomSizedGUI.lua

  FIXED & CLEANED VERSION:
  - New title: "PREMIUM SCRIPT BY UCHIHA HUB"
  - Bar container now positions properly (no misalignment)
  - Centered loading bar + correct margins
  - Percentage text always centered
  - LoadingFill anchored to left & scales smoothly
  - ADDED: Destroys the frame when loading hits 100%.
]]

-- CONFIGURATION
local FRAME_WIDTH = 368
local FRAME_HEIGHT = 176
local STEP_INTERVAL = 2 -- Time in seconds between each 1% increase

local ACCENT_COLOR = Color3.fromRGB(80, 200, 255) -- Bright Blue
local BACKGROUND_COLOR = Color3.fromRGB(30, 30, 40)

-- SERVICES
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- =========================================================================
-- GUI OBJECTS 
-- =========================================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CustomSizedGUI"
ScreenGui.ResetOnSpawn = false
-- Ensure player.PlayerGui is available before parenting
local PlayerGui = player:WaitForChild("PlayerGui")
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, FRAME_WIDTH, 0, FRAME_HEIGHT)
-- Center the frame on the screen
MainFrame.Position = UDim2.new(0.5, -FRAME_WIDTH / 2, 0.5, -FRAME_HEIGHT / 2)
MainFrame.BackgroundColor3 = BACKGROUND_COLOR
MainFrame.BorderSizePixel = 0
MainFrame.BackgroundTransparency = 0.15
MainFrame.Parent = ScreenGui
MainFrame.Active = true 
MainFrame.Draggable = true 

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local TitleLabel = Instance.new("TextLabel", MainFrame)
TitleLabel.Size = UDim2.new(1, 0, 0, 30)
TitleLabel.Position = UDim2.new(0, 0, 0, 10)
TitleLabel.Text = "PREMIUM SCRIPT BY UCHIHA HUB"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 18
TitleLabel.TextColor3 = ACCENT_COLOR
TitleLabel.BackgroundTransparency = 1 local StatusLabel = Instance.new("TextLabel", MainFrame)
StatusLabel.Size = UDim2.new(1, 0, 0, 20)
StatusLabel.Position = UDim2.new(0, 0, 0, 50)
StatusLabel.Text = string.format("SCANING BOT AVAILABLE", STEP_INTERVAL)
StatusLabel.Font = Enum.Font.SourceSans
StatusLabel.TextSize = 14
StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center

-- PERFECTLY CENTERED BAR ---------------------------------------------

local BarContainer = Instance.new("Frame")
BarContainer.Name = "BarContainer"
BarContainer.Size = UDim2.new(1, -40, 0, 28)
-- Position set to center (0.5) with AnchorPoint 0.5 centers it perfectly
BarContainer.Position = UDim2.new(0.5, 0, 0, 100) 
BarContainer.AnchorPoint = Vector2.new(0.5, 0)
BarContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
BarContainer.BorderSizePixel = 0
BarContainer.Parent = MainFrame

Instance.new("UICorner", BarContainer).CornerRadius = UDim.new(0, 6)

local LoadingFill = Instance.new("Frame")
LoadingFill.Name = "LoadingFill"
LoadingFill.Size = UDim2.new(0, 0, 1, 0)
LoadingFill.Position = UDim2.new(0, 0, 0, 0)
LoadingFill.BackgroundColor3 = ACCENT_COLOR
LoadingFill.BorderSizePixel = 0
LoadingFill.Parent = BarContainer
LoadingFill.ZIndex = 5 -- Ensure fill is below text

Instance.new("UICorner", LoadingFill).CornerRadius = UDim.new(0, 6)

local PercentageText = Instance.new("TextLabel", BarContainer)
PercentageText.Name = "PercentageText"
PercentageText.Size = UDim2.new(1, 0, 1, 0)
PercentageText.BackgroundTransparency = 1
PercentageText.Font = Enum.Font.SourceSansBold
PercentageText.TextSize = 18
PercentageText.TextColor3 = Color3.new(1, 1, 1)
PercentageText.Text = "0%"
PercentageText.ZIndex = 10 -- Ensure text is on top
PercentageText.TextXAlignment = Enum.TextXAlignment.Center

-- =========================================================================
-- ANIMATION 
-- =========================================================================

task.spawn(function()
    for i = 1, 100 do
        PercentageText.Text = i .. "%"

        -- Calculate progress for the tween
        local progress = i / 100

        -- Tween the loading fill
        TweenService:Create(
            LoadingFill,
            TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = UDim2.new(progress, 0, 1, 0) }
        ):Play()

        task.wait(STEP_INTERVAL)
    end

    StatusLabel.Text = "Loading Complete!"
    
    -- NEW LOGIC: Wait briefly then destroy the frame
    task.wait(0.5) -- Wait half a second for the user to see the "Complete" message
    
    -- Check if the frame still exists before destroying it
    if MainFrame and MainFrame.Parent then
        MainFrame:Destroy()
    end
    
end)

ScreenGui.Enabled = true
