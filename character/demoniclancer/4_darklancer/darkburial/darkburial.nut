
function checkExecutableSkill_DarkBurial(CQIhOLekd)
{
	if (!CQIhOLekd) return false;
	local CQ74z85Ks2b = CQIhOLekd.sq_IsUseSkill(SKILL_DARKBURIAL);
	
	if (CQ74z85Ks2b)
	{
		CQIhOLekd.sq_IntVectClear();
		CQIhOLekd.sq_IntVectPush(0);
		CQIhOLekd.sq_AddSetStatePacket(STATE_DARKBURIAL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkBurial(CQrZOvHp)
{
	if (!CQrZOvHp) return false;
	if(CQrZOvHp.getState() == 6) 
		return false;
	return true;
}

function onSetState_DarkBurial(CQCPziuUtF, CQcyLJc, CQynQT7Fh, CQNj4eKu)
{
	if(!CQCPziuUtF) return;
	local CQbkEAmR69 = CQCPziuUtF.sq_GetVectorData(CQynQT7Fh, 0);
	CQCPziuUtF.setSkillSubState(CQbkEAmR69);
	local CQF6jNR = sq_GetSkillLevel(CQCPziuUtF, SKILL_DARKBURIAL);

	CQCPziuUtF.sq_StopMove();
	switch(CQbkEAmR69)
	{
	case 0:
		CQCPziuUtF.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKBURIAL][0]);
		break;
	case 1:
		CQCPziuUtF.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKBURIAL][1]);
		break;
	case 10:
		CQCPziuUtF.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKBURIAL][2]);
		CQCPziuUtF.getVar("pos").clear_vector();
		CQCPziuUtF.getVar("pos").push_vector(CQCPziuUtF.getXPos());
		CQCPziuUtF.getVar("pos").push_vector(sq_GetDistancePos(CQCPziuUtF.getXPos(), CQCPziuUtF.getDirection(), CQCPziuUtF.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQCPziuUtF.getDirection()) ? -280:-200));
		break;
	case 11:
		CQCPziuUtF.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKBURIAL][3]);
		break;
	case 30:
		CQCPziuUtF.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DARKBURIAL][4]);
		break;
	}
	DemonicLancerSetStaticSpeed(CQCPziuUtF);
}

function onEndCurrentAni_DarkBurial(CQgVGhVAB)
{
	if(!CQgVGhVAB) return;
	if(!CQgVGhVAB.isMyControlObject()) return;
	local CQoDhQIYz6m = CQgVGhVAB.getSkillSubState();
	switch(CQoDhQIYz6m)
	{
	case 1:
	case 11:
	case 30:
		CQgVGhVAB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgVGhVAB.sq_IntVectClear();
		CQgVGhVAB.sq_IntVectPush(CQoDhQIYz6m + 1);
		CQgVGhVAB.sq_AddSetStatePacket(STATE_DARKBURIAL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DarkBurial(CQA98AucKn)
{
	if(!CQA98AucKn) return;
	local CQlXkerP4 = CQA98AucKn.getSkillSubState();
	switch(CQlXkerP4)
	{
	case 10:
		local CQJlMRD = sq_GetCurrentFrameIndex(CQA98AucKn);
		local CQk8yUWz3 = CQA98AucKn.getVar("pos").get_vector(0);
		local CQaBdazZbHj = CQA98AucKn.getVar("pos").get_vector(1);
		local CQ5FAZ4s = sq_GetCurrentAnimation(CQA98AucKn);
		local CQwpc9GQjn = CQ5FAZ4s.getDelaySum(false);
		local CQZQAby = CQA98AucKn.sq_GetStateTimer();
		
		local CQzzxo9JC = sq_GetUniformVelocity(CQk8yUWz3, CQaBdazZbHj, CQZQAby, CQwpc9GQjn);
		if(CQA98AucKn.isMovablePos(CQzzxo9JC, CQA98AucKn.getYPos()))
			sq_setCurrentAxisPos(CQA98AucKn, 0, CQzzxo9JC);
		local CQO9XKZpqv3 = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQZQAby, CQ5FAZ4s.getDelaySum(0, 5)))).tointeger();
		if(CQJlMRD > 5)
			CQO9XKZpqv3 = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQZQAby - CQ5FAZ4s.getDelaySum(0, 5), CQ5FAZ4s.getDelaySum(6, 8)))).tointeger();
		sq_setCurrentAxisPos(CQA98AucKn, 2, CQO9XKZpqv3);
		break;
	}
}

