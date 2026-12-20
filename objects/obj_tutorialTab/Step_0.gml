// Mede o tamanho da caixa uma única vez
if (!medido) {
    lw = largura_max - padding * 2;
    w  = min(string_width(texto), lw) + padding * 2;
    h  = string_height_ext(texto, -1, lw) + padding * 2;
    medido = true;
}

// Recalcula a posição a cada frame, usando a largura atual da GUI
var gw = display_get_gui_width();
xFinal  = gw - margem - w;   // canto superior direito
xOculto = gw + margem;       // fora da tela, à direita

timer++;

switch (fase) {

    // ---- ENTRADA ----
    case 0:
        var t = clamp(timer / dur_entrada, 0, 1);
        var c1 = 1.70158;
        var c3 = c1 + 1;
        var p = 1 + c3 * power(t - 1, 3) + c1 * power(t - 1, 2);

        xAtual     = lerp(xOculto, xFinal, p);
        alphaAtual = clamp(t * 1.5, 0, 1);

        if (timer >= dur_entrada) {
            xAtual     = xFinal;
            alphaAtual = 1;
            fase  = 1;
            timer = 0;
        }
    break;

    // ---- ESPERA ----
    case 1:
        xAtual     = xFinal;
        alphaAtual = 1;

        if (timer >= dur_espera) {
            fase  = 2;
            timer = 0;
        }
    break;

    // ---- SAÍDA ----
    case 2:
        var t2 = clamp(timer / dur_saida, 0, 1);
        var p2 = power(t2, 3);

        xAtual     = lerp(xFinal, xOculto, p2);
        alphaAtual = 1 - t2;

        if (timer >= dur_saida) {
            instance_destroy();
        }
    break;
}