///@description 名字意为option按钮触发的事件，随后将设置系统load载入，不是初始化，是涉及文佳读写
///@description OPTION系统初始化和其他系统是一样的在GI中
///@description 设置菜单入口与主菜单和暂停菜单绑定
///@description 添加菜单入口用于切换至设置菜单并初始化菜单
function scr_btn_OPTION()
{
	scr_UI_switch("UI_OPTION","PUSH");
	//UI入栈后初始化菜单配置
	scr_load_OPTION();
	return true;
}