///@description 鼠标滑动
// You can write your code in this editor
pc = clamp((mouse_x-x)/sprite_width*100,0,100);
mouse_holding=true;
if mouse_check_button_released(mb_left)
{
	mouse_holding=false;
	event_user(0);
}
running=false;