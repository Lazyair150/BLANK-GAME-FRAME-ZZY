///@function scr_actor_detect
///@description Actor 系统重复检测
/// 在第一次加载后锁定系统创建状态，防止重复系统名导致错误。
function scr_actor_detect(){
	//不需要检测则推出
	if !actor_core.is_detect exit;
	//===== 2. 执行重复检测 =====
	actor_core.detect();
	//从此刻起不在属于创建阶段-》后续系统添加进temp列表
	actor_core.is_create=false;
}