if global.hora < global.horaAlvo {

    var _total = instance_number(obj_besouro) + instance_number(obj_besouroDash)
               + instance_number(obj_aranha) + instance_number(obj_macaco);

    if (_total < max_inimigos) {

        if (choose(true, false)) {
            // ===== VEM DA BORDA (esquerda ou direita) =====
            var _obj  = inimigos_borda[irandom(array_length(inimigos_borda) - 1)];
            var _spr  = object_get_sprite(_obj);
            var _w    = sprite_get_width(_spr);
            var _xoff = sprite_get_xoffset(_spr);
            var _lado = choose(-1, 1); // -1 esquerda, 1 direita

            // centro do sprite exatamente na borda = metade fora da room
            var _x = (_lado == -1) ? (_xoff - _w / 2) : (room_width + _xoff - _w / 2);
            var _y = random_range(64, room_height - 64);

            instance_create_layer(_x, _y, "lay_instances", _obj, {
                spawnando   : true,
                dir_entrada : -_lado,
                image_xscale: -_lado   // ajuste o sinal se o sprite ficar virado errado
            });

        } else {
            // ===== CAI DO CÉU =====
            var _obj  = inimigos_ceu[irandom(array_length(inimigos_ceu) - 1)];
            var _spr  = object_get_sprite(_obj);
            var _h    = sprite_get_height(_spr);
            var _yoff = sprite_get_yoffset(_spr);

            var _x = random_range(64, room_width - 64);
            var _y = _yoff - _h / 2; // metade do sprite fora, no topo

            instance_create_layer(_x, _y, "lay_instances", _obj, {
                caindo: true,
                vspd  : 0
            });
        }
    }
}

alarm[0] = irandom_range(intervalo_min, floor(intervalo_max));