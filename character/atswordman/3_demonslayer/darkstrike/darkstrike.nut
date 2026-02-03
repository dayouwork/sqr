
function checkExecutableSkill_DarkStrike(CQuJMBpEZDfh)
{
	if (!CQuJMBpEZDfh) return false;
	local CQ9mxWyhZCY = CQuJMBpEZDfh.sq_IsUseSkill(SKILL_DARKSTRIKE);
	
	if (CQ9mxWyhZCY)
	{
		CQuJMBpEZDfh.getVar("darkStrikeCreate").setBool(0, false);	
		if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL) && CQuJMBpEZDfh.getState() != 6)
		{
			CQuJMBpEZDfh.sq_IntVectClear();
			CQuJMBpEZDfh.sq_IntVectPush(10);
			CQuJMBpEZDfh.sq_AddSetStatePacket(STATE_DARKSTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		else
		{
			CQuJMBpEZDfh.sq_IntVectClear();
			CQuJMBpEZDfh.sq_IntVectPush(CQuJMBpEZDfh.getState() == 6 ? 1:0);
			CQuJMBpEZDfh.sq_AddSetStatePacket(STATE_DARKSTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	}
	return false;
}

function checkCommandEnable_DarkStrike(CQIH3gJ1WpY5rC)
{
	if (!CQIH3gJ1WpY5rC) return false;
	return true;
}

function onSetState_DarkStrike(CQ7apqioL1C, CQee3sYnhbwD, CQXcpC7fAu3Eqa, CQxfhfKD6Ni)
{
	if(!CQ7apqioL1C) return;
	local CQPRFnmymYdYQ = CQ7apqioL1C.sq_GetVectorData(CQXcpC7fAu3Eqa, 0);
	CQ7apqioL1C.setSkillSubState(CQPRFnmymYdYQ);
	local CQ92bERfBP = sq_GetSkillLevel(CQ7apqioL1C, SKILL_DARKSTRIKE);

	CQ7apqioL1C.sq_StopMove();
	CQ7apqioL1C.sq_ZStop();
	switch(CQPRFnmymYdYQ)
	{
	case 0:	
		CQ7apqioL1C.sq_PlaySound("R_SW_LIFTSLASH");
		CQ7apqioL1C.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DARKSTRIKELANDATTAK_BODY);
		CQ7apqioL1C.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DARKSTRIKE);
		CQ7apqioL1C.sq_SetCurrentAttackBonusRate(CQ7apqioL1C.sq_GetBonusRateWithPassive(SKILL_DARKSTRIKE, STATE_DARKSTRIKE, 3,1.0));
		CQ7apqioL1C.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	case 1:	
		CQ7apqioL1C.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DARKSTRIKEATTACK);
		CQ7apqioL1C.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DARKSTRIKEAIR);
		CQ7apqioL1C.sq_SetCurrentAttackBonusRate(CQ7apqioL1C.sq_GetBonusRateWithPassive(SKILL_DARKSTRIKE, STATE_DARKSTRIKE, 3,1.0));
		CQ7apqioL1C.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	case 10: 
		CQ7apqioL1C.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DARKSTRIKEJUMP);
		BodyCalldaimus(CQ7apqioL1C, "DARKSTRIKEJUMP")
		CQ7apqioL1C.getVar("pos").clear_vector();
		CQ7apqioL1C.getVar("pos").push_vector(CQ7apqioL1C.getXPos());																					
		CQ7apqioL1C.getVar("pos").push_vector(sq_GetDistancePos(CQ7apqioL1C.getXPos(), CQ7apqioL1C.getDirection(), CQ7apqioL1C.sq_GetIntData(SKILL_DARKSTRIKE, 0)));	
		CQ7apqioL1C.getVar("pos").push_vector(600);																								
		break;
	case 11: 
		local CQtKNZVVzCl5 = CQ7apqioL1C.sq_GetVectorData(CQXcpC7fAu3Eqa, 1);	
		CQ7apqioL1C.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DARKSTRIKEATTACK);
		CQ7apqioL1C.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_DARKSTRIKEAIR);
		CQ7apqioL1C.sq_SetCurrentAttackBonusRate(CQ7apqioL1C.sq_GetBonusRateWithPassive(SKILL_DARKSTRIKE, STATE_DARKSTRIKE, 3,1.0));
		
		CQ7apqioL1C.getVar("pos").push_vector(CQ7apqioL1C.getXPos());												
		CQ7apqioL1C.getVar("pos").push_vector(CQ7apqioL1C.getZPos());												
		CQ7apqioL1C.getVar("pos").push_vector(CQtKNZVVzCl5);														
		CQ7apqioL1C.getVar("pos").push_vector(CQ7apqioL1C.sq_GetStateTimer());										
		CQ7apqioL1C.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	case 12: 
		CQ7apqioL1C.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DARKSTRIKEFLYING);
		break;
	case 13: 
		CQ7apqioL1C.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DARKSTRIKELANDING);
		CQ7apqioL1C.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		createObject_DarkStrike(CQ7apqioL1C, sq_GetDistancePos(CQ7apqioL1C.getXPos(), CQ7apqioL1C.getDirection(), 175), CQ7apqioL1C.getYPos(), 70);
		break;
	}
	
}

