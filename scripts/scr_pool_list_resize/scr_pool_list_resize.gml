function scr_pool_list_resize(obj_name,_max,_mode){
	//
	var  _temp=pool[$obj_name];
	var _lock=0;
	//
	if _mode==0 _max=clamp(_max,0,list_max);
	else if _mode>0 _max=clamp(_max,8,list_max);
	else
	{
		_max=clamp(_max,1,list_max);
		_lock=_max;
	}
	//
	//
	var _list=array_create(max(1,_max),_temp[POOL_LIST][0]);
	pool[$obj_name]=[_list,_max,0,_mode,lock,_temp[POOL_DETECT]];
	//
	return pool[$obj_name];
}