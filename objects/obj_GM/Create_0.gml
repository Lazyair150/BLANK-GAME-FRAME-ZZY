event_inherited();
//obj_GM.timer，游戏从开始到现在的时间
timer=0;
//加载CSV数据至config中，这数据时游戏角色等信息，是GM相关，存储为全局变量共全游戏访问
global.configs=scr_csv_to_struct(PATH.config);

global.dialog=scr_load_json(PATH.dialog);

var cfg=global.configs.GM;
/*为什么这段被废除了
cd = scr_read_cfg("cd",cd,cfg);
alarm[0]=scr_read_cfg("alarm0",alarm[0],cfg);
*/
cd=cfg.cd;
alarm[0]=cfg.alarm0;
//GM管理各自的room中UI界面的切换逻辑，这里这么排是因为游戏流程就这样，死代码
scr_UI_switch("UI_HUD","CHANGE");
scr_UI_switch("UI_DIALOG","PUSH","PAUSE");
scr_load_DIALOG("enemy_taunt");
