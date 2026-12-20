texto = "";

// Visual
margem      = 10;    // distância da borda superior e direita
padding     = 8;     // espaço interno entre a caixa e o texto
largura_max = 450;   // largura máxima da caixa (em pixels)
opacidade   = 0.4;   // opacidade da caixa preta

// Duração de cada fase (em frames, 60 = 1 segundo)
dur_entrada = 30;
dur_espera  = 400;
dur_saida   = 25;

// Controle da animação
fase   = 0;
timer  = 0;
medido = false;

// Valores calculados
xAtual     = 0;
alphaAtual = 0;
w = 0;
h = 0;
lw = 0;              // largura útil do texto (sem padding)
xFinal  = 0;
xOculto = 0;
yFinal  = margem;