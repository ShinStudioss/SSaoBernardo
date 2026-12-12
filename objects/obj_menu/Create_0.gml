opcoes = ["Começar", "Sobre", "Sair"];
sel    = 0;
estado = "menu";      // "menu" ou "sobre"
acao   = -1;          // opção escolhida, executada depois do fade

draw_set_font(fnt_hud)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
// animações
t           = 0;
fade_tela   = 1;      // preto que some ao entrar
alpha_menu  = 0;
alpha_titulo = 0;
alpha_sobre = 0;
hover       = array_create(array_length(opcoes), 0); // 0..1 por opção

// layout
base_y   = 430;
espaco   = 56;

texto_sobre = "Seringal - São Bernardo\n\n"
            + "Texto de exemplo: aqui vai a história do jogo,\n"
            + "os créditos da equipe e as informações do projeto.\n\n"
            + "Desenvolvido como Trabalho de Conclusão de Curso.";

mouse_x_ant = 0;
mouse_y_ant = 0;