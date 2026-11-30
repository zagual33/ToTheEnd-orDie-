if (estado == "dead" and ex == false){
	ex = true
sprite_index = spr_c_morto
audio_stop_all()
audio_play_sound(snd_morte, 0, 0)
audio_play_sound(snd_crack, 0, 0)

alarm[0] = 120

}
//if estado = "dead" exit
if estado != "dead"{

		
         
		if global.velG < 0 image_xscale = -1
		else if global.velG > 0 image_xscale = 1
		var up = keyboard_check_pressed(vk_space)
		var chao = place_meeting(x,y+1,Obj_colison)

		//show_debug_message(velx)
		yvel += g


		if (chao and estado != "dead" ) {
			estado = "normal"
		     if global.velG > 0 || global.velG < 0 sprite_index = spr_corredor_correndo_normal
			 if global.velG = 0 sprite_index = spr_corredor_parado
			if (up and estado != "dead"){
				sprite_index = spr_core_pulando
				estado = "ar"
		    yvel = altura_pulo
			}
		}


		if (! place_meeting(x,y+yvel,Obj_colison)) {
		    y += yvel;
		} else {
	
		    yvel = 0;
		}

		//caso ele acerte o bostaculo
		if (place_meeting(x+1,y,Obj_obstaculo))
		{
	       audio_play_sound(snd_crack, 0, 0)
			alarm[0] = 90
			//Obj_obstaculo.sprite_index = Spr_obstaculo_destroy
		}

        if estado != "dead" {
		if (keyboard_check_pressed(ord("D"))){   global.velG = velx ;sprite_index = spr_corredor_correndo_normal  }
		if (keyboard_check_pressed(ord("A"))){   global.velG = -2 ;sprite_index = spr_corredor_correndo_normal }

		if (keyboard_check_released(ord("D"))){   global.velG = 0 ; sprite_index = spr_corredor_parado }
		if (keyboard_check_released(ord("A"))){   global.velG = 0 ; sprite_index = spr_corredor_parado }
		}

		if (keyboard_check_pressed(vk_right) and estado = "normal" and cowdon_soco == 0){ instance_create_layer(x+40,y - 62,"Instances", Obj_soco) ; estado = "soco" ; cowdon_soco = 1; alarm[2] = 75}



		if (global.velG > 6){
			sprite_index = spr_core_correndo_rap
		}	


		if estado == "soco" and estado != "dead"{
		sprite_index = spr_core_socando

		}



			if 	Obj_vida.state  == 5 {//morreu
		
		Obj_corredor.velx = 0
		global.velG = 0
		Obj_corredor.estado ="dead"
		  }

}
//show_debug_message(estado)

















