var cor_at = draw_get_colour()
draw_self()

for (var i = 0; i < array_length(tut); i++){
	
draw_set_colour(c_black)
	draw_text(x,y+15*i,tut[i])

draw_set_colour(c_white)
}

draw_set_colour(cor_at)