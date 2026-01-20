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