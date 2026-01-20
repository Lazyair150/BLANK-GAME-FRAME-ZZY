function __check_ui_exists(_ui){
	if !array_contains(ui_layers,_ui)
	{
		show_error(string(_ui)+"层不存在！",true);
		return false;
	}
	return true;
}