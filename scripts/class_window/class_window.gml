#region //窗口设置类构造
///@function class_window
///@description 
function class_window() constructor{
	//定义options数组，label文本，value对应数组
	options=[{label:"1600x900",value:[1600,900]},
			{label:"1280x720",value:[1280,720]},
			{label:"960x540",value:[960,540]}];
	//size=options[0];
	//配置读写方式导致修改
	size=variable_clone(options[0]);//记录当前分辨率选中的选项
	set=method(self,scr_set_window);
	_save=method(self,scr_window_save);
	_load=method(self,scr_window_load);
	
}
#endregion
#region //构造体方法
///@function scr_set_window
///@description 实际改变窗口大小的方法
function scr_set_window(item){
	var _w=item.value[0];
	var _h=item.value[1];
	window_set_size(_w,_h);
	size=variable_clone(item);
	return item.label;
}
///@function scr_window_save
///@description 将配置写入到文件中
function scr_window_save(){
	ini_write_string("window","w",size.value[0]);
	ini_write_string("window","h",size.value[1]);
	return true;
}
///@function scr_window_load
///@description 读取配置并应用变量
function scr_window_load()
{
	var _w =ini_read_real("window","w",size.value[0]);
	var _h =ini_read_real("window","h",size.value[1]);
	var _label =$"{_w}x{_h}";
	for (var i=0;i<array_length(options);++i)
	{
		if (_label == options[i].label)
		{
			set({label:_label,value : [_w,_h]});
			break;
		}
	}
	return true;
}
#endregion