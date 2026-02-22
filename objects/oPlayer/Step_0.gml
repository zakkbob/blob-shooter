var x_diff = 0
var y_diff = 0

if (keyboard_check(ord("W"))) {
	y_diff -= 1
}

if (keyboard_check(ord("A"))) {
	x_diff -= 1
}

if (keyboard_check(ord("S"))) {
	y_diff += 1
}

if (keyboard_check(ord("D"))) {
	x_diff += 1
}

if (x_diff >0){
	image_xscale = 1
} else if (x_diff <0){
	image_xscale = -1
}

length = sqrt(sqr(x_diff) + sqr(y_diff)) 
length = length == 0 ? 1: length

x_diff = x_diff/length * movement_speed
y_diff = y_diff/length * movement_speed

with (oBackground) {
	x -= x_diff
	y -= y_diff
}

if (can_shoot) {
	can_shoot = false
	alarm[0] = ceil(game_get_speed(gamespeed_fps)/bullet_rate)
	
	origin_x = x - oPlayer.sprite_xoffset * image_xscale
	origin_y = y - oPlayer.sprite_yoffset
	angle = point_direction(origin_x, origin_y, mouse_x-5, mouse_y-5)
	instance_create_layer(origin_x, origin_y, 0, oSludge, {speed: 5, direction: angle})
}