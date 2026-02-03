
function checkExecutableSkill_GrandCrossCrash(CQrTeU2S)
{
	if (!CQrTeU2S) return false;
	local CQC76aDv7z = CQrTeU2S.sq_IsUseSkill(SKILL_GRANDCROSSCRASH);
	
	if (CQC76aDv7z)
	{
		CQrTeU2S.sq_IntVectClear();
		CQrTeU2S.sq_IntVectPush(0);
		CQrTeU2S.sq_AddSetStatePacket(STATE_GRANDCROSSCRASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_GrandCrossCrash(CQcVeZWdqIgy)
{
	if (!CQcVeZWdqIgy) return false;
	return true;
}

function onEndState_GrandCrossCrash(CQAD69lCF, CQdosb3WxTx)
{
	if(!CQAD69lCF) return;
	local CQyqkoox = CQAD69lCF.getSkillSubState();
	if(CQyqkoox == 1)
	{
		local CQNlJKb613 = 100.0/CQAD69lCF.sq_GetIntData(SKILL_GRANDCROSSCRASH, 2);
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQAD69lCF), CQNlJKb613, CQNlJKb613, CQNlJKb613);
	}
}

function onEndCurrentAni_GrandCrossCrash(CQb8m69IWj1J)
{
	if(!CQb8m69IWj1J) return;
	if(!CQb8m69IWj1J.isMyControlObject()) return;
	local CQFB2cZwK = CQb8m69IWj1J.getSkillSubState();
	switch(CQFB2cZwK)
	{
	case 1:
		CQb8m69IWj1J.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQb8m69IWj1J.sq_IntVectClear();
		CQb8m69IWj1J.sq_IntVectPush(CQFB2cZwK + 1);
		CQb8m69IWj1J.sq_AddSetStatePacket(STATE_GRANDCROSSCRASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function po_setCustomData_GrandCrossCrash(CQgFouEkb19, CQoG1GnK)
{
    if(CQoG1GnK.readDword() == 0)	
    {
        CQgFouEkb19.getVar().push_vector(CQoG1GnK.readDword());	
        CQgFouEkb19.getVar().push_vector(CQoG1GnK.readDword());	
        CQgFouEkb19.getVar().push_vector(CQoG1GnK.readDword());	
        CQgFouEkb19.getVar().push_vector(CQoG1GnK.readDword());	
        CQgFouEkb19.getVar().push_vector(CQoG1GnK.readDword());	
        CQgFouEkb19.getVar().push_vector(CQoG1GnK.readDword());	

		sq_SetCurrentAttackInfoFromCustomIndex(CQgFouEkb19, 17);	
        sq_ChangeDrawLayer(CQgFouEkb19, 2);
        if(CQgFouEkb19.isMyControlObject())
            CQgFouEkb19.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
    }
	else
	{
        local CQ2Ei4NE5u = sq_GetCustomAttackInfo(CQgFouEkb19, 18);
        sq_SetCurrentAttackPower(CQ2Ei4NE5u, CQoG1GnK.readDword());
        sq_SetCurrentAttackInfo(CQgFouEkb19, CQ2Ei4NE5u);
		local CQmwRzPUiBG9 = CQgFouEkb19.getCustomAnimation(25);
        local CQJxDWw2V = CQoG1GnK.readDword()/100.0;
        CQmwRzPUiBG9.setImageRateFromOriginal(CQJxDWw2V, CQJxDWw2V);
        CQmwRzPUiBG9.setAutoLayerWorkAnimationAddSizeRate(CQJxDWw2V);
        sq_SetAttackBoundingBoxSizeRate(CQmwRzPUiBG9, CQJxDWw2V, CQJxDWw2V, CQJxDWw2V);
        CQgFouEkb19.setCurrentAnimation(CQmwRzPUiBG9);
	}
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GRANDCROSSCRASH, po_setCustomData_GrandCrossCrash);


function po_setState_GrandCrossCrash(CQkdYDjGlPV, CQa1V2MU, CQ5JWkSRdz)
{
    switch(CQa1V2MU)
    {
    case 10:
        local CQws8ecNsIoo = CQkdYDjGlPV.getCustomAnimation(23);
        local CQOrWP6u25R = CQkdYDjGlPV.getVar().get_vector(1) / 100.0;
        CQws8ecNsIoo.setImageRateFromOriginal(CQOrWP6u25R, CQOrWP6u25R);
        CQws8ecNsIoo.setAutoLayerWorkAnimationAddSizeRate(CQOrWP6u25R);
        sq_SetAttackBoundingBoxSizeRate(CQws8ecNsIoo, CQOrWP6u25R, CQOrWP6u25R, CQOrWP6u25R);
        CQkdYDjGlPV.setCurrentAnimation(CQws8ecNsIoo);
		if(CQkdYDjGlPV.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_GRANDCROSSCRASH);
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(CQkdYDjGlPV.getVar().get_vector(0));
			sq_BinaryWriteDword(CQkdYDjGlPV.getVar().get_vector(1));
			sq_SendCreatePassiveObjectPacket(CQkdYDjGlPV, 24382, 0, 0, 0, 0, CQkdYDjGlPV.getDirection())
		}
        break;
    case 11:
        local CQws8ecNsIoo = CQkdYDjGlPV.getCustomAnimation(24);
        local CQOrWP6u25R = CQkdYDjGlPV.getVar().get_vector(1) / 100.0;
        CQws8ecNsIoo.setImageRateFromOriginal(CQOrWP6u25R, CQOrWP6u25R);
        CQws8ecNsIoo.setAutoLayerWorkAnimationAddSizeRate(CQOrWP6u25R);
        sq_SetAttackBoundingBoxSizeRate(CQws8ecNsIoo, CQOrWP6u25R, CQOrWP6u25R, CQOrWP6u25R);
        CQkdYDjGlPV.setCurrentAnimation(CQws8ecNsIoo);
        CQkdYDjGlPV.setTimeEvent(0, CQkdYDjGlPV.getVar().get_vector(3), 1, false);
        break;
    case 12:
        local CQws8ecNsIoo = CQkdYDjGlPV.getCustomAnimation(22);
        local CQOrWP6u25R = CQkdYDjGlPV.getVar().get_vector(1) / 100.0;
        CQws8ecNsIoo.setImageRateFromOriginal(CQOrWP6u25R, CQOrWP6u25R);
        CQws8ecNsIoo.setAutoLayerWorkAnimationAddSizeRate(CQOrWP6u25R);
        sq_SetAttackBoundingBoxSizeRate(CQws8ecNsIoo, CQOrWP6u25R, CQOrWP6u25R, CQOrWP6u25R);
        CQkdYDjGlPV.setCurrentAnimation(CQws8ecNsIoo);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GRANDCROSSCRASH, po_setState_GrandCrossCrash);



function po_onTimeEvent_GrandCrossCrash(CQSIQVsz6oM, CQfW3fmX, CQuvpURIDb)
{
    switch(CQfW3fmX)
    {
    case 0:
        if(CQSIQVsz6oM.isMyControlObject())
            CQSIQVsz6oM.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        return true;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GRANDCROSSCRASH, po_onTimeEvent_GrandCrossCrash);


function po_onEndCurrentAni_GrandCrossCrash(CQMg3aBQzuac)
{
    local CQ7AC8HTKLd = CQMg3aBQzuac.getState();
    switch(CQ7AC8HTKLd)
    {
    case 10:
        if(CQMg3aBQzuac.isMyControlObject())
            CQMg3aBQzuac.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQMg3aBQzuac.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQMg3aBQzuac);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GRANDCROSSCRASH, po_onEndCurrentAni_GrandCrossCrash);
















