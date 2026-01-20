//将系统属性设为零，关闭默认动画机制
//所有帧关系由代码接管
//扩展system_anim
function system_anim(_data){
	image_speed=0;
	//animator =new class_animator(_data);
	animator =new class_animator(_data,noone,id);//传入对象ID，用于对序列位置绑定
}
//动画播放器构造函数：class_animator
function class_animator(_data,_state,_id) constructor {
	//=====数据存储====
	data =_data; //动画合集数据
	anim_name=""; //当前动画状态名称
	//anime=noone; //当前动画配置（loop+line+event)
	anim =data[$ anim_name]
	
	//============播放状态
	frame_index =0; //当前帧索引（对应时间线，frame数组）
	frame_timer=0;//当前帧计时（累计当前帧已播放时间）
	finished=false; //非循环动画结束标记
	
	//=============序列播放相关
	owner =_id;//绑定序列对象所属ID
	seq_inst=noone;//序列实例（初始为无）
	seq_layer =layer_create(-_id.y);//创建序列专属图层（按y坐标排序
	seq_hestory={};//序列实例缓存（复用已创建的序列）
	seq_spd =0;//序列播放速度
	
	//=========方法绑定
	play=method(self,scr_anim_play); //切换动画状态
	update=method(self,scr_anim_update);//更新动画帧
	get=method(self,scr_anim_get_frame);//获取当前动画帧数据
}
//无缝切换动画
function scr_anim_play(_name)
{
	if (anim_name == _name) return false;
	//更新动画状态
	anim_name =_name;
	anim=data[$ _name];
	frame_index =0;
	frame_timer=0;
	finished =false;
	//切换前隐藏当前序列（若存在
	if (seq_inst!=noone) {
		layer_sequence_xscale(seq_inst,0);//播放为0，隐藏序列
		layer_sequence_pause(seq_inst);//暂停序列播放
		seq_inst =noone;
		seq_spd=0;
	}
	//判断是否为序列动画（非结构化时间线）
	if !is_struct(anim.line) anim_seq_play(_name);
	return true;
}
//
function anim_seq_play(_name)
{
	if seq_history[$ _name] ==undefined
	{
		seq_inst=layer_sequence_create(
		seq_layer,owner.x,owner.y,anim.line);
		seq_history[$ _name]=seq_inst;//缓存序列实例
	}
	else
	{
		seq_inst=seq_history[$ _name];
		layer_sequence_xscale(seq_inst,owner.image_xscale);//回复播放
		layer_sequence_play(seq_inst);//播放序列
		layer_sequence_headpos(seq_inst,0);//重复序列至起始帧
	}
}
function scr_anim_update(_spd)
{
	if(!anim) return false;
	_spd=clamp(_spd,-5,5)*anim.spd;
	if seq_inst ==noone
	anim_line_update(_spd);
	//序列动画更新：同步速度、位置、图层深度
	else anim_seq_update(_spd);
	return true;
}
function anim_seq_update(_spd)
{
	if layer_sequence_is_finished(seq_inst) finished =true;
	if seq_spd == _spd return false;
	if _spd ==0 layer_sequence_play(seq_inst);
	else
	{
		if layer_sequence_is_paused(seq_inst)
			layer_sequence_play(seq_inst);
		layer_sequence_speedscale(seq_inst,abs(_spd));
		layer_sequence_headdir(seq_inst,sign(_spd));
	}
	seq_spd=_spd;
	return true;
}

//更新动画帧
//_spd为速度比例正播放负反播放，速度限制clamp区间，防止速度过快导致动画跳帧，流畅保证
function scr_anim_update(_spd)
{
	if (!anim) return false;
	_spd=clamp(_spd,-5,5)*anim._spd;
	anim_line_update(_spd);
	return true;
}
function anim_line_update(_spd){
	if (!anim||_spd ==0)return false;//无动画或速度为0，不更新
	frame_timer+=3600/(_spd*room_speed);//累积帧计时器
	if (_spd >0) return anim_line_update_forward();//正向播放
	else if (_spd<0) return anim_line_update_backward();//反向播放
	return false;
}
//正向播放更新
function anim_line_update_forward()
{
	var line =anim.line;
	var frames =line.frame;
	var tf =line.total_frames;
	var changed=false;//帧切换标记（用于触发事件）
	//帧计时器达到当前帧时长，切换至下一帧
	while (frame_timer >=frames[frame_index][2])
	{
		frame_timer-=frames[frame_index][2];
		frame_index++;
		changed=true;
		//帧越界处理
		if (frame_index >=tf){
			if (anim.loop) frame_index =0; //循环动画：回绕至第一帧
			else {//非循环动画：定格在最后一帧
				frame_index =ft-1;
				frame_timer =frames[frame_index][2];
				finished =true; //标记动画结束
				break;
			}
		}
	}
	return changed;//返回是否发生帧切换
}
//反向播放更新
function anim_line_update_backforward()
{
	var line =anim.line;
	var frames =line.frame;
	var changed=false;
	//帧计时器达到当前帧时长，切换至上一帧
	while (frame_timer<0)
	{
		frame_index--;
		changed=true;
		//帧越界处理
		if (frame_index <0){
			if (anim.loop) frame_index =line.total_frames-1; //循环动画：回绕至最后一帧
			else {//非循环动画：定格在最后一帧
				frame_index =0;
				frame_timer =0;
				finished =true; //标记动画结束
				break;
			}
		}
		frame_timer +=frames[frame_index][2];
	}
	return changed;//返回是否发生帧切换
}
//获取当前帧数据，支持多方向精灵
//更新拿取序列实例
function scr_anim_get_frame(_dir){
	//序列动画，返回序列实例
	if (seq_inst!=noone) return [noone,0,seq_inst];
	//普通动画，与前文一致的帧数据获取逻辑
	var line =anime.line;
	var f = line.frame[frame_index];//获取当前帧配置
	var set_id=f[0];//精灵集索引
	var frame_id=f[1];//帧索引
	var sprite_set =line.sprite_sets[set_id];//获取对应的精灵集
	//多方向支持，循环索引适配（如0=右，1=左，2=上，3=下）
	var max_sprites =array_length(sprite_set);
	var sprite =sprite_set[_dir mod max_sprites];
	return [sprite,frame_id,noone];//返回【精灵资源，帧索引】,供绘制使用
}
//动画系统统一更新函数：system_anim_update
function system_anim_update(_xscale,_spd,_state=state,_dir=0){
	animator.play(_state);//切换至目标动画状态
	animator.update(_spd);//更新动画帧
	var anim=animator.get(_dir);//获取当前数据
	sprite_index =anim[0];//赋值精灵资源
	image_index=anim[1];//赋值帧索引
	if anim[2]!=noone
	{
		layer_sequence_xscale(anim[2],_xscale);
		layer_sequence_x(anim[2],x);
		layer_sequence_y(anim[2],y);
		layer_depth(animator.seq_layer,-y);
	}
}