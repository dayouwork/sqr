
function checkExecutableSkill_ShadowHiding(CQm96Qx3Bwx)
{
	if (!CQm96Qx3Bwx) return false;
	local CQJNsO5HzKZed = CQm96Qx3Bwx.sq_IsUseSkill(SKILL_SHADOWHIDING);
	
	if (CQJNsO5HzKZed)
	{
		CQm96Qx3Bwx.sq_IntVectClear();
		CQm96Qx3Bwx.sq_IntVectPush(0);
		CQm96Qx3Bwx.sq_IntVectPush(CQm96Qx3Bwx.getXPos());
		CQm96Qx3Bwx.sq_IntVectPush(CQm96Qx3Bwx.getYPos());
		CQm96Qx3Bwx.sq_AddSetStatePacket(STATE_SHADOWHIDING, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ShadowHiding(CQkGTBEmHj)
{
	if (!CQkGTBEmHj) return false;
	return true;
}

function onSetState_ShadowHiding(CQaEKRnhfm1n, CQ5wmmdGrHyk6p, CQzx2sXi3g9, CQOdoXabbu)
{
	if(!CQaEKRnhfm1n) return;
	local CQ8MgdmNODkH = CQaEKRnhfm1n.sq_GetVectorData(CQzx2sXi3g9, 0);
	CQaEKRnhfm1n.setSkillSubState(CQ8MgdmNODkH);
	local CQWHon1SjfGsBZ = sq_GetSkillLevel(CQaEKRnhfm1n, SKILL_SHADOWHIDING);

	CQaEKRnhfm1n.sq_StopMove();
	switch(CQ8MgdmNODkH)
	{
	case 0:
		CQaEKRnhfm1n.getVar("extraSpeed").setFloat(0, 0.0);
		CQaEKRnhfm1n.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWHIDINGCAST);
		CQaEKRnhfm1n.getVar("pos").clear_vector();
		CQaEKRnhfm1n.getVar("pos").push_vector(CQaEKRnhfm1n.sq_GetVectorData(CQzx2sXi3g9, 1));
		CQaEKRnhfm1n.getVar("pos").push_vector(CQaEKRnhfm1n.sq_GetVectorData(CQzx2sXi3g9, 2));
		break;
	case 1:
		CQaEKRnhfm1n.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWHIDINGMOVE);
		
		CQaEKRnhfm1n.sq_SetStaticMoveInfo(0, sq_GetIntData(CQaEKRnhfm1n, SKILL_SHADOWHIDING, 0), sq_GetIntData(CQaEKRnhfm1n, SKILL_SHADOWHIDING, 1), true);
		CQaEKRnhfm1n.sq_SetStaticMoveInfo(1, sq_GetIntData(CQaEKRnhfm1n, SKILL_SHADOWHIDING, 0), sq_GetIntData(CQaEKRnhfm1n, SKILL_SHADOWHIDING, 1), true);
		CQaEKRnhfm1n.sq_SetMoveDirection(CQaEKRnhfm1n.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 2:
		CQaEKRnhfm1n.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SHADOWHIDINGEND);
		
		break;
	}
	changQingSetAnimationATSwordman(CQaEKRnhfm1n, "extraSpeed");
}

function onEndCurrentAni_ShadowHiding(CQVsRpStutv)
{
	if(!CQVsRpStutv) return;
	if(!CQVsRpStutv.isMyControlObject()) return;
	local CQYrDLr97CVnN = CQVsRpStutv.getSkillSubState();
	switch(CQYrDLr97CVnN)
	{
	case 2:
		CQVsRpStutv.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQVsRpStutv.sq_IntVectClear();
		CQVsRpStutv.sq_IntVectPush(CQYrDLr97CVnN + 1);
		CQVsRpStutv.sq_AddSetStatePacket(STATE_SHADOWHIDING, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_ShadowHiding(CQSYv7TCq8)
{
	if(!CQSYv7TCq8) return;
	local CQfRBY2OFr47 = CQSYv7TCq8.getSkillSubState();
	switch(CQfRBY2OFr47)
	{
	case 1:
		CQSYv7TCq8.setSkillCommandEnable(SKILL_SHADOWHIDING, true);		
		local CQugtiDxxZoNPL = CQSYv7TCq8.sq_IsEnterSkill(SKILL_SHADOWHIDING);
		local CQM38HY6a6R = sq_GetSkillLevel(CQSYv7TCq8, SKILL_SHADOWHIDING);
		local CQnLO57L1QAsA = sq_GetDistance(CQSYv7TCq8.getVar("pos").get_vector(0), CQSYv7TCq8.getVar("pos").get_vector(1), CQSYv7TCq8.getXPos(), CQSYv7TCq8.getYPos(), true);
		if(CQSYv7TCq8.sq_GetStateTimer() > CQSYv7TCq8.sq_GetLevelData(SKILL_SHADOWHIDING, 0, CQM38HY6a6R) || CQnLO57L1QAsA > CQSYv7TCq8.sq_GetLevelData(SKILL_SHADOWHIDING, 1, CQM38HY6a6R) || CQugtiDxxZoNPL != -1)
		{
			CQSYv7TCq8.sq_IntVectClear();
			CQSYv7TCq8.sq_IntVectPush(2);
			CQSYv7TCq8.sq_AddSetStatePacket(STATE_SHADOWHIDING, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}
