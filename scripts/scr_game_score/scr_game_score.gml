///@description 角色金币时间排行榜使用
function scr_game_score(_coin,_time){
	//var _path="game_score.ini";
	var _path=PATH.scores;
	var MAX_RANK=3;
	var scores = [];
	var rank=-1;
	//====
	//无文件时创建存档文件
	if(!file_exists(_path))
	{
		ini_open(_path);
		ini_write_string("coin_catch","count",MAX_RANK);
		ini_write_string($"record_{0}","coin",_coin);
		ini_write_string($"record_{0}","time",_time);
		scores = [[_coin,_time]];
		for (var i=1;i<MAX_RANK;i++)
		{
			ini_write_string($"record_{i}","coin",0);
			ini_write_string($"record_{i}","time",0);
			array_push(scores,[0,0]);
		}
		ini_close();
		return [scores,0];
	}
	//=====
	ini_open(_path);
	//=====
	//读取排行榜文件
	MAX_RANK =ini_read_real("coin_catch","count",MAX_RANK);
	for (var i=0;i<MAX_RANK;i++)
	{
		var c=ini_read_real($"record_{i}","coin",0);
		var t=ini_read_real($"record_{i}","time",0);
		array_push(scores,[c,t]);
	}
	//====
	//对排行榜排序
	for(var i=0;i<MAX_RANK;i++)
	{
		if _coin>=scores[i][0]
		{
			if _coin=scores[i][0]&&_time>=scores[i][1] i+=1;
			if i<MAX_RANK
			{
				array_insert(scores,i,[_coin,_time]);
				array_pop(scores);
				rank=i;
				break;
			}
		}
	}
	//====
	//写入排行榜
	ini_write_string("coin_catch","count",MAX_RANK);
	for (var i=0;i<MAX_RANK;i++)
	{
		ini_write_string($"record_{i}","coin",scores[i][0]);
		ini_write_string($"record_{i}","time",scores[i][1]);
	}
	//====	
	ini_close();
	return [scores,rank]
	//
	
}