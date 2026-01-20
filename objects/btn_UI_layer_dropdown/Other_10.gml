///@description 功能触发
//You can write your code on this editor
scr_UI_switch("","POP");
if index>=0
{
	var _item=options[index];
	var _str=func(_item);
	scr_set_UI_text(text,_str,owner_layer);
}
running =true;
active =false;