///@description 上下移动
//You can write your code on this editor
var is_up=keyboard_check_pressed(ord("W"));
var is_down=keyboard_check_pressed(ord("S"));
var move_dir=is_down-is_up;
if move_dir !=0
{
	var len=array_length(options);
	index =(index +(move_dir > 0 ? 1 : -1) +len)mod len;
	UI.active_btn=index;
	running=true;
}