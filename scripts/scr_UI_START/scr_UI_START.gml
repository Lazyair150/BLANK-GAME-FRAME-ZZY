function scr_UI_START(index){
	switch(index)
	{
		case 0:
			room_goto_next();
			break;
		case 1:
			//scr_UI_switch("UI_OPTION","PUSH");
			scr_btn_OPTION();
			break;
		case 2:
			//game_end();
			scr_UI_switch("UI_CONFIRM","PUSH");
			scr_set_confirm("EXIT?",game_end);
			break;
		default :
			show_error("错误选项",1);
			break;
	}
}