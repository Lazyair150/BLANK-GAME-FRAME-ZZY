function scr_actor_recreate(_id=self){
	with _id.actor_core 
	{
		//
		visit_perma(SYSTEM_RECREAT);
		//
		visit_temp(SYSTEM_DESTROY);
		//
		visit_temp(SYSTEM_REMOVE);
		//
		temp =[[],0];
		//
		array_resize(names,perma[SYS_SIZE]);
	}
}