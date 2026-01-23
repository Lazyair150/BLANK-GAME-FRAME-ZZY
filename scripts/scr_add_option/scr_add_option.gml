///@description 将对window和audio的操作记录到数组中
function scr_add_option(_option){
	if(!variable_global_exists("options_list"))
	{
		global.options_list=[];
	}
	var _list=global.options_list;
	if array_contains(_list,_option) return false;
	array_push(global.options_list,_option);
	return true;
}