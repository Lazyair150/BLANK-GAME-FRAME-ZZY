function scr_UI_switch(_ui,_action,_state="KEEP"){
	//
	var _GI =obj_GameInstance_base;
	var _pool =_GI.object_pool;
	if _ui==_GI.UIlayer.active_ui show_error("重复的ui的调用",1);
	//
	if _GI.is_paused && _state="RESUME"
	{
		instance_activate_all(0);
		instance_deactivate_layer(_pool);
		_GI.is_paused=false;
		anim_seq_ctrl("RESUME");//恢复所有序列
	}
	else if (!_GI.is_paused)&& _state=="PAUSE"
	{
		anim_seq_ctrl("PAUSE");//暂停所有序列
		with _GI instance_deactivate_all(1,0);
		_GI.is_paused=true;
	}
	else if _state!="KEEP"
	{
		show_error("错误的调用",1);
	}
	//
	switch(_action)
	{
		case "PAUSH" : _GI.UIlayer.ui_push(_ui); break;
		case "POP" : _GI.UIlayer.ui_pop(); break;
		case "CHANGE": _GI.UIlayer.ui_change(_ui); break;
		case "" : if _state !="KEEP" break;
		default : show_error("错误的ui调用",1); break;
	}
	return true;
}