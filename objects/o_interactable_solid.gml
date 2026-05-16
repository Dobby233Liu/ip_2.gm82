#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if sprite_index=sp_event {
sprite_index=noone
}
_candraw = 1
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
depthize()
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if sprite_index>=0&&_candraw draw_self()
if(instance_exists(o_player)&&o_player.showcol) {
draw_set_color(c_blue)
draw_set_alpha(0.5)
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, 0)
draw_set_color(c_white)
draw_set_alpha(1)
}
