///对象池列表创建
///@function scr_pool_list_create
///@param{instance} _id
///@description 创建对象池列表，用于管理指定对象实例
function scr_pool_list_create(){
	//====1.获取对象名称
	var  obj_name=object_get_name(_id.object_index);
	//====2.创建对象池
	//格式:[[对象列表],容积,如露,模式,对象池锁，常驻系统数]
	var _detect=_id.actor_core.size;
	pool[$obj_name]=[[_id],0,0,0,0,_detect];
	//====4.返回对象池
	return pool[$obj_name];
}