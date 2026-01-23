///@function scr_object_pool_pop
///@param {number} _x
///@param {number} _y
///@param {number} _depth
///@param {object} _obj
///@param {object} _owner
///@description 从对象池中取出实例并初始化位置和状态
function scr_object_pool_pop(_x,_y,_depth,_obj,_owner){
	// ===== 1. 初始化返回实例 =====
	var inst=noone;
	// ===== 2. 在指定对象池中操作 =====
	with _owner.object_pool 
	{
		// ===== 取出实例id =====
		inst == inst_pop(_obj);
		if inst==noone return noone;//没有就返回
		// ===== 激活实例并初始化 =====
		instance_activate_object(inst);
		layer_add_instance("Instance",inst);
		scr_actor_recreate(inst);
		with inst
		{
			out_pool=true;
			// 更新位置和深度
			x=_x;
			y=_y;
			depth=_depth;
		}
	}
	// ===== 3. 返回实例 =====
	return inst;
}