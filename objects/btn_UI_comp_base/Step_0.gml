if !active exit;
running =false;
if mouse_check_button_pressed(mb_left)
{
	if mouse_in event_user(0);
}
else if selected
{
	if keyboard_check_pressed(vk_space) event_user(0);
	else if !mouse_in event_user(1);
}