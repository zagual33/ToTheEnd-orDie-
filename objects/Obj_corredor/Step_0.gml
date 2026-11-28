
if global.velG < 0 image_xscale = -1
else if global.velG > 0 image_xscale = 1
var up = keyboard_check_pressed(vk_space)
var chao = place_meeting(x,y+1,Obj_colison)

show_debug_message(velx)
yvel += g


if (chao ) {
	estado = "normal"
     if global.velG > 0 || global.velG < 0 sprite_index = spr_corredor_correndo_normal
	 if global.velG = 0 sprite_index = spr_corredor_parado
	if (up){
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
	
	alarm[0] = 90
	//Obj_obstaculo.sprite_index = Spr_obstaculo_destroy
}


