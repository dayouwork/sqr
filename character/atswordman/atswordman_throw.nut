
function onAfterSetState_ATSwordmanThrow(CQDXsy3UVX, CQRATGFgl7pq, CQiuK4tGGwRx9r, CQ1UTlzudLS)
{
	local CQUkJWLvekx2N = CQDXsy3UVX.getThrowIndex();
	switch(CQUkJWLvekx2N)
	{
	case SKILL_CHANGESWORD:	
		if(CQDXsy3UVX.getThrowState() == 0)
		{
			
			CQDXsy3UVX.setIsCustomSelectSkill(true);
		}
		else if (CQDXsy3UVX.getThrowState() == 1)	
		{
			local CQH6mDpN2q = CQDXsy3UVX.getThrowElement();
			
			onSetState_ChangeSword(CQDXsy3UVX, CQRATGFgl7pq, CQiuK4tGGwRx9r, CQ1UTlzudLS);
		}
		else if (CQDXsy3UVX.getThrowState() == 3)	
			ChangQingMagicSword(CQDXsy3UVX, "cast1-1");
		break;
	case SKILL_ATOVERDRIVE:	
		if(CQDXsy3UVX.getThrowState() == 0)
		{
			CQDXsy3UVX.sq_PlaySound("SW_OVERDRIVE");
			CQDXsy3UVX.sq_PlaySound("OVERDRIVE_CAST");
		}
		else if(CQDXsy3UVX.getThrowState() == 1)
			onSetState_ATOverdrive(CQDXsy3UVX, CQRATGFgl7pq, CQiuK4tGGwRx9r, CQ1UTlzudLS);
		break;
	case SKILL_ATAUTOGUARD:	
		if(CQDXsy3UVX.getThrowState() == 0)
			CQDXsy3UVX.sq_PlaySound("R_SW_AUTOGUARD");
		else if(CQDXsy3UVX.getThrowState() == 1)
			onSetState_AtAutoGuard(CQDXsy3UVX, CQRATGFgl7pq, CQiuK4tGGwRx9r, CQ1UTlzudLS)
		break;
	}
}


function onProcCon_ATSwordmanThrow(CQjC21nAYHmA)
{
	if(!CQjC21nAYHmA) return;
	local CQESomdWIhMiXx = CQjC21nAYHmA.getThrowIndex();
	if(CQESomdWIhMiXx == SKILL_CHANGESWORD)	
	{
		if (CQjC21nAYHmA.getThrowState() == 3)
		{
			sq_SetKeyxEnable(CQjC21nAYHmA, E_BUFF_COMMAND, true);
			if(sq_IsEnterCommand(CQjC21nAYHmA, E_BUFF_COMMAND))
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(0);
				sq_SendChangeSkillEffectPacket(CQjC21nAYHmA, SKILL_CHANGESWORD);
				CQjC21nAYHmA.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
			}
		}
	}
}



function ChangQingATSwordmanFun1Greed(CQ4igaX9hUy, CQlqDXaXyF8xC)
{
	CQ4igaX9hUy.getVar().push_vector(CQlqDXaXyF8xC.readDword());	
	CQ4igaX9hUy.getVar().push_vector(CQlqDXaXyF8xC.readDword());	
	CQ4igaX9hUy.getVar().push_vector(CQlqDXaXyF8xC.readDword());	
	CQ4igaX9hUy.getVar().push_vector(CQlqDXaXyF8xC.readDword());	
	CQ4igaX9hUy.getVar().push_vector(CQlqDXaXyF8xC.readDword());	
	CQ4igaX9hUy.getVar().push_vector(CQlqDXaXyF8xC.readDword());	
		
	if(CQ4igaX9hUy.isMyControlObject())
		CQ4igaX9hUy.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2Greed(CQIlvdjIXfsY, CQ68DbMzmyjhD, CQeBvpA6DS)
{
	switch(CQ68DbMzmyjhD)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQIlvdjIXfsY, 272);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQIlvdjIXfsY, 271);
		CQIlvdjIXfsY.setTimeEvent(0, CQIlvdjIXfsY.getVar().get_vector(0), 1, false);
		CQIlvdjIXfsY.setTimeEvent(1, 200, 0, true);
		break;
	case 12:
		CQIlvdjIXfsY.removeAllTimeEvent();
		setCurrentAnimationFromCutomIndex(CQIlvdjIXfsY, 270);
		break;
	}
}


