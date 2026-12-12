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

// ----- MENU -----
if (estado == "menu" && alpha_menu > 0.8) {

    var _n = array_length(opcoes);

    // teclado
    var _mudou = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))
               - (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W")));
    if (_mudou != 0) sel = (sel + _mudou + _n) mod _n;

    // mouse
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _clicou = mouse_check_button_pressed(mb_left);
    var _mouse_mexeu = (_mx != mouse_x_ant || _my != mouse_y_ant);
    mouse_x_ant = _mx;
    mouse_y_ant = _my;

    for (var i = 0; i < _n; i++) {
        var _y = base_y + i * espaco;
        var _sobre_opcao = (_mx > _gw/2 - 160 && _mx < _gw/2 + 160 && _my > _y - 24 && _my < _y + 24);
        if (_sobre_opcao && _mouse_mexeu) sel = i;
        if (_sobre_opcao && _clicou) { sel = i; keyboard_string = ""; _confirmar = true; }
    }

    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) _confirmar = true;

    if (_confirmar) {
        switch (sel) {
            case 0: acao = 0; break;          // começar
            case 1: estado = "sobre"; break;  // sobre
            case 2: acao = 2; break;          // sair
        }
    }

}
// ----- SOBRE -----
else if (estado == "sobre" && alpha_sobre > 0.8) {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter)
     || keyboard_check_pressed(vk_space)  || mouse_check_button_pressed(mb_left)) {
        estado = "menu";
    }
}

// animação de hover de cada opção
for (var i = 0; i < array_length(opcoes); i++) {
    hover[i] = lerp(hover[i], (i == sel && estado == "menu") ? 1 : 0, 0.18);
}