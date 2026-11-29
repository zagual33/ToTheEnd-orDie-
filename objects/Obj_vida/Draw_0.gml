draw_self()
//var cor_ant = draw_get_colour()
draw_set_font(Fnt_vida)
state = clamp(state,0,5)

switch state{
	
	case 0 : draw_set_colour(c_green)
	break;
	case 1: draw_set_colour(c_lime)
	break
	case 2 : draw_set_colour(c_yellow)
	break
	case 3 :draw_set_colour(c_orange)
	break
	case 4 :draw_set_colour(c_red)
	break
	case 5 :draw_set_colour(c_white)
	break	
}

draw_text_transformed(x+45,y-25,condition[state],1.2,1.2,1)






//draw_set_colour(cor_ant)
draw_set_font(-1)