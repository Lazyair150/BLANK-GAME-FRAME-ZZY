function class_window() constructor{
	options=[{label:"1600x900",value:[1600,900]},
			{label:"1280x720",value:[1280,720]},
			{label:"960x540",value:[960,540]}];
	size=variable_clone(option[0]);
	set=method(self,scr_set_window);
	_save=method(self,scr_window_save);
	_load=method(self,scr_window_load);
	
}
function scr_window_save(){
	ini_write_string("window","w",size.value[0]);
	ini_write_string("window","h",size.value[1]);
	return true;
}
function scr_window_load()
{
	var _w =ini_read_real("window","w",size.value[0]);
	var _h =ini_read_real("window","h",size.value[1]);
	var _label =$"{_w}x{_h}";
	for (var i=0;i<array_length(options);i++)
	{
		if (_label == options[i].label)
		{
			set({label:_label,value : [_w,_h]});
			break;
		}
	}
	return true;