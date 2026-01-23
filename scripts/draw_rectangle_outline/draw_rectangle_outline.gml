///@description 按钮悬停显示方法,绘制镂空矩形
function draw_rectangle_outline(_x,_y,_w,_h,border,col=c_black){
	//外框颜色
	draw_set_colour(col);
	//上
	draw_rectangle(_x,_y,_x+_w,_y+border,false);
	//下
	draw_rectangle(_x,_y+_h-border,_x+_w,_y+_h,false);
	//左
	draw_rectangle(_x,_y+border,_x+border,_y+_h-border,false);
	//右
	draw_rectangle(_x+_w-border,_y+border,_x+_w,_y+_h-border,false);
	//恢复默认值
	draw_set_colour(c_black);
}