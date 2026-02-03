
function checkExecutableSkill_AtGoreCross(CQ9b1XfgWkU)
{
	if (!CQ9b1XfgWkU) return false;
	local CQthudAGKpNab = CQ9b1XfgWkU.sq_IsUseSkill(SKILL_ATGORECROSS);
	
	if (CQthudAGKpNab)
	{
		CQ9b1XfgWkU.sq_IntVectClear();
		CQ9b1XfgWkU.sq_IntVectPush(0);
		CQ9b1XfgWkU.sq_AddSetStatePacket(STATE_ATGORECROSS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtGoreCross(CQB4fneig2)
{
	if (!CQB4fneig2) return false;
	return true;
}

function onSetState_AtGoreCross(CQvZSpkvPn7v, CQDPYL1N5iajxR, CQRyV8SSUNh, CQinrYrWVvDVc)
{
	if(!CQvZSpkvPn7v) return;
	local CQ1j7i79lA = CQvZSpkvPn7v.sq_GetVectorData(CQRyV8SSUNh, 0);
	CQvZSpkvPn7v.setSkillSubState(CQ1j7i79lA);
	local CQU5rHKCGVXa = sq_GetSkillLevel(CQvZSpkvPn7v, SKILL_ATGORECROSS);
	CQvZSpkvPn7v.getVar("AtGoreCross").setBool(0, false);
	CQvZSpkvPn7v.sq_StopMove();
	
	CQvZSpkvPn7v.sq_PlaySound(CQ1j7i79lA == 0 ? "TRIPLE_STEP_12":"HALFMOON");
	CQvZSpkvPn7v.sq_SetCurrentAnimation(CQ1j7i79lA == 0 ? ATSWORDMAN_ANI_GORECROSS:ATSWORDMAN_ANI_GORECROSS_FINISH);
	ChangQingMagicSword(CQvZSpkvPn7v, CQ1j7i79lA == 0 ? "GORECROSS":"GORECROSS_FINISH");
	BodyCalldaimus(CQvZSpkvPn7v, CQ1j7i79lA == 0 ? "GORECROSS":"GORECROSS_FINISH");
	CQvZSpkvPn7v.sq_SetCurrentAttackInfo(CQ1j7i79lA == 0 ? ATSWORDMAN_ATK_GORECROSS:ATSWORDMAN_ATK_GORECROSS_FINISH);
	CQvZSpkvPn7v.sq_SetCurrentAttackBonusRate(CQvZSpkvPn7v.sq_GetBonusRateWithPassive(SKILL_ATGORECROSS, STATE_ATGORECROSS, CQ1j7i79lA == 0 ? 0:4,1.0));
	
	CQvZSpkvPn7v.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_AtGoreCross(CQHX75oOdxQrTN)
{
	if(!CQHX75oOdxQrTN) return;
	if(!CQHX75oOdxQrTN.isMyControlObject()) return;
	local CQjCIxvzeO2 = CQHX75oOdxQrTN.getSkillSubState();
	switch(CQjCIxvzeO2)
	{
	case 1:
		CQHX75oOdxQrTN.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		if(!CQHX75oOdxQrTN.getVar("AtGoreCross").getBool(0))
		{
			CQHX75oOdxQrTN.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQHX75oOdxQrTN.sq_IntVectClear();
		CQHX75oOdxQrTN.sq_IntVectPush(CQjCIxvzeO2 + 1);
		CQHX75oOdxQrTN.sq_AddSetStatePacket(STATE_ATGORECROSS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_AtGoreCross(CQEDTt862Xij7, CQ4oKFLLvl)
{
	if (!CQEDTt862Xij7) return false;
	local CQQqq3pQIaOB = sq_GetSkillLevel(CQEDTt862Xij7, SKILL_ATGORECROSS);
	local CQLl3Tgkh4TG3B = CQEDTt862Xij7.getSkillSubState();
	switch(CQLl3Tgkh4TG3B)
	{
	case 0:
		if(CQ4oKFLLvl == 1)
		{
			CQEDTt862Xij7.sq_StartWrite();
			CQEDTt862Xij7.sq_WriteDword(SKILL_ATGORECROSS);
			CQEDTt862Xij7.sq_WriteDword(0);
			CQEDTt862Xij7.sq_WriteDword(CQEDTt862Xij7.sq_GetBonusRateWithPassive(SKILL_ATGORECROSS, STATE_ATGORECROSS, 2,1.0));	
			CQEDTt862Xij7.sq_WriteDword(CQEDTt862Xij7.sq_GetIntData(SKILL_ATGORECROSS, 0));							
			CQEDTt862Xij7.sq_SendCreatePassiveObjectPacket(24381, 0, 80, 0, 60);
		}
		break;
	case 1:
		if(CQ4oKFLLvl != 0) break;
		if(CQEDTt862Xij7.isMyControlObject())
		{
			CQEDTt862Xij7.sq_StartWrite();
			CQEDTt862Xij7.sq_WriteDword(SKILL_ATGORECROSS);
			CQEDTt862Xij7.sq_WriteDword(1);
			CQEDTt862Xij7.sq_WriteDword(CQEDTt862Xij7.sq_GetBonusRateWithPassive(SKILL_ATGORECROSS, STATE_ATGORECROSS, 6,1.0));	
			CQEDTt862Xij7.sq_WriteDword(CQEDTt862Xij7.sq_GetIntData(SKILL_ATGORECROSS, 1));							
			CQEDTt862Xij7.sq_SendCreatePassiveObjectPacket(24381, 0, 80, 0, 60);
		}
		break;
	}
	return true;
}

function onProcCon_AtGoreCross(CQl8orB3yk2)
{
	if(!CQl8orB3yk2) return;
	useDrawSwordSkillCount(CQl8orB3yk2, CQl8orB3yk2.getCurrentSkillIndex());	
	if(sq_GetCurrentFrameIndex(CQl8orB3yk2) < 2) return;
	
	CQl8orB3yk2.setSkillCommandEnable(SKILL_ATGORECROSS, true);
	sq_SetKeyxEnable(CQl8orB3yk2, E_ATTACK_COMMAND, true);
	if(sq_IsEnterCommand(CQl8orB3yk2, E_ATTACK_COMMAND) || CQl8orB3yk2.sq_IsEnterSkill(SKILL_ATGORECROSS) != -1)
		CQl8orB3yk2.getVar("AtGoreCross").setBool(0, true);
	
}


function ChangQingATSwordmanFun1AtGoreCross(CQIB2SOp6puO5, CQCFoMwUm19y)
{
	local CQcpgjj2DnIUXh = CQCFoMwUm19y.readDword();	

	local CQAQFQMGzik = sq_GetCustomAttackInfo(CQIB2SOp6puO5, CQcpgjj2DnIUXh == 0 ?3:4);
	sq_SetCurrentAttackBonusRate(CQAQFQMGzik, CQCFoMwUm19y.readDword());
	sq_SetCurrentAttackInfo(CQIB2SOp6puO5, CQAQFQMGzik);
	
	local CQdzvOyuENH9C = CQCFoMwUm19y.readDword()*0.01;
	local CQy9BBxRMY = CQIB2SOp6puO5.getCustomAnimation(CQcpgjj2DnIUXh == 0 ?4:5);
	CQy9BBxRMY.setImageRateFromOriginal(CQdzvOyuENH9C, CQdzvOyuENH9C);
	CQy9BBxRMY.setAutoLayerWorkAnimationAddSizeRate(CQdzvOyuENH9C);
	sq_SetAttackBoundingBoxSizeRate(CQy9BBxRMY, CQdzvOyuENH9C, CQdzvOyuENH9C, CQdzvOyuENH9C);
	CQIB2SOp6puO5.setCurrentAnimation(CQy9BBxRMY);
	if(CQcpgjj2DnIUXh == 1)
		CQIB2SOp6puO5.sq_SetMoveParticle( "particle/atgorecross.ptl", 0.0, 0.0);
}


function ChangQingATSwordmanFun3AtGoreCross(CQNNtR5NrAVJ)
{
	if(CQNNtR5NrAVJ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQNNtR5NrAVJ);
}

