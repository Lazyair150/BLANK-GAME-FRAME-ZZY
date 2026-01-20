function scr_pool_list_clear(_obj){
	//
	var obj_name =object_get_name(_obj);
	var _temp =pool[$obj_name];
	if(_temp ==undefined) return false;
	var _list =_temp[POOL_LIST];
	var  _range=_temp[POOL_RANG];
	//
	for (var i=_range -1;i>=0;i--)
	{
		var isnt_id =_list[i];
		if (instance_exists(inst_id))
		{
			instance_activate_object(inst_id);
			instance_destroy(inst_id);
		}
	}
	//
	pool[$obj_name]=undefined;
	struct_remove(pool,obj_name);
	return true;
}