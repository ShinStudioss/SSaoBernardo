yInicial = y;
tempo = 0;

// ===== CRÉDITOS NO HORIZONTE =====
cred_top   = 100;                   // topo da faixa (ajuste à cena)
cred_bot   = 330;                   // base da faixa (linha das árvores)
cred_cx    = room_width / 2;
cred_fade  = 70;                    // altura do degradê nas bordas
cred_vel   = 0.5;                   // pixels por frame
cred_lh    = 26;                    // altura de cada linha
cred_y     = cred_bot;

// tipo: "t" título, "s" subtítulo, "p" texto, "" espaço
cred_linhas = [
    { t: "Seringal São Bernardo", k: "t" },
    { t: "Jogo 2D sobre o ciclo da borracha na Amazônia", k: "p" },
    { t: "Trabalho de Conclusão de Curso", k: "p" },
    { t: "Curso Técnico em Informática - IFRN, Campus Pau dos Ferros", k: "p" },
    { t: "", k: "" },

    { t: "Sobre o projeto", k: "s" },
    { t: "Nasceu em 2025 como Brasa, projeto integrador do NADIC", k: "p" },
    { t: "Em 2026 foi reformulado e recebeu o nome atual", k: "p" },
    { t: "Também pode apoiar aulas de História, com a mediação do professor", k: "p" },
    { t: "", k: "" },

    { t: "Desenvolvimento", k: "s" },
    { t: "Douglas Emanuel da Silva", k: "p" },
    { t: "Caio Enzo Bessa de Oliveira", k: "p" },
    { t: "", k: "" },

    { t: "Coorientação", k: "s" },
    { t: "Prof. Eliaquim Timóteo da Cunha", k: "p" },
    { t: "", k: "" },

    { t: "Orientação", k: "s" },
    { t: "Prof. Ciro Daniel Gurgel de Moura", k: "p" },
    { t: "", k: "" },

    { t: "Trilha sonora", k: "s" },
    { t: "K4uKari", k: "p" },
    { t: "", k: "" },

    { t: "Ferramentas", k: "s" },
    { t: "GameMaker, Crystal Light Engine (iluminação)", k: "p" },
    { t: "IbisPaint (arte e animações) e Pixabay (efeitos sonoros)", k: "p" },
    { t: "", k: "" },

    { t: "Pau dos Ferros - RN, 2026", k: "p" },
    { t: "Obrigado por jogar!", k: "p" }
];
cred_altura = array_length(cred_linhas) * cred_lh;