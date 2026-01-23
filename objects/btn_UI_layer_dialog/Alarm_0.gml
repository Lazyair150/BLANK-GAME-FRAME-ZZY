///@description 打字机效果
if !active exit;
var len_in=string_length(input);
var len_out=string_length(output);
if len_in>len_out
{
	output+=string_char_at(input,len_out+1);
	scr_set_UI_text(text_message,output);
}
alarm[0]=spd;