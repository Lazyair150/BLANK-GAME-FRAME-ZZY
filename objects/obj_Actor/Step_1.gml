//容器步开始事件
//对容器状态进行检测
//1.检查系统的注册状态
scr_actor_detect();
//2.检查容器是否需要回收
if !out_pool scr_object_pool_push(id,pool_owner);
//谁在使用scr_actor_clear和scr_actor_recreate?