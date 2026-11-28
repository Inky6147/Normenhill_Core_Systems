if (drowned == 1)
{
    if (global.flag[3] == 2 && global.plot >= 18 && room < room_forest47)
        snd_stop(global.currentsong[1])
    if (snd_is_playing(snd_helicopter))
        snd_stop(snd_helicopter)
    hurt = 1
    if (instance_exists(obj_caterpillarchar))
    {
        with (obj_caterpillarchar)
            hurt = 1
    }
    if (d_t >= 80)
        instance_create(0,0,obj_fadeout)
    else
    {
        y += 0.5
        d_t += 1
    }
    if (instance_exists(obj_fadeout))
    {
        if (obj_fadeout.image_alpha >= 1)
        {
            if (not(global.flag[3] == 2 && global.plot >= 18 && room < room_forest47))
            {
                x = xpos_d
                y = ypos_d
                global.inv = 0
                if (instance_exists(obj_caterpillarchar))
                {
                    with (obj_caterpillarchar)
                        scr_cinstance_teleport()
                }
                var f = instance_create(0,0,obj_persistentfadein)
                with (f)
                    fadespeed = -0.08
            }
            else
            {
                var f = instance_create(0,0,obj_persistentfadein)
                with (f)
                    fadespeed = -0.08
                room_goto(room_underwater_creepy)
            }
        }
    }
    if (instance_exists(obj_persistentfadein))
    {
        with (obj_fadeout)
            instance_destroy()
        global.interact = 0
        d_t = 0
        drowned = 0
    }
}
if(global.interact == 0)
{
if ((control_pressed(6) || control_pressed(11)) && onebuffer < 0 && grab != 2 && battlemode == 0 && global.mnfight == -1)
{
    var f = instance_create(0,0,obj_persistentfadein)
    with (f)
        fadespeed = -0.08
    if (snd_is_playing(snd_helicopter))
        snd_stop(snd_helicopter)
    onebuffer = 2
    global.interact = 5
}
//React
if ((battlemode == 0 || (global.mnfight == 2 && cutscene == 0)) && h_land == 0 && grab < 2)
{
    inputX = (control_held(1) - control_held(3))
    inputY = (control_held(0) - control_held(2))
}
else
{
    inputX = 0
    inputY = 0
}
if (instance_exists(obj_water))
    w_level = max(bbox_bottom - obj_water.y,0)
if (scr_in_water() && w_level > 10)
{
    moveSpeed = 2
    runSpeed = 3
    grav = 0.06
    jumpHeight = 3.6
    in_water = 1
    falltimer = 0
}
else
{
    moveSpeed = 3
    runSpeed = 4
    grav = 0.2
    jumpHeight = 5.6
    in_water = 0
    if (velY > 0)
        falltimer += 1
}
if (scr_in_water() && w_level > 40)
{
    target = 4
    var battledef = ((global.def[global.char[0]] + global.itemdef[global.char[0],0]) + global.itemdef[global.char[0],1])
    damage = ceil((global.max_hp[global.char[0]] / 6) + battledef)
    if (target != 4)
        scr_damage()
    if (target == 4)
        scr_damage_all_overworld()
    snd_stop(snd_hit)
    var spl = snd_play(snd_splash)
    snd_pitch(spl, 0.5)
    drowned = 1
    global.interact = 1
}
if (hurt == 1)
{
    if (global.myfight != 0)
    {
        if (hurttimer <= 3)
        {
            if (in_water == 0)
                velY = -3
            else
                velY = -1
            if (inputX == 0)
                velX += -(sign(image_xscale) * (6 / (1 + in_water)))
            else
                velX += -(sign(image_xscale) * (4 / (1 + in_water)))
        }
        else if (abs(velX) > 3)
            velX = (2 * global.dir) / (1 + in_water)
        attacking = false
        gliding = false
        if (grab == 2)
        {
            x = ceil(x)
            y = ceil(y)
            with (grab_obj)
                grab = 0
            grab = 0
            path_end()
        }
        falltimer = 0
        grab = 0
    }
    if (snd_is_playing(snd_helicopter))
        snd_stop(snd_helicopter)
}
if (h_land == 1)
{
    h_land_timer += 1
    if (h_land_timer >= 80)
    {
        h_land = 0
        h_land_timer = 0
    }
}
grounded = place_meeting(x, y + 1, obj_tile) && velY = 0
if (inputX != 0)
    global.dir = inputX
if (inputX == 0)
{
    if (in_water == 1)
        velX = lerp(velX, 0, 0.325)
    else
        velX = lerp(velX, 0, 0.65)
}
else
{
    if (running)
    {
        if (in_water == 1)
            velX = lerp(velX, inputX * runSpeed, 0.225)
        else
            velX = lerp(velX, inputX * runSpeed, 0.2)
    }
    else
    {
        if (in_water == 1)
            velX = lerp(velX, inputX * moveSpeed, 0.24)
        else
            velX = lerp(velX, inputX * moveSpeed, 0.34)
    }
}
if (!grounded && grab < 2)
{
    if (gliding == 0)
        velY += grav
    else
        velY = glide_grav
}

//Collisions
var dy
repeat (abs(velX))
{
   if (grounded)
   {
        if (place_meeting(x + sign(velX), y, obj_tile))
        {
            dy = up_slope()
            if (dy <= slope_max)
            {
                x += sign(velX)
                y -= dy
                continue
            }
            velX = 0
            break
        }
        else if (!place_meeting(x + sign(velX), y + 1, obj_tile))
        {
            dy = down_slope()
            if (dy <= slope_max)
            {
                x += sign(velX)
                y += dy
                continue
            }
            x += sign(velX)
            continue
        }
        else x += sign(velX)
    }
    else
    {
        if (!place_meeting(x + sign(velX), y, obj_tile))
            x += sign(velX)
        else
        {
            velX = 0
            break
        }
    }
}
repeat (abs(velY)) // Vertical movement
{
    if (!place_meeting(x, y + sign(velY), obj_tile))
    {
        y += sign(velY)
    }
    else
    {
        velY = 0
        break
    }
}
with (collision_rectangle(bbox_left-1, bbox_top-1, bbox_right+1, bbox_bottom+1, obj_doorparent, 0, 0))
{
    event_user(0)
    if (instance_exists(obj_battlecontroller))
    {
        with (obj_battlecontroller)
        {
            alarm[4] = 10
            if (global.flag[14] == 1)
                snd_volume(global.batmusic[1], 0, alarm[4])
        }
    }
}
global.inv -= 1
if (global.inv < 0)
{
    with (collision_rectangle(bbox_left+1, bbox_top+10, bbox_right-1, bbox_bottom-10, obj_bulletparent, 0, 0))
        event_user(0)
}
if (dmgtimer > 0)
    dmgtimer -= 1
if (dmgtimer < 90 && global.hp[global.char[0]] != global.max_hp[global.char[0]] && (global.hp[global.char[0]] >= ceil(global.max_hp[global.char[0]] / 1.2)))
{
    scr_heal(0,1)
    dmgtimer = 180
}
//Jump
if (grounded)
    coyote_time = 8
else
    coyote_time -= 1
if ((control_pressed(4) && (global.battle == 0 || global.mnfight == 2)) && h_land == 0 && hurt == 0 && onebuffer < 0)
    jump_t = 4.5
jump_t = max(0, (jump_t - 0.5))
if (coyote_time > 0 || in_water == 1)
{
    if (jump_t > 0 && falltimer < 50)
    {
        coyote_time = 0
        jump_t = 0
        velY = (-jumpHeight)
    }
}
if ((!grounded) && (!control_held(4)) && velY < -3)
    velY = -3
if ((!grounded) && (!control_held(4)) && velY > -3 && velY < -1)
    velY = -1
if ((!grounded) && hurt == 1)
{
    jump_t = 0
    coyote_time = 0
}
if (grounded && landed == 0)
{
    if (falltimer >= 60)
    {
        h_land = 1
        jump_t = 0
        coyote_time = 0
        instance_create(0,0,obj_shaker)
        with (obj_shaker)
            shakespeed = 1
        snd_play(snd_punch)
    }
    else
        snd_play(landsnd)
    if (scr_in_water() == 0)
        scr_animation(x, bbox_bottom, spr_dust_land, 0.2)
    xpos_d = x
    ypos_d = y
    landed = 1
    land_timer = 6
    falltimer = 0
    gliding_p = -1
}
else if (!grounded)
    landed = 0
//Glide
if (((control_held(4) && scr_skillcheck(4) && global.charmove[0] == 1 && (global.battle == 0 || global.mnfight == 2)) && grab == 0 && attacking == false && h_land == 0 && hurt == 0 && grounded == 0 && coyote_time <= 0 && velY > 0) && gliding == 0)
{
    gliding = 1
    gliding_p = 0
}
else if ((control_released(4) && gliding == 1) || grounded == 1 || attacking == 1 || grab > 0)
{
    gliding = 0
    if (snd_is_playing(snd_helicopter))
        snd_stop(snd_helicopter)
    if (gliding_p == 0)
        gliding_p = 1
}
if (gliding == 1)
{
    if (!snd_is_playing(snd_helicopter))
        snd_play(snd_helicopter)
    falltimer = 0
}
if (hittimer > 0)
{
    if (inputX == 0)
        velX += -(sign(image_xscale) * (5 / (1 + in_water)))
    else
        velX += -(sign(image_xscale) * (3 / (1 + in_water)))
    if (hittimer < 2 && abs(velX) > 3)
        velX = ceil(2 * global.dir)
    hittimer -= 1
}
if (!grounded && velY > 0 && ((battlemode == 0 || global.mnfight == 2) && hurt == 0))
{
    jumped_on_enemy = 0
    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom-2, obj_npc_parent, 0, 1))
        jumped_on_enemy = 1
    if (jumped_on_enemy > 0)
    {
        if (jumped_on_enemy == 1)
            damageableobject = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom-2, obj_npc_parent, 0, 1)
        if (damageableobject != noone && ((y + 47) - (damageableobject.y - (damageableobject.bbox_top - damageableobject.y)) < 0))
        {
            with (damageableobject)
            {
                if (object_index != obj_smallenemy)
                {
                    jumped_on_enemy = 1
                    event_user(0)
                }
            }
        }
    }
}
if ((attacking || grab == 1) && wallhit == 0)
{
    if (collision_rectangle(x + (10 * image_xscale), y + 14, x + (23 * image_xscale), y + 20, obj_tile, 0, 1) && hittimer <= 0)
    {
        if (!collision_rectangle(x + (10 * image_xscale), y + 14, x + (23 * image_xscale), y + 20, obj_platform, 0, 1))
        {
            if (!collision_rectangle(x + (10 * image_xscale), y + 14, x + (23 * image_xscale), y + 20, obj_doorparent, 0, 1))
            {
                hittimer = 5
                instance_create(x + (28 * image_xscale),y,obj_battackeffect)
                wallhit = 1
            }
        }
    }
}
if (attacking)
{
    thisdamage = 0
    if (collision_rectangle(x + (10 * image_xscale), y-6, x + (32 * image_xscale), y + 30,obj_npc_parent, 0, 1))
        thisdamage = 1
    if (collision_rectangle(x + (10 * image_xscale), y-6, x + (32 * image_xscale), y + 30,obj_bulletregular, 0, 1))
        thisdamage = 2
    if (thisdamage > 0)
    {
        if (thisdamage == 1)
            damageableobject = collision_rectangle(x + (10 * image_xscale), y-6, x + (32 * image_xscale), y + 30,obj_npc_parent, 0, 1)
        if (thisdamage == 2)
            damageableobject = collision_rectangle(x + (10 * image_xscale), y-6, x + (32 * image_xscale), y + 30,obj_bulletregular, 0, 1)
        if (damageableobject != noone)
        {
            with (damageableobject)
                event_user(0)
        }
    }
    if (image_index >= (sprite_get_number(attackanim) - 1))
        attacking = false
}
if (control_pressed(5) && global.charmove[0] == 1 && onebuffer < 0 && grab == 0 && hurt == 0 && h_land == 0 && (battlemode == 0 || global.mnfight == 2))
{
    thisinteract = 0
    if (collision_rectangle(x, y, x + (30 * image_xscale), y + 42,obj_interactable, 0, 1))
        thisinteract = 1
    if (collision_rectangle(x, y, x + (30 * image_xscale), y + 42,obj_interactable_solid, 0, 1))
        thisinteract = 2
    if (thisinteract > 0)
    {
        if (thisinteract == 1)
            interactedobject = collision_rectangle(x, y, x + (30 * image_xscale), y + 42, obj_interactable, 0, 1)
        if (thisinteract == 2)
            interactedobject = collision_rectangle(x, y, x + (30 * image_xscale), y + 42, obj_interactable, 0, 1)
        if (interactedobject != noone && grounded == 1)
        {
            with (interactedobject)
                scr_interact()
        }
    }
    else
    {
        if (!attacking)
        {
            wallhit = 0
            attacking = true
            if (!snd_is_playing(dmgsnd))
                snd_play(snd_swing)
        }
    }
    onebuffer = 1
}
if (grab == 2)
{
    if (control_pressed(4))
    {
        velY = (-jumpHeight)
        falltimer = 0
        x = ceil(x)
        y = ceil(y)
        with (grab_obj)
            grab = 0
        grab = 0
        path_end()
    }
}
if (grab == 1)
{
    grab_obj = collision_rectangle(x - (13 * image_xscale), y + 2, x + (76 * image_xscale), y + 22, obj_grab_point, 0, 1)
    if (grab_obj != noone && image_index >= 4)
    {
        velX = 0
        velY = 0
        y = grab_obj.y
        if (x <= grab_obj.x)
        {
            x = grab_obj.x - 55
            path_start(path_swing_l,3.6,path_action_stop,0)
            pth = 0
        }
        if (x > grab_obj.x)
        {
            x = grab_obj.x + 73
            path_start(path_swing_r,3.6,path_action_stop,0)
            pth = 1
        }
        with (grab_obj)
            grab = 1
        grab = 2
    }
    if (grab == 1 && image_index >= (sprite_get_number(spr_bon_grab_f) - 1))
        grab = 0
    if (collision_rectangle(x - (13 * image_xscale), y + 2, x + (76 * image_xscale), y + 22, obj_collectibles, 0, 1))
    {
        with (obj_collectibles)
            event_user(0)
    }
    if (collision_rectangle(x - (13 * image_xscale), y + 2, x + (76 * image_xscale), y + 22, obj_artifact, 0, 1))
    {
        with (obj_artifact)
            event_user(0)
    }
}
if ((control_pressed(7) && scr_skillcheck(2) && global.charmove[0] == 1) && onebuffer < 0 && grab == 0 && attacking == 0 && hurt == 0 && h_land == 0 && (battlemode == 0 || global.mnfight == 2))
{
    snd_play(snd_swing)
    wallhit = 0
    grab = 1
}
if (battlemode == 1)
{
    if (support == 1)
    {
        if (df == 0)
        {
            df = global.battledef[0]
            if (global.lvl >= 2)
                global.battledef[0] = df + (3 * (global.lvl - 1))
            else
                global.battledef[0] = df + 3
        }
    }
    else
    {
        global.battledef[0] = df
        df = 0
    }
    if (bstate != 0)
        global.faceaction[0] = 0
    if (bstate == 1)
    {
        attacking = 1
        scr_battacking(0)
        bstate = 0
    }
    if (bstate == 2)
    {
        if (scr_enemypop() > 0)
            scr_skill(global.charspecial[0], 0)
        bstate = 0
    }
    if (bstate == 4)
    {
        if (scr_enemypop() > 0 && image_index >= sprite_get_number(spr_bon_itemuse_b))
            scr_skill(global.charspecial[0], 0)
    }
    if (bspecial == 1)
    {
        if ((image_index >= 7 && image_index < 8) && !snd_is_playing(snd_grim_grin))
            snd_play(snd_grim_grin)
        if (floor(image_index) == 10 && grin == 0)
        {
            if (scr_enemypop() > 0)
            {
                with (global.einstance[star])
                    sparecon = 2
                grin = 1
            }
        }
        if (global.mnfight == 2)
            bspecial = 0
    }
}
if (global.battle != 0)
    battlemode = 1
