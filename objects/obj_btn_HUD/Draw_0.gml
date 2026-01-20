var _coin=0;
var pc=0;
var _timer=0;
with obj_player
{
	_coin=coin;pc=timer;
}
with obj_GM
{
	_timer=timer;
}
draw_set_font(fnt_1);
draw_set_halign(fa_right);
draw_text(
x+sprite_width-32,y+32,_coin);

draw_healthbar
(
	x,y+sprite_height-32,x+sprite_width,y+sprite_height,pc,c_black,c_red,c_lime,0,true,true);
draw_set_halign(fa_left);
draw_text(
x+32,y+32,floor(_timer)
)