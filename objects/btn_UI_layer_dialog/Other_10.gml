if !active exit;
var len_in=string_length(input);
var len_out=string_length(output);
if len_in>len_out
{
	//output=input
	output+=string_char_at(input,len_out+1);
	scr_set_UI_text(text_message,output);
}
else
{
	output="";
	input="";
	scr_set_UI_text(text_message,output);
	if dialog.next=="end"
	{
		scr_UI_switch("","POP","RESUME");
	}
	else
	{
		scr_load_DIALOG(dialog.next);
	}
}
running=true;
active=false;
