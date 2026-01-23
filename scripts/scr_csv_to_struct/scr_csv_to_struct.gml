///@description 数据反序列化脚本，使用在GM中
function scr_csv_to_struct(_path){
	var result=[];
	var line="";
	var file=file_text_open_read(_path);
	//=====表头（字段名）====
	line=string_trim(file_text_readln(file));
	var header=string_split(line,",");
	//====第二行:类型=====
	line=string_trim(file_text_readln(file));
	var types =string_split(line,",");
	//===数据===
	while(!file_text_eof(file))
	{
		line=string_trim(file_text_readln(file));
		if (line=="") continue;
		var row =string_split(line,",");
		var data={};
		//从第一列开始（跳过object名
		for(var i=1;i<array_length(header);i++)
		{
			var val=row[i];
			switch(string_trim(types[i]))
			{
				case "real":
				case "bool":
					data[$header[i]]=real(val);
					break;
				default:
					data[$header[i]]=val;
			}
		};
		//第零行作为key
		result[$row[0]]=data;
	}
	file_text_close(file);
	return result;
}