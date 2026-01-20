var item=irandom(9);
var inst=noone;
//
if item==0 inst=actor_create_or_reuse(
	irandom_range(1,8)*16,32,-32,
	obj_chest,obj_GM
);


var inst=actor_create_or_reuse(
	irandom_range(1,8)*16,32,-32,
	obj_coin,obj_GM
);
with inst
{
	direction=270;
	if object_index=obj_coin cfg=cfg.coin;
	else cfg=cfg.chest;
	//speed=spd;
	speed=scr_read_cfg("spd",spd,cfg);
	coin =scr_read_cfg("coin",coin,cfg);
	cd =scr_read_cfg("cd",0,cfg);
}
alarm[0]=cd;