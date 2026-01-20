function system_object_pool(){
	object_pool=new class_object_pool();
	object_pool.owner=id;
	object_pool.cmd(SYSTEM_INIT);
	actor_core.add(object_pool);
}
#macro POOL_LIST 0 //实力数组
#macro POOL_SIZE 1 //容量上限
#macro POOL_RANG 2 //当前数量
#macro POOL_MODE 3 //运行模式
#macro POOL_LOCK 4 //锁定数量
///@function class_object_pool()
function class_object_pool() constructor
{
	name ="object_pool";
	owner =noone;
	cmd=scr_object_pool_cmd;
	//====变量====
	pool_layer="Object_Pool";//对象池图层
	pool ={};//对象池 name：[[实例列表].最大容积，当前容量]
	list_max=1024;
	//====方法====
	list_create=scr_pool_list_create;
	list_resize=scr_pool_list_resize;
	list_expand=scr_pool_list_expend;
	list_clear=scr_pool_list_clear;
	inst_push=scr_pool_inst_push;
	inst_pop=scr_pool_inst_pop;
	show_debug=scr_pool_show_debug;
}
#macro SYSTEM_INIT 0 //对象初始化
#macro SYSTEM_RECREAT 1 //对象重置（重新初始化
#macro SYSTEM_CLEAR 2 //清理数据（清空但不销毁
#macro SYSTEM_DESTROY 3 //销毁数据（彻底释放
#macro SYSTEM_REMOVE 4 //删除临时系统（删除变量


///@function scr_object_pool_cmd
///@parma {int} _cmd
///@description 对象池指令分发器，支持生命周期控制
function scr_object_pool_cmd(_cmd)
{
	switch(_cmd)
	{
		case SYSTEM_INIT: return scr_object_pool_init();
		case SYSTEM_RECREAT: return scr_object_pool_recreate();
		case SYSTEM_CLEAR: return scr_object_pool_clear();
		case SYSTEM_DESTROY: return scr_object_pool_destroy();
		case SYSTEM_REMOVE: return scr_object_pool_remove();
		default: return false;
	}
}
function scr_object_pool_init()
{
	//pool_layer ="Object_Pool";
	pool_layer=obj_GameInstance_base.object_pool;
	if(!layer_exists(pool_layer)) layer_create(0,pool_layer);
	return true;
}
function scr_object_pool_recreate()
{
	with owner
	{
		object_pool=new class_object_pool();
		object_pool.owner=id;
		pbject_pool.cmd(SYSTEM_INIT);
	}
	return true;
}
function scr_object_pool_clear(){
	layer_destroy_instances(pool_layer);
	//删除对象池列表
	pool={};
	return true;
}
function scr_object_pool_destroy()
{
	delete owner.object_pool;
	return true;
}
function scr_object_pool_remove()
{
	struct_remove(owner,"object_pool")
	return true;
}