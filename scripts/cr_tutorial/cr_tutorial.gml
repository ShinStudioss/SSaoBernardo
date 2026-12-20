function tutorialTab(_texto) {
    // Garante que a variável global existe
    if (!variable_global_exists("tutorial_atual")) {
        global.tutorial_atual = noone;
    }

    // Remove o tutorial anterior, se ainda estiver na tela
    if (instance_exists(global.tutorial_atual)) {
        instance_destroy(global.tutorial_atual);
    }

    // Cria o novo tutorial e passa o texto
    global.tutorial_atual = instance_create_depth(0, 0, -10000, obj_tutorialTab);
    global.tutorial_atual.texto = _texto;

    return global.tutorial_atual;
}