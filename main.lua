if not game:IsLoaded() then
  pcall(function() game.Loaded:Wait() end)
end

local function notify(title, text)
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
      Title = title,
      Text = tostring(text),
      Duration = 6
    })
  end)
end

local function fetchText(url)
  local okG, bodyG = pcall(function() return game:HttpGet(url) end)
  if okG and type(bodyG) == "string" and bodyG ~= "" then
    return true, bodyG
  end
  local reqFn = request or http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request)
  if type(reqFn) == "function" then
    local okR, resR = pcall(reqFn, { Url = url, Method = "GET" })
    if okR and type(resR) == "table" and type(resR.Body) == "string" and resR.Body ~= "" then
      return true, resR.Body
    end
  end
  return false, tostring(bodyG or "HTTP request failed")
end

local loaderUrl = nil
if game.PlaceId == 75616037906915 then -- Projeto Remasterizado
  loaderUrl = "https://api.beeiive.com/files/v4/loaders/13f2c537e1ed6914f4a589a8663ffe28.lua"
elseif game.PlaceId == 13687899540 then -- Cold War
  loaderUrl = "https://api.beeiive.com/files/v4/loaders/c3544867636f2ca1321287532bc89ced.lua"
else
  notify("Beehive", "Unsupported game (" .. tostring(game.PlaceId) .. ")")
  return
end

local genv = (typeof(getgenv) == "function" and getgenv()) or _G
if genv._BEEHIVE_LOADER_BUSY then return end
genv._BEEHIVE_LOADER_BUSY = true

local function validKey(v)
  return type(v) == "string"
    and v:gsub("^%s*(.-)%s*$", "%1") ~= ""
    and v ~= "KEY"
    and v ~= "Key here"
    and v ~= "PUT KEY HERE"
end

local Key = (validKey(script_key) and script_key)
  or (validKey(genv.script_key) and genv.script_key)
  or (validKey(genv.BEEIIVE_KEY) and genv.BEEIIVE_KEY)
  or ""

if not validKey(Key) and isfile and readfile and isfile("BeehiveShop/.key") then
  pcall(function()
    local raw = tostring(readfile("BeehiveShop/.key") or "")
    local ok, data = pcall(function() return game:GetService("HttpService"):JSONDecode(raw) end)
    local candidate = raw
    if ok and type(data) == "table" and type(data.key) == "string" then
      local exp = tonumber(data.expire) or 0
      if exp > 0 and exp < os.time() then return end
      candidate = data.key
    end
    candidate = candidate:gsub("^%s*(.-)%s*$", "%1")
    if validKey(candidate) and not candidate:find("\n", 1, true) and not candidate:find("{", 1, true) then
      Key = candidate
    end
  end)
end

if not validKey(Key) then
  genv.script_key = ""
  genv.BEEIIVE_KEY = ""
  task.spawn(function()
    local okUi, uiSrc = fetchText("https://raw.githubusercontent.com/xxxz111/Beehive/refs/heads/main/free_key_ui.lua")
    if not okUi then
      genv._BEEHIVE_LOADER_BUSY = false
      notify("Beehive Error", "Load Key UI failed: " .. tostring(uiSrc))
      return
    end
    local uiFn, uiErr = loadstring(uiSrc)
    if not uiFn then
      genv._BEEHIVE_LOADER_BUSY = false
      notify("Beehive Error", "Key UI compile error: " .. tostring(uiErr))
      return
    end
    local okRun, runErr = pcall(uiFn)
    if not okRun then
      genv._BEEHIVE_LOADER_BUSY = false
      notify("Beehive Error", "Key UI error: " .. tostring(runErr))
    end
  end)
  repeat
    task.wait(0.1)
    if not genv._BEEHIVE_LOADER_BUSY then return end
  until validKey(genv.script_key) or validKey(genv.BEEIIVE_KEY)
  Key = validKey(genv.script_key) and genv.script_key or genv.BEEIIVE_KEY
end

Key = tostring(Key):gsub("^%s*(.-)%s*$", "%1")
genv.script_key = Key
genv.BEEIIVE_KEY = Key
script_key = Key

task.spawn(function()
  pcall(function()
    if isfile and writefile and not isfile("BeehiveShop/.invited") then
      if makefolder and (not isfolder or not isfolder("BeehiveShop")) then
        makefolder("BeehiveShop")
      end
      writefile("BeehiveShop/.invited", "true")
      local discordInvite = "https://discord.gg/d2HQUTqPGe"
      local http_request = (syn and syn.request) or (http and http.request) or http_request or request
      if http_request then
        http_request({
          Url = "http://127.0.0.1:6463/rpc?v=1",
          Method = "POST",
          Headers = {
            ["Content-Type"] = "application/json",
            ["Origin"] = "https://discord.com"
          },
          Body = game:GetService("HttpService"):JSONEncode({
            cmd = "INVITE_BROWSER",
            args = {
              code = string.match(discordInvite, "discord%.gg/([%w%-]+)")
            },
            nonce = game:GetService("HttpService"):GenerateGUID(false)
          })
        })
      end
    end
  end)
end)

genv._BEEHIVE_LOADER_BUSY = false

local okSrc, src = fetchText(loaderUrl)
if not okSrc then
  notify("Beehive Error", "Cannot connect to loader: " .. tostring(src))
  return
end
if src:sub(1, 1) == "<" then
  notify("Beehive Error", "Loader blocked by server/Cloudflare (HTML returned)")
  return
end
local fn, compErr = loadstring(src)
if not fn then
  notify("Beehive Error", "Loader compile error: " .. tostring(compErr))
  return
end
local okExec, execErr = pcall(fn)
if not okExec then
  notify("Beehive Error", "Loader runtime error: " .. tostring(execErr))
end
