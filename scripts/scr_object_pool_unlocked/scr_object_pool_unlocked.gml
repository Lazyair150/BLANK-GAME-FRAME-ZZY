function scr_object_pool_unlocked(_x,_y,_depth,_obj,_owner){
	//
	var inst=noone;
	//
	with _owner.object_pool 
	{
		var obj_name=object_get_name(_obj);
		var _temp=pool[$obj_name];
		//
		if (_temp[POOL_MODE]>=0)||(_temp[POOL_LOCK]>0)
		{
			//
			//inst =instance_create_depth(_x,_y,_depth,_obj,{is_actor:1});
			//inst.actor_core.is_create=false;
			inst =actor_create(_x,_y,_depth,_obj,_owner);
			//
			if _temp[POOL_MODE]<0 _temp[POOL_LOCK]-=1;
			//
			return inst;
		}
	}
	//
	return inst;
}