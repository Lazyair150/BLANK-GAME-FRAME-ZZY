/*
with obj_GameInstance_base
{
	UIlayer.ui_change("UI_HUD");
}
*/
//scr_UI_switch("UI_HUD","CHANGE")
camera_set_view_size(view_camera[0],426,240);
camera_set_view_pos(view_camera[0],-141,0);
//bgm
audio_stop_all();
var _audio=SETTINGS.audio;
var bgm=audio_play_sound(snd_stage_WAV,0,1);
audio_sound_gain(bgm,_audio.volume.value,3);
