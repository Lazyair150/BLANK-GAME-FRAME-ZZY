function scr_anim_pawn_move(){

	if x-xprevious!=0
	{
		image_xscale=sign(x-xprevious);
		image_speed=1;
	}
	else
	{
		image_index=0;
		image_speed=0;
	}
	if image_index>=3 image_index=0;
}