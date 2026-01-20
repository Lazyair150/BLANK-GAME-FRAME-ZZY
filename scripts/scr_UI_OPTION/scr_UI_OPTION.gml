function scr_UI_OPTION(index){
	switch (index)
	{
		case 0:
			//scr_btn_exit_OPTION(0);
			break;
		case 1:
			//scr_btn_exit_OPTION(1);
			break;
		case 2:
			scr_btn_set_window();
			break;
		case 3:
			pc=scr_btn_set_audio(floor(pc));
			break;
		default:
			show_error("错误选项",1);
			break;
	}
			
}