else
{
    battlemode = 0
    bspecial = 0
}
onebuffer -= 1
}
else
{
    inputX = 0
    velX = lerp(velX, 0, 0.65)
}
if (global.debug)
{
    if (keyboard_check_pressed(ord("T")))
    {
        if (instance_exists(obj_dialoguer))
            obj_dialoguer.visible = 0
        if (instance_exists(obj_writer))
            obj_writer.visible = 0
        if (instance_exists(obj_face))
            obj_face.visible = 0
    }
    if (keyboard_check_pressed(ord("I")))
        room_speed = 15
    if (keyboard_check_pressed(ord("O")))
        room_speed = 60
    if (keyboard_check_pressed(ord("P")))
        room_speed = 50
    if (keyboard_check_pressed(ord("Q")))
    {
        target = 0
        damage = 10
        scr_damage_all_overworld()
        obj_ovcontroller.charcon = 1
    }
    if (keyboard_check_pressed(vk_insert))
        room_goto_next()
    if (keyboard_check_pressed(vk_delete))
        room_goto_previous()
    if (keyboard_check_pressed(vk_pageup))
        global.plot += 1
    if (keyboard_check_pressed(vk_pagedown))
        global.plot -= 1
    if (keyboard_check_pressed(vk_f1))
    {
        if (!instance_exists(obj_savepoint))
            instance_create(x,y,obj_savepoint)
    }
    if (keyboard_check_pressed(vk_f2))
    {
        if (instance_exists(obj_ovcontroller))
        {
            if (obj_ovcontroller.visible == 1)
            {
                with (obj_ovcontroller)
                    visible = 0
            }
            else
            {
                with (obj_ovcontroller)
                    visible = 1
            }
        }
    }
    if (keyboard_check_pressed(vk_f3))
    {
        if (visible == 1)
        {
            visible = 0
            if (instance_exists(obj_caterpillarchar))
            {
                with (obj_caterpillarchar)
                    visible = 0
            }
        }
        else
        {
            visible = 1
            if (instance_exists(obj_caterpillarchar))
            {
                with (obj_caterpillarchar)
                    visible = 1
            }
        }
    }
    if (keyboard_check_pressed(ord("S")))
    {
        if (!instance_exists(obj_savepoint))
            instance_create(x,y,obj_savepoint)
    }
    if (keyboard_check_pressed(ord("W")) && global.battle != 0)
    {
        target = 4
        damage = 10
        scr_damage()
        obj_ovcontroller.charcon = 1
    }
    if (keyboard_check_pressed(ord("L")))
    {
        global.xp += 100
        scr_levelup()
    }
    if (keyboard_check_pressed(ord("E")))
    {
        scr_healall(12)
        global.mana += 20
    }
    if (keyboard_check_pressed(ord("R")))
        game_restart()
}
