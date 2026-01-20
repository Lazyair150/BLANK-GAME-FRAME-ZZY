/*
var _layer="";
with obj_GameInstance_base
{
	_layer=UI.active_ui
}
if layer_get_name(layer)!=_layer active=false;
else active=true;
*/
active =(layer_get_name(layer)==UI.active_ui);