///@description 初始化对话脚本
function scr_load_DIALOG(_entry,_dialog=global.dialog){
	var _btn=btn_UI_layer_dialog;
	scr_set_UI_text(_btn.text,_dialog[$ _entry].speaker,"UI_DIALOG");
	_btn.input=_dialog[$ _entry].text;
	_btn.alarm[0]=1;
	_btn.dialog=_dialog[$ _entry];
}