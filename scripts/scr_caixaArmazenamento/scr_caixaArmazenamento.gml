// scr_caixaArmazem
// Funções da caixa de armazenamento (obj_caixaArmazem).
// Chame sempre de dentro de um evento do obj_caixaArmazem: as funções usam as
// variáveis da própria caixa (foco, arrastando, tamSlot, caixaEspacos, painelX...),
// que são criadas no Create do objeto.

// =====================================================
// ACESSO AOS DADOS
// _caixa: true = caixa | false = inventário do jogador
// (sempre escreve direto nos globais, sem copiar arrays)
// =====================================================

// Garante que global.Caixainventario existe e está no formato certo:
// pelo menos caixaEspacos espaços, cada um como [id, quantidade] ([0,0] = vazio).
// Corrige listas criadas como [[],[]] ou [[0],[0]] e completa listas menores.
function scr_caixaNormalizar(){
	if (!variable_global_exists("Caixainventario") or !is_array(global.Caixainventario)){
		global.Caixainventario = []
	}
	while (array_length(global.Caixainventario) < caixaEspacos){
		array_push(global.Caixainventario, [0,0])
	}
	for (var i = 0; i < array_length(global.Caixainventario); i++){
		var _s = global.Caixainventario[i]
		if (!is_array(_s) or array_length(_s) < 2){
			global.Caixainventario[i] = [0,0]
		}
	}
}

// Espaço vazio: id 0 OU quantidade 0 (o obj_inventario trata quantidade 0 como vazio,
// então um espaço pode ficar com o id antigo e quantidade 0).
function scr_caixaVazio(_caixa, _i){
	var _s = scr_caixaGetSlot(_caixa, _i)
	return (_s[0] == 0 or _s[1] <= 0)
}

// Converte uma tecla de scr_getBinds em código numérico para keyboard_check*.
// Aceita letra ("D") ou código já numérico (ord("D"), vk_space).
function scr_caixaTecla(_bind){
	return is_string(_bind) ? ord(_bind) : _bind
}

// Quantidade de espaços da linha (a da caixa é fixa em caixaEspacos)
function scr_caixaTamanho(_caixa){
	return _caixa ? caixaEspacos : array_length(global.inventario)
}

function scr_caixaGetSlot(_caixa, _i){
	return _caixa ? global.Caixainventario[_i] : global.inventario[_i]
}

function scr_caixaSetSlot(_caixa, _i, _id, _qtd){
	if (_caixa){
		global.Caixainventario[_i] = [_id, _qtd]
	}
	else{
		global.inventario[_i] = [_id, _qtd]
	}
}

// =====================================================
// TRANSFERÊNCIA DE ITENS
// Move o espaço inteiro (_deCaixa, _slotOrigem) para o outro lado.
// _slotDestino (opcional): espaço escolhido ao arrastar. Se estiver vazio ou tiver
// o mesmo item, é usado; senão o item vai para o espaço do mesmo item (empilha)
// ou para o primeiro espaço vazio.
// =====================================================

function scr_caixaTransferir(_deCaixa, _slotOrigem, _slotDestino = -1){
	var _paraCaixa = !_deCaixa
	if (scr_caixaVazio(_deCaixa, _slotOrigem)){
		return false
	}
	var _origem = scr_caixaGetSlot(_deCaixa, _slotOrigem)
	var _id = _origem[0]
	var _qtd = _origem[1]

	var _n = scr_caixaTamanho(_paraCaixa)
	var _alvo = -1

	// 1) espaço escolhido pelo jogador (arrastar)
	if (_slotDestino >= 0 and _slotDestino < _n){
		if (scr_caixaVazio(_paraCaixa, _slotDestino) or scr_caixaGetSlot(_paraCaixa, _slotDestino)[0] == _id){
			_alvo = _slotDestino
		}
	}

	// 2) já existe esse item no destino: empilha
	if (_alvo == -1){
		for (var i = 0; i < _n; i++){
			if (scr_caixaGetSlot(_paraCaixa, i)[0] == _id and !scr_caixaVazio(_paraCaixa, i)){
				_alvo = i
				break
			}
		}
	}

	// 3) primeiro espaço vazio
	if (_alvo == -1){
		for (var i = 0; i < _n; i++){
			if (scr_caixaVazio(_paraCaixa, i)){
				_alvo = i
				break
			}
		}
	}

	// Sem espaço no destino
	if (_alvo == -1){
		return false
	}

	var _destino = scr_caixaGetSlot(_paraCaixa, _alvo)
	if (_destino[0] == _id and !scr_caixaVazio(_paraCaixa, _alvo)){
		scr_caixaSetSlot(_paraCaixa, _alvo, _id, _destino[1] + _qtd)
	}
	else{
		scr_caixaSetSlot(_paraCaixa, _alvo, _id, _qtd)
	}
	scr_caixaSetSlot(_deCaixa, _slotOrigem, 0, 0)

	audio_play_sound(snd_pop,5,0)
	return true
}

// =====================================================
// LAYOUT E POSIÇÕES (GUI)
// =====================================================

function scr_caixaCalcularLayout(){
	var _gw = display_get_gui_width()
	var _gh = display_get_gui_height()
	var _colunas = max(caixaEspacos, array_length(global.inventario))
	painelW = _colunas * tamSlot + (_colunas - 1) * espSlot + 128
	painelH = 624
	painelX = (_gw - painelW) / 2
	painelY = (_gh - painelH) / 2
	caixaY = painelY + 96
	textoY = caixaY + tamSlot + 16
	jogadorY = painelY + 420
}

