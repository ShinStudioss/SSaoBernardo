if (!medido) exit;

draw_set_valign(fa_top)
draw_set_halign(fa_left)

draw_set_alpha(opacidade * alphaAtual);
draw_set_color(c_black);
draw_rectangle(xAtual, yFinal, xAtual + w, yFinal + h, false);

draw_set_alpha(alphaAtual);
draw_set_color(c_white);
draw_text_ext(xAtual + padding, yFinal + padding, texto, -1, lw);

draw_set_alpha(1);
draw_set_color(c_white);