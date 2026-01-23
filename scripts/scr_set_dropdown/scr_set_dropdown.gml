function scr_set_dropdown
(	_options,_func,owner=layer,_text=text,
	_w=sprite_width,_h=sprite_height,_dx=12,_dy=12)
{
	var _ui =layer_get_flexpanel_node("UI_DROPDOWN");
	var pannel =flexpanel_node_get_child(_ui,"DROPDDOWN");
	flexpanel_node_style_set_width(pannel,_w,flexpanel_unit.point);
	flexpanel_node_style_set_height(pannel,_h*array_length(_options),flexpanel_unit.point);
	flexpanel_node_style_set_position(pannel,flexpanel_edge.left,x,flexpanel_unit.point);
	flexpanel_node_style_set_position(pannel,flexpanel_edge.top,y,flexpanel_unit.point);
	with btn_UI_layer_dropdown
	{
		options = _options;
		func = _func;
		height = _h;
		dx =_dx;
		dy =_dy;
		owner_layer=owner;
		text=_text;
	}
}