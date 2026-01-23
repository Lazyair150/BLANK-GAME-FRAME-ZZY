///@description 退出设置功能实现菜单的退出功能，参数为玩家是不是要保存
function scr_btn_exit_OPTION(_save){
	
	scr_UI_switch("","POP");
	scr_save_OPTION(_save);
	return true;
}
//如果要，就会遍历options_list数组，将所有改动过的配置项保存到文件里
function scr_save_OPTION(_save=1){
	if _save SETTINGS.save(global.options_list);
	else SETTINGS.load(global.options_list);
	global.options_list=[];
	return true;
}
