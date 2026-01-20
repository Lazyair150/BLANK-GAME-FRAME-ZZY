function actor_create_or_reuse(_x,_y,_depth,_obj,_owner=noone)
{
	//
	if  (!object_exists(_obj))
	{
		show_error("actor_create_or_reuse:传入的不是有效对象",true);
		return noone;
	}
	//
	var inst = noone;
	var obj_name=object_get_name(_obj);
	if _owner==noone
	{
		return actor_create(_x,_y,_depth,_obj,_owner);
	}
	var _temp=_owner.object_pool.pool[$obj_name];
	//
	if !_temp=undefined
	{
		//
		inst =scr_object_pool_pop(_x,_y,_depth,_obj,_owner);
		if inst!=noone return inst;
		//
		else return scr_object_pool_unlocked(_x,_y,_depth,_obj,_owner);
	}
	//
	else return src_object_pool_create(_x,_y,_depth,_obj,_owner);
}