local Key = getgenv().script_key or getgenv().BEEIIVE_KEY or script_key
if (Key == nil or Key == '' or Key == 'KEY' or Key == 'Key here' or Key == 'PUT KEY HERE' or type(Key) ~= 'string') and isfile and readfile and isfile('BeehiveShop/.key') then
  local raw = tostring(readfile('BeehiveShop/.key') or ''):gsub('^%s*(.-)%s*$', '%1')
  if raw ~= '' and raw ~= 'KEY' and not raw:find('\n', 1, true) and not raw:find('{', 1, true) then
    Key = raw
  end
end

if Key == nil or Key == '' or Key == 'KEY' or Key == 'Key here' or Key == 'PUT KEY HERE' or type(Key) ~= 'string' then
  getgenv().script_key = ''
  getgenv().BEEIIVE_KEY = ''
  task.spawn(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/xxxz111/Beehive/refs/heads/main/free_key_ui.lua"))()
  end)
  repeat task.wait() until (getgenv().script_key or '') ~= '' or (getgenv().BEEIIVE_KEY or '') ~= ''
  Key = getgenv().script_key or getgenv().BEEIIVE_KEY
end

Key = tostring(Key):gsub('^%s*(.-)%s*$', '%1')
getgenv().script_key = Key
getgenv().BEEIIVE_KEY = Key
script_key = Key

local function Discord()
  pcall(function()
    if isfile and writefile and not isfile('BeehiveShop/.invited') then
      if makefolder and (not isfolder or not isfolder('BeehiveShop')) then
        makefolder('BeehiveShop')
      end
      writefile('BeehiveShop/.invited', 'true')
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

if game.PlaceId == 75616037906915 then -- Projeto Remasterizado
  loadstring(game:HttpGet("https://api.beeiive.com/files/v4/loaders/13f2c537e1ed6914f4a589a8663ffe28.lua"))()
elseif game.PlaceId == 13687899540 then -- Cold War
  loadstring(game:HttpGet("https://api.beeiive.com/files/v4/loaders/c3544867636f2ca1321287532bc89ced.lua"))()
else
  pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
      Title = "Beehive",
      Text = "Unsupported game (" .. tostring(game.PlaceId) .. ")",
      Duration = 5
    })
  end)
end
