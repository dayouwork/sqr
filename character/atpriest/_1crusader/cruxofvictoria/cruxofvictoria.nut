
function checkExecutableSkill_CruxOfVictoria(CQrHCq7oIh)
{
	if (!CQrHCq7oIh) return false;
	local CQCarIKhhid9 = CQrHCq7oIh.sq_IsUseSkill(SKILL_CRUXOFVICTORIA);
	
	if (CQCarIKhhid9)
	{
		CQrHCq7oIh.sq_IntVectClear();
		CQrHCq7oIh.sq_IntVectPush(0);
		CQrHCq7oIh.sq_AddSetStatePacket(STATE_CRUXOFVICTORIA, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_CruxOfVictoria(CQce7CoMy)
{
	if (!CQce7CoMy) return false;
	return true;
}

function onEndState_CruxOfVictoria(CQAcrfgiXRl, CQdf7nBb)
{
	if(!CQAcrfgiXRl) return;
	if(CQdf7nBb != STATE_CRUXOFVICTORIA)
	{
		sq_SendMessage(CQAcrfgiXRl, OBJECT_MESSAGE_INVINCIBLE, 0, 0);
		destroyObjectByVar(CQAcrfgiXRl, "CruxOfVictoriaAni");
	}
}

function onEndCurrentAni_CruxOfVictoria(CQy1sEOfDV)
{
	if(!CQy1sEOfDV) return;
	if(!CQy1sEOfDV.isMyControlObject()) return;
	local CQNJTZQSzxBm = CQy1sEOfDV.getSkillSubState();
	switch(CQNJTZQSzxBm)
	{
	case 3:
		CQy1sEOfDV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQy1sEOfDV.sq_IntVectClear();
		CQy1sEOfDV.sq_IntVectPush(CQNJTZQSzxBm + 1);
		CQy1sEOfDV.sq_AddSetStatePacket(STATE_CRUXOFVICTORIA, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_CruxOfVictoria(CQbsK8htE, CQFrqvNcMX6, CQgY3otC)
{
	if(!CQbsK8htE) return;
	if(CQFrqvNcMX6 != SKILL_CRUXOFVICTORIA) return;
	local CQogoJzOJa = CQgY3otC.readDword();
	
}

function onKeyFrameFlag_CruxOfVictoria(CQ23264eRLVO, CQmLocH6O)
{
	if (!CQ23264eRLVO) return false;
	local CQJOgyuL4p5 = CQ23264eRLVO.getSkillSubState();
	local CQktFGca = sq_GetSkillLevel(CQ23264eRLVO, SKILL_CRUXOFVICTORIA);
	switch(CQJOgyuL4p5)
	{
	case 0:	
		
		return true;
	case 2:	
		if(CQmLocH6O == 400)
			sq_flashScreen(CQ23264eRLVO,100, 100, 100, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 3);	
		else if(CQmLocH6O == 411)
			CQ23264eRLVO.getVar("CruxOfVictoriaDown").setBool(0, true);
		return true;
	case 3:	
		switch(CQmLocH6O)
		{
		case 400:	
			if(CQ23264eRLVO.isMyControlObject())
				sq_SetMyShake(CQ23264eRLVO, 5, 320);
			return true;
		case 404:	
			if(CQ23264eRLVO.isMyControlObject())
				sq_SetMyShake(CQ23264eRLVO, 1, 2400);
			return true;
		case 427:	
			
			return true;
		case 439:	
			if(CQ23264eRLVO.isMyControlObject())
				sq_SetMyShake(CQ23264eRLVO, 5, 400);
			for(local CQwbv3XkChRc = 0; CQwbv3XkChRc < CQ23264eRLVO.getMyPassiveObjectCount(24382); CQwbv3XkChRc++)
			{
				local CQZnBla3T = CQ23264eRLVO.getMyPassiveObject(24382, CQwbv3XkChRc);
				if(CQZnBla3T && CQZnBla3T.getVar("skill").get_vector(0) == SKILL_CRUXOFVICTORIA 
				&& CQZnBla3T.getState() == 11 && CQZnBla3T.isMyControlObject())
					CQ23264eRLVO.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			}
			return true;
		}
		return true;
	}
	return true;
}


function po_setCustomData_CruxOfVictoria(CQzjtWUHFNx, CQO59Sfm)
{
    CQzjtWUHFNx.getVar().push_vector(CQO59Sfm.readDword());	
    CQzjtWUHFNx.getVar().push_vector(CQO59Sfm.readDword());	
    CQzjtWUHFNx.getVar().push_vector(CQO59Sfm.readDword());	
    CQzjtWUHFNx.getVar().push_vector(CQO59Sfm.readDword());	

    local CQ8XW1Cgwy = sq_GetCustomAttackInfo(CQzjtWUHFNx, 20);
    sq_SetCurrentAttackPower(CQ8XW1Cgwy, CQzjtWUHFNx.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQzjtWUHFNx, CQ8XW1Cgwy);

    CQzjtWUHFNx.setTimeEvent(1, CQzjtWUHFNx.getVar().get_vector(3), 1, false);
    if(CQzjtWUHFNx.isMyControlObject())
        CQzjtWUHFNx.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFVICTORIA, po_setCustomData_CruxOfVictoria);


function po_setState_CruxOfVictoria(CQWA8ksG1V1o, CQVuOwkiY, CQYUzP2vsr8)
{
    switch(CQVuOwkiY)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQWA8ksG1V1o, 27);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQWA8ksG1V1o, 29);
        CQWA8ksG1V1o.setTimeEvent(0, CQWA8ksG1V1o.getVar().get_vector(2), 99, false);
        break;
    case 12:
		CQWA8ksG1V1o.stopTimeEvent(0);
        setCurrentAnimationFromCutomIndex(CQWA8ksG1V1o, 28);
        local CQSkZNDN = sq_GetCustomAttackInfo(CQWA8ksG1V1o, 19);
        sq_SetCurrentAttackPower(CQSkZNDN, CQWA8ksG1V1o.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQWA8ksG1V1o, CQSkZNDN);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFVICTORIA, po_setState_CruxOfVictoria);


function po_onTimeEvent_CruxOfVictoria(CQf7QgWStl, CQuV4qlW5aGX, CQMDEs39U)
{
    switch(CQuV4qlW5aGX)
    {
    case 0:
        CQf7QgWStl.resetHitObjectList();
        break;
    case 1:
        if(CQf7QgWStl.isMyControlObject())
            CQf7QgWStl.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFVICTORIA, po_onTimeEvent_CruxOfVictoria);


function po_onEndCurrentAni_CruxOfVictoria(CQno4CoCSkC)
{
    local CQGqEfvO = CQno4CoCSkC.getState();
    switch(CQGqEfvO)
    {
    case 12:
        if(CQno4CoCSkC.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQno4CoCSkC);
        break;
    case 10:
        if(CQno4CoCSkC.isMyControlObject())
            CQno4CoCSkC.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFVICTORIA, po_onEndCurrentAni_CruxOfVictoria);


function po_onKeyFrameFlag_CruxOfVictoria(CQhlhn8zp1, CQp8GEL6Ngov)
{
	
	sq_SetMyShake(CQhlhn8zp1, 20, 300);
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CRUXOFVICTORIA,po_onKeyFrameFlag_CruxOfVictoria);