function onKeyFrameFlag_DarkBurial(CQ8Ne7Eh, CQWG6cn1x9)
{
	if (!CQ8Ne7Eh) return false;
	local CQVEaud = sq_GetSkillLevel(CQ8Ne7Eh, SKILL_DARKBURIAL);
	local CQYekHXn1 = CQ8Ne7Eh.sq_GetIntData(SKILL_DARKBURIAL, 5);		
	if(sq_GetSkillLevel(CQ8Ne7Eh, SKILL_DARKNESSONTHEABYSS) > 0)
		CQYekHXn1 += (CQYekHXn1*sq_GetLevelData(CQ8Ne7Eh, SKILL_DARKNESSONTHEABYSS, 3, sq_GetSkillLevel(CQ8Ne7Eh, SKILL_DARKNESSONTHEABYSS))*0.001).tointeger();
	
	local CQurJ4ef = CQ8Ne7Eh.getSkillSubState();
	switch(CQWG6cn1x9)
	{
	case 402:
		if(CQurJ4ef == 0)
			CQ8Ne7Eh.sq_PlaySound("R_DL_DARK_BURIAL_01");
		break;
	case 405:	
		if(CQ8Ne7Eh.isMyControlObject())
		{
			CQ8Ne7Eh.sq_StartWrite();
			CQ8Ne7Eh.sq_WriteDword(SKILL_DARKBURIAL);
			CQ8Ne7Eh.sq_WriteDword(0);
			CQ8Ne7Eh.sq_WriteDword(CQ8Ne7Eh.sq_GetBonusRateWithPassive(SKILL_DARKBURIAL, STATE_DARKBURIAL, 0,1.0));
			CQ8Ne7Eh.sq_WriteDword(CQYekHXn1);
			CQ8Ne7Eh.sq_WriteFloat(CQ8Ne7Eh.getVar("DemonicLancerSpeedRate").getFloat(0));
			CQ8Ne7Eh.sq_SendCreatePassiveObjectPacket(24384, 0, 34, 0, 84);
		}
		break;
	case 406:	
		if(CQ8Ne7Eh.isMyControlObject())
		{
			CQ8Ne7Eh.sq_StartWrite();
			CQ8Ne7Eh.sq_WriteDword(SKILL_DARKBURIAL);
			CQ8Ne7Eh.sq_WriteDword(1);
			CQ8Ne7Eh.sq_WriteDword(CQ8Ne7Eh.sq_GetBonusRateWithPassive(SKILL_DARKBURIAL, STATE_DARKBURIAL, 1,1.0));
			CQ8Ne7Eh.sq_WriteDword(CQYekHXn1);
			CQ8Ne7Eh.sq_WriteFloat(CQ8Ne7Eh.getVar("DemonicLancerSpeedRate").getFloat(0));
			CQ8Ne7Eh.sq_WriteFloat(-16.0);		
			CQ8Ne7Eh.sq_SendCreatePassiveObjectPacket(24384, 0, 83, 0, 82);
		}
		break;
	case 404:
		if(CQurJ4ef == 1)
			CQ8Ne7Eh.sq_PlaySound("R_DL_DARK_BURIAL_02");
		else if(CQurJ4ef == 10)
		{
			CQ8Ne7Eh.sq_StartWrite();
			CQ8Ne7Eh.sq_WriteDword(SKILL_DARKBURIAL);
			CQ8Ne7Eh.sq_WriteDword(2);
			CQ8Ne7Eh.sq_WriteDword(CQ8Ne7Eh.sq_GetBonusRateWithPassive(SKILL_DARKBURIAL, STATE_DARKBURIAL, 0,1.0));
			CQ8Ne7Eh.sq_WriteDword(CQYekHXn1);
			CQ8Ne7Eh.sq_WriteFloat(CQ8Ne7Eh.getVar("DemonicLancerSpeedRate").getFloat(0));
			CQ8Ne7Eh.sq_SendCreatePassiveObjectPacket(24384, 0, 34, 0, 84);
		}
		break;
	case 403:
		if(CQurJ4ef == 10)
			CQ8Ne7Eh.sq_PlaySound("R_DL_DARK_BURIAL_01");
		break;
	case 401:
		if(CQurJ4ef == 11)
		{
			CQ8Ne7Eh.sq_PlaySound("R_DL_DARK_BURIAL_02");
			if(!CQ8Ne7Eh.isMyControlObject()) break;
			
			CQ8Ne7Eh.sq_StartWrite();
			CQ8Ne7Eh.sq_WriteDword(SKILL_DARKBURIAL);
			CQ8Ne7Eh.sq_WriteDword(1);
			CQ8Ne7Eh.sq_WriteDword(CQ8Ne7Eh.sq_GetBonusRateWithPassive(SKILL_DARKBURIAL, STATE_DARKBURIAL, 1,1.0));
			CQ8Ne7Eh.sq_WriteDword(CQYekHXn1);
			CQ8Ne7Eh.sq_WriteFloat(CQ8Ne7Eh.getVar("DemonicLancerSpeedRate").getFloat(0));
			CQ8Ne7Eh.sq_WriteFloat(-16.0);		
			CQ8Ne7Eh.sq_SendCreatePassiveObjectPacket(24384, 0, 83, 0, 82);
		}
		break;
	}
	return true;
}


