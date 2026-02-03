
function checkExecutableSkill_GroupDance(CQPTCjAXic3qv)
{
	if (!CQPTCjAXic3qv) return false;
	local CQBRaHw4phaq = CQPTCjAXic3qv.sq_IsUseSkill(SKILL_GROUPDANCE);
	
	if (CQBRaHw4phaq)
	{
		CQPTCjAXic3qv.sq_AddSetStatePacket(STATE_GROUPDANCE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_GroupDance(CQj8231q5Tw)
{
	if (!CQj8231q5Tw) return false;
	return true;
}

function onSetState_GroupDance(CQe25VnmCZj, CQ4nppsjbuk, CQQjgKm1PNGtm, CQL5F7RFkY)
{
	if(!CQe25VnmCZj) return;
	local CQl6bYVnitVT = sq_GetSkillLevel(CQe25VnmCZj, SKILL_GROUPDANCE);

	CQe25VnmCZj.sq_StopMove();
	CQe25VnmCZj.sq_PlaySound("DANCE_APPEAR");
	CQe25VnmCZj.sq_SetCurrentAnimation(ATSWORDMAN_ANI_GROUPDANCE);
	
	CQe25VnmCZj.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_GroupDance(CQICNurf8Ce8vI)
{
	if(!CQICNurf8Ce8vI) return;
	if(!CQICNurf8Ce8vI.isMyControlObject()) return;
	CQICNurf8Ce8vI.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_GroupDance(CQ7StHTBQx4, CQroB52yGIoJb)
{
	if (!CQ7StHTBQx4) return false;
	local CQCqtzDYcZ = sq_GetSkillLevel(CQ7StHTBQx4, SKILL_GROUPDANCE);
	
	local CQcl9tt8sTAt = CQ7StHTBQx4.getObjectManager();
	if(!CQcl9tt8sTAt) return true;
	CQ7StHTBQx4.getVar("groupDanceDamager").clear_obj_vector();
	for(local CQA8PDzP2azUxe = 0; CQA8PDzP2azUxe < CQcl9tt8sTAt.getCollisionObjectNumber(); ++CQA8PDzP2azUxe)
	{
		local CQdBz2Lrt3K = CQcl9tt8sTAt.getCollisionObject(CQA8PDzP2azUxe);
		local CQyFZTp7LjU8d = sq_GetDistanceObject(CQ7StHTBQx4, CQdBz2Lrt3K, false);
		if(CQdBz2Lrt3K && CQdBz2Lrt3K.isObjectType(OBJECTTYPE_ACTIVE) && CQdBz2Lrt3K.getTeam() != CQ7StHTBQx4.getTeam() && CQyFZTp7LjU8d < CQ7StHTBQx4.sq_GetIntData(SKILL_GROUPDANCE, 0))
			CQ7StHTBQx4.getVar("groupDanceDamager").push_obj_vector(CQdBz2Lrt3K);
	}
	
	
	local CQFpwebZho = generateGroupDancePosions(CQ7StHTBQx4.sq_GetIntData(SKILL_GROUPDANCE, 1), 200);	
	foreach (CQA8PDzP2azUxe,point in CQFpwebZho)
	{
		if(CQ7StHTBQx4.isMyControlObject())
		{
			local CQgQ5A9sA1tJfV = CQ7StHTBQx4.getXPos() + point[0];
			local CQozwMZT6b7 = CQ7StHTBQx4.getYPos() + point[1];
			if(CQ7StHTBQx4.getVar("groupDanceDamager").get_obj_vector_size() > 0)
			{
				local CQ294hE4ouayR = CQ7StHTBQx4.getVar("groupDanceDamager").get_obj_vector(CQA8PDzP2azUxe%CQ7StHTBQx4.getVar("groupDanceDamager").get_obj_vector_size());
				CQ294hE4ouayR = sq_GetCNRDObjectToCollisionObject(CQ294hE4ouayR);
				if(CQ294hE4ouayR)
				{
					CQgQ5A9sA1tJfV = sq_GetDistancePos(CQ294hE4ouayR.getXPos(), CQ7StHTBQx4.getDirection(), -120);
					CQozwMZT6b7 = CQ294hE4ouayR.getYPos();
				}
			}
			CQ7StHTBQx4.sq_StartWrite();
			CQ7StHTBQx4.sq_WriteDword(SKILL_GROUPDANCE);
			CQ7StHTBQx4.sq_WriteDword(CQA8PDzP2azUxe);
			CQ7StHTBQx4.sq_WriteDword(CQ7StHTBQx4.sq_GetBonusRateWithPassive(SKILL_GROUPDANCE, STATE_GROUPDANCE, CQA8PDzP2azUxe,1.0));	
			CQ7StHTBQx4.sq_WriteDword(CQgQ5A9sA1tJfV);																			
			CQ7StHTBQx4.sq_WriteDword(CQozwMZT6b7);																			
			CQ7StHTBQx4.sq_SendCreatePassiveObjectPacket(24381, 0, point[0], point[1], 0);
		}
		sq_AddDrawOnlyAniFromParent(CQ7StHTBQx4, "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/appear_dance_fog.ani", point[0], point[1] + 1, 0);
	}
	return true;
}


function ChangQingATSwordmanFun1GroupDance(CQmNEQnJBN, CQJGjONqzYFq)
{
	local CQkEHVAhHtYx9A = {
		[0] = [154],
		[1] = [155, 156, 157],
		[2] = [158, 159, 160],
		[3] = [161, 162],
		[4] = [163, 164]
	};
	local CQawURe1fCX = CQJGjONqzYFq.readDword()%5;
	local CQ5cMUkorxw2N = CQJGjONqzYFq.readDword();
	local CQwYua1b3I = CQkEHVAhHtYx9A[CQawURe1fCX];
	foreach(id in CQwYua1b3I)
	{
		local CQZRMXSfbZiA = sq_GetCustomAttackInfo(CQmNEQnJBN, id);
		sq_SetCurrentAttackBonusRate(CQZRMXSfbZiA, CQ5cMUkorxw2N);
		sq_SetCurrentAttackInfoFromCustomIndex(CQmNEQnJBN, CQwYua1b3I[0]);
	}

	CQmNEQnJBN.getVar().push_vector(CQ5cMUkorxw2N);					
	CQmNEQnJBN.getVar().push_vector(CQJGjONqzYFq.readDword());	
	CQmNEQnJBN.getVar().push_vector(CQJGjONqzYFq.readDword());	
		
	if(CQmNEQnJBN.isMyControlObject())
		CQmNEQnJBN.addSetStatePacket(10 + 10*CQawURe1fCX, null, STATE_PRIORITY_AUTO, false, "");
	
}


function ChangQingATSwordmanFun2GroupDance(CQz2u9cDZTdiXO, CQOKdb6tjaO, CQ8IApJdu3lxC)
{
	switch(CQOKdb6tjaO)
	{
	case 10:	
	case 20:
	case 30:
	case 40:
	case 50:
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 291);
		break;
	case 11:	
	case 21:
	case 31:
	case 41:
	case 51:
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 292);
		sq_moveWithParent(CQz2u9cDZTdiXO, sq_AddDrawOnlyAniFromParent(CQz2u9cDZTdiXO, "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/dance_move_dodge.ani", 0, 0, 40));
		break;
	case 12:	
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 293);
		if(!CQz2u9cDZTdiXO.isMyControlObject()) break;
		for(local CQWWcKiV7j = 0; CQWWcKiV7j < 3; CQWWcKiV7j++)
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(SKILL_WHIPSWORDBAL);
			sq_BinaryWriteDword(0);
			sq_BinaryWriteDword(CQz2u9cDZTdiXO.getVar().get_vector(0));
			sq_BinaryWriteDword(80);
			sq_SendCreatePassiveObjectPacket(CQz2u9cDZTdiXO, 24381, 0, 130 + CQWWcKiV7j*40, 0, 0, CQz2u9cDZTdiXO.getDirection());
		}
		break;
	case 13:
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 294);
		break;
	case 14:
		CQz2u9cDZTdiXO.setCurrentAnimation(CQz2u9cDZTdiXO.getVar().GetAnimationMap("0", "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/disappear_dance_fog.ani"));
		break;
	case 22:	
	case 23:	
	case 24:	
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 274 + CQOKdb6tjaO);
		sq_SetCurrentAttackInfoFromCustomIndex(CQz2u9cDZTdiXO, 133 + CQOKdb6tjaO);
		break;
	case 25:
		CQz2u9cDZTdiXO.setCurrentAnimation(CQz2u9cDZTdiXO.getVar().GetAnimationMap("0", "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/disappear_dance_fog.ani"));
		break;
	case 32:	
	case 33:	
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 267 + CQOKdb6tjaO);
		sq_SetCurrentAttackInfoFromCustomIndex(CQz2u9cDZTdiXO, 127 + CQOKdb6tjaO);
		break;
	case 34:
		CQz2u9cDZTdiXO.setCurrentAnimation(CQz2u9cDZTdiXO.getVar().GetAnimationMap("0", "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/disappear_dance_fog.ani"));
		break;
	case 42:	
	case 43:	
	case 44:	
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 259 + CQOKdb6tjaO);
		sq_SetCurrentAttackInfoFromCustomIndex(CQz2u9cDZTdiXO, 161);
		break;
	case 45:
		CQz2u9cDZTdiXO.setCurrentAnimation(CQz2u9cDZTdiXO.getVar().GetAnimationMap("0", "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/disappear_dance_fog.ani"));
		break;
	case 52:	
	case 53:	
	case 54:	
		setCurrentAnimationFromCutomIndex(CQz2u9cDZTdiXO, 252 + CQOKdb6tjaO);
		if(CQOKdb6tjaO == 53)
			CQz2u9cDZTdiXO.setTimeEvent(0, 150, 6, false);
		sq_SetCurrentAttackInfoFromCustomIndex(CQz2u9cDZTdiXO, 110 + CQOKdb6tjaO);
		break;
	case 55:
		CQz2u9cDZTdiXO.setCurrentAnimation(CQz2u9cDZTdiXO.getVar().GetAnimationMap("0", "passiveobject/changqing_751675335_new/atswordman/animation/atgroupdance/disappear_dance_fog.ani"));
		break;
	}
}


