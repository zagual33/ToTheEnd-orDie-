if (Obj_corredor.estado != "dead"){

		x -= global.velG


		if (place_meeting(x-1,y,Obj_corredor)){
			instance_create_layer(x,y,"Instances",Obj_obstaculo_destroww)
			global.velG *=0.35
			Obj_corredor.estado = "hurt"
			Obj_hurts_na_tela.encostou = 1
			Obj_vida.state+=1
			instance_destroy(id)
	

		}


		if (place_meeting(x+1,y,Obj_soco)){
			instance_create_layer(x,y,"Instances",Obj_obstaculo_destroww)
	
			instance_destroy(id)
		}
}