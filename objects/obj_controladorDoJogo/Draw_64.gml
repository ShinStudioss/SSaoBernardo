if (alpha_chuva < 0.01) exit;

// escurece levemente o ambiente
draw_set_color(make_color_rgb(10, 20, 40));
draw_set_alpha(0.25 * alpha_chuva);
draw_rectangle(0, 0, gw, gh, false);

// gotas
draw_set_color(make_color_rgb(190, 215, 255));
for (var i = 0; i < qtd_gotas; i++) {
    var _g = gotas[i];
    draw_set_alpha(_g.a * alpha_chuva);
    draw_line_width(_g.x, _g.y, _g.x - vento * (_g.tam / 14) , _g.y - _g.tam, 1);
}

// respingos
for (var i = 0; i < array_length(respingos); i++) {
    var _r = respingos[i];
    draw_set_alpha(_r.a * alpha_chuva);
    draw_ellipse(_r.x - _r.r, _r.y - _r.r * 0.3, _r.x + _r.r, _r.y + _r.r * 0.3, true);
}

// relâmpago
if (raios > 0) {
    draw_set_color(c_white);
    draw_set_alpha(raios * 0.5);
    draw_rectangle(0, 0, gw, gh, false);
}

// reset
draw_set_alpha(1);
draw_set_color(c_white);