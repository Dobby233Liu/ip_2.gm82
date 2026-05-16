#define Create_0
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
if sprite_index=sp_event {
sprite_index=noone
}
event_inherited()
interacts=0
interactmax = 1
messages[0, 0]="%%%"
#define Other_10
/*"/*'/**//* YYD ACTION
lib_id=1
action_id=603
applies_to=self
*/
var i;i=0;
while(messages[interacts, i]!="%%%"){
show_message(messages[interacts, i])
i+=1
}
if interacts<interactmax-1
interacts+=1
