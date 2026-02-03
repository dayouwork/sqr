
function checkExecutableSkill_Inhalation(CQjJ6e52dVEeO)
{
	if (!CQjJ6e52dVEeO) return false;
	local CQEssAHpsx = CQjJ6e52dVEeO.sq_IsUseSkill(SKILL_INHALATION);
	
	if (CQEssAHpsx)
	{
		CQjJ6e52dVEeO.sq_IntVectClear();
		CQjJ6e52dVEeO.sq_IntVectPush(0);
		CQjJ6e52dVEeO.sq_AddSetStatePacket(STATE_INHALATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Inhalation(CQShb3OokpO59q)
{
	if (!CQShb3OokpO59q) return false;
	return true;
}

function onSetState_Inhalation(CQxGIDH1kiZWQ, CQLRmQ7FZlZ, CQl2JIKujaqDa, CQIKmVmYS3)
{
	if(!CQxGIDH1kiZWQ) return;
	local CQ7I2RRB7kue = CQxGIDH1kiZWQ.sq_GetVectorData(CQl2JIKujaqDa, 0);
	CQxGIDH1kiZWQ.setSkillSubState(CQ7I2RRB7kue);
	local CQrtiUVAqp9WiJ = sq_GetSkillLevel(CQxGIDH1kiZWQ, SKILL_INHALATION);

	CQxGIDH1kiZWQ.sq_StopMove();
	switch(CQ7I2RRB7kue)
	{
	case 0:
		CQxGIDH1kiZWQ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_INHALATIONCAST);
		
		break;
	case 1:
		CQxGIDH1kiZWQ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_INHALATIONGRAB);
		local CQCbRaIrB1I = CQxGIDH1kiZWQ.sq_GetIntData(SKILL_INHALATION, 2);	
		if(CQxGIDH1kiZWQ.isMyControlObject())
		{
			CQxGIDH1kiZWQ.sq_StartWrite();
			CQxGIDH1kiZWQ.sq_WriteDword(SKILL_INHALATION);
			CQxGIDH1kiZWQ.sq_WriteDword(CQxGIDH1kiZWQ.sq_GetBonusRateWithPassive(SKILL_INHALATION, STATE_INHALATION, 0,1.0));	
			CQxGIDH1kiZWQ.sq_WriteDword(CQCbRaIrB1I);
			CQxGIDH1kiZWQ.sq_WriteDword(CQxGIDH1kiZWQ.sq_GetDelaySum());
			CQxGIDH1kiZWQ.sq_SendCreatePassiveObjectPacket(24381, 0, CQCbRaIrB1I/2, 0, 0);
		}
		break;
	case 2:
		CQxGIDH1kiZWQ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_INHALATIONTHROW);
		if(CQxGIDH1kiZWQ.isMyControlObject())
			sq_SetMyShake(CQxGIDH1kiZWQ, 1, 200);
		local CQchDXq8znTko = getObjectATSwordmanChangQing(CQxGIDH1kiZWQ, 24381, "skill", SKILL_INHALATION, 10);
		if(CQchDXq8znTko)
		{
			sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(CQchDXq8znTko), CQxGIDH1kiZWQ.sq_GetBonusRateWithPassive(SKILL_INHALATION, STATE_INHALATION, 2,1.0));
			if(CQxGIDH1kiZWQ.isMyControlObject())
				CQchDXq8znTko.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		}
		break;
	}
	CQxGIDH1kiZWQ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Inhalation(CQyjv9gXEi)
{
	if(!CQyjv9gXEi) return;
	if(!CQyjv9gXEi.isMyControlObject()) return;
	local CQN5DbDsfNbNq8 = CQyjv9gXEi.getSkillSubState();
	switch(CQN5DbDsfNbNq8)
	{
	case 2:
		CQyjv9gXEi.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQyjv9gXEi.sq_IntVectClear();
		CQyjv9gXEi.sq_IntVectPush(CQN5DbDsfNbNq8 + 1);
		CQyjv9gXEi.sq_AddSetStatePacket(STATE_INHALATION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function ChangQingATSwordmanFun1Inhalation(CQbXYptlrYV, CQFAVKz53ArsQ)
{
	local CQguW74KbV = sq_GetCustomAttackInfo(CQbXYptlrYV, 167);
	sq_SetCurrentAttackBonusRate(CQguW74KbV, CQFAVKz53ArsQ.readDword());
	sq_SetCurrentAttackInfo(CQbXYptlrYV, CQguW74KbV);
	
	local CQoU8cGqPxpn = CQFAVKz53ArsQ.readDword();
	CQbXYptlrYV.setCurrentAnimation(CQbXYptlrYV.getVar().GetAnimationMap("2", "character/swordman/effect/animation/atinhalation/bounds_01bottom.ani"));
	CQbXYptlrYV.getCurrentAnimation().setImageRateFromOriginal(CQoU8cGqPxpn/300.0, CQoU8cGqPxpn/300.0);
	createAttackBox_Inhalation(CQbXYptlrYV, [-CQoU8cGqPxpn/2, -40, -10, CQoU8cGqPxpn, 80, 160]);
	sq_ChangeDrawLayer(CQbXYptlrYV, 2);
	
	CQbXYptlrYV.getVar().push_vector(CQFAVKz53ArsQ.readDword());
	CQbXYptlrYV.getVar().push_vector(CQoU8cGqPxpn);
	
	if(CQbXYptlrYV.isMyControlObject())	
		CQbXYptlrYV.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2Inhalation(CQ2kIuyjkIRkU6, CQm6lH9Ji6A, CQJCL4ZoVlxNk)
{
	switch(CQm6lH9Ji6A)
	{
	case 10:
		break;
	case 11:
		CQ2kIuyjkIRkU6.setCurrentAnimation(null);
		for(local CQkSlzEnQa = 0; CQkSlzEnQa < CQ2kIuyjkIRkU6.getVar("damagers").get_obj_vector_size(); CQkSlzEnQa++)
		{
			local CQaiLtn1F3ms = CQ2kIuyjkIRkU6.getVar("damagers").get_obj_vector(CQkSlzEnQa);
			CQaiLtn1F3ms = sq_GetCNRDObjectToCollisionObject(CQaiLtn1F3ms);
			if(!CQaiLtn1F3ms) continue;
			local CQ5qqDfD9mMtRZ = sq_GetDistanceObject(CQ2kIuyjkIRkU6, CQaiLtn1F3ms, true);
			if(sq_IsHoldable(CQ2kIuyjkIRkU6,CQaiLtn1F3ms))
			{
				local CQwl32Cyapy = CNSquirrelAppendage.sq_AppendAppendage(CQaiLtn1F3ms, CQ2kIuyjkIRkU6, SKILL_INHALATION, false, "character/atswordman/4_vegabond/inhalation/ap_inhalation.nut", true);
				if(CQwl32Cyapy)
				{
					local CQL8pkef118m = !isInFrontObject(CQ2kIuyjkIRkU6, CQaiLtn1F3ms) && CQ5qqDfD9mMtRZ > (CQ2kIuyjkIRkU6.getVar().get_vector(1)/2 - 90) ? 0:90;
					sq_HoldAndDelayDie(CQaiLtn1F3ms, CQ2kIuyjkIRkU6, true, true, true, 150, 150, CQ2kIuyjkIRkU6.getDirection(), CQwl32Cyapy);
					sq_MoveToAppendageForce(CQaiLtn1F3ms, CQ2kIuyjkIRkU6, CQ2kIuyjkIRkU6, -CQ2kIuyjkIRkU6.getVar().get_vector(1)/2 + CQL8pkef118m, 0, 0, 150, true, CQwl32Cyapy,true);
					CQwl32Cyapy.getAppendageInfo().setValidTime(150);
				}
			}
		}
		break;
	}
}


function ChangQingATSwordmanFun7Inhalation(CQlBhekVWbsz8p)
{
	if(sq_GetObjectTime(CQlBhekVWbsz8p) > 5000 && CQlBhekVWbsz8p.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQlBhekVWbsz8p);
	if(CQlBhekVWbsz8p.getState() == 11)
	{
		for(local CQIFGA1PLDj = 0; CQIFGA1PLDj < CQlBhekVWbsz8p.getVar("damagers").get_obj_vector_size(); CQIFGA1PLDj++)
		{
			local CQ7pbNSchNF19 = CQlBhekVWbsz8p.getVar("damagers").get_obj_vector(CQIFGA1PLDj);
			CQ7pbNSchNF19 = sq_GetCNRDObjectToCollisionObject(CQ7pbNSchNF19);
			if(!CQ7pbNSchNF19) continue;
			if(CQ7pbNSchNF19.getZPos() == 0)
			{
				if(CQ7pbNSchNF19.isInDamagableState(CQlBhekVWbsz8p))
				{
					sq_SendHitObjectPacket(CQlBhekVWbsz8p, CQ7pbNSchNF19, 0, 0, 0);
					sq_CreateDrawOnlyObject(CQ7pbNSchNF19, "passiveobject/changqing_751675335_new/atswordman/animation/atinhalation/shockwave.ani", 2, true);
				}
				CQlBhekVWbsz8p.getVar("damagers").set_obj_vector(CQIFGA1PLDj, null);
			}
		}
	}
}


function ChangQingATSwordmanFun6Inhalation(CQrQFhr8AY, CQCwbQTZ6PCP, CQcxNIJemVwu5o, CQydtVilBx3)
{
	if(!CQrQFhr8AY) return 0;
	if(CQrQFhr8AY.getState() != 0) return 0;
	CQrQFhr8AY.getVar("damagers").push_obj_vector(CQCwbQTZ6PCP);
	if(CQCwbQTZ6PCP.isInDamagableState(CQrQFhr8AY))
	sq_AddDrawOnlyAniFromParent(CQCwbQTZ6PCP, "character/swordman/effect/animation/atinhalation/mon_00.ani", 0, 0, CQCwbQTZ6PCP.getCurrentAnimation() ? sq_GetObjectHeight(CQCwbQTZ6PCP)/2:20);
	if(sq_IsHoldable(CQrQFhr8AY, CQCwbQTZ6PCP))
	{
		local CQNM9RvLlI = CNSquirrelAppendage.sq_AppendAppendage(CQCwbQTZ6PCP, CQrQFhr8AY, SKILL_INHALATION, false, "character/atswordman/4_vegabond/inhalation/ap_inhalation.nut", true);
		if(CQNM9RvLlI)
		{
			sq_HoldAndDelayDie(CQCwbQTZ6PCP, CQrQFhr8AY, true, true, true, 0, 0, CQrQFhr8AY.getDirection(), CQNM9RvLlI);
			sq_MoveToAppendageForce(CQCwbQTZ6PCP, CQrQFhr8AY, CQCwbQTZ6PCP, 0, 0, 80, CQrQFhr8AY.getVar().get_vector(0), true, CQNM9RvLlI,true);
			CQNM9RvLlI.getAppendageInfo().setValidTime(CQrQFhr8AY.getVar().get_vector(0));
		}
	}
    return 0;
}
