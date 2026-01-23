///@script actor_create_or_reuse
///@param {string}  message
///@description  
function actor_create_or_reuse(_x,_y,_depth,_obj,_owner=noone)
{
	// ===== 1. 检查对象有效性 =====
	if  (!object_exists(_obj))
	{
		show_error("actor_create_or_reuse:传入的不是有效对象",true);
		return noone;
	}
	// ===== 2. 获取对象池信息 =====
	var inst = noone;
	var obj_name=object_get_name(_obj);
	if _owner==noone
	{
		return actor_create(_x,_y,_depth,_obj,_owner);
	}
	var _temp=_owner.object_pool.pool[$obj_name];
	// ===== 3. 对象池存在：尝试复用或创建 =====
	if !_temp=undefined
	{
		//从池中获取
		inst =scr_object_pool_pop(_x,_y,_depth,_obj,_owner);
		if inst!=noone return inst;
		//获取未锁定对象
		else return scr_object_pool_unlocked(_x,_y,_depth,_obj,_owner);
	}
	// ===== 4. 对象池不存在：直接创建新实例 =====
	else return scr_object_pool_create(_x,_y,_depth,_obj,_owner);
}