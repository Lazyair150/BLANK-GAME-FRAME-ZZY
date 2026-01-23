///@description 展示结算信息
draw_set_font(fnt_1);
draw_set_halign(fa_middle);
draw_set_valign(fa_center);
draw_text(
	x+sprite_width/2,
	y+sprite_height/2,
	obj_GameInstance_base.base.paused_message
);
draw_set_valign(fa_top);