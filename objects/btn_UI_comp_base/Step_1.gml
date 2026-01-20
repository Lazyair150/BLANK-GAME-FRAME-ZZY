active = (layer_get_name(layer) == UI.active_ui);
if(!active) exit;

//区域
var x1=x;
var y1=y;
var x2=x+sprite_width;
var y2=y+sprite_height;

//悬停判断
mouse_in=point_in_rectangle(mouse_x,mouse_y,x1,y1,x2,y2);

//悬停时激活按钮
if mouse_in UI.active_btn =index;

//是否被选中
selected = (UI.active_btn == index);