-- ==========================================
-- JV MENU PRO | MURDER MYSTERY 2
-- Script: jvzin.lua
-- Executor: Delta (Otimizado)
-- ==========================================

print("[JV MENU] Iniciando jvzin.lua...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local ReplicatedFirst = getgenv().ReplicatedFirst or game:ReplicatedFirst

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local Camera = workspace.CurrentCamera
local VirtualUser = LocalPlayer:WaitForChild("VirtualUser")

-- Garante que a GUI antiga seja removida
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
if PlayerGui:FindFirstChild("JV_MENU_PRO") then
    PlayerGui:FindFirstChild("JV_MENU_PRO"):Destroy()
    print("[JV MENU] GUI antiga removida.")
end

-- ==========================================
-- CONFIG & STATE
-- ==========================================
local Config = {
    -- Combat
    AutoKill = true,
    KillAuraRange =
