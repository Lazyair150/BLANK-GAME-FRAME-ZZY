event_inherited();
//obj_Player.time玩家血条
timer=100;

var cfg=global.configs.player;
spd=scr_read_cfg("spd",spd,cfg);

state = "idle";
var anim_state=anim_coll_player();
system_anim(anim_state);