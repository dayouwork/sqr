
function checkExecutableSkill_BurstSlash(CQPp9iBtJ)
{
	if (!CQPp9iBtJ) return false;
	local CQ9QOJO9RXm = CQPp9iBtJ.sq_IsUseSkill(SKILL_BURSTSLASH);
	
	if (CQ9QOJO9RXm)
	{
		CQPp9iBtJ.sq_IntVectClear();
		CQPp9iBtJ.sq_IntVectPush(0);
		CQPp9iBtJ.sq_AddSetStatePacket(STATE_BURSTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BurstSlash(CQtzz6QC)
{
	if (!CQtzz6QC) return false;
	return true;
}

function onSetState_BurstSlash(CQD9Ox3O3e, CQRNzyFzb, CQiGZGt6Xks, CQ1EQ3zL)
{
	if(!CQD9Ox3O3e) return;
	local CQUw4Q4wiJ = CQD9Ox3O3e.sq_GetVectorData(CQiGZGt6Xks, 0);
	CQD9Ox3O3e.setSkillSubState(CQUw4Q4wiJ);
	local CQHxEOH = sq_GetSkillLevel(CQD9Ox3O3e, SKILL_BURSTSLASH);
	
	CQD9Ox3O3e.sq_StopMove();
	switch(CQUw4Q4wiJ)
	{
	case 0:
		CQD9Ox3O3e.sq_PlaySound("R_DL_BURSTSLASH");
		
		CQD9Ox3O3e.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BURSTSLASH][0]);
		CQD9Ox3O3e.getVar("BurstSlash").clear_vector();
		CQD9Ox3O3e.getVar("BurstSlash").push_vector(CQD9Ox3O3e.getXPos());
		CQD9Ox3O3e.getVar("BurstSlash").push_vector(sq_GetDistancePos(CQD9Ox3O3e.getXPos(), CQD9Ox3O3e.getDirection(), 120));
		break;
	case 1:
		CQD9Ox3O3e.sq_ZStop();
		CQD9Ox3O3e.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BURSTSLASH][1]);
		CQD9Ox3O3e.sq_SetCurrentAttackInfo(ATK_9_BURSTSLASH);
		CQD9Ox3O3e.sq_SetCurrentAttackBonusRate(CQD9Ox3O3e.sq_GetBonusRateWithPassive(SKILL_BURSTSLASH, STATE_BURSTSLASH, 0,1.0));
		
		break;
	}
	CQD9Ox3O3e.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_BurstSlash(CQjdjVn3Q)
{
	if(!CQjdjVn3Q) return;
	if(!CQjdjVn3Q.isMyControlObject()) return;
	local CQEfHRdEMFw = CQjdjVn3Q.getSkillSubState();
	switch(CQEfHRdEMFw)
	{
	case 1:
		CQjdjVn3Q.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQjdjVn3Q.sq_IntVectClear();
		CQjdjVn3Q.sq_IntVectPush(CQEfHRdEMFw + 1);
		CQjdjVn3Q.sq_AddSetStatePacket(STATE_BURSTSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_BurstSlash(CQ42hUXU)
{
	if(!CQ42hUXU) return;
	local CQqKGaa2sy = CQ42hUXU.getSkillSubState();
	switch(CQqKGaa2sy)
	{
	case 0:
		local CQKInXUGRSf = sq_GetCurrentAnimation(CQ42hUXU);
		local CQTWM9fu = CQ42hUXU.sq_GetCurrentFrameIndex(CQKInXUGRSf);
		if(CQTWM9fu < 6)
		{
			local CQsvybARLW = CQKInXUGRSf.getDelaySum(0, 5);
			local CQ6gdpe = CQ42hUXU.sq_GetStateTimer();
			local CQe3AKkAA = sq_GetAccel(0, 120, CQ6gdpe, CQsvybARLW, true);
			sq_setCurrentAxisPos(CQ42hUXU, 2, CQe3AKkAA);
			if(CQ42hUXU.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQ42hUXU.getDirection()))
				CQ42hUXU.getVar("BurstSlash").set_vector(1, CQ42hUXU.getXPos());
		}
		else
		{
			local CQXLc72YTeN = CQ42hUXU.getVar("BurstSlash").get_vector(0);
			local CQxOAcD9 = CQ42hUXU.getVar("BurstSlash").get_vector(1);
			local CQsvybARLW = CQKInXUGRSf.getDelaySum(6, 6);
			local CQ6gdpe = CQ42hUXU.sq_GetStateTimer() - CQKInXUGRSf.getDelaySum(0, 5);
			
			local CQthe4KzH = sq_GetAccel(CQXLc72YTeN, CQxOAcD9, CQ6gdpe, CQsvybARLW, false);
			if(CQ42hUXU.isMovablePos(CQthe4KzH, CQ42hUXU.getYPos()))
				sq_setCurrentAxisPos(CQ42hUXU, 0, CQthe4KzH);
			local CQe3AKkAA = sq_GetAccel(120, 0, CQ6gdpe, CQsvybARLW, false);
			sq_setCurrentAxisPos(CQ42hUXU, 2, CQe3AKkAA);
		}
		break;
	}
}

function onAttack_BurstSlash(CQRZstvsIi, CQiAkD8, CQ1uJ2L5v, CQUUkTQJZy2)
{
	if(!CQRZstvsIi || CQUUkTQJZy2)	return false;
	if(!CQiAkD8.isObjectType(17)) 	return false;
	local CQHmJehp = CQRZstvsIi.getSkillSubState();
	
	local CQjTmANjS9 = "character/demoniclancer/1_duelist/burstslash/ap_burstslash.nut";
	
	local CQE71NP = CNSquirrelAppendage.sq_AppendAppendage(CQiAkD8, CQRZstvsIi, SKILL_LUNGESTRIKE, false, CQjTmANjS9, true);
	if(!CQE71NP) return true;
	sq_HoldAndDelayDie(CQiAkD8, CQRZstvsIi, true, true, true, 120, 120, ENUM_DIRECTION_NEUTRAL, CQE71NP);
	CQE71NP.getAppendageInfo().setValidTime(500);
	
	return true;
}

function onKeyFrameFlag_BurstSlash(CQ4VihwFq, CQQDRQjnN7H)
{
	if (!CQ4VihwFq) return false;
	local CQLoDIGR = sq_GetSkillLevel(CQ4VihwFq, SKILL_BURSTSLASH);
	switch(CQQDRQjnN7H)
	{
	case 402:
		if(CQ4VihwFq.isMyControlObject())
			sq_flashScreen(CQ4VihwFq,300, 0, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	case 400:
		if(CQ4VihwFq.isMyControlObject())
		{
			sq_flashScreen(CQ4VihwFq,0, 80, 240, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQ4VihwFq, 7, 320);
			
			CQ4VihwFq.sq_StartWrite();
			CQ4VihwFq.sq_WriteDword(SKILL_BURSTSLASH);
			CQ4VihwFq.sq_WriteDword(CQ4VihwFq.sq_GetBonusRateWithPassive(SKILL_BURSTSLASH, STATE_BURSTSLASH, 1,1.0));	
			CQ4VihwFq.sq_WriteDword(CQ4VihwFq.sq_GetIntData(SKILL_BURSTSLASH, 5));	
			CQ4VihwFq.sq_WriteDword(CQ4VihwFq.sq_GetIntData(SKILL_BURSTSLASH, 3));	
			CQ4VihwFq.sq_WriteDword(CQ4VihwFq.sq_GetLevelData(SKILL_BURSTSLASH, 2, CQLoDIGR));	
			CQ4VihwFq.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		}
		return true;
	}
	return true;
}

function onProcCon_BurstSlash(CQlqYVyBaL)
{
	if(!CQlqYVyBaL) return;
	
	ForceUse_ImpactSmash(CQlqYVyBaL, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}



function po_setCustomData_BurstSlash(CQIlSRx, CQ78YU5YW)
{
    local CQrBVaJ83Hp = sq_GetCustomAttackInfo(CQIlSRx, 7);
    sq_SetCurrentAttackBonusRate(CQrBVaJ83Hp, CQ78YU5YW.readDword());
    sq_SetCurrentAttackInfo(CQIlSRx, CQrBVaJ83Hp);
	
	local CQCFWXiP = CQIlSRx.getCustomAnimation(10);
	local CQcE79frPi = CQ78YU5YW.readDword() / 100.0;
	CQCFWXiP.setImageRateFromOriginal(CQcE79frPi, CQcE79frPi);
	CQCFWXiP.setAutoLayerWorkAnimationAddSizeRate(CQcE79frPi);
	sq_SetAttackBoundingBoxSizeRate(CQCFWXiP, CQcE79frPi, CQcE79frPi, CQcE79frPi);
	CQIlSRx.setCurrentAnimation(CQCFWXiP);
	
	local CQAwIbC = CQ78YU5YW.readDword();
	CQIlSRx.getVar().push_vector(CQ78YU5YW.readDword());	
	CQIlSRx.setTimeEvent(0, 1400/CQAwIbC, CQAwIbC, false);
	
	sq_CreateDrawOnlyObject(CQIlSRx, "passiveobject/changqing_751675335_new/demoniclancer/animation/burstslash/burstslash_attack_back.ani", ENUM_DRAWLAYER_NORMAL, true);
	sq_CreateDrawOnlyObject(CQIlSRx, "character/demoniclancer/effect/animation/burstslash/attack/burstslash_attack_floor.ani", 2, true);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BURSTSLASH, po_setCustomData_BurstSlash);


function po_onTimeEvent_BurstSlash(CQdxlosZi, CQydLKmsVym, CQFMl7RlQV)
{
    switch(CQydLKmsVym)
    {
    case 0:
		CQdxlosZi.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BURSTSLASH, po_onTimeEvent_BurstSlash);


function po_onEndCurrentAni_BurstSlash(CQgHKcV)
{
	if(CQgHKcV.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQgHKcV);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BURSTSLASH, po_onEndCurrentAni_BurstSlash);



function po_onAttack_BurstSlash(CQoaqurJd, CQ2s3HTqsXs, CQmrp43h, CQJYhzF1Ww)
{
	if(!CQoaqurJd || CQJYhzF1Ww)	return false;
	if(!CQ2s3HTqsXs.isObjectType(17)) 	return false;
	
	local CQkRFWt = "character/demoniclancer/1_duelist/burstslash/ap_burstslash.nut";
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQ2s3HTqsXs, CQkRFWt)) return 0;
	
	local CQa2gDzbh = CNSquirrelAppendage.sq_AppendAppendage(CQ2s3HTqsXs, CQoaqurJd, SKILL_LUNGESTRIKE, false, CQkRFWt, true);
	if(!CQa2gDzbh) return true;
	sq_HoldAndDelayDie(CQ2s3HTqsXs, CQoaqurJd, true, true, true, 120, 120, ENUM_DIRECTION_NEUTRAL, CQa2gDzbh);
	CQa2gDzbh.getAppendageInfo().setValidTime(CQoaqurJd.getVar().get_vector(0));
	
	return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_BURSTSLASH,po_onAttack_BurstSlash);


