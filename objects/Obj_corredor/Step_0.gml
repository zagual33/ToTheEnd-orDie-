
var up = keyboard_check_pressed(vk_space)
var chao = place_meeting(x,y+1,Obj_colison)

show_debug_message(velx)
yvel += g


if (chao ) {
	if (up){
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
	velx *= 0.3
	alarm[0] = 90
	//Obj_obstaculo.sprite_index = Spr_obstaculo_destroy
}


