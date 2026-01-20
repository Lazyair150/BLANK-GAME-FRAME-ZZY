if timer<=0 exit;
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