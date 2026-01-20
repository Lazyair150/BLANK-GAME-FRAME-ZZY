///@description 封装序列的暂停与恢复功能
function anim_seq_ctrl(_state){
	switch(_state)
	{
		case "PAUSE"://暂停所有序列
			with(all)
			{
				//无动画播放器的对象全跳过
				if (self[$ "animator"]==undefined) continue;
				if (animator.seq_inst !=noone){
					layer_sequence_xscale(animator.seq_inst,0);//隐藏序列
					layer_sequence_pause(animator.seq_inst);//暂停播放
				}
			}
			break;
		case "RESUME"://恢复所有序列
			with(all)
			{
				if (self[$ "animator"] ==undefined) continue;
				if (animator.seq_inst !=noone){
					layer_sequence_xscale(animator.seq_inst,image_xscale);//恢复播放与方向
				layer_sequence_play(animator.seq_inst);//恢复播放速度
				}
			}
			break;
		default:
			//code here
			break;
	}
}