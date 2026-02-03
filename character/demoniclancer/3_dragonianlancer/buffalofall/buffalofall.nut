
function checkExecutableSkill_Buffalofall(CQ74ZewMh)
{
	if (!CQ74ZewMh) return false;
	local CQrZQAjS = CQ74ZewMh.sq_IsUseSkill(SKILL_BUFFALOFALL);
	
	if (CQrZQAjS)
	{
		CQ74ZewMh.sq_IntVectClear();
		CQ74ZewMh.sq_IntVectPush(0);
		CQ74ZewMh.sq_AddSetStatePacket(STATE_BUFFALOFALL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Buffalofall(CQCALMMvXN)
{
	if (!CQCALMMvXN) return false;
	return true;
}

function onSetState_Buffalofall(CQxuQhydmfR, CQPU4QxS, CQ9kEO6W8V, CQt6hVJ)
{
	if(!CQxuQhydmfR) return;
	local CQBCGRiCM = CQxuQhydmfR.sq_GetVectorData(CQ9kEO6W8V, 0);
	CQxuQhydmfR.setSkillSubState(CQBCGRiCM);
	local CQvSnUYIeZM = sq_GetSkillLevel(CQxuQhydmfR, SKILL_BUFFALOFALL);

	CQxuQhydmfR.sq_StopMove();
	switch(CQBCGRiCM)
	{
	case 0:
		CQxuQhydmfR.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BUFFALOFALL][0]);
		break;
	case 1:
		sq_AddDrawOnlyAniFromParent(CQxuQhydmfR, "character/demoniclancer/effect/animation/buffalofall/buffalofall_dashdust01.ani", 0 ,0 ,0);
		CQxuQhydmfR.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BUFFALOFALL][1]);
		CQxuQhydmfR.sq_SetCurrentAttackInfo(ATK_9_BUFFALOFALLDASHATTACK);
		CQxuQhydmfR.sq_SetCurrentAttackBonusRate(CQxuQhydmfR.sq_GetBonusRateWithPassive(SKILL_BUFFALOFALL, STATE_BUFFALOFALL, 0,1.0));
		CQxuQhydmfR.getVar("buffalofallDamager").clear_obj_vector();
		CQxuQhydmfR.getVar("pos").clear_vector();
		CQxuQhydmfR.getVar("pos").push_vector(CQxuQhydmfR.getXPos());
		CQxuQhydmfR.getVar("pos").push_vector(sq_GetDistancePos(CQxuQhydmfR.getXPos(), CQxuQhydmfR.getDirection(), CQxuQhydmfR.sq_GetIntData(SKILL_BUFFALOFALL, CQxuQhydmfR.sq_GetInputDirection(0) == CQxuQhydmfR.getDirection() ? 5:0)));
		break;
	case 2:
		sq_AddDrawOnlyAniFromParent(CQxuQhydmfR, "character/demoniclancer/effect/animation/buffalofall/buffalofalldasheffect_03.ani", 0 ,0 ,0);
		CQxuQhydmfR.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BUFFALOFALL][2]);
		CQxuQhydmfR.sq_SetCurrentAttackInfo(ATK_9_BUFFALOFALLDOWNATTACK);
		CQxuQhydmfR.sq_SetCurrentAttackBonusRate(CQxuQhydmfR.sq_GetBonusRateWithPassive(SKILL_BUFFALOFALL, STATE_BUFFALOFALL, 1,1.0));
		break;
	}
	CQxuQhydmfR.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Buffalofall(CQDiMaCw)
{
	if(!CQDiMaCw) return;
	if(!CQDiMaCw.isMyControlObject()) return;
	local CQRmnXs6Rw = CQDiMaCw.getSkillSubState();
	switch(CQRmnXs6Rw)
	{
	case 1:	
		if(CQDiMaCw.getVar("buffalofallDamager").get_obj_vector_size() > 0)
		{
			CQDiMaCw.sq_IntVectClear();
			CQDiMaCw.sq_IntVectPush(2);
			CQDiMaCw.sq_AddSetStatePacket(STATE_BUFFALOFALL, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
			CQDiMaCw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 2:	
		CQDiMaCw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQDiMaCw.sq_IntVectClear();
		CQDiMaCw.sq_IntVectPush(CQRmnXs6Rw + 1);
		CQDiMaCw.sq_AddSetStatePacket(STATE_BUFFALOFALL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_Buffalofall(CQiTN9m)
{
	if(!CQiTN9m) return;
	local CQ1lybRE4 = CQiTN9m.getSkillSubState();
	switch(CQ1lybRE4)
	{
	case 1:
		local CQU8dpVknpF = CQiTN9m.getVar("pos").get_vector(0);
		local CQHBAKI3 = CQiTN9m.getVar("pos").get_vector(1);
		local CQjFc7lGTg = sq_GetCurrentAnimation(CQiTN9m).getDelaySum(0, 3);
		local CQEEXc3 = CQiTN9m.sq_GetStateTimer();
		local CQ4weuFg9 = sq_GetUniformVelocity(CQU8dpVknpF, CQHBAKI3, CQEEXc3, CQjFc7lGTg);
		if(CQiTN9m.isMovablePos(CQ4weuFg9, CQiTN9m.getYPos()))
			sq_setCurrentAxisPos(CQiTN9m, 0, CQ4weuFg9);
		break;
	}
}

function onKeyFrameFlag_Buffalofall(CQQxXHtFwfi, CQLde4zu)
{
	if (!CQQxXHtFwfi) return false;
	local CQ7M5z4vcC = sq_GetSkillLevel(CQQxXHtFwfi, SKILL_BUFFALOFALL);
	local CQrHatpBs = CQQxXHtFwfi.getSkillSubState();
	switch(CQLde4zu)
	{
	case 401:
		if(CQrHatpBs == 1)
			sq_CreateDrawOnlyObject(CQQxXHtFwfi, "character/demoniclancer/effect/animation/buffalofall/buffalofall_dashshock01.ani", 2, true);
		break;
	case 402:
		if(CQQxXHtFwfi.isMyControlObject())	sq_SetMyShake(CQQxXHtFwfi, 4, 300);
		break;
	case 403:
	case 404:
	case 405:
		if(CQQxXHtFwfi.isMyControlObject())
		{
			CQQxXHtFwfi.sq_StartWrite();
			CQQxXHtFwfi.sq_WriteDword(SKILL_BUFFALOFALL);
			CQQxXHtFwfi.sq_WriteDword(CQQxXHtFwfi.sq_GetBonusRateWithPassive(SKILL_BUFFALOFALL, STATE_BUFFALOFALL, 0,1.0));
			CQQxXHtFwfi.sq_WriteDword(CQLde4zu);
			CQQxXHtFwfi.sq_SendCreatePassiveObjectPacket(24384, 0, 50, 1, 0);
		}
		break;
	}
	return true;
}

function onProcCon_Buffalofall(CQCakDbAgrJ)
{
	if(!CQCakDbAgrJ) return;
	local CQceJ29W = CQCakDbAgrJ.getSkillSubState();
	if(CQceJ29W != 1) return;
	
	CQCakDbAgrJ.setSkillCommandEnable(SKILL_BUFFALOFALL,true);		
	local CQAcmTZ8ZT = CQCakDbAgrJ.sq_IsEnterSkill(SKILL_BUFFALOFALL);
	if(CQAcmTZ8ZT != -1 && CQCakDbAgrJ.getVar("buffalofallDamager").get_obj_vector_size() > 0)
	{
		CQCakDbAgrJ.sq_IntVectClear();
		CQCakDbAgrJ.sq_IntVectPush(2);
		CQCakDbAgrJ.sq_AddSetStatePacket(STATE_BUFFALOFALL, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
}



function po_setCustomData_Buffalofall(CQdf1ea, CQy1UAUIS)
{
	local CQNJ1NMzljE = sq_GetCustomAttackInfo(CQdf1ea, 68);
	sq_SetCurrentAttackBonusRate(CQNJ1NMzljE, CQy1UAUIS.readDword());
	sq_SetCurrentAttackInfo(CQdf1ea, CQNJ1NMzljE);
	setCurrentAnimationFromCutomIndex(CQdf1ea, 81);
	local CQbsihA5 = CQy1UAUIS.readDword();
	local CQFrRQeKNH = {
		[403] = 35.0,
		[404] = 0.0,
		[405] = -35.0
	};
	CQdf1ea.setCustomRotate(true, sq_ToRadian(CQFrRQeKNH[CQbsihA5]));
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BUFFALOFALL, po_setCustomData_Buffalofall);


function po_onKeyFrameFlag_Buffalofall(CQX5ZCvaO, CQQJgexj)
{
	sq_CreateDrawOnlyObject(CQX5ZCvaO, "passiveobject/changqing_751675335_new/demoniclancer/animation/buffalofall/buffalofalladdspear_groundshock.ani", ENUM_DRAWLAYER_NORMAL, true);
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BUFFALOFALL,po_onKeyFrameFlag_Buffalofall);


function po_onEndCurrentAni_Buffalofall(CQ2hVRS2fNQ)
{
	if(CQ2hVRS2fNQ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ2hVRS2fNQ);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BUFFALOFALL, po_onEndCurrentAni_Buffalofall);
