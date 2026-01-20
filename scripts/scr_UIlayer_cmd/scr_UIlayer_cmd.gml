function scr_UIlayer_cmd(_cmd){
	switch(_cmd)
	{
		case SYSTEM_INIT: return scr_UIlayer_init();
		case SYSTEM_RECREAT: return scr_UIlayer_recreate();
		case SYSTEM_CLEAR: return scr_UIlayer_clear();
		case SYSTEM_DESTROY: return scr_UIlayer_destroy();
		case SYSTEM_REMOVE: return scr_UIlayer_remove();
	}
	return false;
}

function scr_UIlayer_init(){
	ui_layers=get_names();
	layers_invisible();
	//ui_push("UI_START");
	ui_push(owner.init_RoomUI);
	return true;
}
function scr_UIlayer_recreate(){
	with owner 
	{
		UIlayer =new class_UIlayer();
		UIlayer.owner=id;
		UIlayer.cmd(SYSTEM_INIT);
	}
	return true;
}
function scr_UIlayer_clear(){
	layers_invisible();
	active_ui="";
	return true;
}
function scr_UIlayer_destroy(){
	delete owner.UIlayer;
	return true;
}
function scr_UIlayer_remove()
{
	struct_remove(owner,"UIlayer");
	return true;
}