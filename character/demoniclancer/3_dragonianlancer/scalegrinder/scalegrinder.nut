
function checkExecutableSkill_ScaleGrinder(CQuXCfRf)
{
	if (!CQuXCfRf) return false;
	local CQMAcUVB7o = CQuXCfRf.sq_IsUseSkill(SKILL_SCALEGRINDER);
	
	if (CQMAcUVB7o)
	{
		CQuXCfRf.sq_IntVectClear();
		CQuXCfRf.sq_IntVectPush(0);
		CQuXCfRf.sq_AddSetStatePacket(STATE_SCALEGRINDER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ScaleGrinder(CQnSCEI)
{
	if (!CQnSCEI) return false;
	return true;
}

function onSetState_ScaleGrinder(CQGirZTcN, CQhm7928xui, CQplstDP, CQ38TFWefd)
{
	if(!CQGirZTcN) return;
	local CQqBK3l = CQGirZTcN.sq_GetVectorData(CQplstDP, 0);
	CQGirZTcN.setSkillSubState(CQqBK3l);
	local CQKFTT3ZK = sq_GetSkillLevel(CQGirZTcN, SKILL_SCALEGRINDER);

	CQGirZTcN.sq_StopMove();
	switch(CQqBK3l)
	{
	case 0:
		CQGirZTcN.sq_PlaySound("SCALE_GRINDER");
		
		CQGirZTcN.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SCALEGRINDER][0]);
		break;
	case 1:
		CQGirZTcN.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SCALEGRINDER][1]);
		CQGirZTcN.sq_SetCurrentAttackInfo(ATK_9_SCALEGRINDERMULTIATTACK);
		CQGirZTcN.sq_SetCurrentAttackBonusRate(CQGirZTcN.sq_GetBonusRateWithPassive(SKILL_SCALEGRINDER, STATE_SCALEGRINDER, 0,1.0));
		
		local CQTpKroab8n = CQGirZTcN.sq_GetIntData(SKILL_SCALEGRINDER, 0);
		local CQsQmSbq = CQGirZTcN.sq_GetIntData(SKILL_SCALEGRINDER, 1);
		CQGirZTcN.setTimeEvent(0, CQsQmSbq, CQTpKroab8n, true);
		
		destroyObjectByVar(CQGirZTcN, "ScaleGrinderPool");
		break;
	case 2:
		CQGirZTcN.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SCALEGRINDER][2]);
		break;
	case 3:
		CQGirZTcN.sq_PlaySound("R_DL_SCALE_GRINDER_02");
		CQGirZTcN.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_SCALEGRINDER][3]);
		CQGirZTcN.sq_SetCurrentAttackInfo(ATK_9_SCALEGRINDERATTACK);
		CQGirZTcN.sq_SetCurrentAttackBonusRate(CQGirZTcN.sq_GetBonusRateWithPassive(SKILL_SCALEGRINDER, STATE_SCALEGRINDER, 1,1.0));
		
		if(CQGirZTcN.sq_GetInputDirection(0) == CQGirZTcN.getDirection())
		{
			CQGirZTcN.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
			CQGirZTcN.sq_SetStaticMoveInfo(0, 600, 600, false);
			CQGirZTcN.sq_SetMoveDirection(CQGirZTcN.getDirection(), ENUM_DIRECTION_NEUTRAL);
		}
		break;
	}
	CQGirZTcN.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onProc_ScaleGrinder(CQXz2M945Z)
{
	if(!CQXz2M945Z) return;
	
	for(local CQx9ojZJi = 0; CQx9ojZJi < CQXz2M945Z.getVar("ScaleGrinderPool").get_obj_vector_size(); CQx9ojZJi++)
	{
		local CQPNgQEoVQE = CQXz2M945Z.getVar("ScaleGrinderPool").get_obj_vector(CQx9ojZJi);
		if(!CQPNgQEoVQE) continue;
		local CQ9GDOnh = CQPNgQEoVQE.getCurrentAnimation();
		if(!CQ9GDOnh) continue;
		local CQtEvBN1Gj = 200;
		local CQBwDRP = CQ9GDOnh.getCurrentTime();
		
		local CQvxvmwbs = sq_GetDistancePos(CQXz2M945Z.getXPos(), CQXz2M945Z.getDirection(), -40);
		local CQDdBsjf1Rq = sq_GetDistancePos(CQXz2M945Z.getXPos(), CQXz2M945Z.getDirection(), 440);
		sq_setCurrentAxisPos(CQPNgQEoVQE, 0, sq_GetUniformVelocity(CQvxvmwbs, CQDdBsjf1Rq, CQBwDRP, CQtEvBN1Gj));
		if(CQBwDRP > CQtEvBN1Gj)
			CQPNgQEoVQE.setValid(false);
	}
}

function onEndState_ScaleGrinder(CQR1WX1V, CQi28dStLB)
{
	if(!CQR1WX1V) return;
	if(CQi28dStLB != STATE_SCALEGRINDER)
		destroyObjectByVar(CQR1WX1V, "ScaleGrinderPool");
}

function onEndCurrentAni_ScaleGrinder(CQMKObcchd9)
{
	if(!CQMKObcchd9) return;
	if(!CQMKObcchd9.isMyControlObject()) return;
	local CQnIzp6C = CQMKObcchd9.getSkillSubState();
	switch(CQnIzp6C)
	{
	case 3:
		CQMKObcchd9.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQMKObcchd9.sq_IntVectClear();
		CQMKObcchd9.sq_IntVectPush(CQnIzp6C + 1);
		CQMKObcchd9.sq_AddSetStatePacket(STATE_SCALEGRINDER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_ScaleGrinder(CQGWZLJO6C, CQhvl7i)
{
	if (!CQGWZLJO6C) return false;
	local CQpgLYY7B = sq_GetSkillLevel(CQGWZLJO6C, SKILL_SCALEGRINDER);
	switch(CQhvl7i)
	{
	case 402:
		CQGWZLJO6C.sq_StopMove();
		if(CQGWZLJO6C.isMyControlObject())	sq_SetMyShake(CQGWZLJO6C, 7, 500);
		return true;
	}
	return true;
}

function onProcCon_ScaleGrinder(CQ33Qi7LzLV)
{
	if(!CQ33Qi7LzLV) return;
	local CQqL4Hsa = CQ33Qi7LzLV.getSkillSubState();
	sq_SetKeyxEnable(CQ33Qi7LzLV, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQ33Qi7LzLV, E_JUMP_COMMAND))
		CQ33Qi7LzLV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
}

