// listas de inimigos
inimigos_borda = [obj_besouro, obj_besouroDash];
inimigos_ceu   = [obj_aranha, obj_macaco];

// controle de spawn
intervalo_max = 150;   // frames (começo da fase)
intervalo_min = 40;    // frames (limite de dificuldade)
tempo_fase    = 0;
max_inimigos  = 12;    // limite na tela

alarm[0] = 60;