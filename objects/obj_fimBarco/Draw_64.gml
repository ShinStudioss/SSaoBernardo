
draw_set_font(fnt_hud);           // troque pela fonte do botão Sobre
draw_set_halign(fa_center);
draw_set_valign(fa_top);

for (var _i = 0; _i < array_length(cred_linhas); _i++) {
    var _ln = cred_linhas[_i];
    if (_ln.k == "") continue;

    var _y = cred_y + _i * cred_lh;
    if (_y > cred_bot || _y + cred_lh < cred_top) continue;

    // opacidade: some perto do topo e da base da faixa
    var _a = clamp(min((_y - cred_top) / cred_fade, (cred_bot - _y) / cred_fade), 0, 1);

    var _cor = c_white;
    if (_ln.k == "t") _cor = make_color_rgb(255, 224, 140);
    if (_ln.k == "s") _cor = make_color_rgb(150, 230, 150);

    // sombra
    draw_set_alpha(_a * 0.6);
    draw_set_color(c_black);
    draw_text(cred_cx + 2, _y + 2, _ln.t);

    // texto
    draw_set_alpha(_a);
    draw_set_color(_cor);
    draw_text(cred_cx, _y, _ln.t);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
