
function checkExecutableSkill_EffortSphere(CQnAiSI8sS)
{
	if (!CQnAiSI8sS) return false;
	local CQpuRMQZ2 = CQnAiSI8sS.sq_IsUseSkill(SKILL_EFFORTSPHERE);
	
	if (CQpuRMQZ2)
	{
		CQnAiSI8sS.sq_IntVectClear();
		CQnAiSI8sS.sq_IntVectPush(0);
		CQnAiSI8sS.sq_AddSetStatePacket(STATE_EFFORTSPHERE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_EffortSphere(CQ3Uijhsvrj)
{
	if (!CQ3Uijhsvrj) return false;
	return true;
}

function onSetState_EffortSphere(CQqTfQFl, CQK7SOt4j7, CQTVYBzaSwCH, CQsDVR4q6)
{
	if(!CQqTfQFl) return;
	local CQ6ormGhmk3 = CQqTfQFl.sq_GetVectorData(CQTVYBzaSwCH, 0);
	CQqTfQFl.setSkillSubState(CQ6ormGhmk3);
	local CQeq7syH = sq_GetSkillLevel(CQqTfQFl, SKILL_EFFORTSPHERE);

	switch(CQ6ormGhmk3)
	{
	case 0:
		CQqTfQFl.sq_StopMove();
		CQqTfQFl.sq_SetCurrentAnimation(ANI_6_EFFORTSPHERE_READY_BODY);
		
		local CQXlIX9ozH = CQqTfQFl.getVar("RosaryPassive").get_obj_vector(0);
		CQXlIX9ozH = sq_GetCNRDObjectToCollisionObject(CQXlIX9ozH);
		if(CQXlIX9ozH)
			CQXlIX9ozH.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		CQqTfQFl.sq_SetCurrentAnimation(ANI_6_EFFORTSPHERE_SHOOT_BODY);
		
		if(CQqTfQFl.isMyControlObject())
		{
			local CQx87dZbEgP7 = CQqTfQFl.sq_GetBonusRateWithPassive(SKILL_EFFORTSPHERE, STATE_EFFORTSPHERE, 0,1.0);
			local CQPBInaMf = CQqTfQFl.sq_GetBonusRateWithPassive(SKILL_EFFORTSPHERE, STATE_EFFORTSPHERE, 1,1.0);
			local CQ9FTpUDrFK = CQqTfQFl.sq_GetIntData(SKILL_EFFORTSPHERE, 1);						
			local CQtpKLfy = CQqTfQFl.sq_GetIntData(SKILL_EFFORTSPHERE, 2);						
			
			CQqTfQFl.sq_StartWrite();
			CQqTfQFl.sq_WriteDword(SKILL_EFFORTSPHERE);
			CQqTfQFl.sq_WriteDword(CQx87dZbEgP7);
			CQqTfQFl.sq_WriteDword(CQPBInaMf);
			CQqTfQFl.sq_WriteDword(CQ9FTpUDrFK);
			CQqTfQFl.sq_WriteDword(CQtpKLfy);
			CQqTfQFl.sq_WriteDword(CQqTfQFl.sq_GetIntData(SKILL_EFFORTSPHERE, 3));	
			CQqTfQFl.sq_SendCreatePassiveObjectPacket(24382, 0, 90, 0, 60);
		}
		break;
	case 2:
		CQqTfQFl.sq_SetCurrentAnimation(13);
		break;
	}
	CQqTfQFl.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_EffortSphere(CQBQq7Cdbt)
{
	if(!CQBQq7Cdbt) return;
	if(!CQBQq7Cdbt.isMyControlObject()) return;
	local CQvz3YeVPVWu = CQBQq7Cdbt.getSkillSubState();
	switch(CQvz3YeVPVWu)
	{
	case 1:
		CQBQq7Cdbt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQBQq7Cdbt.sq_IntVectClear();
		CQBQq7Cdbt.sq_IntVectPush(CQvz3YeVPVWu + 1);
		CQBQq7Cdbt.sq_AddSetStatePacket(STATE_EFFORTSPHERE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_setCustomData_EffortSphere(CQD9pikPk, CQRfgH1xira)
{
    CQD9pikPk.getVar().push_vector(CQRfgH1xira.readDword());	
    CQD9pikPk.getVar().push_vector(CQRfgH1xira.readDword());	
    CQD9pikPk.getVar().push_vector(CQRfgH1xira.readDword());	
    CQD9pikPk.getVar().push_vector(CQRfgH1xira.readDword());	
    CQD9pikPk.getVar().push_vector(CQRfgH1xira.readDword());	
	
    if(CQD9pikPk.isMyControlObject())
        CQD9pikPk.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_EFFORTSPHERE, po_setCustomData_EffortSphere);


function po_setState_EffortSphere(CQu1o5S7, CQMJgxrOq, CQhsFtTwFwc)
{
    switch(CQMJgxrOq)
    {
    case 10:
    	local CQprbFKT9K = CQu1o5S7.getVar().get_vector(4);
        setCurrentAnimationFromCutomIndex(CQu1o5S7, 99);
		local CQ3YB2oLajQu = sq_GetDistancePos(CQu1o5S7.getXPos(), CQu1o5S7.getDirection(), CQprbFKT9K);
print(CQprbFKT9K)		
		CQu1o5S7.getVar("pos").setInt(0, CQu1o5S7.getXPos());	
		CQu1o5S7.getVar("pos").setInt(1, CQ3YB2oLajQu);			
		CQu1o5S7.getVar("time").setInt(0, 0);
		sq_CreateParticle("passiveobject/changqing_751675335_new/atpriest/particle/ateffortsphereeffect.ptl",CQu1o5S7,0,0,0,true,100,500,100);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQu1o5S7, 99);
		CQu1o5S7.getVar("pos").setInt(0, CQu1o5S7.getXPos());	
		CQu1o5S7.getVar("pos").setInt(1, CQu1o5S7.getYPos());	
		CQu1o5S7.getVar("pos").setInt(2, CQu1o5S7.getZPos());	
		CQu1o5S7.getVar("time").setInt(0, sq_GetObjectTime(CQu1o5S7));
        break;
    }
    local CQqRtTva1 = sq_GetCustomAttackInfo(CQu1o5S7, 68 + CQMJgxrOq - 10);
    sq_SetCurrentAttackBonusRate(CQqRtTva1, CQu1o5S7.getVar().get_vector(CQMJgxrOq - 10));
    sq_SetCurrentAttackInfo(CQu1o5S7, CQqRtTva1);
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_EFFORTSPHERE, po_setState_EffortSphere);


function po_onTimeEvent_EffortSphere(CQK29r8mWHu, CQTKPAL3, CQsI8MpHhu)
{
    switch(CQTKPAL3)
    {
    case 0:
        
            
		
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_EFFORTSPHERE, po_onTimeEvent_EffortSphere);


function po_onAttack_EffortSphere(CQ6WOjgiAFTL, CQevzQBg6, CQXgZOOMUtb, CQx3wBwS)
{
	if(!CQevzQBg6 || CQx3wBwS) return 0;
	onAttack_TalismanChange(CQ6WOjgiAFTL, CQevzQBg6, CQXgZOOMUtb, CQx3wBwS);
	local CQPZ4Rjvl9 = sq_GetCenterXPos(CQXgZOOMUtb) - CQevzQBg6.getXPos();
	local CQ9PEmMdpr5c = sq_GetCenterZPos(CQXgZOOMUtb) - CQevzQBg6.getZPos();
	local CQtyjayAd = "character/priest/effect/animation/ateffortsphere/effortsphere_explosion.ani";
	sq_AddDrawOnlyAniFromParent(CQevzQBg6, CQtyjayAd, CQPZ4Rjvl9, 1, CQ9PEmMdpr5c);
	
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_EFFORTSPHERE, po_onAttack_EffortSphere);