function po_setState_DarkBurial(CQMYkzkBLw, CQnRJW1, CQG2UDScA)
{
	local CQhK12r85m6 = CQMYkzkBLw.getTopCharacter();
	CQhK12r85m6 = sq_GetCNRDObjectToCharacter(CQhK12r85m6);
	if(!CQhK12r85m6) 
	{
		if(CQMYkzkBLw.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQMYkzkBLw);
		return;
	}
    switch(CQnRJW1)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQMYkzkBLw, 156);
		sq_SetCurrentAttackInfoFromCustomIndex(CQMYkzkBLw, 111);
        
		CQMYkzkBLw.getVar("info").push_vector(CQMYkzkBLw.getXPos());
		CQMYkzkBLw.getVar("info").push_vector(sq_GetDistancePos(CQMYkzkBLw.getXPos(), CQMYkzkBLw.getDirection(), 350));
		if(CQMYkzkBLw.getVar("sign").get_vector(0) == 2)
			CQMYkzkBLw.getVar("info").push_vector(CQMYkzkBLw.getZPos());
        break;
    case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQMYkzkBLw, 110);
		local CQpIikTP = CQMYkzkBLw.getCustomAnimation(155);
        local CQ3WReJeVg = CQMYkzkBLw.getVar().get_vector(0) / 100.0;
        CQpIikTP.setImageRateFromOriginal(CQ3WReJeVg, CQ3WReJeVg);
        CQpIikTP.setAutoLayerWorkAnimationAddSizeRate(CQ3WReJeVg);
        sq_SetAttackBoundingBoxSizeRate(CQpIikTP, CQ3WReJeVg, CQ3WReJeVg, CQ3WReJeVg);
        CQMYkzkBLw.setCurrentAnimation(CQpIikTP);
		CQMYkzkBLw.sq_PlaySound("DARK_BURIAL_EXP_01");
		
		if(CQMYkzkBLw.isMyControlObject())
		{
			sq_SetMyShake(CQMYkzkBLw, 3, 80);
			if(sq_GetSkillLevel(CQhK12r85m6, SKILL_DARKNESSONTHEABYSS) > 0) 
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(SKILL_DARKNESSONTHEABYSS);
				sq_BinaryWriteDword(sq_GetLevelData(CQhK12r85m6, SKILL_DARKNESSONTHEABYSS, 7, sq_GetSkillLevel(CQhK12r85m6, SKILL_DARKNESSONTHEABYSS)));
				sq_SendCreatePassiveObjectPacketPos(CQhK12r85m6, 24384, 0, CQMYkzkBLw.getXPos(), CQMYkzkBLw.getYPos(), 0);
			}
		}
        break;
    case 20:
		local CQpIikTP = sq_GetCustomAni(CQhK12r85m6, CQMYkzkBLw.getVar().getFloat(1) == -16.0 ? ANI_9_DARKLANCERWEAPON_BODY1:ANI_9_DARKLANCERWEAPON_BODY);
		sq_Rewind(CQpIikTP);
		sq_ClearAttackBox(CQpIikTP);		
		CQMYkzkBLw.setCurrentAnimation(CQpIikTP);
		CQMYkzkBLw.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQMYkzkBLw.getVar().getFloat(1));
		sq_SetSpeedToMoveParticle(CQMYkzkBLw, 0, 2500);
        break;
    case 21:
		CQMYkzkBLw.setCustomRotate(true, sq_ToRadian(0.0));
		sq_SetCurrentAttackInfoFromCustomIndex(CQMYkzkBLw, 109);
		local CQpIikTP = CQMYkzkBLw.getCustomAnimation(154);
        local CQ3WReJeVg = CQMYkzkBLw.getVar().get_vector(0) / 100.0;
        CQpIikTP.setImageRateFromOriginal(CQ3WReJeVg, CQ3WReJeVg);
        CQpIikTP.setAutoLayerWorkAnimationAddSizeRate(CQ3WReJeVg);
        sq_SetAttackBoundingBoxSizeRate(CQpIikTP, CQ3WReJeVg, CQ3WReJeVg, CQ3WReJeVg);
        CQMYkzkBLw.setCurrentAnimation(CQpIikTP);
        CQMYkzkBLw.sq_PlaySound("DARK_BURIAL_EXP_02");
		if(CQMYkzkBLw.isMyControlObject())  sq_SetMyShake(CQMYkzkBLw, 5, 240);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKBURIAL, po_setState_DarkBurial);


