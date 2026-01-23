//将角色的控制独立模块独立出来，如果是原本的，这些控制代码应该在obj_player的步事件中
//由它来进行检测然后通过obj类型跨obj控制，最后obj_player实例inst在画面中移动
//计算位移dx
var dx =keyboard_check(ord("A"))-keyboard_check(ord("D"));
with obj_player
{
	//反过来就是当时间减到零，角色无法移动
	if timer>0 dx=x+dx*spd;
	if(dx>=8)&&(x<=136) x=dx;
}
//追逐效果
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