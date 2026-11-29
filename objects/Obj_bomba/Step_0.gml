x -= global.velG


if (place_meeting(x-1,y,Obj_corredor)){
	
	//Obj_corredor.estado = "hurt"
	//Obj_hurts_na_tela.encostou = 1
	Obj_vida.state+=5
	Obj_corredor.velx*=0
	Obj_corredor.estado = "dead"
	instance_destroy(id)
	

}