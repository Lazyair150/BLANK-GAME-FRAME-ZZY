///@description 更新文本 添加文字设置脚本，在UI层中找到文本实例的id，更新实例内容，支持百分比文本
///@description 内容的实时动态更新，适用于需要显示状态变化的场景（如音量变化、进度百分比）。
function scr_set_UI_text(_text,_message,_layer=layer){

	var _ui=layer_get_name(_layer);
	var text_id=layer_text_get_id(_ui,_text);
	layer_text_text(text_id,_message)
}