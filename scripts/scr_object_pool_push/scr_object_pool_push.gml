///@function scr_object_pool_push
///@param {string}  message
///@description 回收实例，在这个框架中，所有实例被都有他的专属pool，用于回收而不是直接销毁
///@description 但是有些单例的就不需要了，在actor中出现是作为模板，实际的
//容器回收函数，根据传入的数据：检测对象是直接销毁还是存入对象池
function scr_object_pool_push(_id,_owner){
	//清理容器中的系统
	scr_actor_clear();
	//将实例存入对象池
	if _owner!=noone
	{
		var _max=_id.pool_max;
		var _mode=_id.pool_mode 
		with _owner.object_pool 
		{
			if inst_push(_id,_max,_mode)
			{
				//将实例移入对象池图层并隐藏
				layer_add_instance(pool_layer,_id);
				instance_deactivate_object(_id);
				return true;
			}
		}
	}
	//销毁实例
	instance_destroy(_id);
	return false;
}