function onEndCurrentAni_DarkStrike(CQBIy8IPExJ7nE)
{
	if(!CQBIy8IPExJ7nE) return;
	if(!CQBIy8IPExJ7nE.isMyControlObject()) return;
	local CQvWBvqcfIn = CQBIy8IPExJ7nE.getSkillSubState();
	switch(CQvWBvqcfIn)
	{
	case 0:
		CQBIy8IPExJ7nE.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		CQBIy8IPExJ7nE.sq_IntVectClear();
		CQBIy8IPExJ7nE.sq_IntVectPush(1);
		CQBIy8IPExJ7nE.sq_IntVectPush(0);
		CQBIy8IPExJ7nE.sq_IntVectPush(0);
		CQBIy8IPExJ7nE.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		createObject_DarkStrike(CQBIy8IPExJ7nE, sq_GetDistancePos(CQBIy8IPExJ7nE.getXPos(), CQBIy8IPExJ7nE.getDirection(), 175), CQBIy8IPExJ7nE.getYPos(), 70);
		break;
	case 13:
		CQBIy8IPExJ7nE.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQBIy8IPExJ7nE.sq_IntVectClear();
		CQBIy8IPExJ7nE.sq_IntVectPush(CQvWBvqcfIn + 1);
		CQBIy8IPExJ7nE.sq_AddSetStatePacket(STATE_DARKSTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DarkStrike(CQDvtoh7eZNHj)
{
	if(!CQDvtoh7eZNHj) return;
	local CQRg9JFZ2T = CQDvtoh7eZNHj.getSkillSubState();
	local CQi3P6teva6t = CQDvtoh7eZNHj.getVar("pos").get_vector(0);
	local CQ1LxxzTO3Enfm = CQDvtoh7eZNHj.getVar("pos").get_vector(1);
	local CQUPZy44jjg = sq_GetCurrentAnimation(CQDvtoh7eZNHj);
	local CQEywGGauoD8R = CQDvtoh7eZNHj.getVar("pos").get_vector(2);
	local CQ4n53yqC1cN = CQDvtoh7eZNHj.sq_GetStateTimer();
	
	switch(CQRg9JFZ2T)
	{
	case 10:
		CQDvtoh7eZNHj.sq_SetStaticMoveInfo(0, 800, 800, false);	
		CQDvtoh7eZNHj.sq_SetMoveDirection(CQDvtoh7eZNHj.getDirection(), ENUM_DIRECTION_NEUTRAL);	
		if(CQ4n53yqC1cN < CQEywGGauoD8R/2)
		{
			local CQQjwl9hqbZH2O = (110*sq_SinTable(sq_GetUniformVelocity(0, 90, CQ4n53yqC1cN, CQEywGGauoD8R))).tointeger();
			sq_setCurrentAxisPos(CQDvtoh7eZNHj, 2, CQQjwl9hqbZH2O);
		}
		else
		{
			local CQQjwl9hqbZH2O = (110*sq_SinTable(sq_GetUniformVelocity(90, 180, CQ4n53yqC1cN - CQEywGGauoD8R/2, CQEywGGauoD8R/2))).tointeger();
			sq_setCurrentAxisPos(CQDvtoh7eZNHj, 2, CQQjwl9hqbZH2O);
		}
		
		if(CQ4n53yqC1cN > CQEywGGauoD8R && CQDvtoh7eZNHj.isMyControlObject())
		{
			CQDvtoh7eZNHj.sq_IntVectClear();
			CQDvtoh7eZNHj.sq_IntVectPush(13);
			CQDvtoh7eZNHj.sq_AddSetStatePacket(STATE_DARKSTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 11:
	case 12:
		CQDvtoh7eZNHj.sq_SetStaticMoveInfo(0, 800, 800, false);	
		CQDvtoh7eZNHj.sq_SetMoveDirection(CQDvtoh7eZNHj.getDirection(), ENUM_DIRECTION_NEUTRAL);	
		local CQlXESEoxN2t4 = CQDvtoh7eZNHj.getVar("pos").get_vector(5) + (CQRg9JFZ2T == 12 ? CQDvtoh7eZNHj.getVar("pos").get_vector(6):0);	
		
		if(CQ4n53yqC1cN + CQlXESEoxN2t4 < CQEywGGauoD8R/2)
		{
			local CQQjwl9hqbZH2O = (110*sq_SinTable(sq_GetUniformVelocity(0, 90, CQ4n53yqC1cN + CQlXESEoxN2t4, CQEywGGauoD8R))).tointeger();
			sq_setCurrentAxisPos(CQDvtoh7eZNHj, 2, CQQjwl9hqbZH2O);
		}
		else
		{
			local CQQjwl9hqbZH2O = (110*sq_SinTable(sq_GetUniformVelocity(90, 180, CQ4n53yqC1cN + CQlXESEoxN2t4 - CQEywGGauoD8R/2, CQEywGGauoD8R/2))).tointeger();
			sq_setCurrentAxisPos(CQDvtoh7eZNHj, 2, CQQjwl9hqbZH2O);
		}
		
		if(CQ4n53yqC1cN + CQlXESEoxN2t4 > CQEywGGauoD8R && CQDvtoh7eZNHj.isMyControlObject())
		{
			CQDvtoh7eZNHj.sq_IntVectClear();
			CQDvtoh7eZNHj.sq_IntVectPush(13);
			CQDvtoh7eZNHj.sq_AddSetStatePacket(STATE_DARKSTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

function onAttack_DarkStrike(CQriUwCDrCI8Ms, CQCm1PsvKxT, CQcTuBkdgIH11, CQA7Mg1VP5)
{
	if(!CQriUwCDrCI8Ms || CQA7Mg1VP5)	return false;
	createObject_DarkStrike(CQriUwCDrCI8Ms, CQCm1PsvKxT.getXPos(), CQCm1PsvKxT.getYPos(), CQCm1PsvKxT.getZPos() + (CQCm1PsvKxT.getCurrentAnimation() ? sq_GetObjectHeight(CQCm1PsvKxT):20));
}

function onKeyFrameFlag_DarkStrike(CQdVuqSW5TVP, CQyDfsrxUaeuVE)
{
	if (!CQdVuqSW5TVP) return false;
	local CQNoACT7V35 = sq_GetSkillLevel(CQdVuqSW5TVP, SKILL_DARKSTRIKE);
	local CQbQcf2OlUpzD = CQdVuqSW5TVP.getSkillSubState();
	switch(CQyDfsrxUaeuVE)
	{
	case 404:
		if(!CQdVuqSW5TVP.isMyControlObject()) break;
		sq_flashScreen(CQdVuqSW5TVP,1, 30, 40, 63, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQdVuqSW5TVP, 3, 200);
		break;
	case 406:
		createObject_DarkStrike(CQdVuqSW5TVP, sq_GetDistancePos(CQdVuqSW5TVP.getXPos(), CQdVuqSW5TVP.getDirection(), 175), CQdVuqSW5TVP.getYPos(), 70);
		break;
	}
	return true;
}

function onProcCon_DarkStrike(CQFzCnowGo)
{
	if(!CQFzCnowGo) return;
	local CQg9rEvTd1A2 = CQFzCnowGo.getSkillSubState();
	if(CQg9rEvTd1A2 == 10)
	{
		CQFzCnowGo.setSkillCommandEnable(SKILL_DARKSTRIKE, true);		
		local CQoN7L8LebxLOq = CQFzCnowGo.sq_IsEnterSkill(SKILL_DARKSTRIKE);
		if(CQoN7L8LebxLOq != -1 && CQFzCnowGo.getZPos() > 30)
		{
			CQFzCnowGo.sq_IntVectClear();
			CQFzCnowGo.sq_IntVectPush(11);
			CQFzCnowGo.sq_IntVectPush(CQFzCnowGo.sq_GetStateTimer());
			CQFzCnowGo.sq_AddSetStatePacket(STATE_DARKSTRIKE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
}


function ChangQingATSwordmanFun1DarkStrike(CQ2Ge8LE2uL, CQmE6vpmYBmiP)
{
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ2Ge8LE2uL, 139), CQmE6vpmYBmiP.readDword());
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ2Ge8LE2uL, 138), CQmE6vpmYBmiP.readDword());
	
	CQ2Ge8LE2uL.getVar().push_vector(CQmE6vpmYBmiP.readDword());	
	CQ2Ge8LE2uL.getVar().push_vector(CQmE6vpmYBmiP.readDword());	
	CQ2Ge8LE2uL.getVar().push_vector(CQmE6vpmYBmiP.readDword());	
		
	if(CQ2Ge8LE2uL.isMyControlObject())
		CQ2Ge8LE2uL.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}


function ChangQingATSwordmanFun2DarkStrike(CQawsib3IYMq, CQ5xTJBGhPtzyO, CQwdK6OUyC8)
{
	switch(CQ5xTJBGhPtzyO)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQawsib3IYMq, 268);
		CQawsib3IYMq.sq_PlaySound("SUMMONDAIMUS_APPEAR");
		sq_AddDrawOnlyAniFromParent(CQawsib3IYMq, "passiveobject/changqing_751675335_new/atswordman/animation/atdarkstrike/create/dust.ani", 0, 0, -70);
		if(CQawsib3IYMq.isMyControlObject())
			sq_SetMyShake(CQawsib3IYMq, 3, 200);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQawsib3IYMq, 269);
		sq_SetCurrentAttackInfoFromCustomIndex(CQawsib3IYMq, 139);
		CQawsib3IYMq.getVar("Pool").push_obj_vector(sq_AddDrawOnlyAniFromParent(CQawsib3IYMq, "passiveobject/changqing_751675335_new/atswordman/animation/atdarkstrike/loop/2_daimus.ani", 0, 0, 0));
		break;
	case 12:
		destroyObjectByVar(CQawsib3IYMq, "Pool");
		setCurrentAnimationFromCutomIndex(CQawsib3IYMq, 267);
		sq_SetCurrentAttackInfoFromCustomIndex(CQawsib3IYMq, 138);
		sq_AddDrawOnlyAniFromParent(CQawsib3IYMq, "passiveobject/changqing_751675335_new/atswordman/animation/atdarkstrike/end/2_daimus.ani", 0, 0, 0);
		break;
	}
	changQingATSwordmanMyAnimationS(CQawsib3IYMq, CQawsib3IYMq.getVar().get_vector(0)*0.01);
}


function ChangQingATSwordmanFun3DarkStrike(CQZMmxQg6zs2u)
{
	local CQzH2yhMmI = CQZMmxQg6zs2u.getState();
	switch(CQzH2yhMmI)
	{
	case 12:
		if(CQZMmxQg6zs2u.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQZMmxQg6zs2u);
		break;
	default:
		if(CQZMmxQg6zs2u.isMyControlObject())
			CQZMmxQg6zs2u.addSetStatePacket(CQzH2yhMmI + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun5DarkStrike(CQOJoGMuD5FC, CQ8s23AvzTvDrI)
{
	local CQWrolxdEEC = CQOJoGMuD5FC.getState();
	switch(CQWrolxdEEC)
	{
	case 11:
		local CQVvRr5AM3weW = CQOJoGMuD5FC.getVar().get_vector(1);
		CQOJoGMuD5FC.getVar().set_vector(1, CQVvRr5AM3weW - 1);
		CQOJoGMuD5FC.resetHitObjectList();
		
		if((CQVvRr5AM3weW <= 0 || CQOJoGMuD5FC.getVar().get_vector(2) != 0)&& CQOJoGMuD5FC.isMyControlObject())
			CQOJoGMuD5FC.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 12:
		sq_AddDrawOnlyAniFromParent(CQOJoGMuD5FC, "passiveobject/changqing_751675335_new/atswordman/animation/atdarkstrike/end/att_smoke.ani", 0, 0, -70);
		if(!CQOJoGMuD5FC.isMyControlObject()) break;
		sq_flashScreen(CQOJoGMuD5FC,1, 30, 40, 63, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQOJoGMuD5FC, 7, 200);
		break;
	}
	return true;
}
