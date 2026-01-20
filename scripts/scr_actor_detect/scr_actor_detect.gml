function scr_actor_detect(){
	//不需要检测则推出
	if !actor_core.is_detect exit;
	//
	actor_core.detect();
	//从此刻起不在属于创建阶段-》后续系统添加进temp列表
	actor_core.is_create=false;
}