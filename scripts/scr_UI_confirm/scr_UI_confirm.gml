function scr_UI_confirm(index){
	switch(index)
	{
		case 0:
			global.func_UI_confirm();
			global.func_UI_confirm=noone;
			break;
		case 1:
			scr_UI_switch("","POP")
			break;
		default :
			show_error("错误选项",1);
			break;
	}
}