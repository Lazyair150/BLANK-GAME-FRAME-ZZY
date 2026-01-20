function scr_actor_delete(){

	if out_pool||is_actor
	{
		show_message($"{id}需要用对象池函数销毁");
		show_error("",1);
	}
	actor_core.visit_perma(SYSTEM_DESTROY);
	actor_core.visit_temp(SYSTEM_DESTROY);
}