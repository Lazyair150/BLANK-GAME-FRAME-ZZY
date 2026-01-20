function scr_UIlayer_get_names(){
	var layers=layers_get_all
	var arr=[];
	for (var i=0;i<array_length(layers);i++)
	{
		var lid =layers[i];
		if layer_get_type(lid) ==layer_type_ui_display
			array_push(arr,layer_get_names(lid));
	}
	return arr;
}
function scr_UIlayer_layers_invisible()
{
	for(var i=0;i<array_length(ui_layers);i++)
		layer_set_visible(ui_layers[i],false);
	return true;
}
function scr_UIlayer_ui_push(_ui)
{
	if !__check_ui_exists(_ui) return false;
	array_push(ui_history,active_ui);
	array_push(btn_history,active_btn);
	layer_set_visible(_ui,true);
	active_ui=_ui;
	active_btn=0;
	return true;
}
function scr_UIlayer_ui_pop()
{
	if (active_ui!="")layer_set_visible(active_ui,false);
	var _ui="";
	var _btn=0;
	if(array_length(ui_history)>0)
	{
		_ui=array_pop(ui_history);
		_btn=array_pop(btn_history);
		layer_set_visible(_ui,true);
	}
	active_ui=_ui;
	active_btn=_btn;
	return true;
}
function scr_UIlayer_ui_change(_ui){
	if !__check_ui_exists(_ui) return false;
	if (active_ui!="")layer_set_visible(active_ui,false);
	layer_set_visible(_ui,true);
	active_ui=_ui;
	active_btn=0;
	return true;
}
	