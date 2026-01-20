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
	var _list=["window","audio"];
	options.load(_list);
	*/
	options=new class_options();
	options.owner=id;
	options.cmd(SYSTEM_INIT);
	actor_core.add(options);
}
function class_options() constructor{
	/*
	cfg_path ="game_options.ini";
	window=new class_window();
	audio=new class_audio();
	save=method(self,scr_options_save);
	load=method(self,scr_options_load);
	*/
	name ="options";
	owner =noone;
	cmd =scr_options_cmd;
	//
	cfg_path="game_options.ini";
	window =new class_window();
	audio=new class_audio();
	save=method(self,scr_options_save);
	load=method(self,scr_options_load);
}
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
		options_save();
		return true;
	}
	ini_open(cfg_path);
	audio._load();
	ini_close();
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
