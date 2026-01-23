///@function game_options
///@description 设置系统初始化，由GI来承担责任
function game_options(){
	/*
	options_save=method(self,scr_options_save);
	options_load=method(self,scr_options_load);
	cfg_path="game_options.ini";
	window=new class_window();
	audio=new class_audio();
	options_save();
	*/
	/*
	options=new class_options();
	//还在耦合，系统还需要解耦到可以添加任意设置却不用动代码
	var _list=["window","audio"];
	options.load(_list);
	*/
	options=new class_options();
	options.owner=id;
	options.cmd(SYSTEM_INIT);
	actor_core.add(options);
}
#region //设置类构造
///@function class_window
///@description 通过统一的配置管理脚背，实现窗口、音量等配置的集中存档与读取，确保配置数据的全局统一与可靠
function class_options() constructor{
	/*文件IO进度
	cfg_path ="game_options.ini";
	window=new class_window();
	audio=new class_audio();
	save=method(self,scr_options_save);
	load=method(self,scr_options_load);
	*/
	name ="options";
	owner =noone;
	cmd =scr_options_cmd;
	//====系统运行变量
	cfg_path="game_options.ini";
	window =new class_window();
	audio=new class_audio();
	//封装为class后对外暴露的两个方法
	save=method(self,scr_options_save);
	load=method(self,scr_options_load);
}
#region //控制器，用于cmd方法导航，actor对子系统的系统概念的生命周期管理
///@function scr_object_pool_cmd
///@parma {int} _cmd
///@description 对象池指令分发器，支持生命周期控制
function scr_options_cmd(_cmd)
{
	switch(_cmd)
	{
		case SYSTEM_INIT: return scr_options_init();
		case SYSTEM_RECREATE: return scr_options_recreate();
		case SYSTEM_CLEAR: return scr_options_clear();
		case SYSTEM_DESTROY: return scr_options_destroy();
		case SYSTEM_REMOVE: return scr_options_remove();
		default: return false;
	}
	
}
function scr_options_init(){
	cfg_path=PATH.options;
	var _list=["window","audio"];
	load(_list);
	return true;
}
function scr_options_recreate()
{
	with owner
	{
		options=new class_options();
		options.owner=id;
		options.cmd(SYSTEM_INIT);
	}
	return true;
}
function scr_options_clear()
{
	return true;
}
function scr_options_destroy()
{
	delete owner.options;
	return true;
}
function scr_options_remove(){
	struct_remove(owner,"options");
	return true;
}
#endregion
#region //结构体方法
function scr_options_save()
{
	ini_open(cfg_path);
	window.save();
	audio._save();
	ini_close();
}
function scr_options_save(_list)
{
	if(!is_array(_list)) return false;
	ini_open(cfg_path);
	for(var i=0;i<array_length(_list);i++)
	{
		self[$ _list[i]]._save();
	}
	ini_close();
	return true;
}
function scr_options_load()
{
	if(!file_exists(cfg_path))
	{
		//save(_list);
		options_save();
		return true;
	}
	ini_open(cfg_path);

	/*
		for (var i=0;i<array_length(_list);i++)
	{
		self[$ _list[i]]._load();
	}
	*/
	window.load();
	audio._load();
	ini_close();
	return true;
}
function scr_options_load(_list){
	if(!is_array(_list)) return false;
	if(!file_exists(cfg_path))
	{
		save(_list);
		return true;
	}
	ini_open(cfg_path)
	for (var i=0;o<array_length(_list);i++)
	{
		self[$ _list[i]].load();
	}
	ini_close();
	return true;
}
#endregion