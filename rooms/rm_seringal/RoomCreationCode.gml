if !instance_exists(obj_jogador){
	instance_create_layer(room_width/2,room_height/2,"lay_instances",obj_jogador)
}

if !instance_exists(obj_controladorDoJogo){
	instance_create_layer(room_width/2,room_height/2,"lay_instances",obj_controladorDoJogo)
}

else{
	obj_jogador.x = global.transitionX
	obj_jogador.y = global.transitionY 
	obj_controladorDoJogo.transitionGoal = 0
}

audio_sound_gain(snd_ambiente,global.sfxVolume,3000)

global.horaInicial = 4
global.horaAlvo = 14

if obj_tutorial.tutorial[0] = 0{
	tutorialTab("Movimento\nUtilize A e D para se mover, Barra de Espaço para pular e o Mouse para interagir com o mundo.")
}
obj_tutorial.tutorial[0] = 1

if !audio_is_playing(snd_soundtrack1){
	audio_play_sound(snd_soundtrack1,6,1)
}

global.hora = 13
global.minuto = 58