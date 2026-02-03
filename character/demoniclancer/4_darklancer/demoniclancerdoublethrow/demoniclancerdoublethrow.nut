
function checkExecutableSkill_DemoniclancerDoubleThrow(CQvze5KavQC)
{
	if (!CQvze5KavQC) return false;
	local CQD96zmq = CQvze5KavQC.sq_IsUseSkill(SKILL_DEMONICLANCERDOUBLETHROW);
	
	if (CQD96zmq)
	{
		CQvze5KavQC.sq_IntVectClear();
		CQvze5KavQC.sq_IntVectPush(CQvze5KavQC.getState() == 6 ? 20:0);
		CQvze5KavQC.sq_AddSetStatePacket(STATE_DEMONICLANCERDOUBLETHROW, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DemoniclancerDoubleThrow(CQRNstR44h)
{
	if (!CQRNstR44h) return false;
	return true;
}

function onSetState_DemoniclancerDoubleThrow(CQiGTFV, CQ1Ha2OmC, CQUakTQhTRP, CQHeJeh1)
{
	if(!CQiGTFV) return;
	local CQjcmAFi9S = CQiGTFV.sq_GetVectorData(CQUakTQhTRP, 0);
	CQiGTFV.setSkillSubState(CQjcmAFi9S);
	local CQEf2Mt = sq_GetSkillLevel(CQiGTFV, SKILL_DEMONICLANCERDOUBLETHROW);

	CQiGTFV.sq_StopMove();
	switch(CQjcmAFi9S)
	{
	case 0:
		CQiGTFV.sq_PlaySound("R_DL_DOUBLE_THROW_01");
		
		CQiGTFV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERDOUBLETHROW][0]);
		break;
	case 1:
		CQiGTFV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERDOUBLETHROW][1]);
		break;
	case 10:
		CQiGTFV.sq_ZStop();
		CQiGTFV.sq_PlaySound("R_DL_DOUBLE_THROW_02");
		CQiGTFV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERDOUBLETHROW][2]);	
		
		CQiGTFV.getVar("pos").clear_vector();
		CQiGTFV.getVar("pos").push_vector(CQiGTFV.getXPos());
		CQiGTFV.getVar("pos").push_vector(sq_GetDistancePos(CQiGTFV.getXPos(), CQiGTFV.getDirection(), CQiGTFV.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQiGTFV.getDirection()) ? -280:-200));
		break;
	case 11:
		CQiGTFV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERDOUBLETHROW][3]);
		break;
	case 20:
		CQiGTFV.sq_PlaySound("R_DL_DOUBLE_THROW_02");
		CQiGTFV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERDOUBLETHROW][4]);
		break;
	case 21:
		CQiGTFV.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERDOUBLETHROW][5]);
		break;
	}
	CQiGTFV.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DemoniclancerDoubleThrow(CQ42ihzf1)
{
	if(!CQ42ihzf1) return;
	if(!CQ42ihzf1.isMyControlObject()) return;
	local CQQKRQ4ScXW = CQ42ihzf1.getSkillSubState();
	switch(CQQKRQ4ScXW)
	{
	case 21:
		CQ42ihzf1.sq_IntVectClear();
		CQ42ihzf1.sq_IntVectPush(1);
		CQ42ihzf1.sq_IntVectPush(0);
		CQ42ihzf1.sq_IntVectPush(0);
		CQ42ihzf1.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 1:
	case 11:
		CQ42ihzf1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ42ihzf1.sq_IntVectClear();
		CQ42ihzf1.sq_IntVectPush(CQQKRQ4ScXW + 1);
		CQ42ihzf1.sq_AddSetStatePacket(STATE_DEMONICLANCERDOUBLETHROW, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DemoniclancerDoubleThrow(CQIIDOGt)
{
	if(!CQIIDOGt) return;
	local CQ7WRVy = CQIIDOGt.getSkillSubState();
	switch(CQ7WRVy)
	{
	case 10:
		local CQrvDR9Ct = sq_GetCurrentFrameIndex(CQIIDOGt);
		local CQCgYmXO55D = CQIIDOGt.getVar("pos").get_vector(0);
		local CQc3Vaae = CQIIDOGt.getVar("pos").get_vector(1);
		local CQALWXU7SJ = sq_GetCurrentAnimation(CQIIDOGt);
		local CQdO89f = CQALWXU7SJ.getDelaySum(false);
		local CQytIbCap = CQIIDOGt.sq_GetStateTimer();
		
		local CQNblpeTdGu = sq_GetUniformVelocity(CQCgYmXO55D, CQc3Vaae, CQytIbCap, CQdO89f);
		if(CQIIDOGt.isMovablePos(CQNblpeTdGu, CQIIDOGt.getYPos()))
			sq_setCurrentAxisPos(CQIIDOGt, 0, CQNblpeTdGu);
		local CQbhIKk3 = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQytIbCap, CQALWXU7SJ.getDelaySum(0, 2)))).tointeger();
		if(CQrvDR9Ct > 2)
			CQbhIKk3 = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQytIbCap - CQALWXU7SJ.getDelaySum(0, 2), CQALWXU7SJ.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQIIDOGt, 2, CQbhIKk3);
		
		break;
	}
}

