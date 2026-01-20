function system_UIlayer(){
	UIlayer=new class_UIlayer();
	UIlayer.owner=id;
	UIlayer.cmd(SYSTEM_INIT);
	actor_core.add(UIlayer);
}