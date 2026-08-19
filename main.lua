---@class ModReference
local Mod = RegisterMod("Tarnished Example", 1)

if not REPENTOGON or not REPENTANCE_PLUS then
	print("The Tarnished Example Mod is only compatible with the latest version of REPENTOGON on Repentance+!")
	return
end

local itemCfg = Isaac.GetItemConfig()
local PLAYER_TECHNICAL = Isaac.GetPlayerTypeByName("?")
local PLAYER_TECHNICAL_B = Isaac.GetPlayerTypeByName("?", true)
local PLAYER_TECHNICAL_C = Isaac.GetPlayerTypeByName("​?")
local persistGameData = Isaac.GetPersistentGameData()
local ACH_TARNISHED_TECHNICAL = Isaac.GetAchievementIdByName("CHARACTER_?")

Mod:AddCallback(ModCallbacks.MC_PLAYER_INIT_POST_LEVEL_INIT_STATS, function (_, player)
	player:RemoveCostume(itemCfg:GetCollectible(CollectibleType.COLLECTIBLE_THERES_OPTIONS))
end, PLAYER_TECHNICAL)

Mod:AddCallback(ModCallbacks.MC_PLAYER_INIT_POST_LEVEL_INIT_STATS, function (_, player)
	player:RemoveCostume(itemCfg:GetCollectible(CollectibleType.COLLECTIBLE_MORE_OPTIONS))
end, PLAYER_TECHNICAL_B)

Mod:AddCallback(ModCallbacks.MC_POST_CURSE_EVAL, function (_, curses)
	if PlayerManager.AnyoneIsPlayerType(PLAYER_TECHNICAL_C) then
		return curses | LevelCurse.CURSE_OF_THE_UNKNOWN | LevelCurse.CURSE_OF_BLIND
	end
end)

Mod:AddCallback(ModCallbacks.MC_POST_MODS_LOADED, function ()
	if Epiphany and tonumber(Epiphany.WAVE_NUMBER) >= 8 then
		Epiphany.API.AddCharacter({
			charName = "?",
			charID = PLAYER_TECHNICAL_C,
			playerAnm2 = "gfx/tarnished_technical.anm2",
			menuGraphics = "gfx/ui/main menu/tarnished_technical_menu.anm2",
			taintedID = PLAYER_TECHNICAL_B,
			unlockChecker = function ()
				return persistGameData:Unlocked(ACH_TARNISHED_TECHNICAL)
			end,
			floorTutorial = "gfx/tarnished_technical_controls.anm2",
			bloodTears = true
		})
	else
		print("Tarnished not added! Epiphany is either not enabled or is pre-Wave 8")
	end
end)