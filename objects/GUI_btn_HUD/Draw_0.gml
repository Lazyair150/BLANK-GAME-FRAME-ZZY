///@description 绘制逻辑，包含数据获取途径，不用于跳转，用于绘制
//将背景精灵设置为空，用于透明显示游戏画面
var _coin=0;//金币、分数
var pc=0;//血条
var _timer=0;//游戏过去的时间
//数据来源
with obj_player
{
	_coin=coin;pc=timer;
}
with obj_GM
{
	_timer=timer;
}

draw_set_font(fnt_1);
//显示分数
draw_set_halign(fa_right);
draw_text
(
	x+sprite_width-32,y+32,_coin
);
//显示计时器，玩家血条，游戏逻辑模式的一种
draw_healthbar
(
	x,y+sprite_height-32,
	x+sprite_width,y+sprite_height,
	pc,c_black,c_red,c_lime,0,true,true
);
//显示时间
draw_set_halign(fa_left);
draw_text
(
	x+32,y+32,floor(_timer)
)