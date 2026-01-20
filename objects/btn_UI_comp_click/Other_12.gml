///@description 左右移动
// You can write your code in this editor
var is_left=keyboard_check_pressed(ord("A"));
var is_right=keyboard_check_pressed(ord("D"));
var move_dir =is_right-is_left;
if move_dir!=0;
{
	var target_btn = (move_dir >0)
		? (btn_right >= 0 ? btn_right :UI.active_btn)
		: (btn_left >= 0 ? btn_left :UI.active_btn)
	if target_btn !=UI.active_btn
	{
		UI.active_btn =target_btn;
		running=true;
	}
}