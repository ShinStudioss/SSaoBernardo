if global.cameraEstatica
{
	var cam = view_camera[0];

	var proporcao = display_get_width() / display_get_height();

	var cam_h = room_height;
	var cam_w = cam_h * proporcao;

	camera_set_view_size(cam, cam_w, cam_h);
	camera_set_view_pos(
		cam,
		(room_width - cam_w) / 2,
		(room_height - cam_h) / 2
	);
}
else if instance_exists(obj_jogador)
{
	x = lerp(x, alvoCam.x, 0.1);
	y = lerp(y, alvoCam.y - alturaCam / 6, 0.1);

	larguraCam = lerp(larguraCam, larguraCamAlvo, 0.1);
	alturaCam = lerp(alturaCam, alturaCamAlvo, 0.1);

	var shake_x = random_range(-shake, shake);
	var shake_y = random_range(-shake, shake);

	camera_set_view_size(view_camera[0], larguraCam, alturaCam);

	camera_set_view_pos(
		view_camera[0],
		x - larguraCam / 2 + shake_x,
		y - alturaCam / 2 + shake_y
	);

	shake = max(0, shake - shake_decay);
}

var cam_x = camera_get_view_x(view_camera[0]);

layer_x("lay_backgroundFundo", cam_x * 0);
layer_x("lay_backgroundFrente", cam_x * 0.05);

if !audio_is_playing(snd_ambiente){
	audio_play_sound(snd_ambiente, 0, true);
}

if vinhetaVermelha > 0{
	vinhetaVermelha -= 0.05;
}

var _chovendo = (variable_global_exists("clima") && global.clima == "chovendo");

// fade suave ao começar/parar de chover
alpha_chuva = lerp(alpha_chuva, _chovendo ? 1 : 0, 0.03);
if (alpha_chuva < 0.01) exit;

// move as gotas
for (var i = 0; i < qtd_gotas; i++) {
    var _g = gotas[i];
    _g.y += _g.vel;
    _g.x += vento * (_g.vel / 14);

    if (_g.y > gh) {
        // cria respingo perto do chão
        if (random(1) < 0.3) {
            array_push(respingos, { x: _g.x, y: gh - random(40), r: 1, a: 0.5 });
        }
        _g.y = random_range(-60, -10);
        _g.x = random(gw + 200);
    }
    if (_g.x < -20) _g.x = gw + random(100);
}

// atualiza respingos
for (var i = array_length(respingos) - 1; i >= 0; i--) {
    var _r = respingos[i];
    _r.r += 0.6;
    _r.a -= 0.04;
    if (_r.a <= 0) array_delete(respingos, i, 1);
}

// relâmpago ocasional
if (random(1) < 0.0015) raios = 1;
raios = max(0, raios - 0.04);
