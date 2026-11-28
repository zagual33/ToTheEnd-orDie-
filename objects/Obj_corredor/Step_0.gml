
var up = keyboard_check_pressed(vk_space)
var chao = place_meeting(x,y+1,Obj_colison)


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




