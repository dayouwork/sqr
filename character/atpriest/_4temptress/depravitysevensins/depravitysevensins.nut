
function checkExecutableSkill_DepravitySevenSins(CQuw2RfGATqA)
{
	if (!CQuw2RfGATqA) return false;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQuw2RfGATqA, "character/atpriest/_4temptress/depravitysevensins/ap_depravitysevensins.nut"))
		return false;
	
	local CQMxomCn6 = CQuw2RfGATqA.sq_IsUseSkill(SKILL_DEPRAVITYSEVENSINS);
	
	if (CQMxomCn6)
	{
		CQuw2RfGATqA.sq_AddSetStatePacket(STATE_DEPRAVITYSEVENSINS, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DepravitySevenSins(CQhdgssRm3y)
{
	if (!CQhdgssRm3y) return false;
	return true;
}

function onSetState_DepravitySevenSins(CQpMDXkNBU, CQ3Hvd1uzoIR, CQqaBnSYH, CQKetpr9fbG)
{
	if(!CQpMDXkNBU) return;
	local CQTcVLTA = sq_GetSkillLevel(CQpMDXkNBU, SKILL_DEPRAVITYSEVENSINS);
	
	CQpMDXkNBU.sq_StopMove();
	CQpMDXkNBU.sq_SetCurrentAnimation(ANI_6_DEPRAVITYSEVENSINS_CHANGEON_BODY);
	CQpMDXkNBU.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	
	local CQsfW83r2B = sq_GetCurrentAnimation(CQpMDXkNBU);
	local CQ618YozvceQ = CQsfW83r2B.getDelaySum(0, 15);
	if(CQpMDXkNBU.isMyControlObject())
		sq_flashScreen(CQpMDXkNBU, CQ618YozvceQ, 100, 100, 200, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
}

function onEndCurrentAni_DepravitySevenSins(CQeJOivXO)
{
	if(!CQeJOivXO) return;
	if(!CQeJOivXO.isMyControlObject()) return;
	CQeJOivXO.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_DepravitySevenSins(CQXszH8sjCo, CQxWL5Ll, CQPvQxp5Cs)
{
	if(!CQXszH8sjCo) return;
	if(CQxWL5Ll != SKILL_DEPRAVITYSEVENSINS) return;
	addAppendage_DepravitySevenSins(CQXszH8sjCo);	
}

function onKeyFrameFlag_DepravitySevenSins(CQ9b4tbKq5zV, CQthQFBqF)
{
	if (!CQ9b4tbKq5zV) return false;
	local CQB443OjxEU = sq_GetSkillLevel(CQ9b4tbKq5zV, SKILL_DEPRAVITYSEVENSINS);
	switch(CQthQFBqF)
	{
	case 410:
		if(!CQ9b4tbKq5zV.isMyControlObject())return true;
		sq_SetMyShake(CQ9b4tbKq5zV, 2, 300);
		return true;
	case 415:
		if(!CQ9b4tbKq5zV.isMyControlObject())return true;
		sq_SetMyShake(CQ9b4tbKq5zV, 10, 160);	
		return true;
	case 417:
		if(!CQ9b4tbKq5zV.isMyControlObject())return true;
		sq_SetMyShake(CQ9b4tbKq5zV, 1, 160);
		return true;
	case 428:
		addAppendage_DepravitySevenSins(CQ9b4tbKq5zV);	
		return true;
	}
	return true;
}
