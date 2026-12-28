tempo_fase++;
// a cada 30 segundos (60fps) o intervalo diminui um pouco
intervalo_max = max(intervalo_min, 150 - (tempo_fase / 1800) * 15);

if room = rm_estradaP2 and alarm[2] <= 0 and global.hora >= global.horaAlvo and global.hora > 3{
	audio_stop_all()
	audio_play_sound(snd_birds,4,0)
	instance_destroy(obj_enemy)
	global.pause = true
	instance_create_depth(0,0,depth,obj_barco)
	alarm[2] = 90
}