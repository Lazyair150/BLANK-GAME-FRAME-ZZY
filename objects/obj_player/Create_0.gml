event_inherited();
timer=100;

var cfg=global.configs.player;
speed=scr_read_cfg("spd",spd,cfg);

state = "idle";
var anim_state=anim_coll_player();
system_anim(anim_state);