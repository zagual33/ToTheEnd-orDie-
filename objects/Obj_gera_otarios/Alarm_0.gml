randomise()

var i = choose(1,2)

if i = 1 {
	var q =	choose (-30,-20,-10,0,+10,+20,+30)
	instance_create_layer(x,y + i, "Instances",Obj_otario1 )
}
else
{
		var q =	choose (-30,-20,-10,0,+10,+20,+30)
	instance_create_layer(x,y + i, "Instances",Obj_otario2 )
}


var i = choose(0.2,0.5,0.8,1, 1.2)
alarm[0] = 200*i