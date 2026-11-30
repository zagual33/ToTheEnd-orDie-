if (global.goto_room == 1) // tutorial
{	
	s = 3
}
if (global.goto_room == 2) // //quando chegar no jogo, deixa a velocidade do progresso normal
{					//aprox.. 2:20 minutos para acabar 440 pixeis
	global.goto_room = 3 //pra sair desse if
	p2 = 0
	s = 1.5
	
}
//goto room = 1 - tutorial /// =2 fase ; =3 pra sair desse if entao 3 = fase tbm

if (global.goto_room == 1 and p2 == 100) // sai do tutorial e vai pr ojogo
{
	p2 = 0
	global.goto_room =2
	room_goto(Room1)
}

if (global.goto_room == 3 and p2 == 200) // sai do jogo e vai pro final
{
	p2 = 0
	global.goto_room = 4
	room_goto(Rm_final)
}
