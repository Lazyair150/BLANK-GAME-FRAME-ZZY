///@function scr_object_pool_create
///@param {number} _x
///@param {number} _y
///@param {number} _depth
///@param {object} _obj
///@param {object} _owner
///@description 直接创建新实例并注册到对象池
function scr_object_pool_create(_x,_y,_depth,_obj,_owner)
{
	var _temp =noone;
	//var inst =instance_create_depth(_x,_y,_depth,_obj,{is_actor:1});
	var inst =actor_create(_x,_y,_depth,_obj,_owner);
	inst.actor_core.is_create=false;
	with _owner.scr_object_pool_clear()
	{
		_temp=list_create(inst);
		var obj_name= object_get_name(_obj);
		_temp=list_resize(obj_name,inst.pool_max,inst.pool_mode);
	}
	if _temp[POOL_MODE]<0 _temp[POOL_LOCK]-=1;
	return inst;
}