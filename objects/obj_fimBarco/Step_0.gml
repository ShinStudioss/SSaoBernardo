speed = -0.3
tempo += 0.04;
y = yInicial + sin(tempo) * 10;
    cred_y -= cred_vel;

    // Esc pula os créditos
    if (keyboard_check_pressed(vk_escape) || cred_y + cred_altura < cred_top) {
        game_restart()
    }

global.pause = true