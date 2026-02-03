

function checkExecutableSkill_YouDied(CQhl5hriQ)
{
	if (!CQhl5hriQ) return false;
	local CQp8aQTbGUN = CQhl5hriQ.sq_IsUseSkill(SKILL_YOUDIED);
	
	if (CQp8aQTbGUN)
	{
		CQhl5hriQ.sq_AddSetStatePacket(STATE_YOUDIED, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_YouDied(CQ3BkI2M)
{
	if (!CQ3BkI2M) return false;
	return true;
}

function onSetState_YouDied(CQqFEVDSaR, CQKpjRY, CQTQHU7dW, CQszUaKCL9D)
{
	if(!CQqFEVDSaR) return;
	local CQ691XpO = CQqFEVDSaR.sq_GetVectorData(CQTQHU7dW, 0);
	CQqFEVDSaR.setSkillSubState(CQ691XpO);
	local CQeNu9bxAP = sq_GetSkillLevel(CQqFEVDSaR, SKILL_YOUDIED);

	CQqFEVDSaR.sq_StopMove();
	CQqFEVDSaR.sq_PlaySound("R_DL_YOUDIED");
	CQqFEVDSaR.sq_SetCurrentAnimation(ANI_9_YOUDIED_BODY);
	CQqFEVDSaR.sq_SetCurrentAttackInfo(ATK_9_YOUDIEDSMASH);
	CQqFEVDSaR.sq_SetCurrentAttackBonusRate(CQqFEVDSaR.sq_GetBonusRateWithPassive(SKILL_YOUDIED, STATE_YOUDIED, 0,1.0));
	
	DemonicLancerSetStaticSpeedEx(CQqFEVDSaR, "Ex");
	CQqFEVDSaR.getVar("speedRate").setFloat(0, CQqFEVDSaR.getVar("DemonicLancerSpeedRate").getFloat(0));
	CQqFEVDSaR.getVar("YouDied").setBool(0, false);
	
	if(CQeNu9bxAP < 3) return;
	local CQXGfb9 = CQeNu9bxAP < 3 ? 0:5;
	local CQC9Y5Hc = CQeNu9bxAP < 9 ? 0:10;
	local CQ9K5au = "character/demoniclancer/1_duelist/youdied/ap_youdiedbuff.nut";
	local CQUFp4745d = CNSquirrelAppendage.sq_AppendAppendage(CQqFEVDSaR, CQqFEVDSaR, 255, false, CQ9K5au, false);
	if (CQUFp4745d == null) return;
	CQUFp4745d.sq_SetValidTime(30000);
	CQUFp4745d.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQqFEVDSaR), SKILL_YOUDIED, CQeNu9bxAP);
	CQUFp4745d.setEnableIsBuff(true);
	CNSquirrelAppendage.sq_Append(CQUFp4745d, CQqFEVDSaR, CQqFEVDSaR, true);
	local CQIZwDe4VVd = CQUFp4745d.sq_getChangeStatus("YouDiedBuff");
	if(!CQIZwDe4VVd)
	{
		CQIZwDe4VVd = CQUFp4745d.sq_AddChangeStatus("YouDiedBuff",CQqFEVDSaR, CQqFEVDSaR, 0, 33, false, -CQXGfb9 );
		CQIZwDe4VVd = CQUFp4745d.sq_AddChangeStatus("YouDiedBuff",CQqFEVDSaR, CQqFEVDSaR, 0, 49, true, -CQC9Y5Hc);
	}
	else
	{
		CQIZwDe4VVd.clearParameter();
		CQIZwDe4VVd.addParameter(33, false, CQXGfb9.tofloat());
		CQIZwDe4VVd.addParameter(49, true, -CQC9Y5Hc.tofloat());
	}
	if(CQeNu9bxAP < 6) return;
	sq_SendMessage(CQqFEVDSaR, 3, 1, 0);
}

function onEndState_YouDied(CQkThQSJnEM, CQE7pLr)
{
	if(!CQkThQSJnEM) return;
	sq_SendMessage(CQkThQSJnEM, 3, 0, 0);
}

function onEndCurrentAni_YouDied(CQ4Vh8TjT)
{
	if(!CQ4Vh8TjT) return;
	if(!CQ4Vh8TjT.isMyControlObject()) return;
	CQ4Vh8TjT.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onAttack_YouDied(CQQDGv31ooa, CQLobiFo, CQlqNJtnwv, CQrly58fG)
{
	if(!CQQDGv31ooa || CQrly58fG)	return false;
	if(!CQLobiFo.isObjectType(17)) 	return false;
	local CQC8dxLDcBX = CQQDGv31ooa.getCurrentAnimation();
	
	local CQcBAypy = "character/demoniclancer/1_duelist/youdied/ap_youdied.nut";
	if(CQLobiFo.getState() != STATE_HOLD && !sq_IsFixture(CQLobiFo) && !CQQDGv31ooa.getVar("YouDied").getBool(0))
	{
		local CQAF9Fbd2O = CNSquirrelAppendage.sq_AppendAppendage(CQLobiFo, CQQDGv31ooa, SKILL_YOUDIED, false, CQcBAypy, true);
		if(!CQAF9Fbd2O) return true;
		sq_HoldAndDelayDie(CQLobiFo, CQQDGv31ooa, true, true, true, 0, 0, ENUM_DIRECTION_NEUTRAL, CQAF9Fbd2O);
		sq_MoveToAppendageForce(CQLobiFo, CQQDGv31ooa, CQLobiFo, 0, 0, 50, CQC8dxLDcBX.getDelaySum(7, 10), true, CQAF9Fbd2O);
	}
	return true;
}

function onKeyFrameFlag_YouDied(CQdpP39, CQyQxlZPZ)
{
	if (!CQdpP39) return false;
	local CQNzXrQcUsP = sq_GetSkillLevel(CQdpP39, SKILL_YOUDIED);
	switch(CQyQxlZPZ)
	{
	case 407:
		sq_AddDrawOnlyAniFromParent(CQdpP39, "character/demoniclancer/effect/animation/youdied/youdied_ground_crack.ani", 96, -1,0).getCurrentAnimation().setSpeedRate(CQdpP39.getVar("speedRate").getFloat(0));
		if(CQdpP39.isMyControlObject())	sq_SetMyShake(CQdpP39, 10, 200);
		return true;
	case 415:
		if(CQdpP39.isMyControlObject())	sq_SetMyShake(CQdpP39, 2, 500);
		return true;
	case 421:
		CQdpP39.sq_SetCurrentAttackInfo(ATK_9_YOUDIEDSLASH);
		CQdpP39.sq_SetCurrentAttackBonusRate(CQdpP39.sq_GetBonusRateWithPassive(SKILL_YOUDIED, STATE_YOUDIED, 1,1.0));
		CQdpP39.getVar("YouDied").setBool(0, true);
		
		CQdpP39.sq_PlaySound("DL_SMASH_02");
		if(CQdpP39.isMyControlObject())	sq_SetMyShake(CQdpP39, 5, 300);
		return true;
	case 431:
		if(CQdpP39.isMyControlObject())	sq_SetMyShake(CQdpP39, 7, 300);
		return true;
	}
	return true;
}