function onKeyFrameFlag_DemoniclancerDoubleThrow(CQF4l71EJy, CQg5LYS)
{
	if (!CQF4l71EJy) return false;
	local CQoCquWgI = sq_GetSkillLevel(CQF4l71EJy, SKILL_DEMONICLANCERDOUBLETHROW);
	local CQ2S3HlG3Wn = CQF4l71EJy.getSkillSubState();
	switch(CQg5LYS)
	{
	case 401:	
		sq_AddDrawOnlyAniFromParent(CQF4l71EJy, "character/demoniclancer/effect/animation/doublethrow/doublethrowattack1shot_02.ani", 0 ,0 ,0);
		if(CQF4l71EJy.isMyControlObject())
		{
			local CQUip43 = CQF4l71EJy.sq_GetIntData(SKILL_DEMONICLANCERDOUBLETHROW, 1);		
			CQF4l71EJy.sq_StartWrite();
			CQF4l71EJy.sq_WriteDword(SKILL_DEMONICLANCERDOUBLETHROW);
			CQF4l71EJy.sq_WriteDword(0);
			CQF4l71EJy.sq_WriteDword(CQF4l71EJy.sq_GetBonusRateWithPassive(SKILL_DEMONICLANCERDOUBLETHROW, STATE_DEMONICLANCERDOUBLETHROW, 0,1.0));
			CQF4l71EJy.sq_WriteDword(CQUip43);
			CQF4l71EJy.sq_WriteFloat(CQ2S3HlG3Wn > 19 ? -45.0:-10.0);		
			CQF4l71EJy.sq_SendCreatePassiveObjectPacket(24384, 0, 120, 0, 50);
		}
		break;
	case 402:	
		sq_AddDrawOnlyAniFromParent(CQF4l71EJy, "character/demoniclancer/effect/animation/doublethrow/doublethrowattack2shot_02.ani", 0 ,0 ,0);
		if(CQF4l71EJy.isMyControlObject())
		{
			local CQUip43 = CQF4l71EJy.sq_GetIntData(SKILL_DEMONICLANCERDOUBLETHROW, 1);		
			CQF4l71EJy.sq_StartWrite();
			CQF4l71EJy.sq_WriteDword(SKILL_DEMONICLANCERDOUBLETHROW);
			CQF4l71EJy.sq_WriteDword(0);
			CQF4l71EJy.sq_WriteDword(CQF4l71EJy.sq_GetBonusRateWithPassive(SKILL_DEMONICLANCERDOUBLETHROW, STATE_DEMONICLANCERDOUBLETHROW, 0,1.0));
			CQF4l71EJy.sq_WriteDword(CQUip43);
			CQF4l71EJy.sq_WriteFloat(-10.0);		
			CQF4l71EJy.sq_SendCreatePassiveObjectPacket(24384, 0, 120, 0, 50);
		}
		break;
	case 403:	
		sq_AddDrawOnlyAniFromParent(CQF4l71EJy, "character/demoniclancer/effect/animation/doublethrow/doublethrowattack3shot_00.ani", 0 ,0 ,0);
		if(CQF4l71EJy.isMyControlObject())
		{
			local CQUip43 = CQF4l71EJy.sq_GetIntData(SKILL_DEMONICLANCERDOUBLETHROW, 1);		
			CQF4l71EJy.sq_StartWrite();
			CQF4l71EJy.sq_WriteDword(SKILL_DEMONICLANCERDOUBLETHROW);
			CQF4l71EJy.sq_WriteDword(1);
			CQF4l71EJy.sq_WriteDword(CQF4l71EJy.sq_GetBonusRateWithPassive(SKILL_DEMONICLANCERDOUBLETHROW, STATE_DEMONICLANCERDOUBLETHROW, 0,1.0));
			CQF4l71EJy.sq_WriteDword(CQUip43);
			CQF4l71EJy.sq_WriteFloat(CQ2S3HlG3Wn > 19 ? -45.0:-16.0);		
			CQF4l71EJy.sq_SendCreatePassiveObjectPacket(24384, 0, 120, 0, 50);
		}
		break;
	}
	return true;
}


