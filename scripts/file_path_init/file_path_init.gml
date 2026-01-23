///@description 集中定义配置文件、积分数据、对话资源等核心文件的存储路径，并通过宏的定义简化全局调用
function file_path_init(){
	file_path=
	{
		options : "game_options.ini",
		scores : "game_score.ini",
		config : "coin_catch.csv",
		dialog: "dialog.json"
	};
}
