opcoes = ["Começar", "Sobre", "Sair"];
sel    = 0;
estado = "menu";      // "menu" ou "sobre"
acao   = -1;          // opção escolhida, executada depois do fade

// animações
t            = 0;
fade_tela    = 1;      // preto que some ao entrar
alpha_menu   = 0;
alpha_titulo = 0;
alpha_sobre  = 0;
hover        = array_create(array_length(opcoes), 0); // 0..1 por opção

// layout
base_y = 430;
espaco = 56;

mouse_x_ant = 0;
mouse_y_ant = 0;

// ===== SOBRE: rolagem =====
sobre_scroll      = 0;   // posição atual (suavizada)
sobre_scroll_alvo = 0;   // posição de destino
sobre_max         = 0;   // rolagem máxima (calculada no Draw GUI)
sobre_vis_h       = 0;   // altura da área visível do texto
sobre_lh          = 0;   // altura de cada linha
sobre_larg        = -1;  // largura usada na última quebra de linhas
sobre_linhas      = [];  // linhas já quebradas
sobre_arrastando  = false;

// geometria da barra de rolagem e do botão (preenchida no Draw GUI, usada no Step)
sobre_tr_x = 0;  sobre_tr_y = 0;  sobre_tr_h = 0;  sobre_thumb_h = 0;
sobre_bx1  = 0;  sobre_by1  = 0;  sobre_bx2  = 0;  sobre_by2     = 0;

// ===== SOBRE: conteúdo =====
// tipos: "titulo" (centralizado), "sub" (subtítulo verde), "p" (parágrafo, quebra automática)
conteudo_sobre = [
    { tipo: "titulo", txt: "Seringal São Bernardo" },
    { tipo: "p", txt: "Trabalho de Conclusão de Curso do Curso Técnico em Informática do IFRN, Campus Pau dos Ferros." },

    { tipo: "sub", txt: "O jogo" },
    { tipo: "p", txt: "Seringal São Bernardo é um jogo 2D que coloca você na pele de um seringueiro da Amazônia durante o ciclo da borracha, entre a segunda metade do século XIX e o início do século XX. Em vez de longas explicações, a história é contada pelo próprio cenário, pelos objetos e pelas conversas curtas com os personagens do seringal." },

    { tipo: "sub", txt: "A jornada" },
    { tipo: "p", txt: "A experiência acompanha um dia de trabalho: sangrar as seringueiras, coletar o látex, defumá-lo até virar borracha e vendê-la no barracão do seringalista. Os preços elevados do barracão sugerem o peso da dependência econômica que prendia o trabalhador ao seringal." },
    { tipo: "p", txt: "Com o que conseguir comprar, ou negociar com o contrabandista, resta tentar a fuga durante a noite chuvosa. No caminho, é preciso enfrentar inimigos, administrar o querosene da poronga e cuidar da saúde, da fome e da energia para sobreviver." },

    { tipo: "sub", txt: "História e jogabilidade" },
    { tipo: "p", txt: "As casas de palha, a estrada de seringa, a poronga, as ferramentas, o barracão e as figuras do seringalista e do regatão foram inspirados em pesquisa bibliográfica e em imagens do período. O jogo não pretende reproduzir a realidade por completo: algumas partes são fiéis às referências, outras foram adaptadas ou ganharam licenças criativas para que a experiência fosse jogável." },
    { tipo: "p", txt: "A fuga, por exemplo, tem base nas tentativas reais de escapar da exploração e do endividamento, mas as ondas de inimigos e os confrontos são escolhas de jogabilidade." },

    { tipo: "sub", txt: "Uso em sala de aula" },
    { tipo: "p", txt: "O jogo também foi pensado como recurso complementar em aulas de História, sempre com a mediação do professor, que pode aprofundar temas como a migração de trabalhadores nordestinos para a Amazônia, o sistema de aviamento e as condições de trabalho nos seringais." },

    { tipo: "sub", txt: "Origem do projeto" },
    { tipo: "p", txt: "O projeto nasceu em 2025 com o nome Brasa, como projeto integrador vinculado ao Núcleo de Análise de Dados e Inteligência Computacional (NADIC). Em 2026, foi reformulado e passou a se chamar Seringal São Bernardo, com mais foco na jogabilidade e na observação do cenário do que na explicação textual." },

    { tipo: "sub", txt: "Créditos" },
    { tipo: "p", txt: "Desenvolvimento: Douglas Emanuel da Silva e Caio Enzo Bessa de Oliveira." },
    { tipo: "p", txt: "Coorientação: Prof. Eliaquim Timóteo da Cunha. Oorientação: Prof. Ciro Daniel Gurgel de Moura." },
    { tipo: "p", txt: "Trilha sonora: K4uKari." },
    { tipo: "p", txt: "Ferramentas: GameMaker, Crystal Light Engine (iluminação), IbisPaint (arte e animações) e Pixabay (efeitos sonoros)." },
    { tipo: "p", txt: "Desenvolvido como Trabalho de Conclusão de Curso, Pau dos Ferros - RN, 2026." }
];

// quebra um texto em linhas que cabem na largura _larg (usa a fonte atual)
wrap_sobre = function(_txt, _larg) {
    var _saida = [];
    var _linha = "";
    var _resto = _txt;
    while (string_length(_resto) > 0) {
        var _p = string_pos(" ", _resto);
        var _palavra = "";
        if (_p == 0) {
            _palavra = _resto;
            _resto = "";
        } else {
            _palavra = string_copy(_resto, 1, _p - 1);
            _resto = string_delete(_resto, 1, _p);
        }
        var _teste = (_linha == "") ? _palavra : _linha + " " + _palavra;
        if (string_width(_teste) > _larg && _linha != "") {
            array_push(_saida, _linha);
            _linha = _palavra;
        } else {
            _linha = _teste;
        }
    }
    if (_linha != "") array_push(_saida, _linha);
    return _saida;
};

// transforma conteudo_sobre em uma lista de linhas prontas para desenhar
montar_sobre = function(_larg) {
    var _l = [];
    for (var _i = 0; _i < array_length(conteudo_sobre); _i++) {
        var _b = conteudo_sobre[_i];
        switch (_b.tipo) {
            case "titulo":
                array_push(_l, { txt: _b.txt, tipo: "titulo" });
                array_push(_l, { txt: "", tipo: "esp" });
                break;
            case "sub":
                array_push(_l, { txt: _b.txt, tipo: "sub" });
                break;
            default:
                var _ls = wrap_sobre(_b.txt, _larg);
                for (var _j = 0; _j < array_length(_ls); _j++) {
                    array_push(_l, { txt: _ls[_j], tipo: "p" });
                }
                array_push(_l, { txt: "", tipo: "esp" });
                break;
        }
    }
    return _l;
};
 