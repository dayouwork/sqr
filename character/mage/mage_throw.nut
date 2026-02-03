
function onSetState_Mage_Throw(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local CQcBeUIuxvtqMxl = obj.sq_GetVectorData(datas, 0);
	local CQAF6aTvHy7z6JTP9 = obj.sq_GetVectorData(datas, 1);
	local CQdpaZ2dfBsf1t = obj.sq_GetVectorData(datas, 2);
	local CQyQk9DAIcj2C5kD = obj.sq_GetVectorData(datas, 3);
	obj.setSkillSubState(CQcBeUIuxvtqMxl);
	local index = obj.getThrowIndex();
	local level = sq_GetSkillLevel(obj, 70);
	local level1 = sq_GetSkillLevel(obj, 33);
	if(level > 0 && index == 104)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 0);
		sq_AddSetStatePacketActiveObject(obj, state_newmegadrill, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
	if(level > 0 && index == 99)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 10);
		sq_AddSetStatePacketActiveObject(obj, state_newmegadrill, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
}

function onCreateObject_Mage_Throw(obj, createObject)
{
	if(!obj) return;
	local CQFdHK3XXzCiKHnSa = obj.getThrowIndex();
	local CQg1U7oIkswqBY = sq_GetSkillLevel(obj, 33);
	local CQg1U7oIkswqBY1 = sq_GetSkillLevel(obj, 70);
	local CQiJ1cvwi43eLKb = sq_GetSkill(obj, 33);
	if(createObject.isObjectType(OBJECTTYPE_PASSIVE))
	{
		local CQ1siu868kiYFyvC3 = sq_GetCNRDObjectToCollisionObject(createObject);
		if(CQ1siu868kiYFyvC3)
		{
			local CQjrRHZKQEdgO6vK = CQ1siu868kiYFyvC3.getCollisionObjectIndex();
			if(CQjrRHZKQEdgO6vK == 23027 && CQg1U7oIkswqBY > 0)
			{
				createObject.sendDestroyPacket(true);
				obj.sq_StartWrite();
				obj.sq_WriteDword(59);
				obj.sq_WriteDword(0);
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(59, -1, 1, 0.3));
				obj.sq_WriteDword(sq_GetLevelData(obj,59, 3, sq_GetSkillLevel(obj, 59)));
				obj.sq_WriteDword(sq_GetIntData(obj,59, 5));
				obj.sq_WriteDword(sq_GetLevelData(obj,59, 6, sq_GetSkillLevel(obj, 59)));
				obj.sq_WriteDword(sq_GetLevelData(obj,59, 5, sq_GetSkillLevel(obj, 59)));
				obj.sq_WriteDword(sq_GetLevelData(obj,59, 7, sq_GetSkillLevel(obj, 59)));
				obj.sq_WriteDword(sq_GetIntData(obj,59, 0));
				obj.sq_SendCreatePassiveObjectPacket(24372, 0, 300, 0, 0);
			}
			else if((CQjrRHZKQEdgO6vK == 23013 || CQjrRHZKQEdgO6vK == 48012) && CQFdHK3XXzCiKHnSa == 27 && CQg1U7oIkswqBY > 0)
			{
				createObject.sendDestroyPacket(true);
				local CQEYS4EQM2P5GoYFYw = sq_GetIntData(obj,33, 8)/100.0 + 1.0;
				local CQ4RYznkcnlCPxc = sq_GetLevelData(obj,27, 5, sq_GetSkillLevel(obj, 27))/1000.0*0.83*CQEYS4EQM2P5GoYFYw;
				local CQQ2VWN2aiJDEJcJe = sq_GetLevelData(obj,27, 7, sq_GetSkillLevel(obj, 27))/1000.0*CQEYS4EQM2P5GoYFYw;
				obj.sq_StartWrite();
				obj.sq_WriteDword(27);
				obj.sq_WriteDword(0);
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(27, -1, 1, 1.0));
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(27, -1, 3, 1.0));
				obj.sq_WriteFloat(CQ4RYznkcnlCPxc);
				obj.sq_WriteFloat(CQQ2VWN2aiJDEJcJe);
				obj.sq_SendCreatePassiveObjectPacket(24372, 0, -270, 0, 350);
			}
			else if(CQjrRHZKQEdgO6vK == 23025 && CQg1U7oIkswqBY > 0)
			{
				createObject.sendDestroyPacket(true);
				local CQLKYDPpRMnEAv = sq_GetLevelData(obj,58, 4, sq_GetSkillLevel(obj, 58));
				local CQlIV2wUWvNea5zZ = sq_GetIntData(obj,58, 2);
				local CQIWrkjRLyWYuizMLe = sq_GetIntData(obj,58, 3);
				local CQ7v7eMFnV6hI7l = sq_GetLevelData(obj,58, 0, sq_GetSkillLevel(obj, 58));
				local CQEYS4EQM2P5GoYFYw = sq_GetIntData(obj,33, 0)/100.0 + 1.0;
				CQIWrkjRLyWYuizMLe = (CQIWrkjRLyWYuizMLe*CQEYS4EQM2P5GoYFYw).tointeger();
				obj.sq_StartWrite();
				obj.sq_WriteDword(58);
				obj.sq_WriteDword(0);
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(58, -1, 7, 1.0));
				obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(58, -1, 9, 1.0));
				obj.sq_WriteDword(CQLKYDPpRMnEAv);
				obj.sq_WriteDword(CQlIV2wUWvNea5zZ);
				obj.sq_WriteDword(CQIWrkjRLyWYuizMLe);
				obj.sq_WriteDword(CQ7v7eMFnV6hI7l);
				obj.sq_SendCreatePassiveObjectPacket(24372, 0, 170, 0, 75);
			}
			else if(CQjrRHZKQEdgO6vK == 23046 && CQg1U7oIkswqBY1 > 0 && CQFdHK3XXzCiKHnSa == 101)
			{
				createObject.sendDestroyPacket(true);
				obj.sq_StartWrite();
				obj.sq_WriteDword(200);
				obj.sq_SendCreatePassiveObjectPacket(24336, 0, 0, 0, 0);
			}
		}
	}
}

function onEndCurrentAni_Mage_Throw(obj)
{
	if(!obj) return;
	local CQcLLh6BoXDDpKm6 = obj.getSkillSubState();
	local CQAPqqJABlcEtbU2ns = obj.getThrowIndex();
	local CQdAKIiWwsZeQ6U = obj.getThrowState();
	local CQyuqVY8H4qYyon5O = sq_GetSkillLevel(obj, 33);
	local CQNU3f7Xfk2nw9 = sq_GetSkill(obj, 33);
	switch(CQAPqqJABlcEtbU2ns)
	{
	case 59:
		if(CQcLLh6BoXDDpKm6 == 1 && CQyuqVY8H4qYyon5O > 0)
		{
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 27:
		if(CQcLLh6BoXDDpKm6 == 27 && CQdAKIiWwsZeQ6U == 27)
		{
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 58:
		if(CQcLLh6BoXDDpKm6 == 58 && CQdAKIiWwsZeQ6U == 58)
		{
			obj.sq_IntVectClear();
			obj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

