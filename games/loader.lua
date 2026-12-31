local Games = {}

local CurrentPlaceId = game.PlaceId
local SelectedGame = nil

for GameName, GameData in pairs(Games) do
    if GameData.PlaceId == CurrentPlaceId then
        SelectedGame = GameName
        break
    end
end

if not SelectedGame then
    warn("[Security] Unsupported PlaceId:", CurrentPlaceId)
    return
end

print("[Security] Verified game:", SelectedGame)
