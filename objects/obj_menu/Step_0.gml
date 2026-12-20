t++;
var _confirmar = false;
var _gw = display_get_gui_width();
var _saindo = (acao != -1);

// fade de entrada / saída
if (_saindo) fade_tela = min(1, fade_tela + 0.04);
else         fade_tela = max(0, fade_tela - 0.03);

// transições suaves entre menu e sobre
var _alvo_menu = (estado == "menu") ? 1 : 0;
alpha_menu   = lerp(alpha_menu,   _alvo_menu, 0.12);
alpha_titulo = lerp(alpha_titulo, _alvo_menu, 0.12);
alpha_sobre  = lerp(alpha_sobre,  1 - _alvo_menu, 0.12);

// executa a ação quando o fade terminar
if (_saindo && fade_tela >= 1) {
    switch (acao) {
        case 0: room_goto(rm_dayTransition); break;
        case 2: game_end(); break;
    }
    exit;
}
if (_saindo) exit;

// mouse (posição na GUI)
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _clicou = mouse_check_button_pressed(mb_left);
var _mouse_mexeu = (_mx != mouse_x_ant || _my != mouse_y_ant);
mouse_x_ant = _mx;
mouse_y_ant = _my;

// ----- MENU -----
if (estado == "menu" && alpha_menu > 0.8) {

    var _n = array_length(opcoes);

    // teclado: cada direção é calculada separada.
    // (antes, "A || B - (C || D)" era lido como "A || (B - (C || D))",
    // então o resultado nunca ficava negativo e subir não funcionava)
    var _baixo = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _cima  = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"));
    var _mudou = (_baixo ? 1 : 0) - (_cima ? 1 : 0);

    // roda do mouse também navega
    if (mouse_wheel_down()) _mudou += 1;
    if (mouse_wheel_up())   _mudou -= 1;

    if (_mudou != 0) audio_play_sound(snd_menuHover,7,0) sel = (sel + sign(_mudou) + _n) mod _n;

    // mouse
    for (var i = 0; i < _n; i++) {
        var _y = base_y + i * espaco;
        var _sobre_opcao = (_mx > _gw/2 - 160 && _mx < _gw/2 + 160 && _my > _y - 24 && _my < _y + 24);
        if (_sobre_opcao && _mouse_mexeu) sel = i;
        if (_sobre_opcao && _clicou) { sel = i; keyboard_string = ""; _confirmar = true; }
    }

    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) _confirmar = true;

    if (_confirmar) {
		audio_play_sound(snd_menuConfirm,8,0)
        switch (sel) {
            case 0: acao = 0; break;          // começar
            case 1:                           // sobre
                estado = "sobre";
                sobre_scroll      = 0;
                sobre_scroll_alvo = 0;
                sobre_arrastando  = false;
                break;
            case 2: acao = 2; break;          // sair
        }
    }

}
// ----- SOBRE -----
else if (estado == "sobre" && alpha_sobre > 0.8) {

    // --- rolagem por teclado (segurar) e roda do mouse ---
    var _rolar = 0;
    if (keyboard_check(vk_down) || keyboard_check(ord("S"))) _rolar += 9;
    if (keyboard_check(vk_up)   || keyboard_check(ord("W"))) _rolar -= 9;
    if (mouse_wheel_down()) _rolar += 60;
    if (mouse_wheel_up())   _rolar -= 60;
    if (keyboard_check_pressed(vk_pagedown)) _rolar += sobre_vis_h * 0.8;
    if (keyboard_check_pressed(vk_pageup))   _rolar -= sobre_vis_h * 0.8;
    if (keyboard_check_pressed(vk_home)) sobre_scroll_alvo = 0;
    if (keyboard_check_pressed(vk_end))  sobre_scroll_alvo = sobre_max;
    sobre_scroll_alvo = clamp(sobre_scroll_alvo + _rolar, 0, sobre_max);

    // --- botão voltar e barra de rolagem (mouse) ---
    var _voltar = false;
    if (_clicou) {
        if (point_in_rectangle(_mx, _my, sobre_bx1, sobre_by1, sobre_bx2, sobre_by2)) {
            _voltar = true;
        } else if (sobre_max > 0
               && point_in_rectangle(_mx, _my, sobre_tr_x - 14, sobre_tr_y, sobre_tr_x + 14, sobre_tr_y + sobre_tr_h)) {
            sobre_arrastando = true;
        }
    }
    if (!mouse_check_button(mb_left)) sobre_arrastando = false;

    if (sobre_arrastando && sobre_max > 0) {
        var _faixa = max(1, sobre_tr_h - sobre_thumb_h);
        var _prop  = clamp((_my - sobre_tr_y - sobre_thumb_h / 2) / _faixa, 0, 1);
        sobre_scroll_alvo = _prop * sobre_max;
        sobre_scroll      = sobre_scroll_alvo;   // sem atraso enquanto arrasta
    }

    // suaviza a rolagem
    sobre_scroll = lerp(sobre_scroll, sobre_scroll_alvo, 0.25);
    if (abs(sobre_scroll - sobre_scroll_alvo) < 0.1) sobre_scroll = sobre_scroll_alvo;

    // --- voltar ao menu ---
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_backspace)
     || keyboard_check_pressed(vk_enter)  || _voltar) {
        estado = "menu";
        sobre_arrastando = false;
    }
}

// animação de hover de cada opção
for (var i = 0; i < array_length(opcoes); i++) {
    hover[i] = lerp(hover[i], (i == sel && estado == "menu") ? 1 : 0, 0.18);
}
 