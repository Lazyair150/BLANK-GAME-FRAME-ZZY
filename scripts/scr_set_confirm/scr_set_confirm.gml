function scr_set_confirm(_message,_func){
	
	if(!variable_global_exists("func_enter"))
	{
		global.func_UI_confirm=function(){exit};
	}
	scr_set_UI_text("text_778",_message,"UI_CONFIRM");
	global.func_UI_confirm()=_func;
}