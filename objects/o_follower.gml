#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
following= 1
who = noone
which = 0
nspd = 4
lastdir = 270
depthize()
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (following=1&&instance_exists(who)) {
var xx, yy;
xx = who.x - lengthdir_x((which+1)*24, lastdir)
yy = who.y - lengthdir_y((which+1)*24,lastdir)
event_user(1)

        if (point_distance(x, y, xx, yy) >= 2)
        {
        //move_towards_point(xx, yy, nspd)
        x = approach(x, xx, nspd)
        y= approach(y, yy, nspd)
        } else {x=xx;y=yy;}
}
depthize()
#define Other_11
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if (who.hspee != 0 || who.vspee !=0 || who._updatedir){
    lastdir = who.dire
    who._updatedir = 0 }
    else {
    //if lastdir > 180
    lastdir = lastdir - lastdir mod 90
    }
