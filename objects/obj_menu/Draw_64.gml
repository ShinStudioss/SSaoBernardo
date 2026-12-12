var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
// draw_set_font(fnt_menu); // se tiver uma fonte própria, descomente

// vinheta escura pra dar leitura ao texto
draw_set_alpha(0.35);
draw_set_color(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(1);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// ===== OPÇÕES =====
if (alpha_menu > 0.01) {
    for (var i = 0; i < array_length(opcoes); i++) {
        var _h  = hover[i];
        var _y  = base_y + i * espaco;
        var _x  = _gw/2 + _h * 12;                 // desliza pro lado ao selecionar
        var _sc = 1 + _h * 0.25 + sin(t * 0.1) * 0.03 * _h; // cresce e pulsa
        var _cor = merge_color(c_white, make_color_rgb(150, 255, 120), _h); // branco -> verde claro

        // sombra
        draw_set_color(c_black);
        draw_set_alpha(alpha_menu * 0.7);
        draw_text_transformed(_x + 3, _y + 3, opcoes[i], _sc, _sc, 0);

        // texto
        draw_set_color(_cor);
        draw_set_alpha(alpha_menu);
        draw_text_transformed(_x, _y, opcoes[i], _sc, _sc, 0);

        // indicadores laterais
        if (_h > 0.05) {
            var _larg = string_width(opcoes[i]) * _sc / 2 + 24;
            draw_set_alpha(alpha_menu * _h);
            draw_text(_x - _larg - sin(t * 0.15) * 4, _y, ">");
            draw_text(_x + _larg + sin(t * 0.15) * 4, _y, "<");
        }
    }
}

// ===== SOBRE =====
if (alpha_sobre > 0.01) {
    // painel
    draw_set_color(c_black);
    draw_set_alpha(alpha_sobre * 0.65);
    draw_roundrect_ext(_gw/2 - 380, _gh/2 - 200, _gw/2 + 380, _gh/2 + 200, 24, 24, false);

    draw_set_color(make_color_rgb(150, 255, 120));
    draw_set_alpha(alpha_sobre);
    draw_roundrect_ext(_gw/2 - 380, _gh/2 - 200, _gw/2 + 380, _gh/2 + 200, 24, 24, true);

    // texto
    draw_set_color(c_white);
    draw_text(_gw/2, _gh/2 - 20, texto_sobre);

    // dica pra voltar (pisca)
    draw_set_alpha(alpha_sobre * (0.6 + sin(t * 0.1) * 0.4));
    draw_text(_gw/2, _gh/2 + 160, "Clique ou pressione ESC para voltar");
}

// ===== FADE PRETO (entrada / saída) =====
draw_set_color(c_black);
draw_set_alpha(fade_tela);
draw_rectangle(0, 0, _gw, _gh, false);

// reset
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);