function ChangQingATSwordmanFun4GroupDance(CQVvC7YOqon2, CQYgrY8xF1BZKe, CQS36uI7xbW)
{
	switch(CQYgrY8xF1BZKe)
	{
	case 0:
		if(CQVvC7YOqon2.isMyControlObject() && CQS36uI7xbW >= 6)
			CQVvC7YOqon2.addSetStatePacket(54, null, STATE_PRIORITY_AUTO, false, "");
		CQVvC7YOqon2.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3GroupDance(CQfLeHqZau6iI)
{
	local CQuO64gw1B = CQfLeHqZau6iI.getState();
	switch(CQuO64gw1B)
	{
	case 10:	
	case 20:
	case 30:
	case 40:
	case 50:
	case 11:	
	case 21:
	case 31:
	case 41:
	case 51:
	case 12:
	case 13:
	case 22:
	case 23:
	case 32:
	case 42:
	case 43:
	case 52:
	case 53:
	case 24:
	case 33:
	case 44:
	case 54:
		if(CQfLeHqZau6iI.isMyControlObject())
			CQfLeHqZau6iI.addSetStatePacket(CQuO64gw1B + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQfLeHqZau6iI.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQfLeHqZau6iI);
		break;
	}
}


function ChangQingATSwordmanFun7GroupDance(CQGtszBTWYgxOB)
{
	local CQhbTtO4LPS = CQGtszBTWYgxOB.getState();
	switch(CQhbTtO4LPS)
	{
	case 11:
	case 21:
	case 31:
	case 41:
	case 51:
		local CQpjJDQEnCchP = CQGtszBTWYgxOB.getCurrentAnimation();
		local CQ25m23mPz = CQpjJDQEnCchP.getCurrentTime();
		local CQmX2TFh5Iq = CQpjJDQEnCchP.getDelaySum(false);
		sq_setCurrentAxisPos(CQGtszBTWYgxOB, 0, sq_GetUniformVelocity(CQGtszBTWYgxOB.getXPos(), CQGtszBTWYgxOB.getVar().get_vector(1), CQ25m23mPz, CQmX2TFh5Iq));
		sq_setCurrentAxisPos(CQGtszBTWYgxOB, 1, sq_GetUniformVelocity(CQGtszBTWYgxOB.getYPos(), CQGtszBTWYgxOB.getVar().get_vector(2), CQ25m23mPz, CQmX2TFh5Iq));
		break;
	}
}


function ChangQingATSwordmanFun5GroupDance(CQJAoetGi51Fa, CQku2AxiVT)
{
	local CQaiiN5blE9e = CQJAoetGi51Fa.getState();
	switch(CQaiiN5blE9e)
	{
	case 43:
		if(CQku2AxiVT < 3)
		{
			CQJAoetGi51Fa.resetHitObjectList();
			sq_setCurrentAxisPos(sq_CreateDrawOnlyObject(CQJAoetGi51Fa, "character/swordman/effect/animation/atwildwhip/wildwhip_dust.ani", ENUM_DRAWLAYER_NORMAL, true), 0, sq_GetDistancePos(CQJAoetGi51Fa.getXPos(), CQJAoetGi51Fa.getDirection(), CQku2AxiVT == 1 ? -100:100));
			sq_setCurrentAxisPos(sq_CreateDrawOnlyObject(CQJAoetGi51Fa, "character/swordman/effect/animation/atwildwhip/wildwhip_floor" + CQku2AxiVT.tostring() + ".ani", 2, true), 0, sq_GetDistancePos(CQJAoetGi51Fa.getXPos(), CQJAoetGi51Fa.getDirection(), CQku2AxiVT == 1 ? -100:100));
			if(CQJAoetGi51Fa.isMyControlObject())
				sq_SetMyShake(CQJAoetGi51Fa, 2, 100);
		}
		return true;
	}
	return true;
}
