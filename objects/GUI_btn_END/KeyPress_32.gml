///@description 事件，重启逻辑
//room_restart()会重置房间内所有实例的状态（如玩家位置、金币数、计时器）
//实现游戏重新开始
if !active exit;
scr_UI_switch("","","RESUME");
room_restart();