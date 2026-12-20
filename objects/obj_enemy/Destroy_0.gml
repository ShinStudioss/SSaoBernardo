scr_explosaoParticula(x, y, depth + 1, 360, 4, spr_particulaNuvem, 5, 0.01, 0.02);

if (random(100) < 20) {
    // Tabela de pesos: categorias e seus itens
    var _cat_peso = [40, 25, 15, 10, 8, 2];
    var _cat_itens = [
        [13, 14, 15, 16],   // Comida (comum)
        [19, 20],           // Munição (média)
        [6, 11],            // Utilidades e materiais (incomum)
        [ 8, 9, 10],      // Ferramentas e armas brancas (raro)
        [12],               // Terço (bem raro)
        [17, 18]            // Armas de fogo (muito raro)
    ];

    // Soma os pesos
    var _total = 0;
    for (var i = 0; i < array_length(_cat_peso); i++) {
        _total += _cat_peso[i];
    }

    // Escolhe a categoria
    var _roll = random(_total);
    var _acum = 0;
    var _item = 5; // fallback: poronga acesa
    for (var i = 0; i < array_length(_cat_peso); i++) {
        _acum += _cat_peso[i];
        if (_roll < _acum) {
            var _lista = _cat_itens[i];
            _item = _lista[irandom(array_length(_lista) - 1)];
            break;
        }
    }

    instance_create_depth(x, y + 10, depth, obj_item, { item_id: _item });
}

global.dinheiro += irandom(3)