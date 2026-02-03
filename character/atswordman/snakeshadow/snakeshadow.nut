
function checkExecutableSkill_SnakeShadow(CQElgzAH5aD1yF)
{
	if (!CQElgzAH5aD1yF) return false;
	local CQ48FtemU3c = CQElgzAH5aD1yF.sq_IsUseSkill(SKILL_SNAKESHADOW);
	
	if (CQ48FtemU3c)
	{
		CQElgzAH5aD1yF.sq_IntVectClear();
		CQElgzAH5aD1yF.sq_IntVectPush(0);
		CQElgzAH5aD1yF.sq_AddSetStatePacket(STATE_SNAKESHADOW, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SnakeShadow(CQlBbFkhCUZZu)
{
	if (!CQlBbFkhCUZZu) return false;
	return true;
}

function onSetState_SnakeShadow(CQIGB2JMTpqS, CQ7EtTiio12oi5, CQewBeYb9b, CQXxtA7dwS9c)
{
	if(!CQIGB2JMTpqS) return;
	local CQxd9MKS1NIRWG = CQIGB2JMTpqS.sq_GetVectorData(CQewBeYb9b, 0);
	CQIGB2JMTpqS.setSkillSubState(CQxd9MKS1NIRWG);
	local CQPMOhotYYk = sq_GetSkillLevel(CQIGB2JMTpqS, SKILL_SNAKESHADOW);

	CQIGB2JMTpqS.sq_StopMove();
	switch(CQxd9MKS1NIRWG)
	{
	case 0:
		CQIGB2JMTpqS.sq_SetCurrentAnimation(sq_GetSkillLevel(CQIGB2JMTpqS, SKILL_PROFESSIONAL) > 0 ? ATSWORDMAN_ANI_SNAKESHADOWBLADE_BODY:ATSWORDMAN_ANI_SNAKESHADOW_READY);
		ChangQingMagicSword(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_READY]);
		BodyCalldaimus(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_READY]);
		if(sq_GetSkillLevel(CQIGB2JMTpqS, SKILL_PROFESSIONAL) > 0)	
			CQIGB2JMTpqS.sq_PlaySound("R_SW_SNAKESHADOW");
		CQIGB2JMTpqS.getVar("keyInfo").setInt(0, 1);	
		break;
	case 1:
		CQIGB2JMTpqS.sq_PlaySound("UPPERSLASH_ATK");
		CQIGB2JMTpqS.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SNAKESHADOW_SIDE_BODY);
		ChangQingMagicSword(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_SIDE_BODY]);
		BodyCalldaimus(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_SIDE_BODY]);
		CQIGB2JMTpqS.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SNAKESHADOWSIDE);
		CQIGB2JMTpqS.sq_SetCurrentAttackBonusRate(CQIGB2JMTpqS.sq_GetBonusRateWithPassive(SKILL_SNAKESHADOW, STATE_SNAKESHADOW, 0,1.0));
		break;
	case 2:
		CQIGB2JMTpqS.sq_PlaySound("UPPERSLASH_ATK");
		CQIGB2JMTpqS.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SNAKESHADOW_UP_BODY);
		ChangQingMagicSword(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_UP_BODY]);
		BodyCalldaimus(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_UP_BODY]);
		CQIGB2JMTpqS.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SNAKESHADOWUP);
		CQIGB2JMTpqS.sq_SetCurrentAttackBonusRate(CQIGB2JMTpqS.sq_GetBonusRateWithPassive(SKILL_SNAKESHADOW, STATE_SNAKESHADOW, 0,1.0));
		break;
	case 3:
		CQIGB2JMTpqS.sq_PlaySound("R_SW_3ATK");
		CQIGB2JMTpqS.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SNAKESHADOW_DOWN_BODY);
		ChangQingMagicSword(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_DOWN_BODY]);
		BodyCalldaimus(CQIGB2JMTpqS, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SNAKESHADOW_DOWN_BODY]);
		CQIGB2JMTpqS.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SNAKESHADOWDOWN);
		CQIGB2JMTpqS.sq_SetCurrentAttackBonusRate(CQIGB2JMTpqS.sq_GetBonusRateWithPassive(SKILL_SNAKESHADOW, STATE_SNAKESHADOW, 0,1.0));
		break;
	}
	CQIGB2JMTpqS.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onAttack_SnakeShadow(CQ9HzQRcIPHXv, CQtJZOVCh7, CQBswVIOyxVo, CQvr4RqxXIewzF)
{
	if(!CQ9HzQRcIPHXv)	return;
	if(!CQtJZOVCh7.isObjectType(17) || sq_IsFixture(CQtJZOVCh7)) 	return false;
	
	local CQDYQmh6U55 = CNSquirrelAppendage.sq_AppendAppendage(CQtJZOVCh7, CQ9HzQRcIPHXv, SKILL_SNAKESHADOW, false, "character/atswordman/snakeshadow/ap_snakeshadow.nut", true);
	if(CQDYQmh6U55)
	{
		CQDYQmh6U55.getAppendageInfo().setValidTime(210);
		local CQRR4aNLSqpRx = sq_GetDistancePos(CQ9HzQRcIPHXv.getXPos(), CQ9HzQRcIPHXv.getDirection(), 80);
		CQDYQmh6U55.getVar("info").clear_vector();
		CQDYQmh6U55.getVar("info").push_vector(CQtJZOVCh7.getXPos());
		CQDYQmh6U55.getVar("info").push_vector(CQRR4aNLSqpRx);
		CQDYQmh6U55.getVar("info").push_vector(CQtJZOVCh7.getYPos());
		CQDYQmh6U55.getVar("info").push_vector(CQ9HzQRcIPHXv.getYPos());
	}
}

