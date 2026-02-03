
function checkExecutableSkill_Devastate(CQWFJfgtYm6)
{
	if (!CQWFJfgtYm6) return false;
	local CQVpmUBd = CQWFJfgtYm6.sq_IsUseSkill(SKILL_DEVASTATE);
	
	if (CQVpmUBd)
	{
		CQWFJfgtYm6.sq_IntVectClear();
		CQWFJfgtYm6.sq_IntVectPush(0);
		CQWFJfgtYm6.sq_AddSetStatePacket(STATE_DEVASTATE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Devastate(CQYQ2EOV31)
{
	if (!CQYQ2EOV31) return false;
	return true;
}

function onSetState_Devastate(CQSziZQ, CQf9R9hxX, CQuNDvN7kdZ, CQMGRoyL)
{
	if(!CQSziZQ) return;
	local CQnEDKxw7A = CQSziZQ.sq_GetVectorData(CQuNDvN7kdZ, 0);
	CQSziZQ.setSkillSubState(CQnEDKxw7A);
	local CQGsY65 = sq_GetSkillLevel(CQSziZQ, SKILL_DEVASTATE);
	local CQhrVcH3N = CQSziZQ.getVar("Devastate").getInt(0);

	CQSziZQ.sq_StopMove();
	switch(CQnEDKxw7A)
	{
	case 0:
		CQSziZQ.sq_PlaySound("R_DL_DEVASTATE_01");
		CQSziZQ.getVar("Devastate").setInt(0, 0);
		CQSziZQ.getVar("Devastate").setInt(1, 100);	
		
		CQSziZQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEVASTATE][0]);
		break;
	case 1:
		CQSziZQ.sq_PlaySound("R_DL_DEVASTATE_02");
		CQSziZQ.getVar("Devastate").setInt(0, CQhrVcH3N + 1);
		CQSziZQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEVASTATE][1]);
		sq_Rewind(CQSziZQ.getCurrentAnimation());
		CQSziZQ.sq_SetStaticMoveInfo(0, CQSziZQ.sq_GetIntData(SKILL_DEVASTATE, 5), CQSziZQ.sq_GetIntData(SKILL_DEVASTATE, 5), true);
		CQSziZQ.sq_SetStaticMoveInfo(1, CQSziZQ.sq_GetIntData(SKILL_DEVASTATE, 6), CQSziZQ.sq_GetIntData(SKILL_DEVASTATE, 6), true);
		CQSziZQ.sq_SetMoveDirection(CQSziZQ.getDirection(), ENUM_DIRECTION_NEUTRAL);
		sq_CreateDrawOnlyObject(CQSziZQ, "character/demoniclancer/effect/animation/devastate/move_dust.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 2:
		CQSziZQ.sq_PlaySound("R_DL_DEVASTATE_FIN");
		CQSziZQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEVASTATE][2]);
		sq_CreateDrawOnlyObject(CQSziZQ, "character/demoniclancer/effect/animation/devastate/dust_1.ani", ENUM_DRAWLAYER_NORMAL, true);
		
		break;
	case 3:
		CQSziZQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEVASTATE][3]);
		break;
	}
	
	CQSziZQ.sq_SetCurrentAttackInfo(CQnEDKxw7A < 2 ? ATK_9_DEVASTATESTART:ATK_9_DEVASTATEENDADD);
	CQSziZQ.sq_SetCurrentAttackBonusRate(CQSziZQ.sq_GetBonusRateWithPassive(SKILL_DEVASTATE, STATE_DEVASTATE, CQnEDKxw7A < 2 ? 0:1,1.0));
		
	local CQqYWyuExII = CQSziZQ.getVar("Devastate").getInt(1);
	CQSziZQ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, CQnEDKxw7A == 3 ? 1.0:CQqYWyuExII*0.01, CQnEDKxw7A == 0 ? 1.0:CQqYWyuExII*0.01);
}

function onEndCurrentAni_Devastate(CQKR8GcmJ6)
{
	if(!CQKR8GcmJ6) return;
	if(!CQKR8GcmJ6.isMyControlObject()) return;
	local CQT2O4X = CQKR8GcmJ6.getSkillSubState();
	local CQsKllaGW = CQKR8GcmJ6.sq_GetIntData(SKILL_DEVASTATE, 3);
	local CQ6IIWUi438 = CQKR8GcmJ6.getVar("Devastate").getInt(0);
	
	switch(CQT2O4X)
	{
	case 2:
		CQKR8GcmJ6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQKR8GcmJ6.sq_IntVectClear();
		CQKR8GcmJ6.sq_IntVectPush((CQT2O4X == 1 && CQ6IIWUi438 < CQsKllaGW) ? 1:CQT2O4X + 1);
		CQKR8GcmJ6.sq_AddSetStatePacket(STATE_DEVASTATE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Devastate(CQeWlDfg, CQXvL1VNAG)
{
	if (!CQeWlDfg) return false;
	local CQxgQkI = CQeWlDfg.getSkillSubState();
	local CQP33wTvi = sq_GetSkillLevel(CQeWlDfg, SKILL_DEVASTATE);
	switch(CQXvL1VNAG)
	{
	case 3:
		if(CQeWlDfg.isMyControlObject()) sq_SetMyShake(CQeWlDfg, 2, CQxgQkI == 0 ? 80:300);
		return true;
	case 1:
		if(CQeWlDfg.isMyControlObject())
		{
			sq_flashScreen(CQeWlDfg,0, 80, 200, 102, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQeWlDfg, 5, 200);
		}
		return true;
	case 402:
		if(CQeWlDfg.isMyControlObject())	sq_SetMyShake(CQeWlDfg, 4, 50);
		return true;
	case 401:
		CQeWlDfg.sq_SetStaticMoveInfo(0, 150, 150, true);
		CQeWlDfg.sq_SetStaticMoveInfo(1, 70, 70, true);
		CQeWlDfg.sq_SetMoveDirection(CQeWlDfg.getDirection(), ENUM_DIRECTION_NEUTRAL);
		return true;
	}
	return true;
}

function onProcCon_Devastate(CQ9LpP298DC)
{
	if(!CQ9LpP298DC) return;
	local CQtOhNDC = CQ9LpP298DC.getSkillSubState();
	ForceUse_ImpactSmash(CQ9LpP298DC, SKILL_DEMONICLANCERSMASH, [10, 11], STATE_DEMONICLANCERSMASH);
	
	if(CQtOhNDC == 2) return;
	local CQBtGgWWGY = CQ9LpP298DC.getVar("Devastate").getInt(1);
	sq_SetKeyxEnable(CQ9LpP298DC, E_SKILL_COMMAND, true);
	if(sq_IsEnterCommand(CQ9LpP298DC, E_SKILL_COMMAND))
	{
		CQ9LpP298DC.sq_IntVectClear();
		CQ9LpP298DC.sq_IntVectPush(2);
		CQ9LpP298DC.sq_AddSetStatePacket(STATE_DEVASTATE, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
	CQ9LpP298DC.setSkillCommandEnable(SKILL_DEVASTATE, true);
	local CQvbgql = CQ9LpP298DC.sq_IsEnterSkill(SKILL_DEVASTATE);
		
	sq_SetKeyxEnable(CQ9LpP298DC, E_ATTACK_COMMAND, true);
	if(CQvbgql != -1 || sq_IsEnterCommand(CQ9LpP298DC, E_ATTACK_COMMAND))
	{
		if(IsInterval(CQ9LpP298DC, 50))
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(CQBtGgWWGY + 10);
			sq_SendChangeSkillEffectPacket(CQ9LpP298DC, SKILL_DEVASTATE);
		}
	}
}
