function scr_pool_inst_push(_id,_max,_mode){
	//
	var obj_name =object_get_name(_id.object_index);
	var _temp=pool[$obj_name];
	//
	if(_temp== undefined){
		//
		_temp=list_create(_id);
		//
		list_resize(obj_name,_max,_mode);
	}
	//
	else if (_temp[POOL_SIZE]<=0) return false;
	//
	else if(_temp[POOL_SIZE]<=_temp[POOL_RANG])
	{
		var is_expand=false;
		if (_temp[POOL_MODE]>0) is_expand=list_expand(obj_name);
		if !is_expand return false;
	}
	//
	if _temp[POOL_DETECT]!=_id.actor_core.size()
	{
		show_message($"{obj_name}初始化时需要先将is_create=0");
		show_error("",1);
	}
	_temp[POOL_LIST][_temp[POOL_RANG]]=_id;
	_temp[POOL_RANG]+=1;
	return true;
}