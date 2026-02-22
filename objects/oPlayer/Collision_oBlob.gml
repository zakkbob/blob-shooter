if  (can_take_damage){
	life--
	can_take_damage = false
	alarm[2] = damage_cooldown
}

if (life <= 0) {
	room_goto_next()
}