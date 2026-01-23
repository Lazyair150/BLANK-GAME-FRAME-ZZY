///@function system_UIlayer
///@description 创建UI层管理系统
function system_UIlayer(){
	UIlayer=new class_UIlayer();
	UIlayer.owner=id;
	UIlayer.cmd(SYSTEM_INIT);
	actor_core.add(UIlayer);
}
#region //UI层系统构造体
///@function class_UIlayer
///@description UI层管理器结构体定义
function class_UIlayer() constructor{ 
	name ="UIlayer";
	owner =noone;
	cmd =scr_UIlayer_cmd;
	//====变量====
	ui_layers=[]; //ui层列表
	active_ui=""; //当前ui
	ui_history=[]; //ui历史栈
	active_btn = 0;//当前按钮序号
	btn_history = [];//按钮历史记录栈
	//====方法====
	get_names =scr_UIlayer_get_names;
	layers_invisible=scr_UIlayer_layers_invisible;
	ui_push =scr_UIlayer_ui_push;
	ui_pop =scr_UIlayer_ui_pop;
	ui_change =scr_UIlayer_ui_change;
}
#endregion
#region //控制器
///@function scr_UIlayer_cmd
///@parma {int} _cmd
///@description 子系统生命周期管理
function scr_UIlayer_cmd(_cmd){
	switch(_cmd)
	{
		case SYSTEM_INIT: return scr_UIlayer_init();
		case SYSTEM_RECREATE: return scr_UIlayer_recreate();
		case SYSTEM_CLEAR: return scr_UIlayer_clear();
		case SYSTEM_DESTROY: return scr_UIlayer_destroy();
		case SYSTEM_REMOVE: return scr_UIlayer_remove();
		default : return false 
	}
}

function scr_UIlayer_init(){
	ui_layers=get_names();
	layers_invisible();
	//ui_push("UI_START");
	ui_push(owner.init_RoomUI);
	return true;
}
function scr_UIlayer_recreate(){
	with owner 
	{
		UIlayer =new class_UIlayer();
		UIlayer.owner=id;
		UIlayer.cmd(SYSTEM_INIT);
	}
	return true;
}
function scr_UIlayer_clear(){
	layers_invisible();
	active_ui="";
	return true;
}
function scr_UIlayer_destroy(){
	delete owner.UIlayer;
	return true;
}
function scr_UIlayer_remove()
{
	struct_remove(owner,"UIlayer");
	return true;
}
#endregion
//公用验证函数，在核心操作前调用
function __check_ui_exists(_ui){
	if !array_contains(ui_layers,_ui)
	{
		show_error(string(_ui)+"层不存在！",true);
		return false;
	}
	return true;
}
#region //结构体方法
//读取所有UI层,从层类型中，筛选加载有效UI层，排除非UI层
function scr_UIlayer_get_names(){
	var layers=layer_get_all();
	var arr=[];
	for (var i=0;i<array_length(layers);i++)
	{
		var lid =layers[i];
		if layer_get_type(lid) == layer_type_ui_display
			array_push(arr,layer_get_name(lid));
	}
	return arr;
}
//隐藏所有UI层，UI切换的基础，通过”先隐藏所有，再显示目标"的逻辑
//避免多UI层重叠显示，确保界面整洁
function scr_UIlayer_layers_invisible()
{
	for(var i=0;i<array_length(ui_layers);i++)
		layer_set_visible(ui_layers[i],false);
	return true;
}
//推入UI（压栈），适用于”层级跳转“场景（如从主菜单进入设置界面、从游戏界面打开背包）
//后续可通过ui_pop回溯到上一级界面
function scr_UIlayer_ui_push(_ui)
{
	if !__check_ui_exists(_ui) return false;
	array_push(ui_history,active_ui);
	array_push(btn_history,active_btn);
	layer_set_visible(_ui,true);
	active_ui=_ui;
	active_btn=0;
	return true;
}
//弹出UI（出栈），弹出逻辑严格依赖历史栈，确保回溯路径的准确性
//若历史栈为空（初始界面）则不执行操作
function scr_UIlayer_ui_pop()
{
	if (active_ui!="") layer_set_visible(active_ui,false);
	var _ui="";
	var _btn=0;
	if(array_length(ui_history)>0)
	{
		_ui=array_pop(ui_history);
		_btn=array_pop(btn_history);
		layer_set_visible(_ui,true);
	}
	active_ui=_ui;
	active_btn=_btn;
	return true;
}
//切换UI（更改激活界面），直接替换当前激活UI，不将UI压入历史栈，适用于“无回溯需求：的场景
//如游戏开始界面切换到游戏HUD、游戏结束界面切换到主菜单
function scr_UIlayer_ui_change(_ui){
	if !__check_ui_exists(_ui) return false;
	if (active_ui!="")layer_set_visible(active_ui,false);
	layer_set_visible(_ui,true);
	active_ui=_ui;
	active_btn=0;
	return true;
}
	