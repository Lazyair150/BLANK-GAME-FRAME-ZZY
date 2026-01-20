function scr_object_pool_push(_id,_owner){
	//
	scr_actor_clear();
	//
	if _owner!=noone
	{
		var _max=_id.pool_max;
		var _mode=_id.pool_mode 
		with _owner.object_pool 
		{
			if inst_push(_id,_max,_mode)
			{
				//
				layer_add_instance(pool_layer,_id);
				instance_deactivate_object(_id);
				return true;
			}
		}
	}
	//
	instance_destroy(_id);
	return false;
}