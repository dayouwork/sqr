
function checkExecutableSkill_SnakeDance(CQzHXLXpDUf)
{
	if (!CQzHXLXpDUf) return false;
	local CQOae8eh8GPCE = CQzHXLXpDUf.sq_IsUseSkill(SKILL_SNAKEDANCE);
	
	if (CQOae8eh8GPCE)
	{
		CQzHXLXpDUf.sq_IntVectClear();
		CQzHXLXpDUf.sq_IntVectPush(0);
		CQzHXLXpDUf.sq_AddSetStatePacket(STATE_SNAKEDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SnakeDance(CQ8s6vk1ER)
{
	if (!CQ8s6vk1ER) return false;
	return true;
}

function onSetState_SnakeDance(CQWrsi1FMbJp, CQVYTJSbcSUsuE, CQYRJkrfKdN, CQS2meTDgWWbU)
{
	if(!CQWrsi1FMbJp) return;
	CQWrsi1FMbJp.sq_StopMove();
	local CQfK2AJytP = CQWrsi1FMbJp.sq_GetVectorData(CQYRJkrfKdN, 0);
	CQWrsi1FMbJp.setSkillSubState(CQfK2AJytP);
	local CQuImNic58a7 = sq_GetSkillLevel(CQWrsi1FMbJp, SKILL_SNAKEDANCE);
	
	CQWrsi1FMbJp.sq_PlaySound("SW_SNAKEDANCE_0" + (CQfK2AJytP + 1).tostring());
	CQWrsi1FMbJp.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SNAKEDANCE1 + CQfK2AJytP);
	CQWrsi1FMbJp.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLOODDANCE1_1 + CQfK2AJytP);
	CQWrsi1FMbJp.sq_SetCurrentAttackBonusRate(CQWrsi1FMbJp.sq_GetBonusRateWithPassive(SKILL_SNAKEDANCE, STATE_SNAKEDANCE, CQfK2AJytP,1.0));
	
	CQWrsi1FMbJp.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_SnakeDance(CQMW1hYVUehBYm)
{
	if(!CQMW1hYVUehBYm) return;
	if(!CQMW1hYVUehBYm.isMyControlObject()) return;
	local CQnviQ7PSLD = CQMW1hYVUehBYm.getSkillSubState();
	switch(CQnviQ7PSLD)
	{
	case 2:
		CQMW1hYVUehBYm.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQMW1hYVUehBYm.sq_IntVectClear();
		CQMW1hYVUehBYm.sq_IntVectPush(CQnviQ7PSLD + 1);
		CQMW1hYVUehBYm.sq_AddSetStatePacket(STATE_SNAKEDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function ChangQingATSwordmanFun1SnakeDance(CQGgRILeT5csv, CQh3DVp7oQ)
{
	local CQpLvfbZ9JQn = sq_GetCustomAttackInfo(CQGgRILeT5csv, 130);
	sq_SetCurrentAttackBonusRate(CQpLvfbZ9JQn, CQh3DVp7oQ.readDword());
	sq_SetCurrentAttackInfo(CQGgRILeT5csv, CQpLvfbZ9JQn);
	setCurrentAnimationFromCutomIndex(CQGgRILeT5csv, 259);
	changQingATSwordmanMyAnimationS(CQGgRILeT5csv, CQh3DVp7oQ.readDword()*0.01);
}


function ChangQingATSwordmanFun3SnakeDance(CQKPVUBawh2kzU)
{
	if(CQKPVUBawh2kzU.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQKPVUBawh2kzU);
}
