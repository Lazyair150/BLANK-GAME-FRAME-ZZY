///@function scr_UI_switch
///@description 此函数是整个系统的核心入口，操作GI，并非只是UI，包含处理游戏暂停与恢复、UI入栈/出栈/切换、非法状态的防御性检查等，不包含GM内容
///@param {string} _ui 被控制的_ui层
///@param {string} _action 参数，可以精确控制UI行为是否伴随，PUSH弹出新的UI层、POP退出当前UI层、CHANGE切换当前UI
///@param {string} _state 参数 可以精确控，游戏的运行状态，PAUSE暂停游戏、RESUME恢复游戏、KEEP不影响游戏状态


function scr_UI_switch(_ui,_action,_state="KEEP"){
	//缓存全局游戏实例管理器
	var _GI =obj_GameInstance_base;//游戏实例
	var _pool =_GI.object_pool;//对象池图层
	if _ui==_GI.UIlayer.active_ui show_error("重复的ui的调用",1);
	//游戏暂停/恢复控制
	if _GI.is_paused && _state="RESUME"
	{
		//暂停脚本会deactivate所有实例，这里恢复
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
	//UI切换
	switch(_action)
	{
		//进入指定UI（通过字符串ID）
		case "PUSH" : _GI.UIlayer.ui_push(_ui); break;
		//退出当前UI
		case "POP" : _GI.UIlayer.ui_pop(); break;
		//切换指定UI
		case "CHANGE": _GI.UIlayer.ui_change(_ui); break;
		//不进行UI切换，仅处理
		case "" : if _state !="KEEP" break;
		default : show_error("错误的ui调用",1); break;
	}
	return true;
}