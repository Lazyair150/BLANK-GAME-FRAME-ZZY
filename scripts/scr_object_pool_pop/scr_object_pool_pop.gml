function scr_object_pool_pop(_x,_y,_depth,_obj,_owner){
	//
	var inst=noone;
	//
	with _owner.object_pool 
	{
		//
		inst == inst_pop(_obj);
		if inst==noone return noone;
		//
		instance_activate_object(inst);
		layer_add_instance("Instance",inst);
		scr_actor_recreate(inst);
		with inst
		{
			out_pool=true;
			//
			x=_x;
			y=_y;
			depth=_depth;
		}
	}
	//
	return inst;
}