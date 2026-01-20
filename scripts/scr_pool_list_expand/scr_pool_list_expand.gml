function scr_pool_list_expand(){
	//
	var _temp=pool[$obj_name];
	if _temp[POOL_MODE]<=0 return false;
	//
	var _max=temp[POOL_SIZE];
	if _max>list_max return false;
	//
	if (_max*2)>list_max
	{
		_max=list_max-_max;
		_temp[POOL_MODE]=0;
	}
	//
	var _list=array_create(_max,_temp[POOL_LIST][0]);
	_temp[POOL_LIST]=array_concat(_temp[POOL_LIST],_list);
	_temp[POOL_SIZE]+=_max;
	return true;
}