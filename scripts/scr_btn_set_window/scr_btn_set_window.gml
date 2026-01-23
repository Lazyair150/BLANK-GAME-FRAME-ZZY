///@description 分辨率下拉菜单是这么和实际的配置绑定在一起的，在玩家操作对应组件时被调用
function scr_btn_set_window(){
	scr_UI_switch("UI_DROPDOWM","PUSH");
	//更新内存配置
	scr_set_dropdown(SETTINGS.window.options,SETTINGS.window.set);
	scr_add_option("window");
	return true;
}