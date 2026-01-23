///@function scr_actor_delete
///@param {string}  message
///@description 在这个系统中如何销毁一个容器
//在被销毁前端调用，该容器如果不是通过对象池销毁或者不合法
//回收前进行身份验证，通过后会对所有的临时和常驻系统发送1DESTROY的销毁命令
function scr_actor_delete(){

	if out_pool||is_actor
	{
		show_message($"{id}需要用对象池函数销毁");
		show_error("",1);
	}
	actor_core.visit_perma(SYSTEM_DESTROY);
	actor_core.visit_temp(SYSTEM_DESTROY);
}