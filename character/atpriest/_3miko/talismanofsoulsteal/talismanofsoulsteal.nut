
function checkExecutableSkill_TalismanOfSoulSteal(CQ1dZKenu)
{
	if (!CQ1dZKenu) return false;
	local CQUMw7kR79f = CQ1dZKenu.sq_IsUseSkill(SKILL_TALISMANOFSOULSTEAL);
	
	if (CQUMw7kR79f)
	{
		CQ1dZKenu.sq_AddSetStatePacket(STATE_TALISMANOFSOULSTEAL, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_TalismanOfSoulSteal(CQHH5W1B)
{
	if (!CQHH5W1B) return false;
	return true;
}

function onSetState_TalismanOfSoulSteal(CQjawSSyNO, CQEe41rYz6Kp, CQ4cEk68E, CQQfjwJPfKN)
{
	if(!CQjawSSyNO) return;
	local CQL1HPir = sq_GetSkillLevel(CQjawSSyNO, SKILL_TALISMANOFSOULSTEAL);

	CQjawSSyNO.sq_StopMove();
	CQjawSSyNO.sq_SetCurrentAnimation(ANI_6_TALISMANOFSOULSTEAL_CAST);
	CQjawSSyNO.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_TalismanOfSoulSteal(CQlJUNY7Km)
{
	if(!CQlJUNY7Km) return;
	if(!CQlJUNY7Km.isMyControlObject()) return;
	CQlJUNY7Km.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_TalismanOfSoulSteal(CQIsMg8ZbHaC, CQ7ruqLsP)
{
	if (!CQIsMg8ZbHaC) return false;
	local CQrYMsqlknD = sq_GetSkillLevel(CQIsMg8ZbHaC, SKILL_TALISMANOFSOULSTEAL);
	switch(CQ7ruqLsP)
	{
	case 407:
		if(CQIsMg8ZbHaC.isMyControlObject())
			sq_SetMyShake(CQIsMg8ZbHaC, 3, 120);
		return true;
	case 408:
		if(CQIsMg8ZbHaC.isMyControlObject())
		{
			local CQCRuCg4 = CQIsMg8ZbHaC.sq_GetBonusRateWithPassive(SKILL_TALISMANOFSOULSTEAL, STATE_TALISMANOFSOULSTEAL, 1,1.0);
			local CQc2ffBJVf = CQIsMg8ZbHaC.sq_GetLevelData(SKILL_TALISMANOFSOULSTEAL, 3, CQrYMsqlknD);	
			local CQyLAnOqQ = CQIsMg8ZbHaC.sq_GetLevelData(SKILL_TALISMANOFSOULSTEAL, 2, CQrYMsqlknD);	
			local CQNZcEQhFA2 = CQIsMg8ZbHaC.sq_GetIntData(SKILL_TALISMANOFSOULSTEAL, 6);					
			local CQbPCZh1 = CQIsMg8ZbHaC.sq_GetIntData(SKILL_TALISMANOFSOULSTEAL, 1);					
			local CQFyr8Foar = CQIsMg8ZbHaC.sq_GetIntData(SKILL_TALISMANOFSOULSTEAL, 0);					
			
			CQIsMg8ZbHaC.sq_StartWrite();
			CQIsMg8ZbHaC.sq_WriteDword(SKILL_TALISMANOFSOULSTEAL);
			CQIsMg8ZbHaC.sq_WriteDword(CQCRuCg4);
			CQIsMg8ZbHaC.sq_WriteDword(CQc2ffBJVf);
			CQIsMg8ZbHaC.sq_WriteDword(CQyLAnOqQ);
			CQIsMg8ZbHaC.sq_WriteDword(CQNZcEQhFA2);
			CQIsMg8ZbHaC.sq_WriteDword(CQbPCZh1);
			CQIsMg8ZbHaC.sq_WriteDword(CQFyr8Foar);
			CQIsMg8ZbHaC.sq_WriteDword(CQIsMg8ZbHaC.sq_GetLevelData(SKILL_TALISMANOFSOULSTEAL, 6, CQrYMsqlknD));
			CQIsMg8ZbHaC.sq_SendCreatePassiveObjectPacket(24382, 0, 70, 0, 75);
		}
		return true;
	}
	return true;
}


function po_setCustomData_TalismanOfSoulSteal(CQgn7vtb1OOH, CQojeoxfY)
{
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
    CQgn7vtb1OOH.getVar().push_vector(CQojeoxfY.readDword());	
	
	local CQ256J5DLwJ = sq_GetCustomAttackInfo(CQgn7vtb1OOH, 70);
	sq_SetCurrentAttackBonusRate(CQ256J5DLwJ, CQgn7vtb1OOH.getVar().get_vector(0));
	sq_SetCurrentAttackInfo(CQgn7vtb1OOH, CQ256J5DLwJ);

    if(CQgn7vtb1OOH.isMyControlObject())
        CQgn7vtb1OOH.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFSOULSTEAL, po_setCustomData_TalismanOfSoulSteal);


function po_setState_TalismanOfSoulSteal(CQmXs6Hy, CQJATxudA4, CQkuJydV6mr7)
{
    switch(CQJATxudA4)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQmXs6Hy, 100);
        CQmXs6Hy.sq_SetMoveParticle( "particle/atspearofvictory.ptl", 0.0, 0.0);
        CQmXs6Hy.setTimeEvent(0, 200, 1, false);
		
		local CQaUmGXPm = CQmXs6Hy.getParent();
		local CQ5k23axBgE = "character/atpriest/_3miko/talismanofsoulsteal/ap_talismanofsoulsteal.nut"; 
		
		local CQw6mlU7 = CNSquirrelAppendage.sq_AppendAppendage(CQaUmGXPm, CQmXs6Hy, SKILL_TALISMANOFSOULSTEAL, false,CQ5k23axBgE , false);

		local CQZC2WfZpD = CQmXs6Hy.getVar().get_vector(6);
		if(CQw6mlU7)
		{
			CQw6mlU7.sq_SetValidTime(20000);
			CNSquirrelAppendage.sq_Append(CQw6mlU7, CQmXs6Hy, CQmXs6Hy);
			local CQzDiSVwdfxn = CQw6mlU7.sq_getAuraMaster("TALISMANOFSOULSTEAL");
			if(!CQzDiSVwdfxn)
				CQzDiSVwdfxn = CQw6mlU7.sq_AddAuraMaster("TALISMANOFSOULSTEAL",CQaUmGXPm, CQmXs6Hy, 1200, 18, 5, 0);
			local CQOoR1rTe = CQmXs6Hy.getVar().get_vector(4);
			local CQ7qDjT42A = CQmXs6Hy.getVar().get_vector(5);
			CQzDiSVwdfxn.setAttractionInfo(CQOoR1rTe, CQ7qDjT42A, CQZC2WfZpD.tointeger(), 100);
		}
        break;
    case 11:
        CQmXs6Hy.sq_RemoveMoveParticle();
		local CQrlvw2Ev81d = CQmXs6Hy.getCustomAnimation(103);
        local CQC8BPDmO = CQmXs6Hy.getVar().get_vector(3) / 100.0;
        CQrlvw2Ev81d.setImageRateFromOriginal(CQC8BPDmO, CQC8BPDmO);
        CQrlvw2Ev81d.setAutoLayerWorkAnimationAddSizeRate(CQC8BPDmO);
        sq_SetAttackBoundingBoxSizeRate(CQrlvw2Ev81d, CQC8BPDmO, CQC8BPDmO, CQC8BPDmO);
        CQmXs6Hy.setCurrentAnimation(CQrlvw2Ev81d);
		if(CQmXs6Hy.isMyControlObject())
			sq_flashScreen(CQmXs6Hy,0, 0, 160, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
		
        break;
    case 12:
        CQmXs6Hy.setTimeEvent(0, CQmXs6Hy.getVar().get_vector(1), 1, false);
        CQmXs6Hy.setTimeEvent(1, CQmXs6Hy.getVar().get_vector(2), 99, false);
        local CQrlvw2Ev81d = CQmXs6Hy.getCustomAnimation(102);
        local CQC8BPDmO = CQmXs6Hy.getVar().get_vector(3) / 100.0;
        CQrlvw2Ev81d.setImageRateFromOriginal(CQC8BPDmO, CQC8BPDmO);
        CQrlvw2Ev81d.setAutoLayerWorkAnimationAddSizeRate(CQC8BPDmO);
        sq_SetAttackBoundingBoxSizeRate(CQrlvw2Ev81d, CQC8BPDmO, CQC8BPDmO, CQC8BPDmO);
        CQmXs6Hy.setCurrentAnimation(CQrlvw2Ev81d);
		
		local CQaUmGXPm = CQmXs6Hy.getParent();
		local CQ5k23axBgE = "character/atpriest/_3miko/talismanofsoulsteal/ap_talismanofsoulsteal.nut"; 
		CNSquirrelAppendage.sq_RemoveAppendage(CQaUmGXPm, CQ5k23axBgE);
		
		local CQw6mlU7 = CNSquirrelAppendage.sq_AppendAppendage(CQaUmGXPm, CQmXs6Hy, SKILL_TALISMANOFSOULSTEAL, false,CQ5k23axBgE , false);

		local CQgxlf9S = CQmXs6Hy.getCurrentAnimation();
		local CQodLnZvEG = sq_GetAttackBoundRect(CQgxlf9S);
		local CQ2MQEEdMg4L = sq_GetBoundingBoxXSize(CQodLnZvEG);
		local CQZC2WfZpD = CQ2MQEEdMg4L;

		if(CQw6mlU7)
		{
			CNSquirrelAppendage.sq_Append(CQw6mlU7, CQmXs6Hy, CQmXs6Hy);
			local CQzDiSVwdfxn = CQw6mlU7.sq_getAuraMaster("TALISMANOFSOULSTEAL");
			if(!CQzDiSVwdfxn)
				CQzDiSVwdfxn = CQw6mlU7.sq_AddAuraMaster("TALISMANOFSOULSTEAL",CQaUmGXPm, CQmXs6Hy, 1200, 18, 5, 0);
			local CQOoR1rTe = CQmXs6Hy.getVar().get_vector(4);
			local CQ7qDjT42A = CQmXs6Hy.getVar().get_vector(5);
			CQzDiSVwdfxn.setAttractionInfo(CQOoR1rTe, CQ7qDjT42A, CQZC2WfZpD.tointeger(), 100);
		}
        break;
    case 13:
		CQmXs6Hy.stopTimeEvent(1);
        local CQrlvw2Ev81d = CQmXs6Hy.getCustomAnimation(101);
        local CQC8BPDmO = CQmXs6Hy.getVar().get_vector(3) / 100.0;
        CQrlvw2Ev81d.setImageRateFromOriginal(CQC8BPDmO, CQC8BPDmO);
        CQrlvw2Ev81d.setAutoLayerWorkAnimationAddSizeRate(CQC8BPDmO);
        sq_SetAttackBoundingBoxSizeRate(CQrlvw2Ev81d, CQC8BPDmO, CQC8BPDmO, CQC8BPDmO);
        CQmXs6Hy.setCurrentAnimation(CQrlvw2Ev81d);
		local CQaUmGXPm = CQmXs6Hy.getParent();
		local CQ5k23axBgE = "character/atpriest/_3miko/talismanofsoulsteal/ap_talismanofsoulsteal.nut"; 
		CNSquirrelAppendage.sq_RemoveAppendage(CQaUmGXPm, CQ5k23axBgE);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFSOULSTEAL, po_setState_TalismanOfSoulSteal);


function po_onTimeEvent_TalismanOfSoulSteal(CQOWyF6EG6, CQ8vN3Jm9Qap, CQWbyli2w)
{
    switch(CQ8vN3Jm9Qap)
    {
    case 0:
        if(CQOWyF6EG6.isMyControlObject())
            CQOWyF6EG6.addSetStatePacket(CQOWyF6EG6.getState() + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 1:
		CQOWyF6EG6.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFSOULSTEAL, po_onTimeEvent_TalismanOfSoulSteal);


function po_onEndCurrentAni_TalismanOfSoulSteal(CQVh9rYG1jF)
{
    local CQf4PSCU = CQVh9rYG1jF.getState();
    switch(CQf4PSCU)
    {
    case 13:
        if(CQVh9rYG1jF.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQVh9rYG1jF);
        break;
    default:
        if(CQVh9rYG1jF.isMyControlObject())
            CQVh9rYG1jF.addSetStatePacket(CQf4PSCU + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFSOULSTEAL, po_onEndCurrentAni_TalismanOfSoulSteal);


function po_onAttack_TalismanOfSoulSteal(CQuZx1sRIGX4, CQMPXjmNh, CQnywwRuyn3, CQGU5PVv)
{
	onAttack_TalismanChange(CQuZx1sRIGX4, CQMPXjmNh, CQnywwRuyn3, CQGU5PVv);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_TALISMANOFSOULSTEAL, po_onAttack_TalismanOfSoulSteal);


