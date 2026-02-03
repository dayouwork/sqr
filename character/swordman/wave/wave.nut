function onAfterSetState_wave(obj, state, datas, isResetTimer)
{
    if(!obj) return;

    local subState = obj.sq_GetVectorData(datas, 0);
    obj.getVar("subState").clear_vector();
    obj.getVar("subState").push_vector(subState);
}



function onKeyFrameFlag_wave(obj, flagIndex)
{
	if(!obj) return false;

	local subState = obj.getVar("subState").get_vector(0);
	switch(subState)
	{
		case 20:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						local skill = sq_GetSkill(obj, SKILL_FORCETHUNDERER);
						local forceThunderer = sq_GetSkillLevel(obj, SKILL_FORCETHUNDERER);
						if(forceThunderer > 0)
						{
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/normalwave/normalwaveslash_light.ani", 0, 0, 0, 0, 100, 0, 1, 1.0);
						}
						else
						{
							als_ani(obj, "passiveobject/unclebang_shared_passive_object/swordman/animation/normalwave/normalwaveslash.ani", 0, 0, 0, 0, 100, 0, 1, 1.0);
						}
					}
				break;
				case 10002:
					if(obj.isMyControlObject())
					{
						local skill = sq_GetSkill(obj, SKILL_FORCETHUNDERER);
						local forceThunderer = sq_GetSkillLevel(obj, SKILL_FORCETHUNDERER);
						if(forceThunderer > 0)
						{
							obj.sq_StartWrite();
							obj.sq_WriteDword(8);
							obj.sq_SendCreatePassiveObjectPacket(24389, 0, 0, 0, 0);
						}
						else
						{
							obj.sq_StartWrite();
							obj.sq_WriteDword(7);
							obj.sq_SendCreatePassiveObjectPacket(24389, 0, 0, 0, 0);
						}
					}
				break;
			}
		break;
		case 22:
			switch(flagIndex)
			{
				case 10002:
					local skill_level = sq_GetSkillLevel(obj, 22);
					local fireCount = sq_GetLevelData(obj, 22, 2, skill_level);
					local baseXPos = sq_GetLevelData(obj, 22, 3, skill_level);
					local interval = sq_GetLevelData(obj, 22, 4, skill_level);
					local pauseTime = sq_GetLevelData(obj, 22, 9, skill_level);
					for(local i = 0; i < fireCount; i++)
					{
						if(obj.isMyControlObject())
						{
							obj.sq_StartWrite();
							obj.sq_WriteDword(17);
							obj.sq_WriteDword(pauseTime * i);
							obj.sq_SendCreatePassiveObjectPacket(24389, 0, baseXPos + interval * i, 0, 0);
							local skill = sq_GetSkill(obj, SKILL_FORCETHUNDERER);
							local forceThunderer = sq_GetSkillLevel(obj, SKILL_FORCETHUNDERER);
							if(forceThunderer > 0)
							{
								obj.sq_StartWrite();
								obj.sq_WriteDword(18);
								obj.sq_WriteDword(pauseTime * i);
								obj.sq_SendCreatePassiveObjectPacket(24389, 0, baseXPos + interval * i, 0, 0);
							}
						}
					}
				break;
			}
		break;
		case 100:
			switch(flagIndex)
			{
				case 10003:
					if(sq_GetSkillLevel(obj, 251) > 0)
					{
						local attackrate = obj.sq_GetPowerWithPassive(100, 24, 3, -1, 2.0);
						local iceboomrate = obj.sq_GetPowerWithPassive(100, 24, 7, -1, 2.0);
						local count = sq_GetLevelData(obj, 100, 1, sq_GetSkillLevel(obj, 100));
						local disx = sq_GetIntData(obj, 100, 2);
						local size = sq_GetIntData(obj, 100, 4);
						local maxT = sq_GetLevelData(obj, 100, 0, sq_GetSkillLevel(obj, 100)) * 2;
						obj.sq_StartWrite();
						obj.sq_WriteDword(attackrate);
						obj.sq_WriteDword(-14);
						obj.sq_WriteDword(iceboomrate);
						obj.sq_WriteDword(count);
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(disx);
						obj.sq_WriteDword(0);
						obj.sq_WriteDword(size);
						obj.sq_WriteDword(maxT);
						obj.sq_SendCreatePassiveObjectPacket(24201, 0, 100, 1, 0);

						obj.sq_StartWrite();
						obj.sq_WriteDword(attackrate);
						obj.sq_WriteDword(-14);
						obj.sq_WriteDword(iceboomrate);
						obj.sq_WriteDword(count);
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(disx);
						obj.sq_WriteDword(-15);
						obj.sq_WriteDword(size);
						obj.sq_WriteDword(maxT);
						obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, -15, 0);

						obj.sq_StartWrite();
						obj.sq_WriteDword(attackrate);
						obj.sq_WriteDword(-14);
						obj.sq_WriteDword(iceboomrate);
						obj.sq_WriteDword(count);
						obj.sq_WriteDword(1);
						obj.sq_WriteDword(disx);
						obj.sq_WriteDword(15);
						obj.sq_WriteDword(size);
						obj.sq_WriteDword(maxT);
						obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 15, 0);
					}
				break;
			}
		break;
	}
	return true;
}

function onCreateObject_wave(obj, createObject)
{
	if(!obj) return;
	if(sq_GetSkillLevel(obj, 251) > 0)
	{
		if(createObject.isObjectType(OBJECTTYPE_PASSIVE))
		{
			local Object = sq_GetCNRDObjectToCollisionObject(createObject); 
			if(Object && Object.getCollisionObjectIndex() >= 20105 && Object.getCollisionObjectIndex() <= 20110)
			{
				if(obj.sq_IsMyControlObject())
					Object.sendDestroyPacket(true);
			}
		}
	}
}