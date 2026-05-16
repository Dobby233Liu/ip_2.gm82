#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/

event_inherited()
_candraw=1
giddy = -1
#define Destroy_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if giddy video_destroy(giddy)
#define Other_5
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if giddy video_destroy(giddy)
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if !giddy {
show_message("G follows fourty: Btw teenage human.")
show_message("Meet mike spdt from spdt")
show_message("The neww enterainer watch him do the thing")
with(o_music) sound_stop(music)
giddy = video_play("dance.rv2", true)
_candraw=0
} else
    show_message("Mike spdt: I am in joy")
#define Draw_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (giddy ) {
video_draw(giddy, x-sprite_xoffset-sprite_width/2, y-sprite_yoffset, sprite_width*2, sprite_height)
}
event_inherited()
