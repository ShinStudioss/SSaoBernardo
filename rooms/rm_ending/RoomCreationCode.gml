instance_destroy(obj_hud)
instance_destroy(obj_jogador)
global.pause = true
global.clima = "limpo"
obj_controladorDoJogo.transition = 1
obj_controladorDoJogo.transitionGoal = 0

criar_dialogo([
    "Depois de tantos anos, Raimundo finalmente deixou o seringal. Foram dias intermináveis de trabalho, promessas vazias e uma vida que parecia pertencer a outra pessoa. Durante muito tempo, acreditou que aquele lugar seria seu destino até o fim. Agora, diante de um mundo desconhecido, carregava consigo pouco mais que as lembranças de tudo aquilo que precisou suportar.",

    "Não houve despedidas, tampouco qualquer sensação de vitória. O seringal permaneceu para trás, indiferente à partida de mais um homem. Raimundo seguiu em frente, sem saber exatamente o que encontraria do outro lado. Estava livre, afinal. Mas, depois de tanto tempo vivendo sob o peso daquela terra, era difícil saber o que fazer com a própria liberdade."
],0,{})