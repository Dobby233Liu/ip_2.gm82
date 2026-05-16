#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
event_inherited()
hzo = 0
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var hz;hz= room ==rm_cbtroom&&interacts==2&&!hzo
event_inherited()
if hz {
o_player.dire=270;
o_player._updatedir=1
o_player.y+=10
hzo=1
}
