/// @description 事件
//决定生成炸弹事件，实际上这应该是敌人的动作，应该属于攻击系统
alarm[0]=cd;
if irandom(1) exit
with actor_create_or_reuse(x,y,-y,obj_boom,obj_GM)
{
	direction=270;
	
	var cfg=global.configs.boom;
	//speed=spd;
	
	speed=scr_read_cfg("spd",spd,cfg);
	coin =scr_read_cfg("coin",coin,cfg);
	cd =scr_read_cfg("cd",0,cfg);

}
