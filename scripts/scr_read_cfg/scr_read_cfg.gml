///@的description 读取配置方法
function scr_read_cfg(_label,val,_cfg=global.configs){
	if _cfg[$ _label]!=undefined
	_val =_cfg[$ _label];
	return _val;
}