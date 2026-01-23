if !active exit;
scr_UI_switch("","POP")
if index>=0
{
	var _item=options[index];
	var _str=func(_item);
	scr_set_UI_text(text,_str,owner_layer);
}