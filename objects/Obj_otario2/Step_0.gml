if (Obj_corredor.estado != "dead"){
if(place_meeting(x-1,y, Obj_soco)) // fica fodido
{
	fodido = 1
	sprite_index = Spr_otario2_fodido
}

if ( fodido == 0){
x -= global.velG *0.8
}
else
{
 x -= global.velG 
}

}