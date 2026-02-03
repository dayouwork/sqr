
function sq_AddFunctionName(appendage)
{
 appendage.sq_AddFunctionName("onStart", "onStart_appendage_all_font")
 appendage.sq_AddFunctionName("onSetHp", "onSetHp_appendage_all_font")
 appendage.sq_AddFunctionName("onApplyHpDamage", "onApplyHpDamage_appendage_all_font") 
 appendage.sq_AddFunctionName("proc", "proc_appendage_all_font")
}


function onSetHp_appendage_all_font(appendage, hp, attacker)
{
    if (!appendage)
        return hp;
    local parentObj = appendage.getParent();
    local chr = sq_getMyCharacter();
    if (!parentObj || !chr)
    {
        return hp;
    }
    local currentHp = parentObj.getHp();

    if (chr.isMyControlObject() && attacker == null && currentHp > hp && chr.isEnemy(parentObj))
    {
        local fontType = ::Font_Setting;
        local realHp = currentHp - hp;
        if (realHp < fontType.activestatusMaxLimit)
        {
            return hp;
        }
        local xPos = parentObj.getXPos();
        local yPos = (parentObj.getYPos() - sq_GetHeightObject(parentObj) * fontType.targetHeightRate).tointeger();
        local isBack = sq_getRandom(0, 100) < fontType.criticalRate;
        sq_BinaryStartWrite();
        sq_BinaryWriteDword(-506807329);
        sq_BinaryWriteDword(1);
        sq_BinaryWriteDword(realHp);
        sq_BinaryWriteDword(sq_GetGroup(parentObj));
        sq_BinaryWriteDword(sq_GetUniqueId(parentObj));
        sq_BinaryWriteBool(isBack);
        sq_BinaryWriteDword(xPos);
        sq_BinaryWriteDword(yPos);
        sq_BinaryWriteBool(isActiveStatusSetHp_Font_All(parentObj));
        sq_SendChangeSkillEffectPacket(chr, 255);
    }
    return hp;
}


function onApplyHpDamage_appendage_all_font(appendage, newHpDamage, attacker)
{
    if (!appendage)
        return newHpDamage;
    local parentObj = appendage.getParent();
    local chr = sq_getMyCharacter();
    if (!parentObj || !attacker || !chr)
    {
        return newHpDamage;
    }
    if (newHpDamage == 0)
        return newHpDamage;
    local fontType = ::Font_Setting;
    local XPos = parentObj.getXPos();
    local YPos = (parentObj.getYPos() - sq_GetHeightObject(parentObj) * fontType.targetHeightRate).tointeger();
    local isBack = sq_getRandom(0, 100) < fontType.criticalRate;
    sq_BinaryStartWrite();
    sq_BinaryWriteDword(-506807329);
    sq_BinaryWriteDword(0);
    sq_BinaryWriteDword(newHpDamage);
    sq_BinaryWriteDword(sq_GetGroup(parentObj));
    sq_BinaryWriteDword(sq_GetUniqueId(parentObj));
    sq_BinaryWriteBool(isBack);
    sq_BinaryWriteDword(XPos);
    sq_BinaryWriteDword(YPos);
    sq_BinaryWriteDword(sq_GetGroup(attacker));
    sq_BinaryWriteDword(sq_GetUniqueId(attacker));
    sq_BinaryWriteDword(parentObj.getTeam());
    sq_BinaryWriteDword(attacker.getTeam());

    sq_SendChangeSkillEffectPacket(chr, 255);
    return newHpDamage;
}


function proc_appendage_all_font(appendage)
{
    if (!appendage)
        return;
    local newHpDamage = appendage.getParent();
    if (!newHpDamage || newHpDamage.isDead())
    {
        return;
    }
    local attacker = appendage.getTimer().Get();
    local parentObj = appendage.sq_var.get_timer_vector(0);
    if (parentObj)
        if (parentObj.isOnEvent(attacker) == true)
        {

            if (!newHpDamage.isDead())
                for (local chr = 0; chr < FONT_ACTIVESTATUS_ANINAME.len(); chr++)
                {

                    if (sq_IsValidActiveStatus(newHpDamage, chr) && appendage.getVar("active").getBool(chr) != true)
                    {
                        appendage.getVar("active").setBool(chr, true);

                        local fontType = sq_CreateAnimation(FONT_ACTIVESTATUS_ANIPATH, FONT_ACTIVESTATUS_ANINAME[chr]);
                        local XPos = sq_CreatePooledObject(fontType, true);
                        sq_SetCurrentDirection(XPos, ENUM_DIRECTION_RIGHT);
                        XPos.setCurrentPos(
                            (newHpDamage.getDirection() == ENUM_DIRECTION_RIGHT) ? newHpDamage.getXPos() + 65 : newHpDamage.getXPos(), newHpDamage.getYPos(), newHpDamage.getZPos() + sq_GetHeightObject(newHpDamage));
                        XPos = sq_SetEnumDrawLayer(XPos, ENUM_DRAWLAYER_CONTACT);
                        sq_AddObject(newHpDamage, XPos, OBJECTTYPE_DRAWONLY, false);
                    }

                    else if (!sq_IsValidActiveStatus(newHpDamage, chr) && appendage.getVar("active").getBool(chr) != false)
                    {
                        appendage.getVar("active").setBool(chr, false);
                    }
                }
        }
}



function onStart_appendage_all_font(appendage)
{
    if (!appendage)
        return;
    local parentObj = appendage.getParent();
    if (!parentObj)
    {
        appendage.setValid(false);
        return;
    }
    appendage.sq_var.clear_timer_vector();
    appendage.sq_var.push_timer_vector();
    local t = appendage.sq_var.get_timer_vector(0);
    t.setParameter(::Font_Setting.appendageActivestatusDelay, -1);
    t.resetInstant(0);
}