///@description 动画节点
///@description _sprite_arr:精灵集数组（一个精灵spr_player由四帧组成），_index_arr:帧索引或帧区间[[精灵1的帧起点,终点]，[精灵2的帧起点,终点]]，
///@description _length_arr:每一帧对应持续时间（以step或frame为单位
//最终返回一个结构数组，可以确定一段动画中帧的分布和持续时间
function anim_node(_sprite_arr=[],_index_arr=[0],_length_arr=[1]){
	if (array_length(_index_arr)!=array_length(_length_arr))
	show_error("anim:_node:index_array != length_array",true);
	var out_index =[];
	var out_length=[];
	//循环内是对每一帧进行的操作
	for (var i=0;i<array_length(_index_arr);i++)
	{
		var _start,_end;
		if (!is_array(_index_arr[i])) //单帧->区间统一管理
		{
			_start =_index_arr[i];
			_end =_index_arr[i];
		}
		else
		{
			_start =_index_arr[i][0];
			_end =_index_arr[i][1];
		}
		
		var len =max(1,_length_arr[i]);
		//正反向自动展开
		//通过sign()函数计算帧序列步长，无序额外参数即可支持反向播放，
		//适用于镜像攻击、事时间回溯、倒放特效等场景
		var _step=sign(_end-_start);
		//帧长度与时间解耦
		//每帧独立配置持续时间，支持非均匀动画节奏（如蓄力动作长帧停留、重击动作短帧快速切换）
		//比传统image_speed倍数控制更灵活
		for (var f =_start;;f+=_step)
		{
			array_push(out_index,f);
			array_push(out_length,len);
			if(_step == 0 || f ==_end) break; //单帧或到达终点
		}
	}
	return [_sprite_arr,out_index,out_length];
}