function ChangQingATSwordmanFun4Greed(CQXFBLeKz9vC, CQxpW7kQErCDOc, CQPE8Y1kMXw)
{
	switch(CQxpW7kQErCDOc)
	{
	case 0:
		if(CQXFBLeKz9vC.isMyControlObject())
			CQXFBLeKz9vC.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		local CQ9wOiiJr74eP = CQXFBLeKz9vC.getParent();
		if(!CQ9wOiiJr74eP) break;
		local CQtxzHYpKw = sq_GetDistanceObject(CQ9wOiiJr74eP, CQXFBLeKz9vC, true);
		if(CQtxzHYpKw > 800) break;	
		if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQ9wOiiJr74eP, "character/atswordman/3_demonslayer/appendage/ap_greed.nut")) break;
		local CQBdZ57URKfh = CNSquirrelAppendage.sq_GetAppendage(CQ9wOiiJr74eP, "character/atswordman/3_demonslayer/appendage/ap_greed.nut");
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQ9wOiiJr74eP, "character/atswordman/3_demonslayer/appendage/ap_greedbuff.nut"))
		{
			local CQvMlzK1OkP5az = CNSquirrelAppendage.sq_GetAppendage(CQ9wOiiJr74eP, "character/atswordman/3_demonslayer/appendage/ap_greedbuff.nut");
			if(CQvMlzK1OkP5az)
			{
				local CQDHLtoF4ql = CQvMlzK1OkP5az.getVar("info").get_vector(0);		
				if(CQDHLtoF4ql < CQBdZ57URKfh.getVar("info").get_vector(3))
					CQvMlzK1OkP5az.getVar("info").set_vector(0, CQDHLtoF4ql + 1);
				if(CQvMlzK1OkP5az.getTimer().Get() > CQvMlzK1OkP5az.getAppendageInfo().getValidTime()/2)	
					CNSquirrelAppendage.sq_Append(CQvMlzK1OkP5az, CQ9wOiiJr74eP, CQ9wOiiJr74eP, true);
				sq_moveWithParent(CQ9wOiiJr74eP, sq_AddDrawOnlyAniFromParent(CQ9wOiiJr74eP, "passiveobject/changqing_751675335_new/atswordman/animation/atgreed/greed_suck.ani", 0, 0, 60));
			}
		}
		else
		{
			local CQvMlzK1OkP5az = CNSquirrelAppendage.sq_AppendAppendage(CQ9wOiiJr74eP, CQ9wOiiJr74eP, SKILL_GREED, false, "character/atswordman/3_demonslayer/appendage/ap_greedbuff.nut", false);
			if (CQvMlzK1OkP5az)
			{
				CQvMlzK1OkP5az.getVar("info").clear_vector();
				CQvMlzK1OkP5az.getVar("info").push_vector(1);										
				CQvMlzK1OkP5az.getVar("info").push_vector(CQBdZ57URKfh.getVar("info").get_vector(1));	
				
				CQvMlzK1OkP5az.sq_SetValidTime(CQBdZ57URKfh.getVar("info").get_vector(2));
				CQvMlzK1OkP5az.setAppendCauseSkill(BUFF_CAUSE_SKILL, CQBdZ57URKfh.getVar("info").get_vector(6), SKILL_GREED, CQBdZ57URKfh.getVar("info").get_vector(5));
				CQvMlzK1OkP5az.setEnableIsBuff(true);
				CNSquirrelAppendage.sq_Append(CQvMlzK1OkP5az, CQ9wOiiJr74eP, CQ9wOiiJr74eP, true);
				sq_moveWithParent(CQ9wOiiJr74eP, sq_AddDrawOnlyAniFromParent(CQ9wOiiJr74eP, "passiveobject/changqing_751675335_new/atswordman/animation/atgreed/greed_suck.ani", 0, 0, 60));
			}
		}
		
		if(CQXFBLeKz9vC.isMyControlObject())
			CQXFBLeKz9vC.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Greed(CQie42VfCg)
{
	local CQ1cpTIBTiNe = CQie42VfCg.getState();
	switch(CQ1cpTIBTiNe)
	{
	case 12:
		if(CQie42VfCg.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQie42VfCg);
		break;
	default:
		if(CQie42VfCg.isMyControlObject())
			CQie42VfCg.addSetStatePacket(CQ1cpTIBTiNe + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
