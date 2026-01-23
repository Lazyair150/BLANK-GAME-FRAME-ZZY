///@description 音量滑动条是这么和实际的配置绑定在一起的，在玩家操作对应组件时被调用
function scr_btn_set_audio(_pc){
	//更新内存配置
	_pc=SETTINGS.audio.set(_pc/100)*100;
	scr_add_option("audio");
	return _pc;
}