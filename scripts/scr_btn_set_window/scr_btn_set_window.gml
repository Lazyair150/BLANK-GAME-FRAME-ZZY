function scr_btn_set_window(){
	scr_UI_switch("UI_DROPDOWM","PUSH");
	scr_set_dropdown(SETTINGS.window.options,SETTINGS.window.set);
	scr_add_option("window");
	return true;
}