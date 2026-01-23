///@description 动态状态划分,动画合集，谁的动画的合集？看名字，player，如果是enemy，就需要新脚本
//自定义状态
function anim_coll_player(){
	static _idle=ANIM_LINE_OPEN
		anim_node([spr_player],[[0,1]],[180])
		ANIM_LINE_CLOSE;
	static _moving=ANIM_LINE_OPEN
		anim_node([spr_player],[1,2],[60,60]),
		anim_node([spr_player],[[1,0]],[60])
		ANIM_LINE_CLOSE;
	/*static _dead =ANIM_LINE_OPEN
		anim_node([spr_player],[3],[60])
		ANIM_LINE_CLOSE;
	*/
	static _dead=seq_player_dead;//死亡状态直接关联序列资源
	return 
	{
		idle : {spd :8 ,loop : true ,line : _idle ,event :{} },
		moving : {spd :8 ,loop : true ,line : _moving ,event :{} },
		dead : {spd :1 ,loop : false ,line : _dead ,event :{} }
	}
	
}