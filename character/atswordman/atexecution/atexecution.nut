
function checkExecutableSkill_AtExecution(CQ3E7hcAHzw)
{
	if (!CQ3E7hcAHzw) return false;
	local CQqwrEXWfs3Vu = CQ3E7hcAHzw.sq_IsUseSkill(SKILL_ATEXECUTION);
	
	if (CQqwrEXWfs3Vu)
	{
		CQ3E7hcAHzw.sq_IntVectClear();
		CQ3E7hcAHzw.sq_IntVectPush(0);
		CQ3E7hcAHzw.sq_AddSetStatePacket(STATE_ATEXECUTION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtExecution(CQKc6La8IL)
{
	if (!CQKc6La8IL) return false;
	return true;
}

function onSetState_AtExecution(CQkfs8UX2kfa, CQa1TvfrvEPrr, CQ52KiClZ2, CQzKqJI5jhKjWm)
{
	if(!CQkfs8UX2kfa) return;
	local CQOI25TsSiU = CQkfs8UX2kfa.sq_GetVectorData(CQ52KiClZ2, 0);
	CQkfs8UX2kfa.setSkillSubState(CQOI25TsSiU);
	local CQ8Wox2Q7MNBv = sq_GetSkillLevel(CQkfs8UX2kfa, SKILL_ATEXECUTION);

	CQkfs8UX2kfa.sq_StopMove();
	switch(CQOI25TsSiU)
	{
	case 0:
		CQkfs8UX2kfa.getVar("executionObject").clear_obj_vector();
		CQkfs8UX2kfa.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EXECUTION_BODY);
		ChangQingMagicSword(CQkfs8UX2kfa, "EXECUTION_BODY");
		BodyCalldaimus(CQkfs8UX2kfa, "EXECUTION_BODY")
		CQkfs8UX2kfa.getVar("atswordman").setFloat(0, 0.0);
		break;
	case 1:
		CQkfs8UX2kfa.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EXECUTIONLOOP_BODY);
		ChangQingMagicSword(CQkfs8UX2kfa, "EXECUTIONLOOP_BODY");
		BodyCalldaimus(CQkfs8UX2kfa, "EXECUTIONLOOP_BODY")
		break;
	case 2:
		CQkfs8UX2kfa.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EXECUTIONATTACK_BODY);
		ChangQingMagicSword(CQkfs8UX2kfa, "EXECUTIONATTACK_BODY");
		BodyCalldaimus(CQkfs8UX2kfa, "EXECUTIONATTACK_BODY")
		local CQWv2yDjqv = CQkfs8UX2kfa.getVar("executionObject").get_obj_vector(0);
		CQWv2yDjqv = sq_GetCNRDObjectToCollisionObject(CQWv2yDjqv);
		if(CQWv2yDjqv && CQWv2yDjqv.isMyControlObject())
			CQWv2yDjqv.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	changQingSetAnimationATSwordman(CQkfs8UX2kfa, "atswordman");
}

function onEndCurrentAni_AtExecution(CQVgoFWJNy7a)
{
	if(!CQVgoFWJNy7a) return;
	if(!CQVgoFWJNy7a.isMyControlObject()) return;
	local CQY3R3lpxVaWzU = CQVgoFWJNy7a.getSkillSubState();
	switch(CQY3R3lpxVaWzU)
	{
	case 0:
		local CQSLDl3nach = CQVgoFWJNy7a.getVar("executionObject").get_obj_vector(0);
		CQSLDl3nach = sq_GetCNRDObjectToCollisionObject(CQSLDl3nach);
		if(CQSLDl3nach && CQSLDl3nach.getVar("damager").get_obj_vector_size() > 0)
		{
			CQVgoFWJNy7a.sq_IntVectClear();
			CQVgoFWJNy7a.sq_IntVectPush(2);
			CQVgoFWJNy7a.sq_AddSetStatePacket(STATE_ATEXECUTION, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			CQVgoFWJNy7a.sq_IntVectClear();
			CQVgoFWJNy7a.sq_IntVectPush(1);
			CQVgoFWJNy7a.sq_AddSetStatePacket(STATE_ATEXECUTION, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 1:
	case 2:
		CQVgoFWJNy7a.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onKeyFrameFlag_AtExecution(CQfOvro1RODjc, CQutBSvFrX)
{
	if (!CQfOvro1RODjc) return false;
	local CQMbt19y3zXB = sq_GetSkillLevel(CQfOvro1RODjc, SKILL_ATEXECUTION);
	local CQnj8jZfbsQGTb = CQfOvro1RODjc.getSkillSubState();
	switch(CQnj8jZfbsQGTb)
	{
	case 0:
		if(!CQfOvro1RODjc.isMyControlObject()) break;
		CQfOvro1RODjc.sq_StartWrite();
		CQfOvro1RODjc.sq_WriteDword(SKILL_ATEXECUTION);
		CQfOvro1RODjc.sq_WriteDword(CQfOvro1RODjc.sq_GetBonusRateWithPassive(SKILL_ATEXECUTION, STATE_ATEXECUTION, 0,1.0));	
		CQfOvro1RODjc.sq_WriteFloat(CQfOvro1RODjc.getVar("aniSpeedRate").getFloat(0));
		CQfOvro1RODjc.sq_SendCreatePassiveObjectPacket(24381, 0, 100, 0, 0);
		break;
	case 2:
		if(!CQfOvro1RODjc.isMyControlObject()) break;
		if(CQutBSvFrX == 403) 
			sq_SetMyShake(CQfOvro1RODjc, 1, 100);
		else if(CQutBSvFrX == 404) 
		{
			local CQG5WwEBPL2 = CQfOvro1RODjc.getVar("executionObject").get_obj_vector(0);
			CQG5WwEBPL2 = sq_GetCNRDObjectToCollisionObject(CQG5WwEBPL2);
			if(CQG5WwEBPL2 && CQG5WwEBPL2.isMyControlObject())
				CQG5WwEBPL2.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		}
		break;
	}
	return true;
}

function onProcCon_AtExecution(CQhX8OntkkuO7)
{
	if(!CQhX8OntkkuO7) return;
	useDrawSwordSkillCount(CQhX8OntkkuO7, CQhX8OntkkuO7.getCurrentSkillIndex());	
}


function ChangQingATSwordmanFun1AtExecution(CQpAOBNciE, CQ3uzgP8V2OU)
{
	local CQqULmwPQhTl3f = sq_GetCustomAttackInfo(CQpAOBNciE, 0);
	sq_SetCurrentAttackBonusRate(CQqULmwPQhTl3f, CQ3uzgP8V2OU.readDword());
	sq_SetCurrentAttackInfoFromCustomIndex(CQpAOBNciE, 5);
	
	local CQKkQsjeGiH = CQpAOBNciE.getParent();
	if(!CQKkQsjeGiH) sq_SendDestroyPacketPassiveObject(CQpAOBNciE);
	CQKkQsjeGiH.getVar("executionObject").clear_obj_vector();
	CQKkQsjeGiH.getVar("executionObject").push_obj_vector(CQpAOBNciE);
	
	CQpAOBNciE.getVar("speed").setFloat(0, CQ3uzgP8V2OU.readFloat(0));
		
	if(CQpAOBNciE.isMyControlObject())
		CQpAOBNciE.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2AtExecution(CQTT4CMldMbM4, CQs7EdAZsv, CQXV4nca2yrO)
{
	local CQxDpp6qWV5 = CQTT4CMldMbM4.getVar("speed").getFloat(0);
	switch(CQs7EdAZsv)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQTT4CMldMbM4, 11);
		local CQPohLJ4LcpmX = sq_AddDrawOnlyAniFromParent(CQTT4CMldMbM4, "passiveobject/changqing_751675335_new/atswordman/animation/atexecution/start_md.ani", 0 ,0 ,0);
		CQPohLJ4LcpmX.getCurrentAnimation().setSpeedRate(CQxDpp6qWV5);
		CQTT4CMldMbM4.getVar("pool").push_obj_vector(CQPohLJ4LcpmX);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQTT4CMldMbM4, 9);
		CQTT4CMldMbM4.getCurrentAnimation().setSpeedRate(CQxDpp6qWV5);
		break;
	case 12:
		setCurrentAnimationFromCutomIndex(CQTT4CMldMbM4, 10);
		sq_SetCurrentAttackInfoFromCustomIndex(CQTT4CMldMbM4, 0);
		CQTT4CMldMbM4.getCurrentAnimation().setSpeedRate(CQxDpp6qWV5);
		for(local CQ9qG8iHhO = 0; CQ9qG8iHhO < CQTT4CMldMbM4.getVar("damager").get_obj_vector_size(); CQ9qG8iHhO++)
		{
			local CQtlnYYoAXS9 = CQTT4CMldMbM4.getVar("damager").get_obj_vector(CQ9qG8iHhO);
			CQtlnYYoAXS9 = sq_GetCNRDObjectToActiveObject(CQtlnYYoAXS9);
			if(!CQtlnYYoAXS9) continue;
			if(CQtlnYYoAXS9.isInDamagableState(CQTT4CMldMbM4))
				sq_SendHitObjectPacket(CQTT4CMldMbM4, CQtlnYYoAXS9, 0, 0, 60 - CQtlnYYoAXS9.getZPos());
		}
		break;
	}
}


function ChangQingATSwordmanFun3AtExecution(CQB9Ni7h6lx1JU)
{
	local CQvNyJs1msL = CQB9Ni7h6lx1JU.getState();
	switch(CQvNyJs1msL)
	{
	case 12:
		if(CQB9Ni7h6lx1JU.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQB9Ni7h6lx1JU);
		break;
	default:
		if(CQB9Ni7h6lx1JU.isMyControlObject())
			CQB9Ni7h6lx1JU.addSetStatePacket(CQvNyJs1msL + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun7AtExecution(CQDGd5mDB4mZK)
{
	if(!CQDGd5mDB4mZK) return;
	
	local CQREyxRbzk = CQDGd5mDB4mZK.getState();
	if(CQREyxRbzk == 10)
	{
		local CQiwdyVfHpyo = CQDGd5mDB4mZK.getVar("pool").get_obj_vector(0);
		if(!CQiwdyVfHpyo) 
		{
			sq_SendDestroyPacketPassiveObject(CQDGd5mDB4mZK);
			return;
		}
		local CQ1xPFOSf28QFh = CQiwdyVfHpyo.getCurrentAnimation();
		if(sq_IsEnd(CQ1xPFOSf28QFh) && CQDGd5mDB4mZK.getVar("damager").get_obj_vector_size() > 0 && CQDGd5mDB4mZK.isMyControlObject())
			CQDGd5mDB4mZK.addSetStatePacket(CQREyxRbzk + 1, null, STATE_PRIORITY_AUTO, false, "");
	}
	
	if(CQDGd5mDB4mZK.sq_GetParentState() != STATE_ATEXECUTION && CQDGd5mDB4mZK.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQDGd5mDB4mZK);
}


function ChangQingATSwordmanFun6AtExecution(CQUdx3Qtrhs, CQHMXT3c3ikRp, CQjHerFCvN, CQEa6StOOvvX)
{
	local CQ4swMzejyCSuR = CQUdx3Qtrhs.getParent();
	if(!CQ4swMzejyCSuR) 
	{
		sq_SendDestroyPacketPassiveObject(CQUdx3Qtrhs);
		return;
	}
	
	local CQQr5j46uVe = CQUdx3Qtrhs.getState();
	switch(CQQr5j46uVe)
	{
	case 10:
		if(CQUdx3Qtrhs.getVar("damager").is_obj_vector(CQHMXT3c3ikRp) || !CQHMXT3c3ikRp.isObjectType(17)) return 0;
		if(!sq_IsFixture(CQHMXT3c3ikRp))
		{
			local CQLYawGLCx4Qi = CNSquirrelAppendage.sq_AppendAppendage(CQHMXT3c3ikRp, CQUdx3Qtrhs, SKILL_ATEXECUTION, false, "character/atswordman/atexecution/ap_atexecution.nut", true);				 
			if(CQLYawGLCx4Qi) 
			{
				sq_HoldAndDelayDie(CQHMXT3c3ikRp, CQUdx3Qtrhs, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQLYawGLCx4Qi);
				CQUdx3Qtrhs.getVar("damager").push_obj_vector(CQHMXT3c3ikRp);
			}
		}
        break;
    }
    return 0;
}
