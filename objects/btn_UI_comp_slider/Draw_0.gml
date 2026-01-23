draw_healthbar
(
	x,
	y,
	x+sprite_width,
	y+sprite_height,
	floor(pc),c_dkgray,c_gray,c_silver,0,true,true
)
//if press 被弃用
scr_set_UI_text(text,$"{floor(pc)}%");
if !active||mouse_holding||key_holding exit;
event_inherited();