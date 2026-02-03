//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////











sq_RunScript("unclebang_shared_passive_object/swordman/setcustomdata.nut");
sq_RunScript("unclebang_shared_passive_object/swordman/setstate.nut");
sq_RunScript("unclebang_shared_passive_object/swordman/onendcurrentani.nut");
sq_RunScript("unclebang_shared_passive_object/swordman/onkeyframeflag.nut");
sq_RunScript("unclebang_shared_passive_object/swordman/procappend.nut");
sq_RunScript("unclebang_shared_passive_object/swordman/onattack.nut");
sq_RunScript("unclebang_shared_passive_object/swordman/ontimeevent.nut");








function setZigDirection(obj)
{
	local enemyObj = obj.sq_FindFirstTarget(-1000, 1000, 2000, 200);
	if(enemyObj)
	{
		if(sq_GetXPos(obj) - sq_GetXPos(enemyObj) > 0)
		{
			if(enemyObj.getDirection() == ENUM_DIRECTION_LEFT)
			{
				obj.setCurrentDirection(ENUM_DIRECTION_LEFT);
			}
			else if(enemyObj.getDirection() == ENUM_DIRECTION_RIGHT)
			{
				obj.setCurrentDirection(ENUM_DIRECTION_LEFT);
			}
		}
		if(sq_GetXPos(obj) - sq_GetXPos(enemyObj) < 0)
		{
			if(enemyObj.getDirection() == ENUM_DIRECTION_LEFT)
			{
				obj.setCurrentDirection(ENUM_DIRECTION_RIGHT);
			}
			else if(enemyObj.getDirection() == ENUM_DIRECTION_RIGHT)
			{
				obj.setCurrentDirection(ENUM_DIRECTION_RIGHT);
			}
		}
	}
}



function ZigAttackWithChr(obj)
{
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	if(parentChr.sq_IsEnterSkill(111) != -1 && !sq_GetSkill(parentChr, 111).isInCoolTime())
	{
		obj.sendStateOnlyPacket(16);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(250) != -1 && !sq_GetSkill(parentChr, 250).isInCoolTime())
	{
		obj.sendStateOnlyPacket(17);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(60) != -1 && !sq_GetSkill(parentChr, 60).isInCoolTime())
	{
		obj.sendStateOnlyPacket(18);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(238) != -1 && !sq_GetSkill(parentChr, 238).isInCoolTime())
	{
		obj.sendStateOnlyPacket(16);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(44) != -1 && !sq_GetSkill(parentChr, 44).isInCoolTime())
	{
		obj.sendStateOnlyPacket(19);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(247) != -1 && !sq_GetSkill(parentChr, 247).isInCoolTime())
	{
		obj.sendStateOnlyPacket(19);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(25) != -1 && !sq_GetSkill(parentChr, 25).isInCoolTime())
	{
		obj.sendStateOnlyPacket(20);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(41) != -1 && !sq_GetSkill(parentChr, 41).isInCoolTime())
	{
		obj.sendStateOnlyPacket(21);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(36) != -1 && !sq_GetSkill(parentChr, 36).isInCoolTime())
	{
		obj.sendStateOnlyPacket(22);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(239) != -1 && !sq_GetSkill(parentChr, 239).isInCoolTime())
	{
		obj.sendStateOnlyPacket(23);
		obj.flushSetStatePacket();
	}
	else if(parentChr.sq_IsEnterSkill(75) != -1 && !sq_GetSkill(parentChr, 75).isInCoolTime())
	{
		obj.sendStateOnlyPacket(24);
		obj.flushSetStatePacket();
	}
	local appendage = CNSquirrelAppendage.sq_IsAppendAppendage(parentChr, "character/swordman/zigadvent/ap_zig_character.nut");
	appendage = parentChr.GetSquirrelAppendage("character/swordman/zigadvent/ap_zig_character.nut");
	if(appendage)
	{
		if(appendage.isValid())
		{
			if(parentChr.sq_IsEnterSkill(241) != -1)
			{
				appendage.setValid(false);
				if(obj.isMyControlObject())
				{
					local skill_level = sq_GetSkillLevel(parentChr, 241);
					parentChr.sq_StartWrite();
					parentChr.sq_WriteDword(241);
					parentChr.sq_WriteDword(1);
					parentChr.sq_WriteDword(parentChr.sq_GetBonusRateWithPassive(241, 241, 0, 1.0));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 5, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 6, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 7, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 8, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 1, skill_level));
					sq_SendCreatePassiveObjectPacketPos(obj, 24370, 0, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj));
					parentChr.sq_StartWrite();
					parentChr.sq_WriteDword(241);
					parentChr.sq_WriteDword(2);
					parentChr.sq_WriteDword(parentChr.sq_GetBonusRateWithPassive(241, 241, 2, 1.0));
					parentChr.sq_WriteDword(parentChr.sq_GetBonusRateWithPassive(241, 241, 3, 1.0));
					parentChr.sq_WriteDword(parentChr.sq_GetBonusRateWithPassive(241, 241, 4, 1.0));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 9, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 10, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 11, skill_level));
					parentChr.sq_WriteDword(sq_GetLevelData(parentChr, 241, 12, skill_level));
					sq_SendCreatePassiveObjectPacketPos(obj, 24370, 0, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj));
					sq_SendDestroyPacketPassiveObject(obj);
				}
			}
		}
	}
}









