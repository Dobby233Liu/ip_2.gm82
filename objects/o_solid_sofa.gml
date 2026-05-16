#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
event_inherited()
sit=0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if sit && keyboard_check_pressed_binds(0) {
keyboard_clear_binds(0)sound_play(sn_wing)
sit = 0
o_player.x = oldx
o_player.y = oldy
o_player.stop=0
o_player.dire=odir
o_player._updatedir=1
}
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
sound_play(sn_wing)
oldx=o_player.x
oldy = o_player.y
odir = o_player.dire
o_player.x = bbox_left+sprite_width/2
o_player.y = bbox_top+sprite_height/2
o_player.dire = choose(180, 0)
o_player._updatedir=1
sit=1
o_player.stop=2
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if(instance_exists(o_player)&&o_player.showcol) {
depthize()
var olda;
olda = image_alpha
image_alpha=0.5
draw_self()
image_alpha=olda
}
