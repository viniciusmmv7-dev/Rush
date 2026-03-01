// Caixa
box_margin = 42;
box_height = 140;

// Retrato
portrait_sprite = spr_npc_dialogo;

dialogos = [

"Oi, agente.Seja bem vindo.",

"Temos uma situacao emergencial.",

"O Dr. Wolf e sua legiao do Mundo Sombrio",

"estao conseguindo invadir o nosso mundo.",

"Sua missao e clara.",

"Voce precisa deter a invasao",

"antes que os dois mundos se fundam.",

"Para isso, desenvolvemos este dispositivo",

"E vejo que ja esta usando.",

"Otimo.",

"Este relogio conecta nossa realidade",

"ao plano sombrio.",

"Mas tenha cuidado.",

"Mesmo ocupando o mesmo espaco,",

"Eles nao segue as mesmas regras.",

"Preparamos uma sala de treinamento",

"para que voce se adapte",

"ao equipamento e teste seus limites.",

"Depois disso,siga para a floresta.",

"Detectamos a presenca dele la.",

"Boa sorte, agente."

];

dialog_index = 0;

texto_atual = dialogos[dialog_index];
texto_visivel = "";

char_index = 0;
text_speed = 0.5; // velocidade da digitação

finalizou = false;


world_origin = 0; // NPC pertence ao mundo 0