if !instance_exists(obj_jogador){
	instance_create_layer(room_width/2,room_height/2,"lay_instances",obj_jogador)
}
else{
	obj_jogador.x = global.transitionX
	obj_jogador.y = global.transitionY obj_controladorDoJogo.transitionGoal = 0
}

if obj_tutorial.tutorial[2] = 0{
	tutorialTab("Defumação\nO látex puro não te leva a lugar nenhum na economia do barracão. Coloque um pouco do látex coletado na defumadora para preparar uma bola de borracha.")
}
obj_tutorial.tutorial[2] = 1