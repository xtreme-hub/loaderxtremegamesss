-- XTREME HUB - Loader automático por Game ID (PlaceId)
-- Sem interface, sem nada na tela — só executa o script certo

local PlaceId = game.PlaceId
local PlaceIdStr = tostring(PlaceId)

local Scripts = {
    ["127794225497302"]  = "https://api.jnkie.com/api/v1/luascripts/public/3236e7c2887bee7857bd180162465562bce14774220fae9d6a841055f3989d8d/download",   -- ABYSS
    ["3678761576"]       = "https://api.jnkie.com/api/v1/luascripts/public/7562a5e4169d64e8f648d28f3b2d1b36ec0d7584d0cd1685375f1474b6cc08ce/download",   -- WW1
    ["79393329652220"]   = "https://api.jnkie.com/api/v1/luascripts/public/a43b22e5255cae21597cea77085aae117315da04dfc0644fa92d5ba16113599f/download",   -- Defusal
    ["94845773826960"]   = "https://api.jnkie.com/api/v1/luascripts/public/d656a18f64596d7113881522f96fc76d76086d83cd1f3b9327a0c467b79dea35/download",   -- Dungeon Heroes
    ["301549746"]        = "https://api.jnkie.com/api/v1/luascripts/public/3ca97441317e20c83b68bdde45710b357fc8ccfeefe5d0bcd42dca6fe2083b80/download",   -- Counter Blox
    ["79940517734440"]   = "https://api.jnkie.com/api/v1/luascripts/public/21921dab8c2dc78080710996eea95beb1ecaf70bf73f63b93ba756c78da45199/download",   -- Slash Blade Loot
    ["136599248168660"]  = "https://api.jnkie.com/api/v1/luascripts/public/8fa24906a4a571b19bcea02819fc61ad4513775ce02e99de1a7f78f500cb18bd/download",   -- Solo Hunters
    ["15092647980"]      = "https://api.jnkie.com/api/v1/luascripts/public/fa1fd29e84a62f17f6d1ae7d3ed6208972f62250b32b70dae73737fd5e3cdef7/download",   -- Project Smash
}

local url = Scripts[PlaceIdStr]

if not url then
    warn("[XTREME HUB] Nenhum script encontrado para PlaceId: " .. PlaceIdStr)
    -- Opcional: você pode adicionar aqui um print ou notificação custom se quiser
    return
end

print("[XTREME HUB] Jogo detectado → PlaceId: " .. PlaceIdStr .. " | Carregando script...")

local success, scriptContent = pcall(function()
    return game:HttpGet(url, true)
end)

if not success then
    warn("[XTREME HUB] Falha ao baixar o script → " .. tostring(scriptContent))
    return
end

local successExec, err = pcall(function()
    loadstring(scriptContent)()
end)

if successExec then
    print("[XTREME HUB] Script carregado e executado com sucesso")
else
    warn("[XTREME HUB] Erro ao executar o script:")
    warn(tostring(err))
end
