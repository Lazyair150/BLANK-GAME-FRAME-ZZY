#region //声音设置类构造
///@function class_audio
///@description 声音设置类构造
function class_audio() constructor {
	options=[0,1];//音量最大最小值
	volume={label:"100",value:1};
	set=method(self,scr_audio_set);
	_save=method(self,scr_audio_save);
	_load=method(self,scr_audio_load);
}
#endregion
#region //构造体方法
function scr_audio_set(_val)
{
	_val=round(_val*10)/10;
	_val=clamp(_val,options[0],options[1]);
	volume={label:$"{_val*100}",value:(_val)};
	audio_master_gain(volume.value);
	return volume.label;
}
///@function scr_audio_save
///@description 将配置写入到文件中
function scr_audio_save()
{
	ini_write_real("audio","volume",volume.value);
	return true;
}
///@function scr_audio_load
///@description 读取配置并应用变量
function scr_audio_load()
{
	var _vol=ini_real("audio","volume",volume.value);
	set(_vol);
	return true;
}
#endregion