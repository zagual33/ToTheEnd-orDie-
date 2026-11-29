x -= 5*2

if (place_meeting(x-1,y,Obj_corredor)){
			
			global.velG *=0.35
			Obj_corredor.estado = "hurt"
			Obj_hurts_na_tela.encostou = 1
			Obj_vida.state+=1
			instance_destroy(id)
	

		}