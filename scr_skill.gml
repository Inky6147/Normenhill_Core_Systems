skill = argument0
caster = argument1
star = global.chartarget[argument1]
global.skilldelay = 10
switch skill
{
    case 1:
        scr_healitemskill(10)
        break
    case 2:
        scr_healitemallskill(5)
        break
    case 3:
        scr_healitemallskill(15)
        break
    case 4:
        scr_healitemskill(15)
        break
    case 5:
        scr_healitemskill(30)
        break
    case 101:
        if (global.enemy[star] == 0)
            scr_retarget_skill()
        if (global.enemy[star] == 1)
        {
            if ((global.mercymod[star] >= 100 || global.enemyhp[star] <= global.enemymaxhp[star] / 2.5) && global.enemy_type[star] != 9)
            {
                with (global.einstance[star])
                {
                    global.flag[(51 + myself)] = 2
                    event_user(10)
                    scr_enemydefeat()
                }
            }
        }
        global.skilldelay = 45
        break
    case 203:
        if (global.enemy[star] == 0)
            scr_retarget_skill()
        if (global.enemy[star] == 1)
        {
            with (global.einstance[star])
                sparecon = 1
            with (global.cinstance[caster])
            {
                snd_play(snd_twinkle)
                charisma = choose(0,1)
                bstate = 7
            }
        }
        global.skilldelay = 45
        break;
    case 204:
        break
    case 205: //Healing Light
        with (global.cinstance[star])
            scr_healitemskill((global.hp[global.char[star]] / 2))
        with (global.cinstance[caster])
        {
            bstate = 6
        }
        global.skilldelay = 45
        break
    case 206: //Grim Grin
        if (global.enemy[star] == 0)
            scr_retarget_skill()
        if (global.enemy[star] == 1)
        {
            with (global.cinstance[caster])
                bspecial = 1
        }
        global.skilldelay = 135
        break
    case 208: //Support
        var rand = choose(0,1,2)
        if (global.enemy[star] == 0)
            scr_retarget_skill()
        if (global.chardead[star] == 0)
        {
            with (global.cinstance[star])
                support = 1
            with (global.cinstance[caster])
            {
                snd_play(snd_support)
                bstate = 8
            }
        }
        global.skilldelay = 45
        break
    default:
        break
}

