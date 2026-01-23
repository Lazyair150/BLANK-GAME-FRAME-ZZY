/*
with obj_GameInstance_base
{
	UIlayer.ui_change("UI_HUD");
}
*/

//actor_core.is_create=0;
//system_mp();
//scr_UI_switch("UI_HUD","CHANGE")注释HUD代码，改为通过obj_GM控制
camera_set_view_size(view_camera[0],426,240);
camera_set_view_pos(view_camera[0],-141,0);
//bgm
audio_stop_all();
//var _GI=obj_GameInstance_base;
//var bgm=audio_play_sound(snd_stage_WAV,0,1);
//audio_sound_gain(bgm,_GI.audio.volime,3)
var _audio=SETTINGS.audio;
var bgm=audio_play_sound(snd_stage_WAV,0,1);
audio_sound_gain(bgm,_audio.volume.value,3);
