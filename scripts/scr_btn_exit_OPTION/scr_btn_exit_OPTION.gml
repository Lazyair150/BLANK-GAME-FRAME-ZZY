function scr_btn_exit_OPTION(){
	
	scr_UI_switch("","POP");
	scr_save_OPTION(_save);
	return true;
}
function scr_save_OPTION(_save){
	if _save SETTINGS.save(global.options_list);
	else SETTINGS.load(global.options_list);
	global.options_list=[];
	return true;
}
