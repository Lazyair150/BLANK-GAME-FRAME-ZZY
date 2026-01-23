///@function scr_object_pool_unlocked
///@param {number} _x
///@param {number} _y
///@param {number} _depth
///@param {object} _obj
///@param {object} _owner
///@description 对于未锁定的对象池，允许创建新实例
function scr_object_pool_unlocked(_x,_y,_depth,_obj,_owner){
	// ===== 1. 初始化返回实例 =====
	var inst=noone;
	//===== 2. 在指定对象池上下文中操作 =====
	with _owner.object_pool 
	{
		var obj_name=object_get_name(_obj);
		var _temp=pool[$obj_name];
		// ===== 2a. 判断对象池是否允许创建新实例 =====
		if (_temp[POOL_MODE]>=0)||(_temp[POOL_LOCK]>0)
		{
			// ===== 2b. 创建新实例 =====
			//inst =instance_create_depth(_x,_y,_depth,_obj,{is_actor:1});
			//inst.actor_core.is_create=false;// 关闭创建模式
			inst =actor_create(_x,_y,_depth,_obj,_owner);
			// ===== 2c. 如果池为负模式，减少锁定计数 =====
			if _temp[POOL_MODE]<0 _temp[POOL_LOCK]-=1;
			// ===== 2d. 返回创建的实例 =====
			return inst;
		}
	}
	// ===== 3. 如果无法创建，返回 noone =====
	return inst;
}