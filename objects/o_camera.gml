#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
view = 0
spd = 4
interpolate=1
roomdone=false
#define Step_1
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if !roomdone event_perform(ev_other, ev_room_start)
else
event_user(0)
#define Other_4
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
view_visible[view] = true
view_wview[view] = 320
view_hview[view] = 240
view_wport[view] = 640
view_hport[view] = 480
var ix;ix=interpolate
interpolate=0;event_user(0)
interpolate=ix
roomdone = true
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if !instance_exists(o_player) exit;

var xx, yy;
xx=clamp(o_player.x-o_player.sprite_xoffset
+(o_player.sprite_width/2)-(view_wview[view]/2),  0, room_width-view_wview[view])
yy=clamp(o_player.y-o_player.sprite_yoffset
+(o_player.sprite_height/2)-(view_hview[view]/2), 0,  room_height-view_hview[view])
xx=ceil(xx);yy=ceil(yy);
if (interpolate){
view_xview[view] = ceil(approach(view_xview[view], xx, spd))
view_yview[view] = ceil(approach(view_yview[view], yy, spd))
} else {
view_xview[view] = xx
view_yview[view] = yy
}
