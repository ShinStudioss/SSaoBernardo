if (distance_to_object(obj_jogador) < 90 && !instance_exists(obj_dialogBox)) {
    var slot_existente = -1;
    var slot_vazio = -1;

    for (var i = 0; i < array_length(global.inventario); i++) {
        var slot = global.inventario[i];

        if (slot[0] == item_id && slot[1] > 0) {
            // Já tem esse item: pode empilhar
            slot_existente = i;
            break;
        }

        if (slot[0] == 0 && slot[1] == 0 && slot_vazio == -1) {
            // Guarda o primeiro slot vazio encontrado
            slot_vazio = i;
        }
    }

    // Prioriza empilhar no slot existente; senão usa o vazio
    global.slot_destino = (slot_existente != -1) ? slot_existente : slot_vazio;
    var inventario_livre = (global.slot_destino != -1);

    if (inventario_livre) {
        global.pause = true;
        criar_dialogo([
            $"Você encontrou {quantidade} {item.nome}. É um pouco perigoso deixar aqui, alguém do seringal pode encontrar.",
            $"Pegar {item.nome}?",
            ""
        ], true, [
            {text: "Sim, pegar o item.", action: "pegar_item"},
            {text: "Não, deixe-o no chão.", action: "cancel"}
        ]);
    } else {
        criar_dialogo([
            "Seu inventário está cheio.",
            "Você não pode carregar mais itens."
        ], false, []);
    }
}