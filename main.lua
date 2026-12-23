local uiUrl = "https://raw.githubusercontent.com/xxxz111/Beehive/refs/heads/main/free_key_ui.lua"
local discordInvite = "https://discord.gg/d2HQUTqPGe"
local keyFile = "BeehiveShop/.key"
local inviteFile = "BeehiveShop/.invited"

local env = (typeof(getgenv) == "function" and getgenv()) or _G

local function ensureDir()
    pcall(function()
        if typeof(makefolder) == "function" then
            if typeof(isfolder) ~= "function" or not isfolder("BeehiveShop") then makefolder("BeehiveShop") end
            if typeof(isfolder) ~= "function" or not isfolder("BeehiveShop/configs") then makefolder("BeehiveShop/configs") end
        end
    end)
end

local function loadSavedKey()
    local saved = ""
    pcall(function()
        if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile(keyFile) then
            local raw = tostring(readfile(keyFile) or "")
            local ok, data = pcall(function() return game:GetService("HttpService"):JSONDecode(raw) end)
            local candidate = (ok and typeof(data) == "table" and typeof(data.key) == "string") and data.key or raw
            local k = candidate:gsub("^%s*(.-)%s*$", "%1")
            if k ~= "" and k ~= "KEY" and not k:find("\n", 1, true) and not k:find("{", 1, true) then
                saved = k
            end
        end
    end)
    return saved
end

local function isBlankKey(k)
    return type(k) ~= "string"
        or k:gsub("^%s*(.-)%s*$", "%1") == ""
        or k == "KEY"
        or k == "Key here"
        or k == "PUT KEY HERE"
end

local function joinDiscord()
    pcall(function()
        if typeof(isfile) == "function" and typeof(writefile) == "function" and not isfile(inviteFile) then
            ensureDir()
            writefile(inviteFile, "true")
            local code = string.match(discordInvite, "discord%.gg/([%w%-]+)")
                or string.match(discordInvite, "discord%.com/invite/([%w%-]+)")
            local req = (syn and syn.request) or (http and http.request) or http_request or request
            if req and code then
                req({
                    Url = "http://127.0.0.1:6463/rpc?v=1",
                    Method = "POST",
                    Headers = {
                        ["Content-Type"] = "application/json",
                        ["Origin"] = "https://discord.com",
                    },
                    Body = game:GetService("HttpService"):JSONEncode({
                        cmd = "INVITE_BROWSER",
                        args = { code = code },
                        nonce = game:GetService("HttpService"):GenerateGUID(false),
                    }),
                })
            else
                game:GetService("StarterGui"):SetCore("SendNotification", {
                    Title = "Beehive",
                    Text = "Join Discord: " .. discordInvite,
                    Duration = 5,
                })
            end
        end
    end)
end

local key = env.script_key or env.BEEIIVE_KEY or script_key
if isBlankKey(key) then
    key = loadSavedKey()
end

if isBlankKey(key) then
    env.script_key = ""
    env.BEEIIVE_KEY = ""
    task.spawn(function()
        loadstring(game:HttpGet(uiUrl))()
    end)
    repeat
        task.wait(0.1)
        key = env.script_key or env.BEEIIVE_KEY or ""
    until not isBlankKey(key)
end

key = key:gsub("^%s*(.-)%s*$", "%1")
env.script_key = key
env.BEEIIVE_KEY = key
script_key = key

joinDiscord()

if game.PlaceId == 75616037906915 then
    loadstring(game:HttpGet("https://api.beeiive.com/files/v4/loaders/13f2c537e1ed6914f4a589a8663ffe28.lua"))()
elseif game.PlaceId == 13687899540 then
    loadstring(game:HttpGet("https://api.beeiive.com/files/v4/loaders/c3544867636f2ca1321287532bc89ced.lua"))()
else
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Beehive",
            Text = "Unsupported game (" .. tostring(game.PlaceId) .. ")",
            Duration = 5,
        })
    end)
end
