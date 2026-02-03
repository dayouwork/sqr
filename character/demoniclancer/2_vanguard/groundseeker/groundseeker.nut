
function checkExecutableSkill_GroundSeeker(CQpQePqtd)
{
	if (!CQpQePqtd) return false;
	return false;
	local CQ3w6Bgd = CQpQePqtd.sq_IsUseSkill(SKILL_GROUNDSEEKER);
	
	if (CQ3w6Bgd)
	{
		CQpQePqtd.sq_AddSetStatePacket(STATE_GROUNDSEEKER, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_GroundSeeker(CQqxagDV2Y)
{
	if (!CQqxagDV2Y) return false;
	return true;
}

function onSetState_GroundSeeker(CQKd5qW, CQTMaslxZ, CQsHkC37jxU, CQ6aJfFL)
{
	if(!CQKd5qW) return;
	local CQerUntw65 = sq_GetSkillLevel(CQKd5qW, SKILL_GROUNDSEEKER);
	local CQXY1E8 = sq_GetLevelData(CQKd5qW, SKILL_MIRAGESTREAM, 3, sq_GetSkillLevel(CQKd5qW, SKILL_MIRAGESTREAM))*0.001;
	CQKd5qW.getVar("MirageSub").setBool(0, false);
	
	CQKd5qW.sq_StopMove();
	CQKd5qW.sq_PlaySound("R_DL_SIDESLASH");
	CQKd5qW.sq_SetCurrentAnimation(ANI_9_GROUNDSEEKER_BODY);
	CQKd5qW.sq_SetCurrentAttackInfo(ATK_9_GROUNDSEEKER);
	CQKd5qW.sq_SetCurrentAttackBonusRate(CQKd5qW.sq_GetBonusRateWithPassive(SKILL_GROUNDSEEKER, STATE_GROUNDSEEKER, 0, 1.0 + CQXY1E8));
		
	local CQxRiZZKB = sq_GetCurrentAttackInfo(CQKd5qW);
	if(CQxRiZZKB)
		sq_SetCurrentAttacknUpForce(CQxRiZZKB, sq_GetLevelData(CQKd5qW, SKILL_GROUNDSEEKER, 1, CQerUntw65));
	
	CQKd5qW.getVar("MirageInfo").clear_vector();
	CQKd5qW.getVar("MirageInfo").push_vector(CQKd5qW.sq_GetBonusRateWithPassive(SKILL_GROUNDSEEKER, STATE_GROUNDSEEKER, 0, 1.0 + CQXY1E8));
	CQKd5qW.getVar("MirageInfo").push_vector(sq_GetLevelData(CQKd5qW, SKILL_GROUNDSEEKER, 1, CQerUntw65));
	CQKd5qW.getVar("MirageInfo").push_vector(0);
	
	DemonicLancerSetStaticSpeed(CQKd5qW);
	CQKd5qW.getVar("DemonicLancerDamagers").clear_obj_vector();
}

function onEndCurrentAni_GroundSeeker(CQP2R8EEz3h)
{
	if(!CQP2R8EEz3h) return;
	if(!CQP2R8EEz3h.isMyControlObject()) return;
	CQP2R8EEz3h.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_GroundSeeker(CQ9Kivnm, CQtIfid2fp)
{
	if (!CQ9Kivnm) return false;
	local CQBWSJX = sq_GetSkillLevel(CQ9Kivnm, SKILL_GROUNDSEEKER);
	switch(CQtIfid2fp)
	{
	case 401:
		if(CQ9Kivnm.isMyControlObject())	sq_SetMyShake(CQ9Kivnm, 5, 60);
		return true;
	case 402:
		if(sq_GetSkillLevel(CQ9Kivnm, SKILL_FORMLESSSPEARMAN) > 0 && CQ9Kivnm.isMyControlObject())
		{
			local CQvvY6wiK = (CQ9Kivnm.getVar("MirageInfo").get_vector(0)*CQ9Kivnm.sq_GetLevelData(SKILL_FORMLESSSPEARMAN, 0, sq_GetSkillLevel(CQ9Kivnm, SKILL_FORMLESSSPEARMAN))*0.01).tointeger();
				
			CQ9Kivnm.sq_StartWrite();
			CQ9Kivnm.sq_WriteDword(SKILL_GROUNDSEEKER);
			CQ9Kivnm.sq_WriteDword(0);
			CQ9Kivnm.sq_WriteDword(0);
			CQ9Kivnm.sq_WriteDword(0);
			CQ9Kivnm.sq_WriteDword(CQvvY6wiK);		
			CQ9Kivnm.sq_WriteDword(CQ9Kivnm.getVar("MirageInfo").get_vector(1));		
			CQ9Kivnm.sq_WriteDword(1);			
			CQ9Kivnm.sq_WriteFloat(CQ9Kivnm.getVar("DemonicLancerSpeedRate").getFloat(0)); 	
			CQ9Kivnm.sq_SendCreatePassiveObjectPacket(24384, 0, 50, -1, 0); 
		}
		return true;
	}
	return true;
}

function onProcCon_GroundSeeker(CQDgVxjgbS2)
{
	if(!CQDgVxjgbS2) return;
	
	ForceUse_DemonicLancerMirage(CQDgVxjgbS2);	
}

function onAttack_GroundSeeker(CQR3ryMN, CQiL7GASkY, CQ1OI3e, CQUP7lT9C)
{
	if(!CQR3ryMN) return;
	CQR3ryMN.getVar("DemonicLancerDamagers").push_obj_vector(CQiL7GASkY);
}


function po_setCustomData_GroundSeeker(CQEyIWJC, CQ4UTSiWFI)
{
	local CQQkK1Y = CQ4UTSiWFI.readDword();			
	local CQL6qj7Xa = CQ4UTSiWFI.readDword();		
	local CQlC3wKI1a5 = CQ4UTSiWFI.readDword();			
	
    local CQISpPow = sq_GetCustomAttackInfo(CQEyIWJC, 41);
    sq_SetCurrentAttackBonusRate(CQISpPow, CQ4UTSiWFI.readDword());
	sq_SetCurrentAttacknUpForce(CQISpPow, CQ4UTSiWFI.readDword());
    sq_SetCurrentAttackInfo(CQEyIWJC, CQISpPow);
	CQEyIWJC.getVar().push_vector(CQ4UTSiWFI.readDword());
	
	local CQ7igBR5LU = CQ4UTSiWFI.readFloat();			
	CQEyIWJC.getVar().setFloat(0, CQ7igBR5LU);				
	if(CQEyIWJC.isMyControlObject())
	{
		local CQrmogV = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQrmogV);
		sq_IntVectorPush(CQrmogV, CQlC3wKI1a5);
		CQEyIWJC.addSetStatePacket(10, CQrmogV, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GROUNDSEEKER, po_setCustomData_GroundSeeker);


function po_setState_GroundSeeker(CQCTgqIEA, CQc7FsQj6bL, CQAVbCh2)
{
	local CQdDBdNGVN = CQCTgqIEA.getTopCharacter();
	if(!CQdDBdNGVN) 
	{
		if(CQCTgqIEA.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQCTgqIEA);
		return;
	}
	
    switch(CQc7FsQj6bL)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQCTgqIEA, CQAVbCh2, CQdDBdNGVN, ANI_9_GROUNDSEEKER_BODY + 75);
		
        break;
    case 11:
		if(CQCTgqIEA.getVar().get_vector(0) == 0)
			sq_AddDrawOnlyAniFromParent(CQCTgqIEA, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 0);
		if(CQCTgqIEA.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQCTgqIEA);
        break;
    }
	if(CQCTgqIEA.getVar().get_vector(0) == 1) return;
	for(local CQyotnt = 0; CQyotnt < CQdDBdNGVN.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQyotnt++)
	{
		local CQNq9EzRp = CQdDBdNGVN.getVar("DemonicLancerDamagers").get_obj_vector(CQyotnt);
		CQNq9EzRp = sq_GetCNRDObjectToCollisionObject(CQNq9EzRp);
		if(!CQNq9EzRp) continue;
		sq_AddHitObject(CQCTgqIEA, CQNq9EzRp);
		CQdDBdNGVN.getVar("DemonicLancerDamagers").remove_obj_vector(CQNq9EzRp);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GROUNDSEEKER, po_setState_GroundSeeker);


function po_onEndCurrentAni_GroundSeeker(CQbltL4Nd7s)
{
	if(CQbltL4Nd7s.isMyControlObject())
		CQbltL4Nd7s.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GROUNDSEEKER, po_onEndCurrentAni_GroundSeeker);


function po_onKeyFrameFlag_GroundSeeker(CQF888Gy, CQgNOvyY2I)
{
	switch(CQgNOvyY2I)
	{
	case 401:
		if(CQF888Gy.isMyControlObject())	sq_SetMyShake(CQF888Gy, 5, 60);
		break;
	case 402:
		
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_GROUNDSEEKER,po_onKeyFrameFlag_GroundSeeker);
