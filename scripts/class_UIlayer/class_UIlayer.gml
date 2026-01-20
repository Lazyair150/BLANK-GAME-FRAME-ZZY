function class_UIlayer() constructor{ 
	name ="UIlayer";
	owner =noone;
	cmd =scr_UIlayer_cmd;
	//
	ui_layers=[]; //ui层列表
	active_ui=""; //当前ui
	ui_history=[]; //ui历史栈
	active_btn = 0;//当前按钮序号
	btn_history = [];//按钮历史记录栈
	//
	get_names =scr_UIlayer_get_names;
	layers_invisible=scr_UIlayer_layers_invisible;
	ui_push =scr_UIlayer_ui_push;
	ui_pop =sec_UIlayer_ui_pop;
	ui_change =scr_UIlayer_ui_change;
}