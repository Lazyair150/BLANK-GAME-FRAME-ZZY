function scr_pool_inst_pop(_obj){
	//
	var obj_name=object_get_name(_obj);
	var _temp =pool[$obj_name];
	//
	if (_temp== undefined) return noone;
	var _rang =_temp[POOL_RANG];
	if (_rang<=0) return noone;
	//
	_temp[POOL_RANG] -=1;
	return _temp[POOL_LIST][_rang- 1];
}