///@function scr_anim_pawn_move
///@description 动画控制脚本，控制角色朝向和角色行为动画
//在obj_player的步结束事件中调用
//player步结束被状态机取代，但是enemy还在用
function scr_anim_pawn_move(){

	if x-xprevious!=0
	{
		image_xscale=sign(x-xprevious);
		image_speed=1;
	}
	else
	{
		image_index=0;
		image_speed=0;
	}
	if image_index>=3 image_index=0;
}