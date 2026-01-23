///@function scr_actor_recreate
///@description Actor 重新创建流程
/// 通过重建永久系统+销毁临时系统的方式刷新整个 Actor 状态。
function scr_actor_recreate(_id=self){
	with _id.actor_core 
	{
		//===== 1. 重建永久系统 =====
		visit_perma(SYSTEM_RECREATE);
		//===== 2. 销毁所有临时系统 =====
		visit_temp(SYSTEM_DESTROY);
		//===== 3. 完全移除临时系统结构 =====
		visit_temp(SYSTEM_REMOVE);
		//===== 4. 重置 temp 列表 =====
		temp =[[],0];
		//===== 5. 名称数组裁剪至永久系统长度 =====
		array_resize(names,perma[SYS_SIZE]);
	}
}