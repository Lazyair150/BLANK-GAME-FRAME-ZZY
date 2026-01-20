event_inherited();
if timer<-3
{
	with obj_GameInstance_base
	{
		/*
		paused=true;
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
		//UIlayer.ui_change("UI_end");
		scr_UI_switch("UI_end","CHANGE","PAUSE");
		
	}
}
timer-=1/room_speed;