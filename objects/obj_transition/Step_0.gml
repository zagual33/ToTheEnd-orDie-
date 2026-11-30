if global.transition = 1
{
	image_alpha += 0.01
	if image_alpha >= 1 {
		room_goto(Rm_tutorial)
		global.transition = 0
	}
}
if room = Rm_tutorial {

	image_alpha -= 0.01
	if image_alpha <= 0 image_alpha = 0
}
if room = Room1 {

	image_alpha -= 0.01
	if image_alpha <= 0 image_alpha = 0
}