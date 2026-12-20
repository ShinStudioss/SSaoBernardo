var caller = caixaPai.caller;

audio_stop_sound(snd_menuConfirm)
audio_play_sound(snd_menuConfirm,2,0)

instance_destroy(caixaPai)
global.pause = false

switch selectedOption.action{
	case "ir_embora":
		obj_barco.ir_embora()
	break;
	
    case "dormir":
        criar_dialogo(["Raimundo deitou, encerrando seu trabalho por hoje."],false,{})
        instance_create_depth(x,y,depth,obj_transicaoDormir)
		global.dicaClima = false
    break;
        
    case "colocarbalde":
	if scr_buscarItem(1) != noone{
		scr_buscarItem(1).animPlay = false
		scr_removerItem(1, 1);
	    caller.state = "vazio"
		audio_play_sound(snd_equipe,3,0)
		caller.image_xscale = random_range(1.5,2)
		caller.image_yscale = random_range(1.5,2)
		caller.image_angle = random_range(-60,60)
	}else{
		criar_dialogo(["Você não tem baldes com você."],0,{})
	}
	break;

	case "cortarcasca":
		if scr_buscarItem(3) != noone{
			scr_buscarItem(3).animPlay = false
	        caller.state = "corte"
			caller.alarm[0] = 2
			caller.image_xscale = random_range(1.5,2)
			caller.image_yscale = random_range(1.5,2)
			caller.image_angle = random_range(-60,60)
		}else{
			criar_dialogo(["Você precisa de uma faca para cortar a casca."],0,{})
		}
	break;
	
	case "pegar_item":
	    var _id = caller.item_id;
	    var _qtd = caller.quantidade;
	    var _slot = -1;

	    // 1) Procura um slot que já tenha esse item para empilhar
	    for (var i = 0; i < array_length(global.inventario); i++) {
	        if (global.inventario[i][0] == _id && global.inventario[i][1] > 0) {
	            _slot = i;
	            break;
	        }
	    }

	    // 2) Se não achou, usa o primeiro slot vazio
	    if (_slot == -1) {
	        for (var i = 0; i < array_length(global.inventario); i++) {
	            if (global.inventario[i][0] == 0 && global.inventario[i][1] == 0) {
	                _slot = i;
	                break;
	            }
	        }
	    }

	    // 3) Só remove do chão se conseguiu colocar no inventário
	    if (_slot != -1) {
	        global.inventario[_slot][0] = _id;
	        global.inventario[_slot][1] += _qtd;

	        with caller {
	            for (var i = 0; i < array_length(global.itens_mundo); i++) {
	                if (global.itens_mundo[i]._id == item
	                && global.itens_mundo[i]._x == x
	                && global.itens_mundo[i]._y == y
	                && global.itens_mundo[i]._room == room) {
	                    array_delete(global.itens_mundo, i, 1);
	                    break;
	                }
	            }

	            instance_destroy();
	        }
	    }
	break;
        
    case "cancel":
        instance_destroy()
    break;
}