///@description 死亡逻辑修改，步开始事件，在object进行步工作前的检查
///@description 此处死亡逻辑与GameInstance强相关
///@description 实时上，角色死亡应该是角色类型自身的模块，角色死亡不一定绑定游戏结束，然而因为小游戏只有一个角色
///@description 游戏模式obj_GM决定游戏逻辑是怎么样的，没有更加精细的游戏GM架构，游戏gameover本该是GM管理
///@description 这里通过obj_player调用GI是无奈之举，本应该由GM判断是否结束，再调用GI控制全局rooms转换
event_inherited();

if timer<-3
{
	with obj_GameInstance_base
	{
		//此处为第一次修改死亡逻辑
		//死亡逻辑：触发结束UI切换的逻辑
		/*
		paused=true;
		//分数结算
		paused_message=$"COIN:{obj_player.coin}"+"\n"
		+$"TIME:{floor(obj_GameInstance_base.timer-3)}"+"\n"
		+$"Press Scape";
		/*
		paused_button=function()
		{
			room_restart();
			paused=false;
			paused_message="";
			paused_button=function(){exit;}
		};
		*/
		//instance_deactivate_all(1);
		/*
		*/
		//文件读写阶段的修改
		//根据scr_game_score的返回结果，生成排名信息，让玩家直观了解
		var _coin=obj_player.coin;
		var _time=floor(obj_GameInstance_base.timer-3);
		var _score=scr_game_score(_coin,_time);
		
		if _score[1]>=0 paused_message=$"YOU ARE {_score[1]+1}"
		else paused_message=$"YOU ARE LOSE"
		for (var i=0;i<array_length(_score[0]);i++)
		{
			paused_message+="\n"+
			$"COIN:{_score[0][i][0]}"+
			$"TIME:{_score[0][i][0]}"
		}
		paused_message+="\n"+$"Press Space";
		/*
		ini_open("game_score.init");
		ini_write_string("coin_catch","player",paused_message);
		ini_close();
		*/
		//切换UI的方法
		//UIlayer.ui_change("UI_end");
		scr_UI_switch("UI_END","CHANGE","PAUSE");
		
	}
}
timer-=1/game_get_speed(gamespeed_fps);