
function checkExecutableSkill_SideSlash(CQlUeDlKFX)
{
	if(!CQlUeDlKFX) return false;

	local CQIk613 = CQlUeDlKFX.sq_IsUseSkill(SKILL_SIDESLASH);
	if(CQIk613) {		
		CQlUeDlKFX.sq_AddSetStatePacket(STATE_SIDESLASH , STATE_PRIORITY_USER, false);
		return true;
	}	
	return false;

}

function checkCommandEnable_SideSlash(CQ76skFUw)
{
	if(!CQ76skFUw) return false;

	return true;
}

function onSetState_SideSlash(CQrCTet21L4, CQCDJPzF, CQxFmNLnsp, CQPp2hpRgJA)
{	
	if(!CQrCTet21L4) return;
	CQrCTet21L4.sq_StopMove();
	CQrCTet21L4.sq_PlaySound("R_DL_SIDESLASH");
	CQrCTet21L4.sq_SetCurrentAnimation(ANI_9_SIDESLASH_BODY);
	CQrCTet21L4.sq_SetCurrentAttackInfo(ATK_9_SIDESLASH);
	local CQ9QmqbB = CQrCTet21L4.sq_GetBonusRateWithPassive(SKILL_SIDESLASH, STATE_SIDESLASH, 0, 1.0);
	CQrCTet21L4.sq_SetCurrentAttackBonusRate(CQ9QmqbB);
	
	CQrCTet21L4.getVar("MirageInfo").clear_vector();
	CQrCTet21L4.getVar("MirageInfo").push_vector(CQ9QmqbB);
	
	DemonicLancerSetStaticSpeed(CQrCTet21L4);
	CQrCTet21L4.getVar("DemonicLancerDamagers").clear_obj_vector();
}

function onEndCurrentAni_SideSlash(CQvz2Id)
{
	if(!CQvz2Id || !CQvz2Id.isMyControlObject()) return;
	CQvz2Id.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);	
}

function onProcCon_SideSlash(CQD9iCXYU)
{
	if(!CQD9iCXYU) return;
	
	ForceUse_DemonicLancerMirage(CQD9iCXYU);	
	ForceUse_ImpactSmash(CQD9iCXYU, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}

function onAttack_SideSlash(CQRNRfa9SRM, CQiGDUjP, CQ1EvEMrpV, CQUwVZA)
{
	if(!CQRNRfa9SRM) return;
	CQRNRfa9SRM.getVar("DemonicLancerDamagers").push_obj_vector(CQiGDUjP);
}


function po_setCustomData_SideSlash(CQHxW9eZe, CQjdVvksJXF)
{
	local CQEMWo1Q = CQjdVvksJXF.readDword();			
	local CQ4H8Ki4Ie = CQjdVvksJXF.readDword();		
	local CQQsI6Y = CQjdVvksJXF.readDword();			
	
    local CQLrlc7qy = sq_GetCustomAttackInfo(CQHxW9eZe, 41);
    sq_SetCurrentAttackBonusRate(CQLrlc7qy, CQjdVvksJXF.readDword());
	sq_SetCurrentAttacknUpForce(CQLrlc7qy, 250);
	sq_SetCurrentAttacknBackForce(CQLrlc7qy, 250);
    sq_SetCurrentAttackInfo(CQHxW9eZe, CQLrlc7qy);
	
	local CQlYLyKhXpi = CQjdVvksJXF.readFloat();			
	CQHxW9eZe.getVar().setFloat(0, CQlYLyKhXpi);				
	if(CQHxW9eZe.isMyControlObject())
	{
		local CQIRQGo1 = sq_GetGlobalIntVector();
		sq_IntVectorClear(CQIRQGo1);
		sq_IntVectorPush(CQIRQGo1, CQQsI6Y);
		CQHxW9eZe.addSetStatePacket(10, CQIRQGo1, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SIDESLASH, po_setCustomData_SideSlash);


function po_setState_SideSlash(CQ7244voDh, CQr3qlV, CQCL3WIfQ)
{
	local CQcOpDqDMRn = CQ7244voDh.getTopCharacter();
	if(!CQcOpDqDMRn) 
	{
		if(CQ7244voDh.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQ7244voDh);
		return;
	}
	
    switch(CQr3qlV)
    {
    case 10:
		DemonicLancerPassiveObjectSetAlpha(CQ7244voDh, CQCL3WIfQ, CQcOpDqDMRn, ANI_9_SIDESLASH_BODY + 126);
		
        break;
    case 11:
		sq_AddDrawOnlyAniFromParent(CQ7244voDh, "character/demoniclancer/effect/animation/miragestance/miragedisappeareff.ani", 0 ,0 , 40);
		if(CQ7244voDh.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ7244voDh);
        break;
    }
	for(local CQAth1gy = 0; CQAth1gy < CQcOpDqDMRn.getVar("DemonicLancerDamagers").get_obj_vector_size(); CQAth1gy++)
	{
		local CQdbGkNcsV = CQcOpDqDMRn.getVar("DemonicLancerDamagers").get_obj_vector(CQAth1gy);
		CQdbGkNcsV = sq_GetCNRDObjectToCollisionObject(CQdbGkNcsV);
		if(!CQdbGkNcsV) continue;
		sq_AddHitObject(CQ7244voDh, CQdbGkNcsV);
		CQcOpDqDMRn.getVar("DemonicLancerDamagers").remove_obj_vector(CQdbGkNcsV);
	}
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SIDESLASH, po_setState_SideSlash);


function po_onEndCurrentAni_SideSlash(CQbhbwPVR)
{
	if(CQbhbwPVR.isMyControlObject())
		CQbhbwPVR.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_SIDESLASH, po_onEndCurrentAni_SideSlash);
