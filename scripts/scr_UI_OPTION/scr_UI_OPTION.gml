///@function scr_UI_OPTION
///@description 使用方法，将一个UI Layer中的所有按钮的实例的func资产变量设置为scr_UI_OPTION
///@description 此乃OPTION界面的所有按钮的索引和功能划分switch，属于子界面的一种
//完成设置系统后的设置菜单
function scr_UI_OPTION(index)
{
	switch(index)
	{
		case 0:
			scr_btn_exit_OPTION(0);
			break;
		case 1:
			scr_btn_exit_OPTION(1);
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

/*
function scr_UI_OPTION(index){
	var _GI=obj_GameInstance_base;
	switch (index)
	{
		case 0:
			//scr_btn_exit_OPTION(0);
			scr_UI_switch("","POP");
			break;
		case 1:
			scr_UI_switch("UI_DROPDOWN","PUSH");
			scr_set_dropdown(_GI.window.options,_GI.window.set);
			break;
/*这段注释是下拉菜单实现时进行的替换
		case 1:
			//scr_btn_exit_OPTION(1);
			window_set_size(1600,900);
			break;
		case 2:
			window_set_size(1280,720);
			//scr_btn_set_window();
			break;
			*/
/*		case 3:
			pc=scr_btn_set_audio(floor(pc));
			break;*/
			/*
		default:
			show_error("错误选项",1);
			break;
	}
			
}
