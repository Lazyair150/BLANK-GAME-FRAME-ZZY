function scr_UI_PAUSED(index){
	switch(index)
	{
		case 0:
			scr_UI_switch("","POP","RESUME");
			break;
		case 1:
			scr_btn_OPTION();
			//scr_UI_switch("UI_OPTOION","PUSH");
			break;
		case 2:
			scr_UI_switch("","POP","RESUME");
			scr_UI_switch("UI_START","CHANGE");
			room_goto(rm_start);
			break;
		default :
			show_error("错误选项",1);
			break;
	}
}
