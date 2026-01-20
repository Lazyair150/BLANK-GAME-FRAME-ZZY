event_inherited();
timer=0;
global.configs=scr_csv_to_struct(PATH.config);

global.dialog=scr_load_json(PATH.dialog);

var cfg=global.configs.GM;
/*
cd = scr_read_cfg("cd",cd,cfg);
alarm[0]=scr_read_cfg("alarm0",alarm[0],cfg);
*/
cd=cfg.cd;
alarm[0]=cfg.alarm0;

scr_UI_switch("UI_HUD","CHANGE");
scr_UI_switch("UI_DIALOG","PUSH","PAUSE");
scr_load_DIALOG("enemy_taunt");
