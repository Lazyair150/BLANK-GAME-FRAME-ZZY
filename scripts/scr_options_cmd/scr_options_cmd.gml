function scr_options_cmd(_cmd)
{
	switch(_cmd)
	{
		case SYSTEM_INIT: return scr_options_init();
		case SYSTEM_RECREAT: return scr_options_recreate();
		case SYSTEM_CLEAR: return scr_options_clear();
		case SYSTEM_DESTROY: return scr_options_destroy();
		case SYSTEM_REMOVE: return scr_options_remove();
		default: return false;
	}
	
}
