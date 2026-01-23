///@description 读取对话脚本
function scr_load_json(_path){
	var buf =buffer_load(_path);
	var json=buffer_read(buf,buffer_string);
	buffer_delete(buf);
	return json_parse(json);
}