///@description 左右滑动
// You can write your code in this editor
var is_left=keyboard_check_pressed(ord("A"));
var is_right=keyboard_check_pressed(ord("D"));
var move_dir=is_right-is_left;
if (is_left||is_right)
{
	pc =camp(pc+move_dir*pc_step,0,100);
	key_holding =true;
}
else if key_holding
{
	key_holding=false;
	event_user(0);
}