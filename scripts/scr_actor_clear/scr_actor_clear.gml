///@function scr_actor_clear
///@description 清空actor （不销毁）
/// 包括清空永久系统和临时系统。
function scr_actor_clear(){

	//清空永久系统数据
	actor_core.visit_perma(SYSTEM_CLEAR);
	//
	actor_core.visit_temp(SYSTEM_CLEAR);
	//
	out_pool=false;
}