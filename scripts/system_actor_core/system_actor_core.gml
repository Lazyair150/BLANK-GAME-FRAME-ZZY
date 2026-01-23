///@function system_actor_core
///@description 创建容器核心（Actor Core)
///用于统一管理所有子系统（永久系统/临时系统），提供添加、检测与批量访问能力
function system_actor_core(){
	actor_core=new class_actor_core();
	actor_core.owner=id;
	return "容器创建成功";
}
#region //容器构造体
///@function class_actor_core
///@description 容器核心结构体定义
function class_actor_core() constructor
{
	name = "actor_core";
	owner = noone;
	//========核心变量==========
	is_create=true;//容器状态
	is_detect=true;//检测器状态
	perma=[[],0];//[结构体数组，结构体数量]
	temp = [[],0];//[结构体数组，结构体数量]
	names = [];//系统名数组
	size =0;//系统数量
	//========核心方法==========
	add=scr_system_add; 
	detect=scr_system_detect;
	visit_perma=scr_system_visit_perma; 
	visit_temp=scr_system_visit_temp;
	
}
#endregion 
#region //容器方法实现
#macro SYS_LIST 0 //结构体数组
#macro SYS_SIZE 1 //结构体数量
///@function scr_system_add
///@description 向容器中添加子系统（永久或临时）
function scr_system_add(_sys)
{
	//=====1.根据创建阶段选择写入的系统列表====
	var _core=perma;//记录常驻系统
	if is_create size+=1;
	else _core=temp;//记录临时系统
	//====2.添加系统结构体到列表
	array_push(_core[SYS_LIST],_sys);
	_core[SYS_SIZE]+=1;
	//====3.记录系统名用于重复检测
	array_push(names,_sys.name);
	is_detect=true;
	return true;
}
///@function scr_system_detect
///@description 检查系统名是否重复
function scr_system_detect()
{
	//====1.利用array_union 去重并对比长度
	var _list=array_union(names,[]);
	if array_length(_list)<=size{
		show_error($"系统重复",1);
	}
	//====2.标记检测完成
	is_detect=false;
	return true;
}
#macro SYSTEM_INIT 0 //对象初始化
#macro SYSTEM_RECREATE 1 //对象重置（重新初始化
#macro SYSTEM_CLEAR 2 //清理数据（清空但不销毁
#macro SYSTEM_DESTROY 3 //销毁数据（彻底释放
#macro SYSTEM_REMOVE 4 //删除临时系统（删除变量
///这些都是子系统需要实现的生命周期管理，cmd方法就是为此而生
///@function scr_system_visit_perma
///@description 便利永久系统，根据指令执行cmd
function scr_system_visit_perma(_key)
{
	switch(_key)
	{
		case SYSTEM_RECREATE:
		case SYSTEM_CLEAR:
		case SYSTEM_DESTROY:
		//===逐个调用系统cmd
		for (var i=0;i<perma[SYS_SIZE];i++)
		{
			perma[SYS_LIST][i].cmd(_key);
		}
		return true;
		default:
		show_error("perma调用错误",1);
	}
}
///@function scr_system_visit_temp
///@description 遍历临时系统，根据指令执行cmd
function scr_system_visit_temp(_key)
{
	switch(_key)
	{
		case SYSTEM_RECREATE:
		case SYSTEM_CLEAR:
		case SYSTEM_DESTROY:
		//===逐个调用系统cmd
		for (var i=0;i<temp[SYS_SIZE];i++)
		{
			temp[SYS_LIST][i].cmd(_key);
		}
		return true;
		default:
		show_error("temp调用错误",1);
	}
}
#endregion