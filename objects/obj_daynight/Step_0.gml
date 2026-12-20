if global.pause == false or room = rm_barracao{
	if !string_starts_with(room_get_name(room),"rm_estradaP"){
		global.minuto += 0.06
	}else{
		if global.hora = global.horaAlvo{
			if !instance_exists(obj_barco){instance_create_depth(1757,y,obj_jogador.depth-1,obj_barco)}
		}
		if !instance_exists(obj_barco){
			global.minuto += 0.05
		}
	}
}
global.clime = "chuva"

// Desligar poronga 

if (scr_buscarItem(5) != noone) {
									
    if (global.itemSelecionado == scr_buscarItem(5).arrayPos) {
        if (mouse_check_button_pressed(mb_left)) {
            scr_removerItem(5, 1);
            scr_addItem(4, 1);
        }
    }
	
	if (global.hora >= 6 && global.hora <= 17) and autoactivate == false{
		scr_removerItem(5,1);
		scr_addItem(4,1);
		autoactivate = true
	}
	
}

// Ligar poronga 
else if (scr_buscarItem(4) != noone) {
	
    if (global.itemSelecionado == scr_buscarItem(4).arrayPos)  {
        if (mouse_check_button_pressed(mb_left) && global.combustivelPoronga > 0) {
            scr_removerItem(4, 1);
            scr_addItem(5, 1);
        }
    }
	
	if (global.hora >= 18 or global.hora <= 5) and (global.combustivelPoronga > 0) and autoactivate == true{
		scr_removerItem(4,1);
		scr_addItem(5,1);
		autoactivate = false
	}
	
}

if (global.minuto >= 60) {
    global.hora += 1;
	audio_play_sound(snd_clock,8,0)
	audio_play_sound(snd_tempoHiss,9,0,,,0.9)
    global.minuto = 0;
}

// Acabou o combustível
if (global.combustivelPoronga <= 0) {
    global.combustivelPoronga = 0;

    if (scr_buscarItem(5) != noone) {
        scr_removerItem(5, 1);

        if (scr_buscarItem(4) == noone) {
            scr_addItem(4, 1);
        }
    }
}

// Reabastecer
if (global.combustivelPoronga <= 0 && scr_buscarItem(6) != noone) {
    if (
        mouse_check_button_pressed(mb_left) &&
        global.itemSelecionado == scr_buscarItem(6).arrayPos
    ) {
        scr_removerItem(6, 1);
        global.combustivelPoronga = 300;

        if (scr_buscarItem(4) != noone) and (global.hora >= 18 or global.hora <= 5) {
            scr_removerItem(4, 1);
            scr_addItem(5, 1);
        }
    }
}

// Consumo de combustível
if (global.combustivelPoronga > 0 && scr_buscarItem(5) != noone) {
    global.combustivelPoronga -= 0.2;
}

if (global.hora >= 24) {
    global.hora = 0;
}

if (instance_exists(obj_jogador)) {
    x = obj_jogador.x;
    y = obj_jogador.y;
}


// Escolha da LUT
if (global.hora >= 6 && global.hora <= 15) {

    lutId_alvo = lutdia;
    image_alpha = lerp(image_alpha, 0, 0.01);

    if (scr_buscarItem(5) != noone) {
        intensity = random_range(0.5, 0.7);
        radius = 256;
        color = make_color_rgb(255, 100, 0);
        image_xscale = 1;
        image_yscale = 1;
    }
    else {
        intensity = 0;
        radius = 256;
        color = c_white;
        image_xscale = 1;
        image_yscale = 1;
    }
}
else if (global.hora >= 14 && global.hora <= 18) {

    lutId_alvo = lutentardecer;
    image_alpha = lerp(image_alpha, 0.3, 0.01);

    if (scr_buscarItem(5) != noone) {
        intensity = random_range(0.5, 0.7);
        radius = 256;
        color = make_color_rgb(255, 100, 0);
    }
    else {
        intensity = 0;
        radius = 256;
        color = c_white;
    }

    image_xscale = 1;
    image_yscale = 1;
}
else if (global.hora >= 19 || global.hora <= 5) {

    lutId_alvo = lutnoite;
    image_alpha = lerp(image_alpha, 1, 0.01);

    if (scr_buscarItem(5) != noone) {
        intensity = random_range(2.8, 3.2);
        radius = 769;
        color = make_color_rgb(255, 100, 0);

        image_xscale = lerp(image_xscale, intensity - 0.5, 0.1);
        image_yscale = lerp(image_yscale, intensity - 0.5, 0.1);
    }
    else {
        radius = 256;
        intensity = 0.2;
        color = c_white;

        image_xscale = 1;
        image_yscale = 1;
    }
}
else {

    lutId_alvo = lutmadrugada;
    image_alpha = lerp(image_alpha, 0.5, 0.01);

    if (scr_buscarItem(5) != noone) {
        intensity = random_range(0.5, 0.7);
        radius = 256;
        color = make_color_rgb(255, 100, 0);
    }
    else {
        intensity = 0.2;
        radius = 256;
        color = c_white;
    }

    image_xscale = 1;
    image_yscale = 1;
}

// Troca somente quando necessário
if (lutId != lutId_alvo) {
    lutId = lutId_alvo;
}

// Intensidade fixa
intensidade = intensidade_max;

var fx_struct = {
    g_LUTColourIntensity : intensidade,
    g_LUTColourTexture   : lutId
};

if global.hora = 14 and global.minuto = 0{
	global.pause = true
	obj_jogador.speed = 0
	obj_jogador.inputX = 0
	audio_stop_sound(snd_soundtrack1)
	obj_jogador.sprite_index = spr_jogadorParado
	if !audio_is_playing(snd_sino) and global.minuto = 0{
		audio_play_sound(snd_sino,8,0)
	}
	if alarm[0] <= 0{
		alarm[0] = 180
	}
}
if room != rm_dayTransition{
fx_set_parameters(layer_get_fx("lay_lut"), fx_struct);
}