function po_setCustomData_DemoniclancerDoubleThrow(CQE7gD8S, CQ4VF2Lt8k)
{
	local CQQDbTp = CQE7gD8S.getTopCharacter();
	CQQDbTp = sq_GetCNRDObjectToCharacter(CQQDbTp);
	if(!CQQDbTp) 
	{
		if(CQE7gD8S.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQE7gD8S);
		return;
	}
	
	local CQIoNebCMJx = CQ4VF2Lt8k.readDword();			
	local CQ7qtABO = CQ4VF2Lt8k.readDword();			
	local CQrl9MPzJi = sq_GetCustomAttackInfo(CQE7gD8S, 102);
	sq_SetCurrentAttackBonusRate(CQrl9MPzJi, CQ7qtABO);
	CQrl9MPzJi = sq_GetCustomAttackInfo(CQE7gD8S, 103);
	sq_SetCurrentAttackBonusRate(CQrl9MPzJi, CQ7qtABO);
		
	local CQC8Phw = sq_GetIntData(CQQDbTp, SKILL_ENCROACH, 0)*0.001;			
	CQE7gD8S.getVar("encroach12").setInt(0, (CQ7qtABO*CQC8Phw).tointeger());		
	CQE7gD8S.getVar("encroach13").setInt(0, (CQ7qtABO*CQC8Phw).tointeger());		
	
	CQE7gD8S.getVar().push_vector(CQ4VF2Lt8k.readDword());	
	CQE7gD8S.getVar().push_vector(CQIoNebCMJx);	
	local CQcB9QjIW = CQ4VF2Lt8k.readFloat();
		
	CQE7gD8S.setCustomRotate(true, sq_ToRadian(40.0 + CQcB9QjIW));
	CQE7gD8S.getVar().setFloat(0, CQcB9QjIW);
	if(CQE7gD8S.isMyControlObject())	
		CQE7gD8S.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICLANCERDOUBLETHROW, po_setCustomData_DemoniclancerDoubleThrow);


function po_setState_DemoniclancerDoubleThrow(CQAFPIMQ4y8, CQdEzVAk, CQywZRxKC9)
{
	local CQNxwU5 = CQAFPIMQ4y8.getTopCharacter();
	CQNxwU5 = sq_GetCNRDObjectToCharacter(CQNxwU5);
	if(!CQNxwU5) 
	{
		if(CQAFPIMQ4y8.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQAFPIMQ4y8);
		return;
	}
	local CQbc5aHUo = CQAFPIMQ4y8.getVar().getFloat(0);
	local CQFfaXu297C = {
		[-16.0] = [ANI_9_DARKLANCERWEAPON_BODY, ANI_9_DARKLANCERWEAPON_BODY1],
		[-45.0] = [ANI_9_DARKLANCERWEAPON45_BODY2, ANI_9_DARKLANCERWEAPON45_BODY1],
		[0.0] = [ANI_9_DARKLANCERWEAPONSTRIGHT_BODY, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY],
		[-10.0] = [ANI_9_DARKLANCERWEAPON45_BODY3, ANI_9_DARKLANCERWEAPON45_BODY3]
	};
    switch(CQdEzVAk)
    {
    case 10:
		sq_SetCurrentAttackInfoFromCustomIndex(CQAFPIMQ4y8, 101);
		local CQg1j9cG = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQFfaXu297C.rawin(CQbc5aHUo))
			CQg1j9cG = CQFfaXu297C[CQbc5aHUo][0];
		local CQoJEb7uHL = sq_GetCustomAni(CQNxwU5, CQg1j9cG);
		sq_Rewind(CQoJEb7uHL);
		sq_ClearAttackBox(CQoJEb7uHL);		
		sq_AddAttackBox(CQoJEb7uHL, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQoJEb7uHL, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQoJEb7uHL, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQoJEb7uHL, -210, -24, 117, 105, 48, 52);
		CQAFPIMQ4y8.setCurrentAnimation(CQoJEb7uHL);
		CQAFPIMQ4y8.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQAFPIMQ4y8.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQAFPIMQ4y8, 0, 2000);
		
		local CQ2sjos = sq_AddDrawOnlyAniFromParent(CQAFPIMQ4y8, "character/demoniclancer/effect/animation/doublethrow/doublethrowexplosionatail_00.ani", 0 ,0 ,0);
		sq_moveWithParent(CQAFPIMQ4y8, CQ2sjos);
		CQ2sjos.setCustomRotate(true, sq_ToRadian(CQAFPIMQ4y8.getVar().getFloat(0)));
		CQAFPIMQ4y8.getVar("pool").push_obj_vector(CQ2sjos);
        break;
    case 11:
		CQAFPIMQ4y8.sq_RemoveMoveParticle();
		CQAFPIMQ4y8.getVar("time").push_vector(sq_GetObjectTime(CQAFPIMQ4y8));
		
		local CQg1j9cG = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQFfaXu297C.rawin(CQbc5aHUo))
			CQg1j9cG = CQFfaXu297C[CQbc5aHUo][1];
		local CQoJEb7uHL = sq_GetCustomAni(CQNxwU5, CQg1j9cG);
		sq_Rewind(CQoJEb7uHL);
		CQAFPIMQ4y8.setCurrentAnimation(CQoJEb7uHL);
		
		sq_CreateDrawOnlyObject(CQAFPIMQ4y8, "character/demoniclancer/effect/animation/doublethrow/doublethrowexplosiona_02.ani", 1, true);
		sq_CreateDrawOnlyObject(CQAFPIMQ4y8, "character/demoniclancer/effect/animation/doublethrow/doublethrowexplosionashock_00.ani", 2, true);
		sq_CreateDrawOnlyObject(CQAFPIMQ4y8, "character/demoniclancer/effect/animation/spearmanship/spearmanshipbasicattackgroundcrack02_01.ani", 2, true);
        break;
    case 12:	
		sq_SetCurrentAttackInfoFromCustomIndex(CQAFPIMQ4y8, 102);
		CQAFPIMQ4y8.sq_RemoveMoveParticle();
        local CQoJEb7uHL = CQAFPIMQ4y8.getCustomAnimation(148);
        local CQa2uuI9Zi = CQAFPIMQ4y8.getVar().get_vector(0) / 100.0;
        CQoJEb7uHL.setImageRateFromOriginal(CQa2uuI9Zi, CQa2uuI9Zi);
        CQoJEb7uHL.setAutoLayerWorkAnimationAddSizeRate(CQa2uuI9Zi);
        sq_SetAttackBoundingBoxSizeRate(CQoJEb7uHL, CQa2uuI9Zi, CQa2uuI9Zi, CQa2uuI9Zi);
        CQAFPIMQ4y8.setCurrentAnimation(CQoJEb7uHL);

        break;
    case 13:	
		sq_SetCurrentAttackInfoFromCustomIndex(CQAFPIMQ4y8, 103);
		CQAFPIMQ4y8.sq_RemoveMoveParticle();
        local CQoJEb7uHL = CQAFPIMQ4y8.getCustomAnimation(149);
        local CQa2uuI9Zi = CQAFPIMQ4y8.getVar().get_vector(0) / 100.0;
        CQoJEb7uHL.setImageRateFromOriginal(CQa2uuI9Zi, CQa2uuI9Zi);
        CQoJEb7uHL.setAutoLayerWorkAnimationAddSizeRate(CQa2uuI9Zi);
        sq_SetAttackBoundingBoxSizeRate(CQoJEb7uHL, CQa2uuI9Zi, CQa2uuI9Zi, CQa2uuI9Zi);
        CQAFPIMQ4y8.setCurrentAnimation(CQoJEb7uHL);
		
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICLANCERDOUBLETHROW, po_setState_DemoniclancerDoubleThrow);


