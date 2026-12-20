image_xscale = random_range(0.4,0.8)
image_yscale = image_xscale
image_index = 0

if alarm[0] <= 0{
	image_alpha -= 0.1
}

if image_alpha <= 0{
	instance_destroy()
}

// Verifica colisão com inimigos no trajeto percorrido neste frame
var _inimigo = collision_line(xprevious, yprevious, x, y, obj_enemy, false, true);

if _inimigo != noone {
    _inimigo.receber_dano(dano, direction);
    scr_freeze(freeze_tempo);
    instance_destroy();
    exit;
}

// Destrói ao sair da sala
if x < 0 or x > room_width or y < 0 or y > room_height {
    instance_destroy();
    exit;
}

// Colisão com paredes/cenário (ajuste para o seu objeto de parede)
// if place_meeting(x, y, obj_parede) instance_destroy();