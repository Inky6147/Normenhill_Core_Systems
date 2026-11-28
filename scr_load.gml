filechoicebk = global.filechoice
scr_initgame()
global.filechoice = filechoicebk
file = ("file_ch" + string(global.chapter) + "_" + string(global.filechoice))
myfileid = file_text_open_read(file)
global.char[0] = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.char[1] = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.char[2] = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.charname[1] = file_text_read_string(myfileid)
file_text_readln(myfileid)
global.charname[2] = file_text_read_string(myfileid)
file_text_readln(myfileid)
global.charname[3] = file_text_read_string(myfileid)
file_text_readln(myfileid)
global.charname[4] = file_text_read_string(myfileid)
file_text_readln(myfileid)
global.charname[5] = file_text_read_string(myfileid)
file_text_readln(myfileid)
global.gild = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.mana = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.maxmana = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.xp = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.lvl = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.currentroom = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.inv = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.invc = file_text_read_real(myfileid)
file_text_readln(myfileid)
for (i = 0; i < 6; i += 1)
{
    global.hp[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.max_hp[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.atk[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.def[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.mag[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.weapon[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.armor[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.charweapon[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.chararmor[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    for (q = 0; q < 2; q += 1)
    {
        global.itematk[i, q] = file_text_read_real(myfileid)
        file_text_readln(myfileid)
        global.itemdef[i, q] = file_text_read_real(myfileid)
        file_text_readln(myfileid)
        global.itemmag[i, q] = file_text_read_real(myfileid)
        file_text_readln(myfileid)
    }
    for (j = 0; j < 10; j += 1)
    {
        global.skill[i, j] = file_text_read_real(myfileid)
        file_text_readln(myfileid)
    }
}
for (j = 0; j < 11; j += 1)
{
    global.item[j] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
    global.item_key[j] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
}
for (i = 0; i < 9999; i += 1)
{
    global.flag[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
}
global.plot = file_text_read_real(myfileid)
file_text_readln(myfileid)
global.time = file_text_read_real(myfileid)
file_text_readln(myfileid)
for (i = 0; i < 6; i += 1)
{
    global.battleskill[i] = file_text_read_real(myfileid)
    file_text_readln(myfileid)
}
file_text_close(myfileid)
ini_open("game.ini")
var murderer = ini_read_real("Bon","Kills",0)
if (murderer > 0)
{
    if (scr_havechar(2))
    {
        global.char[1] = 0
        global.char[2] = 0
    }
    if (global.plot >= 13 && global.currentroom < room_forest26 && global.flag[15] > 0)
    {
        if (scr_havechar(4) == 0 && global.flag[3] < 2)
            global.char[1] = 4
    }
}
ini_close()
if (global.flag[14] == 1)
    global.flag[14] = 0
if (global.item_key[0] == 0)    
    global.item_key[0] = 1
if (global.skill[1, 0] == 0)
    global.skill[1, 0] = 1
if (global.skill[2, 0] == 0)
    global.skill[2, 0] = 3
snd_volume(global.currentsong[1], (1 * global.flag[16]), 0)
audio_group_set_gain(0, global.flag[17], 0)
scr_tempsave()
show_debug_message(string(global.currentroom))
if (global.border_enabled == 1 && global.border_alpha == 0)
{
    with (obj_time)
        borderfade = 1
}
room_goto(global.currentroom)
                
