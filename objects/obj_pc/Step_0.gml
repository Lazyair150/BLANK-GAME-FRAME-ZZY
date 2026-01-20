var dx =keyboard_check(ord("X"))-keyboard_check(ord("Z"));
with obj_player
{
	if timer>0 dx=x+dx*spd;
	if(dx>=8)&&(x<=136) x=dx;
}
with obj_enemy
{
	dx=sign(obj_player.x-x);
	x+=dx*spd;
}
/*
if (dx<8)||(dx>136) exit;
obj_player.x=dx;
obj_enemy.x=dx;
*/