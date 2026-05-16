#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
dire = 270
nspd = 3
depthize()
stop = 0
showcol = 0
_updatedir=0
hspee = 0
vspee = 0

var followerspr;
followerspr[0] = sp_follower_sus
var i;i = 0;
repeat(1) {
followers[i] = instance_create(x, y - (i+1)*24, o_follower)
followers[i].sprite_index = followerspr[i]
followers[i].who = id
followers[i].lastdir = dire
followers[i].which=i
i+=1
}

stepcounter = 0
//jankcounter = 0
movingx = 0
movingy = 0
lmx = 0
lmy = 0
#define Step_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var moving,movingpre,dir;
moving=0;movingpre=0;dir=-1;
var llmx, llmy; llmx=movingx ; llmy = movingy
 var ox,oy;ox=x;oy=y
if !stop
{
if keyboard_check(vk_right) dir=0;
else if keyboard_check(vk_down) dir=270;
else if keyboard_check(vk_left) dir=180;
else if keyboard_check(vk_up) dir=90;
var movex1,movex2,movex3,movex4;
movex1 = keyboard_check(vk_right);movex2 = keyboard_check(vk_left);
movey1 = keyboard_check(vk_down);movey2 = keyboard_check(vk_up);
movingx = movex1-movex2
movingy = movey1- movey2
/*var ycc;ycc = 1; var bkk;bkk=0

  if place_meeting(x,y+ycc, o_collision) && !(llmy<0 and movingy>0) {
  bkk = 1
  y-=ycc
  }

  if place_meeting(x,y-ycc, o_collision) && !(llmy > 0 and movingy < 0) {
  bkk = 1
  y+=ycc
  }

  if place_meeting(x+ycc,y, o_collision) && !(llmx<0 and movingx>0) {
  bkk = 1
  x-=ycc
  }

  if place_meeting(x-ycc,y, o_collision) && !(llmx > 0 and movingx < 0) {
  bkk = 1
  x+=ycc
  }
  if (bkk) {
  if(movey1>0) movey2=0
  else if(movey2>0) movey1=0
  if(movex1>0) movex2=0
  else if(movex2>0) movex1=0} else {
  if(movey2>0) movey1=0
  else if(movey1>0) movey2=0
  if(movex2>0) movex1=0
  else if(movex1>0) movex2=0}*/
movingpre = movex1||movex2||movey1||movey2
movingx = movex1-movex2
movingy = movey1- movey2
moving = movingpre&& (movingx!=0||movingy!=0)
if movingpre
dir=point_direction(0, 0, movingx,movingy);
}

if (moving) {
 dire=dir
 lmx = movingx
 lmy = movingy;
 var nowspd;nowspd = nspd;
 if movingx!=0
  hspee = nowspd*movingx else hspee = 0
 if movingy!=0
  vspee = nowspd*movingy else vspee = 0
  var dxx, dxy;
  dxx = x+hspee
  dxy = y+vspee
  if dxx<0 || dxx>room_width hspee = 0
  if dxy<0 || dxy>room_height vspee = 0
 while place_meeting(x+hspee,y, o_collision) {
 hspee = approach(hspee, 0, 1)
 if hspee=0 break
 }
 while place_meeting(x, y+vspee, o_collision) {
 vspee = approach(vspee, 0, 1)
 if vspee=0 break

 }
  dxx = x+hspee
  dxy = y+vspee
  if dxx<0 || dxx>room_width hspee = 0
  if dxy<0 || dxy>room_height vspee = 0
  dxx = x+hspee
  dxy = y+vspee
  x = dxx; y =  dxy
  hspee=x-ox;vspee=y-oy;

  if hspee != 0 || vspee!=0 {
      if stepcounter == nspd*4 {
      sound_play(sn_step1)
      stepcounter = 0}
      else
      stepcounter += 1
  }
} else  {hspee = 0;vspee =0 }
if hspee = 0 && vspee=0{
  stepcounter = 0
 }

var interactable;
/*interactable = instance_place(x+nspd,y, o_interactable)
if(interactable==noone) interactable = instance_place(x-nspd,y, o_interactable)
if(interactable==noone) interactable = instance_place(x,y+nspd, o_interactable)
if(interactable==noone) interactable = instance_place(x,y-nspd, o_interactable)*/
var ih,iv;
/*ih=lengthdir_x( nspd,dire)
iv=lengthdir_y( nspd,dire)*/
if lmx>0 then ih = nspd else ih = -nspd
if lmy>0 then iv = nspd else iv = -nspd
interactable = instance_place(x+ih,y+iv, o_interactable_solid)
if (interactable=noone)
interactable = instance_place(x+ih,y+iv, o_interactable)
if (!stop && interactable!=noone &&keyboard_check_pressed_binds(0)) {
  keyboard_clear_binds(0)
stop = 1
  with (interactable) event_user(0);
  if stop == 2 stop = 1 else
stop = 0
}

depthize()
#define KeyPress_86
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
showcol=!showcol ;