// Retângulo de um espaço (cada linha fica centralizada no painel)
function scr_caixaRetanguloSlot(_caixa, _i){
	var _n = scr_caixaTamanho(_caixa)
	var _larg = _n * tamSlot + (_n - 1) * espSlot
	var _x1 = painelX + (painelW - _larg) / 2 + _i * (tamSlot + espSlot)
	var _y1 = _caixa ? caixaY : jogadorY
	return {x1: _x1, y1: _y1, x2: _x1 + tamSlot, y2: _y1 + tamSlot}
}

// Botão de fechar, como é desenhado (64x64, canto superior direito do painel)
function scr_caixaRetanguloFechar(){
	return {x1: painelX + painelW - 16 - 64, y1: painelY + 16, x2: painelX + painelW - 16, y2: painelY + 16 + 64}
}

// Área clicável do botão de fechar: maior que o botão desenhado (folgaFechar em cada lado)
function scr_caixaSobFechar(_mx, _my){
	var _r = scr_caixaRetanguloFechar()
	return point_in_rectangle(_mx, _my, _r.x1 - folgaFechar, _r.y1 - folgaFechar, _r.x2 + folgaFechar, _r.y2 + folgaFechar)
}

// Espaço sob o mouse: {caixa, i} ou undefined
function scr_caixaAcharSlot(_mx, _my){
	for (var i = 0; i < scr_caixaTamanho(true); i++){
		var _r = scr_caixaRetanguloSlot(true, i)
		if (point_in_rectangle(_mx, _my, _r.x1, _r.y1, _r.x2, _r.y2)){
			return {caixa: true, i: i}
		}
	}
	for (var i = 0; i < scr_caixaTamanho(false); i++){
		var _r = scr_caixaRetanguloSlot(false, i)
		if (point_in_rectangle(_mx, _my, _r.x1, _r.y1, _r.x2, _r.y2)){
			return {caixa: false, i: i}
		}
	}
	return undefined
}

// Mouse dentro da linha inteira (com uma folga): onde soltar um item arrastado
function scr_caixaDentroZona(_caixa, _mx, _my){
	var _n = scr_caixaTamanho(_caixa)
	var _a = scr_caixaRetanguloSlot(_caixa, 0)
	var _b = scr_caixaRetanguloSlot(_caixa, _n - 1)
	return point_in_rectangle(_mx, _my, _a.x1 - 16, _a.y1 - 16, _b.x2 + 16, _b.y2 + 16)
}

// =====================================================
// ABRIR / FECHAR
// =====================================================

function scr_caixaAbrir(){
	scr_caixaNormalizar()
	caixaEstado = 1
	global.pause = true
	travaInput = 2
	foco = {caixa: false, i: 0}
	arrastando = undefined
	mxAnt = device_mouse_x_to_gui(0)
	myAnt = device_mouse_y_to_gui(0)
	depthOriginal = depth
	// Fica por cima dos outros elementos da GUI, mas logo atrás do obj_cursor
	// (depth maior = desenhado antes). Sem cursor na room, usa um valor bem baixo.
	depth = instance_exists(obj_cursor) ? obj_cursor.depth + 1 : -9999
}

function scr_caixaFechar(){
	caixaEstado = 0
	arrastando = undefined
	global.pause = false
	depth = depthOriginal
}

// =====================================================
// DESENHO
// =====================================================

// Desenha um item (sprite + quantidade) centralizado em _cx, _cy
function scr_caixaDesenharItem(_id, _qtd, _cx, _cy, _alpha){
	var _item = scr_getItem(_id)
	var _esc = (tamSlot * 0.55) / max(sprite_get_width(spr_item), sprite_get_height(spr_item))
	draw_sprite_ext(spr_item, _item.frame, _cx, _cy, _esc, _esc, 0, c_white, _alpha)
	if (_qtd > 1){
		draw_set_halign(fa_right)
		draw_set_valign(fa_bottom)
		draw_set_color(c_white)
		draw_set_alpha(_alpha)
		draw_text(_cx + tamSlot / 2 - 8, _cy + tamSlot / 2 - 6, "x" + string(_qtd))
		draw_set_alpha(1)
	}
}

function scr_caixaDesenharSlot(_caixa, _i){
	var _r = scr_caixaRetanguloSlot(_caixa, _i)
	var _cx = (_r.x1 + _r.x2) / 2
	var _cy = (_r.y1 + _r.y2) / 2
	var _comFoco = (foco.caixa == _caixa and foco.i == _i)

	// Fundo
	draw_set_color(make_colour_rgb(190, 190, 190))
	draw_set_alpha(0.45)
	draw_rectangle(_r.x1, _r.y1, _r.x2, _r.y2, false)

	// Borda
	draw_set_alpha(1)
	draw_set_color(_comFoco ? c_yellow : c_white)
	draw_rectangle(_r.x1, _r.y1, _r.x2, _r.y2, true)
	if (_comFoco){
		draw_rectangle(_r.x1 + 1, _r.y1 + 1, _r.x2 - 1, _r.y2 - 1, true)
		draw_rectangle(_r.x1 + 2, _r.y1 + 2, _r.x2 - 2, _r.y2 - 2, true)
	}

	// Conteúdo
	if (!scr_caixaVazio(_caixa, _i)){
		var _slot = scr_caixaGetSlot(_caixa, _i)
		var _sendoArrastado = (arrastando != undefined and arrastando.deCaixa == _caixa and arrastando.i == _i)
		scr_caixaDesenharItem(_slot[0], _slot[1], _cx, _cy, _sendoArrastado ? 0.3 : 1)
	}
}