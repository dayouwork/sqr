
function checkExecutableSkill_Edification(CQ2aSEPq)
{
	if (!CQ2aSEPq) return false;
	local CQdH43SEOOj = CQ2aSEPq.sq_IsUseSkill(SKILL_EDIFICATION);
	
	if (CQdH43SEOOj)
	{
		CQ2aSEPq.sq_IntVectClear();
		CQ2aSEPq.sq_IntVectPush(0);
		CQ2aSEPq.sq_AddSetStatePacket(STATE_EDIFICATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Edification(CQyaQlrmj6)
{
	if (!CQyaQlrmj6) return false;
	return true;
}

function onSetState_Edification(CQFe4r6gu, CQgcESJGCKC, CQofj1ii, CQ21GjYbFm)
{
	if(!CQFe4r6gu) return;
	local CQmJnw7N9Gie = CQFe4r6gu.sq_GetVectorData(CQofj1ii, 0);
	CQFe4r6gu.setSkillSubState(CQmJnw7N9Gie);
	local CQJsMPKSa = sq_GetSkillLevel(CQFe4r6gu, SKILL_EDIFICATION);

	switch(CQmJnw7N9Gie)
	{
	case 0:
		CQFe4r6gu.sq_StopMove();
		CQFe4r6gu.sq_PlaySound("R_PW_EDITICATION");
		
		CQFe4r6gu.sq_SetCurrentAnimation(ANI_6_EDIFICATION_CAST_BODY);
		
        local CQkru9mt1nP  = sq_GetCastTime(CQFe4r6gu, SKILL_EDIFICATION, CQJsMPKSa);
        local CQaYMbg9 = sq_GetCurrentAnimation(CQFe4r6gu);
        local CQ5RyoBCKd = CQaYMbg9.getDelaySum(false);
        local CQw2dKOWgtnN = CQ5RyoBCKd.tofloat() / CQkru9mt1nP.tofloat();
        sq_StartDrawCastGauge(CQFe4r6gu, CQ5RyoBCKd, true);
        CQFe4r6gu.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQw2dKOWgtnN, CQw2dKOWgtnN);
		
		break;
	case 1:
		CQFe4r6gu.sq_SetCurrentAnimation(ANI_6_EDIFICATION_START_BODY);
		CQFe4r6gu.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		UseSkill_Edification(CQFe4r6gu);
		break;
	}
	
}

function onEndState_Edification(CQZKA7QzP, CQzIcch658W)
{
	if(!CQZKA7QzP) return;
	sq_EndDrawCastGauge(CQZKA7QzP);
}

function onEndCurrentAni_Edification(CQOtXuFI)
{
	if(!CQOtXuFI) return;
	if(!CQOtXuFI.isMyControlObject()) return;
	local CQ8beHtwVO = CQOtXuFI.getSkillSubState();
	switch(CQ8beHtwVO)
	{
	case 1:
		CQOtXuFI.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQOtXuFI.sq_IntVectClear();
		CQOtXuFI.sq_IntVectPush(CQ8beHtwVO + 1);
		CQOtXuFI.sq_AddSetStatePacket(STATE_EDIFICATION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_Edification(CQWh64zkl6gk, CQVjez4Kp, CQY56tGEdJc)
{
	if(!CQWh64zkl6gk) return;
	if(CQVjez4Kp != SKILL_EDIFICATION) return;
	local CQSXaDuU = CQY56tGEdJc.readDword();
	
}
