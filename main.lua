-- name: [CS] Autumn
-- description: Uncanny and so clever!!

local TEXT_MOD_NAME = "[CS Autumn"

if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease turn on the Character Select Mod\nand Restart the Room!", 6)
    return 0
end

local E_MODEL_AUTUMN = smlua_model_util_get_id("autumn_geo")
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

_G.charSelect.character_add_palette_preset(E_MODEL_AUTUMN, PALETTE_AUTUMN)

anims = {
    [charSelect.CS_ANIM_MENU] = 'AUTUMN_MENU'
} 
eyes = {
    [charSelect.CS_ANIM_MENU] = MARIO_EYES_LOOK_LEFT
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
    0                   -- Vertical Offset
)

charSelect.character_add_graffiti(CHAR_AUTUMN, AUTUMN_GRAFFITI)
if anims then charSelect.character_add_animations(E_MODEL_AUTUMN, anims, eyes) end