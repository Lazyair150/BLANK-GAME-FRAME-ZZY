function scr_pool_show_debug(){
	//
	var _keys=struct_get_names(pool);
	if _keys ==[]
	{
		show_debug_message($"无对象池");
		return 0;
	}
	//
	var _total_pools =array_length(_keys);
	show_debug_message($"pools:共{_total_pools}种对象池");
	for (var i=0;i<_total_pools;i++)
	{
		var obj_name=_keys[i];
		var cur_list_ref=pool[$obj_name][POOL_RANG];
		var max_cap =pool[$obj_name][POOL_SIZE];
		show_debug_message($"'{obj_name}'{cur_list_ref}/{max_cap}");
	}
	//
	var inst_list = layer_get_all_elements(pool_layer);
	show_debug_message($"图层'{pool_layer}'共{array_length(inst_list)}'个元素:");
	for (var i= 0;i<array_length(inst_list);i++)
	{
		var inst_id=inst_list[i];
		var obj_index = layer_instance_get_instance(inst_id);
		var obj_name =obj_index.object_index;
		show_debug_message($"索引[{i}]:ID={obj_index},类型='{obj_name}'");
	}
}
		