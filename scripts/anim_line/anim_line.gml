///@description 动画线，操作动画节点
#macro ANIM_LINE_OPEN anim_line([
#macro ANIM_LINE_CLOSE ])
function anim_line(_nodes=[]){
	var sprite_sets =[];
	var sprite_keys=[]; //精灵集去重key
	var frame =[]; //合并后的帧数据
	
	var time =0;//当前时间轴指针（累计帧时间）
	
	for (var n=0,nl=array_length(_nodes);n<nl;n++)
	{
		var node =_nodes[n];
		var _key=string(node[0]);
		
		//精灵去重
		var set_id =array_get_index(sprite_keys,_key);
		if (set_id<0)
		{
			array_push(sprite_keys,_key);
			array_push(sprite_sets,node[0]);
			set_id =array_length(sprite_sets)-1;
		}
		
		//==展开anim_node为逐帧数据
		var idx =node[1];
		var len =node[2];
		
		for(var f=0,fl=array_length(idx);f<fl;f++)
		{
			array_push(
				frame,
				[
					set_id, //sprite set index
					idx[f], //frame index
					len[f], //frame length
					time //frame time
				]
			);
			time+=len[f];
		}
	}
	var total_frames =array_length(frame);
	
	return {
		sprite_sets : sprite_sets,
		frame		: frame,
		total_frames: total_frames,
		total_time	: time
	};
}
