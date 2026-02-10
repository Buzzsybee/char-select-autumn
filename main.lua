-- name: [CS] Autumn
-- description: Uncanny and so clever!!

local TEXT_MOD_NAME = "[CS Autumn"

if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

local E_MODEL_AUTUMN = smlua_model_util_get_id("autumn_geo")
local E_ALT_TANOOKI = smlua_model_util_get_id("tanooki_autumn_geo")
local TEX_ICON_AUTUMN = get_texture_info("autumn_icon")
local AUTUMN_GRAFFITI = get_texture_info("autumn_graffiti")

local PALETTE_AUTUMN = {
    [PANTS]  = "FF7200",
    [SHIRT]  = "232323",
    [GLOVES] = "FFFFFF",
    [SHOES]  = "2D2D2D",
    [HAIR]   = "8B1400",
    [SKIN]   = "FFD8C9",
    [CAP]    = "232323",
	[EMBLEM] = "FF7200"
}

local PALETTE_TANOOKI_A = {
    [PANTS]  = "FF7200",
    [SHIRT]  = "B53814",
    [GLOVES] = "FFFFFF",
    [SHOES]  = "2D2D2D",
    [HAIR]   = "8B1400",
    [SKIN]   = "FFD8C9",
    [CAP]    = "232323",
	[EMBLEM] = "FF7200"
}
_G.charSelect.character_add_palette_preset(E_MODEL_AUTUMN, PALETTE_AUTUMN)
_G.charSelect.character_add_palette_preset(E_ALT_TANOOKI, PALETTE_TANOOKI_A)

anims = {
	[charSelect.CS_ANIM_MENU] = 'AUTUMN_MENU'
}
anims_t = {
	[charSelect.CS_ANIM_MENU] = 'AUTUMN_MENU_T'
} 

eyes = {
    [charSelect.CS_ANIM_MENU] = MARIO_EYES_LOOK_LEFT
}
-- NO VOICES AT ALL LMAO
voices = {
            [CHAR_SOUND_OKEY_DOKEY] =         nil, -- Starting game
         	[CHAR_SOUND_LETS_A_GO] =          nil, -- Starting level
         	[CHAR_SOUND_GAME_OVER] =          nil, -- Game Overed
         	[CHAR_SOUND_PUNCH_YAH] =          nil, -- Punch 1
         	[CHAR_SOUND_PUNCH_WAH] =          nil, -- Punch 2
         	[CHAR_SOUND_PUNCH_HOO] =          nil, -- Punch 3
         	[CHAR_SOUND_YAH_WAH_HOO] =       nil, -- First Jump Sounds
         	[CHAR_SOUND_HOOHOO] =             nil, -- Second jump sound
         	[CHAR_SOUND_YAHOO_WAHA_YIPPEE] = nil, -- Triple jump sounds
         	[CHAR_SOUND_UH] =                 nil, -- Soft wall bonk
         	[CHAR_SOUND_UH2] =                nil, -- Quick ledge get up
         	[CHAR_SOUND_UH2_2] =              nil, -- Landing after long jump
         	[CHAR_SOUND_DOH] =                nil, -- Hard wall bonk
         	[CHAR_SOUND_OOOF] =               nil, -- Attacked in air
         	[CHAR_SOUND_OOOF2] =              nil, -- Land from hard bonk
         	[CHAR_SOUND_HAHA] =               nil, -- Landing triple jump
         	[CHAR_SOUND_HAHA_2] =             nil, -- Landing in water from big fall
         	[CHAR_SOUND_YAHOO] =              nil, -- Long jump
         	[CHAR_SOUND_DOH] =                nil, -- Long jump wall bonk
         	[CHAR_SOUND_WHOA] =               nil, -- Grabbing ledge
         	[CHAR_SOUND_EEUH] =               nil, -- Climbing over ledge
         	[CHAR_SOUND_WAAAOOOW] =           nil, -- Falling a long distance
         	[CHAR_SOUND_TWIRL_BOUNCE] =       nil, -- Bouncing off of a flower spring
         	[CHAR_SOUND_GROUND_POUND_WAH] =   nil, -- Ground Pound after startup
         	[CHAR_SOUND_WAH2] =               nil, -- Throwing something
         	[CHAR_SOUND_HRMM] =               nil, -- Lifting something
         	[CHAR_SOUND_HERE_WE_GO] =         nil, -- Star get
         	[CHAR_SOUND_SO_LONGA_BOWSER] =    nil, -- Throwing Bowser
        --DAMAGE
         	[CHAR_SOUND_ATTACKED] =     nil, -- Damaged
         	[CHAR_SOUND_PANTING] =      nil, -- Low health
         	[CHAR_SOUND_PANTING_COLD] = nil, -- Getting cold
         	[CHAR_SOUND_ON_FIRE] =      nil, -- Burned
        --SLEEP SOUNDS
         	[CHAR_SOUND_IMA_TIRED] = nil, -- Mario feeling tired
         	[CHAR_SOUND_YAWNING] =   nil, -- Mario yawning before he sits down to sleep
         	[CHAR_SOUND_SNORING1] =  nil, -- Snore Inhale
         	[CHAR_SOUND_SNORING2] =  nil, -- Exhale
         	[CHAR_SOUND_SNORING3] =  nil, -- Sleep talking / mumbling
        --COUGHING (USED IN THE GAS MAZE)
         	[CHAR_SOUND_COUGHING1] = nil, -- Cough take 1
         	[CHAR_SOUND_COUGHING2] = nil, -- Cough take 2
         	[CHAR_SOUND_COUGHING3] = nil, -- Cough take 3
        --DEATH
         	[CHAR_SOUND_DYING] =    nil, -- Dying from damage
         	[CHAR_SOUND_DROWNING] = nil, -- Running out of air underwater
         	[CHAR_SOUND_MAMA_MIA] = nil -- Booted out of level
        }

CHAR_AUTUMN = _G.charSelect.character_add(
    "Autumn", -- Character Name
    "So goofy bwo. uncanny and so clever!", -- Description
    "Honi", -- Credits
    "FF7200",           -- Menu Color
    E_MODEL_AUTUMN,       -- Character Model
    CT_TOAD,           -- Override Character
    TEX_ICON_AUTUMN, -- Life Icon
    1,                  -- Camera Scale
    0                  -- Vertical Offset
)

ALT_TANOOKI = charSelect.character_add_costume(
	CHAR_AUTUMN,
	"Autumn(Tanooki)",
	"Real cute aint she?",
	"Honi",
	"FF7200",
	E_ALT_TANOOKI,
	CT_TOAD,
	TEX_ICON_AUTUMN,
	1
)

charSelect.character_add_graffiti(CHAR_AUTUMN, AUTUMN_GRAFFITI)
if anims then charSelect.character_add_animations(E_MODEL_AUTUMN, anims, eyes) end
if voices then charSelect.character_add_voice(E_MODEL_AUTUMN, voices) end

if anims_t then charSelect.character_add_animations(E_ALT_TANOOKI, anims_t, eyes) end
if voices then charSelect.character_add_voice(E_ALT_TANOOKI, voices) end