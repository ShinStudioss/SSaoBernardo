var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _verde = make_color_rgb(150, 255, 120);

draw_set_font(fnt_hud); // fonte definida aqui para valer em toda a tela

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
        var _cor = merge_color(c_white, _verde, _h); // branco -> verde claro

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

    // geometria do painel (se adapta ao tamanho da GUI)
    var _pw  = min(900, _gw - 80);
    var _ph  = min(560, _gh - 60);
    var _x1  = _gw/2 - _pw/2;
    var _y1  = _gh/2 - _ph/2;
    var _x2  = _x1 + _pw;
    var _y2  = _y1 + _ph;
    var _pad = 40;
    var _topo = _y1 + _pad;          // início da área de texto
    var _base = _y2 - 96;            // fim da área de texto (acima da dica e do botão)
    var _larg_txt = _pw - _pad * 2 - 24;

    // painel
    draw_set_color(c_black);
    draw_set_alpha(alpha_sobre * 0.65);
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 24, 24, false);

    draw_set_color(_verde);
    draw_set_alpha(alpha_sobre);
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 24, 24, true);

    // quebra de linhas (refeita só quando a largura muda)
    sobre_lh = string_height("Ag") + 10;
    if (sobre_larg != _larg_txt) {
        sobre_linhas = montar_sobre(_larg_txt);
        sobre_larg   = _larg_txt;
    }
    var _n = array_length(sobre_linhas);
    sobre_vis_h = _base - _topo;
    sobre_max   = max(0, _n * sobre_lh - sobre_vis_h);
    sobre_scroll_alvo = clamp(sobre_scroll_alvo, 0, sobre_max);
    sobre_scroll      = clamp(sobre_scroll, 0, sobre_max);

    // texto rolável: só desenha linhas dentro da área, com fade nas bordas
    for (var _i = 0; _i < _n; _i++) {
        var _ln = sobre_linhas[_i];
        if (_ln.tipo == "esp") continue;

        var _ly = _topo + _i * sobre_lh - sobre_scroll + sobre_lh/2;
        if (_ly < _topo - sobre_lh/2 || _ly > _base + sobre_lh/2) continue;

        var _a = clamp(min(_ly - _topo + sobre_lh/2, _base - _ly + sobre_lh/2) / sobre_lh, 0, 1);
        draw_set_alpha(alpha_sobre * _a);

        switch (_ln.tipo) {
            case "titulo":
                draw_set_halign(fa_center);
                draw_set_color(_verde);
                draw_text_transformed(_gw/2, _ly, _ln.txt, 1.25, 1.25, 0);
                break;
            case "sub":
                draw_set_halign(fa_left);
                draw_set_color(_verde);
                draw_text(_x1 + _pad, _ly, _ln.txt);
                break;
            default:
                draw_set_halign(fa_left);
                draw_set_color(c_white);
                draw_text(_x1 + _pad, _ly, _ln.txt);
                break;
        }
    }
    draw_set_halign(fa_center);

    // barra de rolagem
    if (sobre_max > 0) {
        var _trx = _x2 - 22;
        var _trh = _base - _topo;
        var _thh = max(36, _trh * (sobre_vis_h / (_n * sobre_lh)));
        var _thy = _topo + (sobre_scroll / sobre_max) * (_trh - _thh);

        draw_set_color(c_white);
        draw_set_alpha(alpha_sobre * 0.15);
        draw_roundrect_ext(_trx - 3, _topo, _trx + 3, _base, 6, 6, false);

        draw_set_color(_verde);
        draw_set_alpha(alpha_sobre * (sobre_arrastando ? 1 : 0.8));
        draw_roundrect_ext(_trx - 4, _thy, _trx + 4, _thy + _thh, 6, 6, false);

        sobre_tr_x = _trx;
        sobre_tr_y = _topo;
        sobre_tr_h = _trh;
        sobre_thumb_h = _thh;

        // dica de rolagem
        draw_set_color(c_white);
        draw_set_alpha(alpha_sobre * 0.6);
        draw_text(_gw/2, _y2 - 74, "W / S, setas ou roda do mouse para rolar");
    }

    // botão voltar
    sobre_bx1 = _gw/2 - 110;
    sobre_bx2 = _gw/2 + 110;
    sobre_by1 = _y2 - 52;
    sobre_by2 = _y2 - 16;
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _sobre_btn = point_in_rectangle(_mx, _my, sobre_bx1, sobre_by1, sobre_bx2, sobre_by2);

    if (_sobre_btn) {
        draw_set_color(_verde);
        draw_set_alpha(alpha_sobre * 0.25);
        draw_roundrect_ext(sobre_bx1, sobre_by1, sobre_bx2, sobre_by2, 12, 12, false);
    }
    draw_set_color(_verde);
    draw_set_alpha(alpha_sobre);
    draw_roundrect_ext(sobre_bx1, sobre_by1, sobre_bx2, sobre_by2, 12, 12, true);
    draw_set_color(_sobre_btn ? _verde : c_white);
    draw_text(_gw/2, (sobre_by1 + sobre_by2) / 2, "Voltar (ESC)");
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
 