function onEndCurrentAni_SnakeShadow(CQi2EXtw7a)
{
	if(!CQi2EXtw7a) return;
	if(!CQi2EXtw7a.isMyControlObject()) return;
	local CQ1Kj9zkp3AX = CQi2EXtw7a.getSkillSubState();
	switch(CQ1Kj9zkp3AX)
	{
	case 0:
		if(sq_GetSkillLevel(CQi2EXtw7a, SKILL_PROFESSIONAL) > 0)	
		{
			CQi2EXtw7a.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			break;
		}
		CQi2EXtw7a.sq_IntVectClear();
		CQi2EXtw7a.sq_IntVectPush(CQi2EXtw7a.getVar("keyInfo").getInt(0));
		CQi2EXtw7a.sq_AddSetStatePacket(STATE_SNAKESHADOW, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQi2EXtw7a.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onKeyFrameFlag_SnakeShadow(CQUOGb43NUzSku, CQmJM5Clsr)
{
	if (!CQUOGb43NUzSku) return false;
	local CQaAPasoOUm5xq = sq_GetSkillLevel(CQUOGb43NUzSku, SKILL_SNAKESHADOW);
	local CQVITLgHBQ4Ei = CQUOGb43NUzSku.getSkillSubState();
	switch(CQVITLgHBQ4Ei)
	{
	case 3:
		CQUOGb43NUzSku.sq_PlaySound("UPPERSLASH_ATK");
		break;
	case 0:
		if(CQmJM5Clsr < 1000 || !CQUOGb43NUzSku.isMyControlObject()) break;
		local CQaAPasoOUm5xq = sq_GetSkillLevel(CQUOGb43NUzSku, SKILL_SNAKESHADOW);
		CQUOGb43NUzSku.sq_StartWrite();
		CQUOGb43NUzSku.sq_WriteDword(SKILL_SNAKESHADOW);
		CQUOGb43NUzSku.sq_WriteDword(CQmJM5Clsr);
		CQUOGb43NUzSku.sq_WriteDword(CQUOGb43NUzSku.sq_GetBonusRateWithPassive(SKILL_SNAKESHADOW, STATE_SNAKESHADOW, 4,1.0));
		CQUOGb43NUzSku.sq_WriteDword(sq_GetLevelData(CQUOGb43NUzSku, SKILL_SNAKESHADOW, 6, CQaAPasoOUm5xq));
		CQUOGb43NUzSku.sq_WriteDword(sq_GetLevelData(CQUOGb43NUzSku, SKILL_SNAKESHADOW, 7, CQaAPasoOUm5xq));
		CQUOGb43NUzSku.sq_WriteDword(sq_GetLevelData(CQUOGb43NUzSku, SKILL_SNAKESHADOW, 5, CQaAPasoOUm5xq));
		CQUOGb43NUzSku.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		
		break;
	}
	return true;
}

function onProcCon_SnakeShadow(CQuNKQKFlBJzu)
{
	if(!CQuNKQKFlBJzu) return;
	useDrawSwordSkillCount(CQuNKQKFlBJzu, CQuNKQKFlBJzu.getCurrentSkillIndex());	
	if(CQuNKQKFlBJzu.getSkillSubState() != 0) return;
	if(CQuNKQKFlBJzu.sq_GetInputDirection(1) == 4) return;
	CQuNKQKFlBJzu.getVar("keyInfo").setInt(0, CQuNKQKFlBJzu.sq_GetInputDirection(1));
	
}



function ChangQingATSwordmanFun1SnakeShadow(CQMGqOobGdnf, CQnE3VbfdWB2iC)
{
	local CQGwqRBBeCr = {
		[1003] = [199, 378],
		[1004] = [201, 380],
		[1005] = [200, 379]
	};
	local CQhx3UOy285Pm = CQnE3VbfdWB2iC.readDword();
	
	local CQpdoaQcve = sq_GetCustomAttackInfo(CQMGqOobGdnf, CQGwqRBBeCr[CQhx3UOy285Pm][0]);
	sq_SetCurrentAttackBonusRate(CQpdoaQcve, CQnE3VbfdWB2iC.readDword());

	sq_SetChangeStatusIntoAttackInfoWithEtc(CQpdoaQcve, 0, ACTIVESTATUS_BLEEDING , CQnE3VbfdWB2iC.readDword(), 95, CQnE3VbfdWB2iC.readDword(), CQnE3VbfdWB2iC.readDword(), 1);
	sq_SetCurrentAttackInfo(CQMGqOobGdnf, CQpdoaQcve);

	setCurrentAnimationFromCutomIndex(CQMGqOobGdnf, CQGwqRBBeCr[CQhx3UOy285Pm][1]);
}


function ChangQingATSwordmanFun3SnakeShadow(CQ3fgXhVZLgq)
{
	if(CQ3fgXhVZLgq.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ3fgXhVZLgq);
}
