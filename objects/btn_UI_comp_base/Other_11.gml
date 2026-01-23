///@description 上下移动对话的回答选择事件可以使用
// You can write your code in this edditor
var is_up=keyboard_check_pressed(ord("W"));
var is_down=keyboard_check_pressed(ord("S"));
var move_dir=is_down-is_up;
if move_dir !=0
{
	var target_btn =(move_dir>0)
		? (btn_next < 0 ? UI.active_btn +1 : btn_next)
		: (btn_last <0 ? UI.active_btn -1 : btn_last);
	UI.active_btn =target_btn;
	running =true;
}