function po_onEndCurrentAni_DemoniclancerDoubleThrow(CQOWdzDz)
{
    local CQ8bAtWXpV = CQOWdzDz.getState();
    switch(CQ8bAtWXpV)
    {
    case 12:
    case 13:
        if(CQOWdzDz.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQOWdzDz);
        break;
    default:
        if(CQOWdzDz.isMyControlObject())
            CQOWdzDz.addSetStatePacket(CQ8bAtWXpV + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICLANCERDOUBLETHROW, po_onEndCurrentAni_DemoniclancerDoubleThrow);


function po_procAppend_DemoniclancerDoubleThrow(CQWhcDz)
{
    local CQV4C24Qx = CQWhcDz.getState();
    switch(CQV4C24Qx)
    {
    case 10:
        if(CQWhcDz.isMyControlObject() && CQWhcDz.getZPos() == 0)
			CQWhcDz.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
		local CQYZrkG5JXF = sq_GetObjectTime(CQWhcDz) - CQWhcDz.getVar("time").get_vector(0);
		if(CQYZrkG5JXF > 700 && CQWhcDz.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQWhcDz);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICLANCERDOUBLETHROW, po_procAppend_DemoniclancerDoubleThrow);


function po_onAttack_DemoniclancerDoubleThrow(CQSP6ebJ, CQfysA9prw, CQuuTNZ, CQMUshE1b)
{
	local CQnkTQnFXqi = CQSP6ebJ.getState();
	onAttack_AddEncroach_2(CQSP6ebJ, CQfysA9prw, CQuuTNZ, CQMUshE1b, CQSP6ebJ.getVar("encroach" + CQnkTQnFXqi.tostring()).getInt(0));	
    switch(CQnkTQnFXqi)
    {
    case 10:
		if(CQSP6ebJ.isMyControlObject())
		{
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQfysA9prw, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
				CQSP6ebJ.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
			else
				CQSP6ebJ.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DEMONICLANCERDOUBLETHROW, po_onAttack_DemoniclancerDoubleThrow);
