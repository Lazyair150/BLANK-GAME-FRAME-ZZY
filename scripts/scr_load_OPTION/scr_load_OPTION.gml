function scr_load_OPTION(){
	var _message =SETTINGS.window.size.label;
	scr_set_UI_text("text_126c57AB",_message,"UI_OPTION");
	_message=SETTINGS.audio.volume.label;
	inst_45EAA01D.pc=real(_message);
	scr_set_UI_text("text_421FE236",_message,"UI_OPTION");
	global.options_list=[];
}
function scr_btn_OPTION()
{
	scr_UI_switch("UI_OPTION","PUSH");
	scr_load_OPTION();
	return true;
}