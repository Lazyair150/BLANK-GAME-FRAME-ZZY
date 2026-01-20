function scr_actor_init(){
	if is_solo!=noone
	{
		if (instance_number(is_solo)>1)
		{
			show_message($"{object_index}是一个单例");
			show_error("",1);
		}
	}
	
	if is_actor return true;
	var _pool=true;
	//
	if pool_mode<0
	{
		var obj_name=object_get_name(object_index);
		_pool=pool_owner.object_pool[$obj_name];
	}
	//
	if layer !=-1&&_pool!=undefined is_actor=true;
	//
	if !is_actor
	{
		show_message($"{_obj}需要用actor创建函数创建实例");
		show_error("",1);
	}
}