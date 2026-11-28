if (global.enemy[myself] == 1)
{
    var _bonus = 0,
        _itemchance = random(100),
        _item = choose(1,2,4);
    if (global.enemyxp[myself] > 3)
        _bonus = ((2 * global.lvl) * violence)
    else
        _bonus = 0
    global.gild += global.enemygild[myself] + _bonus
    if (global.chapter == 1)
    {
        if (global.lvl < 3)
            global.xp += global.enemyxp[myself] + _bonus
    }
    if (global.enemygild[myself] > 0)
    {
        d = instance_create(x,y-22,obj_healwriter)
        d.gild = global.enemygild[myself]
        with (d)
            type = 9
    }
    
    if ((violence > 0 && ceil(_itemchance) >= (95 - (10 * violence))) && global.enemyitem == 0)
    {
        scr_itemget(_item)
        if (noroom == 0)
        {
            e = instance_create(x,y-30,obj_healwriter)
            e.item = scr_lang_get_string("item_name_" + string(_item))
            with (e)
                type = 10
            global.enemyitem = 1
        }
    }
    global.enemy[myself] = 0
    if (global.flag[(51 + myself)] == 0)
    {
        global.flag[(51 + myself)] = 2
        if ((global.enemyhp[myself] <= 0 || global.enemyhp[myself] < (global.enemymaxhp[myself] / 3)) && global.enemy_type[myself] != 9 && global.enemy_type[myself] != 10)
            global.flag[(51 + myself)] = 1
    }
    if (global.flag[(51 + myself)] == 1)
    {
        global.flag[40] += 1
        if (global.flag[13] < 2)
            global.flag[180] += 1
        if (global.chapter == 1)
        {
            if (global.enemy_type[myself] == 2 && global.plot < 13)
                global.flag[181] += 1
            if (global.enemy_type[myself] == 3 && (global.flag[40] > 2 && global.flag[13] == 2))
                global.flag[182] = 1
        }
    }
    if (global.flag[(51 + myself)] == 2)
        global.flag[41] += 1
    if (global.flag[(51 + myself)] == 3)
        global.flag[42] += 1
    if (scr_enemypop() == 0)
    {
        _amt_add = 0
        _violenced = 0
        _spared = 0
        for (d_i = 0; d_i < 3; d_i += 1)
        {
            if (global.flag[(51 + d_i)] != 0)
                _amt_add += 1
            if (global.flag[(51 + d_i)] == 1)
                _violenced += 1
            if (global.flag[(51 + d_i)] == 2)
                _spared += 1
        }
        if (_spared > 0)
            global.flag[50] = 2
        if (_violenced > 0)
            global.flag[50] = 1
        if (global.flag[600 + global.encounter] == 0)
            global.flag[600 + global.encounter] = 1
    }
    event_user(11)
}

