///@description 按钮与层功能绑定（交互安全性）
//为避免未激活层的按钮响应点击
//再obj_button的步开始事件中添加层激活校验功能
//每一步都要检查一下当前所在的层是不是激活的层
active =(layer_get_name(layer)==UI.active_ui);

/*
var _layer="";
with obj_GameInstance_base
{
	_layer=UI.active_ui
}
if layer_get_name(layer)!=_layer active=false;
else active=true;
*/