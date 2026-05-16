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
image_alpha=1
draw_self()
image_alpha=olda
}
