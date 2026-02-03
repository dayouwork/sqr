
function checkExecutableSkill_LausDeAngelus(CQemhGqD)
{
	if (!CQemhGqD) return false;
	local CQXTG3gtmg = CQemhGqD.sq_IsUseSkill(SKILL_LAUSDEANGELUS);

	if (CQXTG3gtmg)
	{
		CQemhGqD.sq_IntVectClear();
		CQemhGqD.sq_IntVectPush(0);
		CQemhGqD.sq_AddSetStatePacket(STATE_LAUSDEANGELUS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LausDeAngelus(CQx7blBdBiiN)
{
	if (!CQx7blBdBiiN) return false;

	return true;
}

function onTimeEvent_LausDeAngelus(CQPVNWWVz, CQ9DySlWEfO, CQvoN14x)
{
	if(!CQPVNWWVz) return false;
	CQPVNWWVz.resetHitObjectList();
	return false;
}

function onEndState_LausDeAngelus(CQDqyjG7rVJn, CQRl9wyOK)
{
	if(!CQDqyjG7rVJn) return;
	if(CQRl9wyOK != STATE_LAUSDEANGELUS || CQDqyjG7rVJn.getSkillSubState() == 2)
	{
		destroyObjectByVar(CQDqyjG7rVJn, "LausDeAngelus");
		sq_SetCurrentPos(CQDqyjG7rVJn, CQDqyjG7rVJn.getVar("set").get_vector(0), CQDqyjG7rVJn.getVar("set").get_vector(1), 0);
	}
}

function onEndCurrentAni_LausDeAngelus(CQizPPxwbrB)
{
	if(!CQizPPxwbrB) return;
	local CQ19xBZT = CQizPPxwbrB.getSkillSubState();
	switch(CQ19xBZT)
	{
	case 3:
		CQizPPxwbrB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQizPPxwbrB.sq_IntVectClear();
		CQizPPxwbrB.sq_IntVectPush(CQ19xBZT + 1);
		CQizPPxwbrB.sq_AddSetStatePacket(STATE_LAUSDEANGELUS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_LausDeAngelus(CQUNXgELkl, CQHGeqnEiwEL)
{
	if (!CQUNXgELkl) return false;
	
	switch(CQHGeqnEiwEL)
	{
	case 407:
		CQUNXgELkl.sq_PlaySound("PW_LAUSDEANGELUS_V1_01");
		return true;
	case 428:
		CQUNXgELkl.sq_PlaySound("PW_LAUSDEANGELUS_V1_02");
		return true;
	case 470:
		if(CQUNXgELkl.isMyControlObject())
			sq_flashScreen(CQUNXgELkl,0,300,300,255,sq_RGB(255,255,255),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 457:
		CQUNXgELkl.sq_SetCurrentAttackInfo(40);
		CQUNXgELkl.sq_SetCurrentAttackPower(CQUNXgELkl.sq_GetPowerWithPassive(SKILL_LAUSDEANGELUS, STATE_LAUSDEANGELUS, 0,-1, 1.0));
		CQUNXgELkl.setTimeEvent(0,60,10,false);
		return true;
	case 468:
		CQUNXgELkl.sq_SetCurrentAttackInfo(40);
		CQUNXgELkl.sq_SetCurrentAttackPower(CQUNXgELkl.sq_GetPowerWithPassive(SKILL_LAUSDEANGELUS, STATE_LAUSDEANGELUS, 1,-1, 1.0));
		return true;
	}
	return true;
}

