function scr_btn_set_audio(_pc){
	_pc=SETTINGS.audio.set(_pc/100)*100;
	scr_add_option("audio");
	return _pc;
}