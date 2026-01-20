function actor_create(_x,_y,_depth,_obj,_pool){
	var inst =instance_create_depth(_x,_y,_depth,_obj,{is_actor:1});
	with inst
	{
		actor_core.is_create=false;
		//
		if _pool!=noone pool_owner=_pool;
	}
	return inst;
}