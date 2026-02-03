
function checkExecutableSkill_WrathOfGodDragon(CQIacVrAT)
{
	if (!CQIacVrAT) return false;
	local CQ7eCRTYoYj = CQIacVrAT.sq_IsUseSkill(SKILL_WRATHOFGODDRAGON);
	
	if (CQ7eCRTYoYj)
	{
		CQIacVrAT.sq_IntVectClear();
		CQIacVrAT.sq_IntVectPush(0);
		CQIacVrAT.sq_AddSetStatePacket(STATE_WRATHOFGODDRAGON, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_WrathOfGodDragon(CQrcrU29)
{
	if (!CQrcrU29) return false;
	return true;
}

function onEndState_WrathOfGodDragon(CQCfXaDPwV, CQc1eXYr1xCM)
{
	if(!CQCfXaDPwV) return;

	if(CQc1eXYr1xCM != STATE_WRATHOFGODDRAGON)
	{
		local CQAJ697zY = CQCfXaDPwV.getVar("RosaryPassive").get_obj_vector(0);
		CQAJ697zY = sq_GetCNRDObjectToCollisionObject(CQAJ697zY);
		if(CQAJ697zY)
			CQAJ697zY.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		
		local CQdssbLZsZ3 = CQCfXaDPwV.getVar("Flashobj").getObject(0);
		if(CQdssbLZsZ3)
		{
			local CQyrTpps = sq_GetCNRDObjectToFlashScreen(CQdssbLZsZ3);
			if(CQyrTpps)
				CQyrTpps.fadeOut();
		}
	}
}

function onEndCurrentAni_WrathOfGodDragon(CQNvJKbQta)
{
	if(!CQNvJKbQta) return;
	if(!CQNvJKbQta.isMyControlObject()) return;
	local CQbgm794Z3Pl = CQNvJKbQta.getSkillSubState();
	switch(CQbgm794Z3Pl)
	{
	case 1:
		CQNvJKbQta.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQNvJKbQta.sq_IntVectClear();
		CQNvJKbQta.sq_IntVectPush(CQbgm794Z3Pl + 1);
		CQNvJKbQta.sq_AddSetStatePacket(STATE_WRATHOFGODDRAGON, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_WrathOfGodDragon(CQFh2cOJU, CQ24muQp)
{
	if (!CQFh2cOJU) return false;
	local CQmZ2Hhj71 = sq_GetSkillLevel(CQFh2cOJU, SKILL_WRATHOFGODDRAGON);
	local CQJPi4N1pgNO = CQFh2cOJU.sq_GetIntData(SKILL_WRATHOFGODDRAGON, 1);	
	local CQkyRzPFN = CQFh2cOJU.getVar("WrathOfGodDragonSpeed").getFloat(0);	
	
	switch(CQ24muQp)
	{
	case 403:	
		if(!CQFh2cOJU.isMyControlObject()) return;
		sq_flashScreen(CQFh2cOJU,60, 80, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQFh2cOJU, 4, 300);
		return true;
	case 406:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 4, 200);
		return true;
	case 417:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 3, 200);
		return true;
	case 424:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 4, 200);
		return true;
	case 430:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 3, 250);
		return true;
	case 435:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 3, 180);
		return true;
	case 439:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 2, 200);
		return true;
	case 443:	
		CQFh2cOJU.resetHitObjectList();
		sq_SetMyShake(CQFh2cOJU, 5, 200);
		return true;
	case 446:	
		CQFh2cOJU.resetHitObjectList();
		return true;
	case 448:	
		CQFh2cOJU.sq_SetCurrentAttackInfo(ATK_WRATHOFDRAGONUP);
		local CQanDtwneN6 = CQFh2cOJU.sq_GetBonusRateWithPassive(SKILL_WRATHOFGODDRAGON, STATE_WRATHOFGODDRAGON, 1,1.0);
		CQFh2cOJU.sq_SetCurrentAttackBonusRate(CQanDtwneN6);
		
		local CQ5jvD5f = sq_GetCurrentAnimation(CQFh2cOJU).getDelaySum(48, 57);
		local CQw5B2HDft = (CQ5jvD5f.tofloat()/CQJPi4N1pgNO.tofloat()/CQkyRzPFN).tointeger();
		CQFh2cOJU.setTimeEvent(0, CQw5B2HDft, CQJPi4N1pgNO, false);
		
		sq_SetMyShake(CQFh2cOJU, 4, 700);
		return true;
	case 458:	
		CQFh2cOJU.getVar("WrathOfGodDragon").setBool(0, true);
		CQFh2cOJU.sq_SetCurrentAttackInfo(ATK_WRATHOFDRAGONFINISH);
		local CQanDtwneN6 = CQFh2cOJU.sq_GetBonusRateWithPassive(SKILL_WRATHOFGODDRAGON, STATE_WRATHOFGODDRAGON, 2,1.0);
		CQFh2cOJU.sq_SetCurrentAttackBonusRate(CQanDtwneN6);
		sq_flashScreen(CQFh2cOJU,60, 120, 60, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	}
	return true;
}

function onTimeEvent_WrathOfGodDragon(CQzAVecc3, CQOuWA6VbIZ, CQ8U8NJP)
{
	if(!CQzAVecc3) return false;
	CQzAVecc3.resetHitObjectList();
	return false;
}

function onAttack_WrathOfGodDragon(CQWkIhUekl, CQV7lQf7DauQ, CQcVLICZ, CQADQVssQj)
{
	if(!CQWkIhUekl || CQADQVssQj)	return false;
	onAttack_TalismanChange(CQWkIhUekl, CQV7lQf7DauQ, CQcVLICZ, CQADQVssQj);
	if(!CQV7lQf7DauQ.isObjectType(17) || CQWkIhUekl.getVar("WrathOfGodDragon").getBool(0)) 	return false;
	
	local CQdo4RqTMpk3 = "character/atpriest/_3miko/wrathofgoddragon/ap_wrathofgoddragon.nut";
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQWkIhUekl, CQdo4RqTMpk3)) return true;
	local CQyqqUg4c = CNSquirrelAppendage.sq_AppendAppendage(CQV7lQf7DauQ, CQWkIhUekl, SKILL_WRATHOFGODDRAGON, false, CQdo4RqTMpk3, true);
	if(!CQyqqUg4c) return true;
	sq_HoldAndDelayDie(CQV7lQf7DauQ, CQWkIhUekl, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQyqqUg4c);
	
	return true;
}

