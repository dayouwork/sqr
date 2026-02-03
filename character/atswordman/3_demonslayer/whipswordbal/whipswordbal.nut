
function checkExecutableSkill_WhipSwordBal(CQgMUrfRDC)
{
	if (!CQgMUrfRDC) return false;
	local CQRobQsysQ = CQgMUrfRDC.sq_IsUseSkill(SKILL_WHIPSWORDBAL);
	
	if (CQRobQsysQ)
	{
		CQgMUrfRDC.sq_IntVectClear();
		CQgMUrfRDC.sq_IntVectPush(0);
		CQgMUrfRDC.sq_AddSetStatePacket(STATE_WHIPSWORDBAL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WhipSwordBal(CQiqNOmf2aihh8)
{
	if (!CQiqNOmf2aihh8) return false;
	return true;
}

function onSetState_WhipSwordBal(CQ1lyVRBt4d, CQU8dRVPZmOCj, CQHBAmIcUG, CQjFxaq8S2JE)
{
	if(!CQ1lyVRBt4d) return;
	local CQEpXX3Z7nneRX = CQ1lyVRBt4d.sq_GetVectorData(CQHBAmIcUG, 0);
	CQ1lyVRBt4d.setSkillSubState(CQEpXX3Z7nneRX);
	local CQ4Qe9FepDB = sq_GetSkillLevel(CQ1lyVRBt4d, SKILL_WHIPSWORDBAL);

	CQ1lyVRBt4d.sq_StopMove();
	switch(CQEpXX3Z7nneRX)
	{
	case 0:
		CQ1lyVRBt4d.sq_PlaySound("SW_WHIPSWORDBAL");
		CQ1lyVRBt4d.sq_SetCurrentAnimation(sq_GetSkillLevel(CQ1lyVRBt4d, SKILL_DEVILSWORDTECH) > 0 ? ATSWORDMAN_ANI_WHIPSWORDBAL1_DEVIL:ATSWORDMAN_ANI_WHIPSWORDBAL1);
		CQ1lyVRBt4d.sq_SetCurrentAttackInfo(sq_GetSkillLevel(CQ1lyVRBt4d, SKILL_DEVILSWORDTECH) > 0 ? ATSWORDMAN_ATK_WILDWHIP1:ATSWORDMAN_ATK_WILDWHIP2);
		CQ1lyVRBt4d.sq_SetCurrentAttackBonusRate(CQ1lyVRBt4d.sq_GetBonusRateWithPassive(SKILL_WHIPSWORDBAL, STATE_WHIPSWORDBAL, 0,1.0));
		break;
	case 1:
		CQ1lyVRBt4d.sq_SetCurrentAnimation(sq_GetSkillLevel(CQ1lyVRBt4d, SKILL_DEVILSWORDTECH) > 0 ? ATSWORDMAN_ANI_WHIPSWORDBAL3:ATSWORDMAN_ANI_WHIPSWORDBAL2);
		break;
	}
	CQ1lyVRBt4d.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_WhipSwordBal(CQQzXbtlBdrh2)
{
	if(!CQQzXbtlBdrh2) return;
	if(!CQQzXbtlBdrh2.isMyControlObject()) return;
	local CQL9epz4zv = CQQzXbtlBdrh2.getSkillSubState();
	switch(CQL9epz4zv)
	{
	case 1:
		CQQzXbtlBdrh2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQQzXbtlBdrh2.sq_IntVectClear();
		CQQzXbtlBdrh2.sq_IntVectPush(CQL9epz4zv + 1);
		CQQzXbtlBdrh2.sq_AddSetStatePacket(STATE_WHIPSWORDBAL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_WhipSwordBal(CQlN5K4aHAEC, CQIGa7Gqf8gFBZ)
{
	if (!CQlN5K4aHAEC) return false;
	local CQ7EkYbhrxS = sq_GetSkillLevel(CQlN5K4aHAEC, SKILL_WHIPSWORDBAL);
	if(CQIGa7Gqf8gFBZ == 404 && CQlN5K4aHAEC.isMyControlObject())
	{
		local CQraJu9H3OxeN = sq_GetIntData(CQlN5K4aHAEC, SKILL_WHIPSWORDBAL, 6);
		for (local CQCeUHZob6 = 0; CQCeUHZob6 < sq_GetIntData(CQlN5K4aHAEC, SKILL_WHIPSWORDBAL, 0); CQCeUHZob6++)
		{
			CQlN5K4aHAEC.sq_StartWrite();
			CQlN5K4aHAEC.sq_WriteDword(SKILL_WHIPSWORDBAL);
			CQlN5K4aHAEC.sq_WriteDword(sq_GetSkillLevel(CQlN5K4aHAEC, SKILL_DEVILSWORDTECH) > 0 ? 1:0);
			CQlN5K4aHAEC.sq_WriteDword(CQlN5K4aHAEC.sq_GetBonusRateWithPassive(SKILL_WHIPSWORDBAL, -1, 0, 1.0));
			CQlN5K4aHAEC.sq_WriteDword(CQraJu9H3OxeN);
			CQlN5K4aHAEC.sq_SendCreatePassiveObjectPacket(24381, 0, 180 + sq_GetIntData(CQlN5K4aHAEC, SKILL_WHIPSWORDBAL, 1)*CQCeUHZob6, 0, 0);
		}
	}
	return true;
}


function ChangQingATSwordmanFun1WhipSwordBal(CQcY15EhXQqh, CQARUzUMka15Xs)
{
	local CQd21tfDi4y = CQARUzUMka15Xs.readDword();
	local CQbKiDAb8m9NA = sq_GetCustomAttackInfo(CQcY15EhXQqh, 128);
	sq_SetCurrentAttackBonusRate(CQbKiDAb8m9NA, CQARUzUMka15Xs.readDword());
	sq_SetCurrentAttackInfo(CQcY15EhXQqh, CQbKiDAb8m9NA);
	setCurrentAnimationFromCutomIndex(CQcY15EhXQqh, CQd21tfDi4y == 1 ? 257:258);
	changQingATSwordmanMyAnimationS(CQcY15EhXQqh, CQARUzUMka15Xs.readDword()*0.01);
}


function ChangQingATSwordmanFun3WhipSwordBal(CQFIf2edQGIH)
{
	if(CQFIf2edQGIH.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQFIf2edQGIH);
}
