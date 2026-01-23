///@description 初始化一个新实例时是这么跟对象池关联起来的
//容器创建封装instance_create_depth并且对实例进行actor容器初始化
function actor_create(_x,_y,_depth,_obj,_pool){
	var inst =instance_create_depth(_x,_y,_depth,_obj,{is_actor:1});
	with inst
	{
		//表明该实例以及被初始化
		actor_core.is_create=false;
		//初始化对象池
		if _pool!=noone pool_owner=_pool;
	}
	return inst;
}