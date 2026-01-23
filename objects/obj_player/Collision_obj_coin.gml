///@description 碰撞交互逻辑，算是游戏逻辑模式的一种，碰撞应该作为单独的
//系统模块进行区分，但是这里就不了
if timer<=0 exit;
//这段有何用？赋值？也没用得到
coin=other.coin;
with other
{
	scr_object_pool_push(id,pool_owner);
}
if other.object_index==obj_chest
{
	timer=min(100,timer+other.cd);
}
if other.object_index==obj_boom
{
	timer=max(0,time+other.cd);
}