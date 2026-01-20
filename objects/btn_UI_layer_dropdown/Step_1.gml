active =(layer_get_name(layer)==UI.active_ui);
if (!active) exit;
index =UI.active_btn;
//区域
var x1=x;
var y1=y;
var x2=x+sprite_width;
var y2=y+sprite_height;
//悬停判断
mouse_in =point_in_rectangle(mouse_x,mouse_y,x1,y1,x2,y2);

//悬停时激活按钮
if mouse_in
{
	index=floor((mouse_y-y1)/height);
	UI.active_btn=index;
}
