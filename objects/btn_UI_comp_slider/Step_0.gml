if !active exit;
running =false;

if mouse_check_button_pressed(mb_left)
{
	if mouse_in&&!key_holding mouse_holding=true;
}
else if mouse_holding event_user(2);
else if selected 
{
	if !mouse_in &&!key_holding event_user(1);
	if !running event_user(3);
}
else if key_holding
{
	key_holding=false;
	event_user(0);
}