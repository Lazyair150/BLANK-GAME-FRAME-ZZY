///@function system_object_pool
///@param {string} message
///@description
function system_object_pool(){
	object_pool=new class_object_pool();
	object_pool.owner=id; // 将当前实例的ID赋给新对象的owner属性
	object_pool.cmd(SYSTEM_INIT);
	actor_core.add(object_pool);//将子系统注册到容器系统的结构体中数组的方法
}
#region //对象池--容器构造体
///@function class_object_pool
///@description pool管理器核心结构体定义
function class_object_pool() constructor
{
	name ="object_pool";
	owner =noone;
	cmd=scr_object_pool_cmd;
	//====变量====
	pool_layer="Object_Pool";//对象池图层
	pool ={};//对象池 key:valve构造 name：[[实例列表].最大容积，当前容量]
	list_max=1024;
	//====方法====
	list_create=scr_pool_list_create;
	list_resize=scr_pool_list_resize;
	list_expand=scr_pool_list_expand;
	list_clear=scr_pool_list_clear;
	inst_push=scr_pool_inst_push;
	inst_pop=scr_pool_inst_pop;
	show_debug=scr_pool_show_debug;
}
#endregion
#region //控制器，用于cmd方法导航，actor对子系统的系统概念的生命周期管理
///@function scr_object_pool_cmd
///@parma {int} _cmd
///@description 对象池指令分发器，支持生命周期控制
function scr_object_pool_cmd(_cmd)
{
	switch(_cmd)
	{
		case SYSTEM_INIT: return scr_object_pool_init();
		case SYSTEM_RECREATE: return scr_object_pool_recreate();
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
//删除对象池列表
function scr_object_pool_clear(){
	layer_destroy_instances(pool_layer);
	//删除对象池列表
	pool={};
	return true;
}
//删除挂载与游戏中的系统
function scr_object_pool_destroy()
{
	delete owner.object_pool;
	return true;
}
//卸载actor容器中对这个子系统的记录
function scr_object_pool_remove()
{
	struct_remove(owner,"object_pool")
	return true;
}
#endregion
#region //结构体方法，对结构体本身数据的操作，完善结构体逻辑的方法，操作者：系统（该结构体），操作对象：系统逻辑
#macro POOL_LIST 0 //实例ID数组
#macro POOL_SIZE 1 //数组长度
#macro POOL_RANGE 2 //数组容量
#macro POOL_MODE 3 //对象池模式
#macro POOL_LOCK 4 //对象池锁
#macro POOL_DETECT 5 //对象检测
///对象池列表创建
///@function scr_pool_list_create
///@param{instance} _id
///@description 创建对象池列表，用于管理指定对象实例
function scr_pool_list_create(_id){
	//====1.获取对象名称
	var  obj_name=object_get_name(_id.object_index);
	//====2.创建对象池
	//格式:[[对象列表],容积,容量,模式,对象池锁，常驻系统数]
	var _detect=_id.actor_core.size;
	pool[$obj_name]=[[_id],0,0,0,0,_detect];//实际上决定pool池的结构类型
	//====4.返回对象池
	return pool[$obj_name];
}
//对象池重建
///@function scr_pool_list_resize
///@param {string} obj_name
///@param {int} _max
///@param {int} _mode
///@description 调整对象池容量并重建对象池
function scr_pool_list_resize(obj_name,_max,_mode){
	//===1.获取对象池
	var  _temp=pool[$obj_name];
	var _lock=0;
	//2.===设置容量
	if _mode==0 _max=clamp(_max,0,list_max);
	else if _mode>0 _max=clamp(_max,8,list_max);
	else
	{
		_max=clamp(_max,1,list_max);
		_lock=_max;//锁定容量
	}
	//===3.修改容量并重建对象池
	//格式[[对象列表】，容积，容量，模式，对象池锁
	var _list=array_create(max(1,_max),_temp[POOL_LIST][0]);
	pool[$obj_name]=[_list,_max,0,_mode,_lock,_temp[POOL_DETECT]];
	//===4.返回成功标志
	return pool[$obj_name];
}
//对象池扩展
///@function scr_pool_list_expand
///@param {string} obj_name
///@description 扩展对象池容量（仅可扩展模式允许）
function scr_pool_list_expand(){
	//====1.获取对象池信息
	var _temp=pool[$obj_name];
	if _temp[POOL_MODE]<=0 return false; // 不允许扩展
	//===== 2. 检查容量限制 =====
	var _max=_temp[POOL_SIZE];
	if _max>list_max return false; //限制最大容量
	// ===== 3. 调整扩充量 =====
	if (_max*2)>list_max
	{
		_max=list_max-_max;
		_temp[POOL_MODE]=0;// 标记池已满
	}
	//===== 4. 扩充对象池 =====
	var _list=array_create(_max,_temp[POOL_LIST][0]);
	_temp[POOL_LIST]=array_concat(_temp[POOL_LIST],_list);
	_temp[POOL_SIZE]+=_max;
	return true;
}
///@function scr_pool_list_clear
///@param {string} _obj
///@description 清空对象池并销毁所有实例
function scr_pool_list_clear(_obj){
	// ===== 1. 获取对象池引用 =====
	var obj_name =object_get_name(_obj);
	var _temp =pool[$obj_name];
	if(_temp ==undefined) return false;
	var _list =_temp[POOL_LIST];
	var _range=_temp[POOL_RANGE];
	// ===== 2. 销毁池中所有实例 =====
	for (var i=_range -1;i>=0;i--)
	{
		var inst_id =_list[i];
		if (instance_exists(inst_id))
		{
			instance_activate_object(inst_id);
			instance_destroy(inst_id);
		}
	}
	// ===== 3. 从结构体中删除对象池 =====
	pool[$obj_name]=undefined;
	struct_remove(pool,obj_name);
	return true;
}
//实例id传入
///@function scr_pool_inst_push
///@param {instance} _id
///@param {int} _max
///@param {int} _mode
///@description 将实例放入对象池中，若超出容量则尝试扩展
function scr_pool_inst_push(_id,_max,_mode){
	// ===== 1. 获取对象池信息 =====
	var obj_name =object_get_name(_id.object_index);
	var _temp=pool[$obj_name];
	// ===== 2. 初始化对象池 =====
	if(_temp== undefined)
	{
		//创建对象池
		_temp=list_create(_id);
		//设置对象池
		list_resize(obj_name,_max,_mode);
	}
	//===== 3. 容量为0，无法添加 =====
	else if (_temp[POOL_SIZE]<=0) return false;
	// ===== 4. 超出当前容量范围处理 =====
	else if(_temp[POOL_SIZE]<=_temp[POOL_RANGE])
	{
		var is_expand=false;
		if (_temp[POOL_MODE]>0) is_expand=list_expand(obj_name);
		if !is_expand return false;// 扩展失败则返回
	}
	// ===== 5. 池有空位 → 添加实例 =====
	if _temp[POOL_DETECT]!=_id.actor_core.size()
	{
		show_message($"{obj_name}初始化时需要先将is_create=0");
		show_error("",1);
	}
	_temp[POOL_LIST][_temp[POOL_RANGE]]=_id;
	_temp[POOL_RANGE]+=1;
	// ===== 6. 返回成功 =====
	return true;
}
//实例id取出
///@function scr_pool_inst_pop
///@param {string} _obj
///@description 从对象池中取出一个可用实例，如果为空返回 noone
function scr_pool_inst_pop(_obj){
	// ===== 1. 获取对象池信息 =====
	var obj_name=object_get_name(_obj);
	var _temp =pool[$obj_name];
	// ===== 2. 池不存在或空 =====
	if (_temp== undefined) return noone;
	var _rang =_temp[POOL_RANG];
	if (_rang<=0) return noone;
	// ===== 3. 取出最后一个可用实例 =====
	_temp[POOL_RANG] -=1;
	return _temp[POOL_LIST][_rang- 1];
}
// 显示对象池调试信息
///@function scr_pool_show_debug
///@description 打印对象池信息，包括各池容量和图层实例信息
function scr_pool_show_debug(){
	// ===== 1. 获取对象池键名 =====
	var _keys=struct_get_names(pool);
	if _keys ==[]
	{
		show_debug_message($"无对象池");
		return 0;
	}
	// ===== 2. 打印对象池总体信息 =====
	var _total_pools =array_length(_keys);
	show_debug_message($"pools:共{_total_pools}种对象池");
	for (var i=0;i<_total_pools;i++)
	{
		var obj_name=_keys[i];
		var cur_list_ref=pool[$obj_name][POOL_RANGE];
		var max_cap =pool[$obj_name][POOL_SIZE];
		show_debug_message($"'{obj_name}'{cur_list_ref}/{max_cap}");
	}
	// ===== 3. 打印指定图层的实例信息 =====
	var inst_list = layer_get_all_elements(pool_layer);
	show_debug_message($"图层'{pool_layer}'共{array_length(inst_list)}'个元素:");
	for (var i= 0;i<array_length(inst_list);i++)
	{
		var inst_id=inst_list[i];
		var obj_index = layer_instance_get_instance(inst_id);
		var obj_name =obj_index.object_index;
		show_debug_message($"索引[{i}]:ID={obj_index},类型='{obj_name}'");
	}
}
#endregion	