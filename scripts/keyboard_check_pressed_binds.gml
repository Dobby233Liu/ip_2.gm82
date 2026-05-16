switch(argument0) {
case 0: return keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord('Z'))
default: return false
}
