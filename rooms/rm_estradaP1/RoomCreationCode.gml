if !instance_exists(obj_jogador){
	instance_create_layer(room_width/2,room_height/2,"lay_instances",obj_jogador)
}
else{
	obj_jogador.x = room_width/2
	obj_jogador.y = 416
}


global.hora = 14
global.minuto = 10
global.horaInicial = 14
global.horaAlvo = 19

if obj_tutorial.tutorial[2] = 0{
	tutorialTab("Fuga\nOs canoeiros passam por aqui de vez em quando. O próximo vem daqui a pouco. Sobreviva os ataques dos animais até que ele chegue.")
}
obj_tutorial.tutorial[3] = 1

audio_play_sound(snd_soundtrack2,6,1)

