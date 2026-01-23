///@function scr_UI_START
///@description 使用方法，将一个UI Layer中的所有按钮的实例的func资产变量设置为scr_UI_START
///@description 此乃START开始界面的所有按钮的索引和功能划分switch，专用于开始UI层，同时包含这些按钮的功能合集
function scr_UI_START(index){
	switch(index)
	{
		case 0:
			room_goto_next();
			break;
		case 1:
			//这个方法被封装了
			//scr_UI_switch("UI_OPTION","PUSH");
			//因为设置菜单是一个复杂系统设计文件读写等，需要初始化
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