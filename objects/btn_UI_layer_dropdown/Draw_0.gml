draw_self();
draw_set_font(fnt_1);
draw_set_colour(c_black);
draw_set_halign(fa_center);
for (var i=0;i<array_length(options);i++)
{
	if 1==index draw_rectangle_outline(x,y+i*height,sprite_width,height,8);
	var draw_x=x+sprite_width/2;
	var draw_y=y+dy+i*height;
	draw_text(draw_x,draw_y,options[i].label);
}
draw_set_halign(fa_left);