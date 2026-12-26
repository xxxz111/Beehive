if not game:IsLoaded() then
  pcall(function() game.Loaded:Wait() end)
end

local loaderUrl = nil
if game.PlaceId == 75616037906915 then -- Projeto Remasterizado
  loaderUrl = "https://api.beeiive.com/files/v4/loaders/13f2c537e1ed6914f4a589a8663ffe28.lua"
elseif game.PlaceId == 13687899540 then -- Cold War
  loaderUrl = "https://api.beeiive.com/files/v4/loaders/c3544867636f2ca1321287532bc89ced.lua"
elseif game.PlaceId == 537413528 then -- Build A Boat For Treasure
  loaderUrl = "https://api.beeiive.com/files/v4/loaders/596c43b40a964712bfc8892471851c75.lua"
else
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
      Title = "Beehive",
      Text = "Unsupported game (" .. tostring(game.PlaceId) .. ")",
      Duration = 5
    })
  end)
  return
end

local genv = (typeof(getgenv) == 'function' and getgenv()) or _G
if genv._BEEHIVE_LOADER_BUSY then return end
genv._BEEHIVE_LOADER_BUSY = true

local function validKey(v)
  return type(v) == 'string'
    and v:gsub('^%s*(.-)%s*$', '%1') ~= ''
    and v ~= 'KEY'
    and v ~= 'Key here'
    and v ~= 'PUT KEY HERE'
end

local Key = (validKey(script_key) and script_key)
  or (validKey(genv.script_key) and genv.script_key)
  or (validKey(genv.BEEIIVE_KEY) and genv.BEEIIVE_KEY)
  or ''

if not validKey(Key) and isfile and readfile and isfile('BeehiveShop/.key') then
  pcall(function()
    local raw = tostring(readfile('BeehiveShop/.key') or ''):gsub('\r', '')
    local l1, l2 = raw:match('^%s*([^\n]+)\n%s*([^\n]+)')
    if l1 and l2 then
      local exp = tonumber((l1:gsub('^%s*(.-)%s*$', '%1')))
      local k = l2:gsub('^%s*(.-)%s*$', '%1')
      if exp ~= nil and validKey(k) then
        if exp > 0 and exp < os.time() then return end
        Key = k
        return
      end
    end
    local ok, data = pcall(function() return game:GetService('HttpService'):JSONDecode(raw) end)
    local candidate = raw
    if ok and type(data) == 'table' and type(data.key) == 'string' then
      local exp = tonumber(data.expire) or 0
      if exp > 0 and exp < os.time() then return end
      candidate = data.key
    end
    candidate = candidate:gsub('^%s*(.-)%s*$', '%1')
    if validKey(candidate) and not candidate:find('\n', 1, true) and not candidate:find('{', 1, true) then
      Key = candidate
    end
  end)
end

if not validKey(Key) then
  genv.script_key = ''
  genv.BEEIIVE_KEY = ''
  local uiOk = false
  task.spawn(function()
    local ok = pcall(function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/xxxz111/Beehive/refs/heads/main/key.lua"))()
    end)
    uiOk = ok
    if not ok then
      genv._BEEHIVE_LOADER_BUSY = false
    end
  end)
  repeat
    task.wait(0.1)
    if not genv._BEEHIVE_LOADER_BUSY then return end
  until validKey(genv.script_key) or validKey(genv.BEEIIVE_KEY)
  Key = validKey(genv.script_key) and genv.script_key or genv.BEEIIVE_KEY
end

Key = tostring(Key):gsub('^%s*(.-)%s*$', '%1')
genv.script_key = Key
genv.BEEIIVE_KEY = Key
script_key = Key

local function Discord()
  pcall(function()
    if isfile and writefile and not isfile('BeehiveShop/JoinedDiscord.discord') then
      if makefolder and (not isfolder or not isfolder('BeehiveShop')) then
        makefolder('BeehiveShop')
      end
      local okDate, stamp = pcall(os.date, 'Joined at %Y-%m-%d %H:%M:%S')
      writefile('BeehiveShop/JoinedDiscord.discord', (okDate and type(stamp) == 'string' and stamp) or ('Joined at ' .. tostring(os.time())))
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
      else
        game:GetService("StarterGui"):SetCore("SendNotification", {
          Title = "Beehive",
          Text = "Join Discord: " .. discordInvite,
          Duration = 5
        })
      end
    end
  end)
end
pcall(Discord)

genv._BEEHIVE_LOADER_BUSY = false
loadstring(game:HttpGet(loaderUrl))()