function onChangeSkillEffect_WrathOfGodDragon(CQNQ3aDJsbb, CQbzpZWm, CQo9h9lhWN)
{
	if(!CQNQ3aDJsbb || CQbzpZWm != SKILL_WRATHOFGODDRAGON) return;
	local CQ2NGb31L = CQNQ3aDJsbb.getVar("WrathOfGodDragonSpeed").getFloat(0);	
	CQNQ3aDJsbb.getVar("WrathOfGodDragonSpeed").setFloat(0, CQ2NGb31L + 0.1);
	CQNQ3aDJsbb.sq_SetStaticSpeedInfo(2, 2,1000, 1000, CQ2NGb31L, CQ2NGb31L);
}

function onProcCon_WrathOfGodDragon(CQ37N5Pjuq)
{
	if(!CQ37N5Pjuq) return;
	local CQTJOaano = CQ37N5Pjuq.getVar("WrathOfGodDragonSpeed").getFloat(0);	
	if(CQTJOaano > 3.0) return;
	
	CQ37N5Pjuq.setSkillCommandEnable(SKILL_WRATHOFGODDRAGON, true);		
	local CQtDk41D = CQ37N5Pjuq.sq_IsEnterSkill(SKILL_WRATHOFGODDRAGON);
	sq_SetKeyxEnable(CQ37N5Pjuq, E_ATTACK_COMMAND, true);
	if((CQtDk41D != -1 || sq_IsEnterCommand(CQ37N5Pjuq, E_ATTACK_COMMAND)) && IsIntervalEx(CQ37N5Pjuq, "WrathOfGodDragonInterval", 150))
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQ37N5Pjuq, SKILL_WRATHOFGODDRAGON);
	}
}

