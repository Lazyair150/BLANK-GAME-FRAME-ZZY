///@function scr_actor_init
///@description Actor 初始化检测函数
///使用者：实例，将系统运用与实例上所需要做的事
///用于确定实例是否由 Actor 系统创建、是否属于对象池实例，防止非法实例调用。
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
    //=====  pool_mode < 0时,检查是否存在对象池 =====
	if pool_mode<0
	{
		var obj_name=object_get_name(object_index);
		_pool=pool_owner.object_pool[$obj_name];
	}
	//===== 2. 若实例当前图层合法且对象池存在,则标记为 actor 实例 =====
	if layer !=-1&&_pool!=undefined is_actor=true;
	//===== 3. 非 actor 实例报错（必须通过 actor 创建方式生成） =====
	if !is_actor
	{
		show_message($"{_obj}需要用actor创建函数创建实例");
		show_error("",1);
	}
}