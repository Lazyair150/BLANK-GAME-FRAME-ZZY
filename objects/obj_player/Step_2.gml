//if timer>0 scr_anim_pawn_move();
	//死亡动画
	//image_index=3;
	//image_speed=0;
//本应该是使用移动脚本，但是用状态机
if timer>0
{

	if x-xprevious!=0
	{
		state ="moving";
		image_xscale=sign(x-xprevious);
	}
	else
	{
		state ="idle";
	}
}
else
{
	//死亡动画
	state="dead";
}
system_anim_update(image_xscale,1);