//容器系统
event_inherited();
//实例池管理系统
system_object_pool();
//UI控制功能系统
system_UIlayer();
//将class_UIlayer注册为全局对象，任何组件都可以t通过UI系统修改UI组件状态，无序层层传递
#macro UI obj_GameInstance_base.UIlayer
//文件管理功能路径统一
file_path_init();
#macro PATH obj_GameInstance_base.file_path
//游戏设置功能
game_options();
//如此在任何地方想要访问设置中的audio和window，用SETTINGS就行了
#macro SETTINGS obj_GameInstance_base.options