function po_onEndCurrentAni_DarkBurial(CQsLYQLT)
{
    local CQ6OVIp42A = CQsLYQLT.getState();
    switch(CQ6OVIp42A)
    {
    case 11:
    case 21:
        if(CQsLYQLT.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQsLYQLT);
        break;
    default:
        if(CQsLYQLT.isMyControlObject())
            CQsLYQLT.addSetStatePacket(CQ6OVIp42A + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKBURIAL, po_onEndCurrentAni_DarkBurial);


function po_procAppend_DarkBurial(CQetWVg)
{
    local CQXn7fBmO = CQetWVg.getState();
    switch(CQXn7fBmO)
    {
    case 10:
		local CQzjIUOhjOI = CQetWVg.getVar().getFloat(0)*0.01;
		local CQO5laQ = CQetWVg.getVar("info").get_vector(0);
		local CQ8XLZhi6 = CQetWVg.getVar("info").get_vector(1);
		local CQWAT9NbmKb = sq_GetObjectTime(CQetWVg);
		local CQVSKbtf = (250.0/CQzjIUOhjOI).tointeger();
		
		if(CQetWVg.getVar("sign").get_vector(0) == 2)
		{
			local CQYiqozSzm = CQetWVg.getVar("info").get_vector(2);
			sq_setCurrentAxisPos(CQetWVg, 0, sq_GetUniformVelocity(CQO5laQ, CQ8XLZhi6, CQWAT9NbmKb, CQVSKbtf));
			sq_setCurrentAxisPos(CQetWVg, 2, sq_GetUniformVelocity(CQYiqozSzm, 0, CQWAT9NbmKb, CQVSKbtf));
			if(CQetWVg.isMyControlObject() && CQetWVg.getZPos() == 0)
				CQetWVg.addSetStatePacket(CQXn7fBmO + 1, null, STATE_PRIORITY_AUTO, false, "");
			 break;
		}
		
		local CQum3K5tE = sq_GetUniformVelocity(CQO5laQ, CQ8XLZhi6, CQWAT9NbmKb, CQVSKbtf*2);
		sq_setCurrentAxisPos(CQetWVg, 0, CQum3K5tE);
		if(CQWAT9NbmKb < CQVSKbtf)
		{
			local CQMTp6HdMgp = (150*sq_SinTable(sq_GetUniformVelocity(0, 90, CQWAT9NbmKb, CQVSKbtf))).tointeger();
			if(CQMTp6HdMgp > 84)
				sq_setCurrentAxisPos(CQetWVg, 2, CQMTp6HdMgp);
		}
		else 
		{
			local CQMTp6HdMgp = (150*sq_SinTable(sq_GetUniformVelocity(90, 180, CQWAT9NbmKb - CQVSKbtf, CQVSKbtf))).tointeger();
			sq_setCurrentAxisPos(CQetWVg, 2, CQMTp6HdMgp);
		}
		
        if(CQetWVg.getZPos() == 0 && CQetWVg.isMyControlObject())
			CQetWVg.addSetStatePacket(CQXn7fBmO + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 20:
		if(CQetWVg.isMyControlObject() && CQetWVg.getZPos() == 0)
			CQetWVg.addSetStatePacket(CQXn7fBmO + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKBURIAL, po_procAppend_DarkBurial);


function po_onAttack_DarkBurial(CQGVFucOKD, CQhDgG6, CQpoF4a7P, CQ3qbzUL5Am)
{
	local CQqzBWfw = CQGVFucOKD.getState();
    switch(CQqzBWfw)
    {
    case 11:
		onAttack_AddEncroach_1(CQGVFucOKD, CQhDgG6, CQpoF4a7P, CQ3qbzUL5Am, 100);	
        break;
    case 21:
		onAttack_AddEncroach_2(CQGVFucOKD, CQhDgG6, CQpoF4a7P, CQ3qbzUL5Am, CQGVFucOKD.getVar("encroach" + CQqzBWfw.tostring()).getInt(0));
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKBURIAL, po_onAttack_DarkBurial);
