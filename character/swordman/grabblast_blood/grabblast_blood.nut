function onSetState_GrabblastBlood(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local SubState0 = obj.sq_GetVectorData(datas, 0);
	local SubState1 = obj.sq_GetVectorData(datas, 1);
	local SubState2 = obj.sq_GetVectorData(datas, 2);
	if (SubState0 == 0 && SubState1 == 31)
	{
		obj.getVar("shihun").clear_vector();
		obj.getVar("shihun").push_vector(0);
		obj.getVar("miehun").set_vector(0, 1);
	}else if (SubState0 == 0 && SubState1 == 102)
	{
		obj.getVar("miehun").clear_vector();
		obj.getVar("miehun").push_vector(0);
		obj.getVar("shihun").set_vector(0, 1);
	}
}

function onAttack_GrabblastBlood(obj, damager, boundingBox, isStuck)
{
	if (!obj) return;
	if(!sq_isPVPMode())
	{
		if(damager.getState() != STATE_HOLD && !sq_IsGrabable(obj,damager)) 
		{
			local id = sq_GetObjectId(damager);
			if (obj.getVar("shihun").get_vector(0) == 0)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1);
				obj.sq_IntVectPush(31);
				obj.sq_IntVectPush(-1);
				obj.sq_AddSetStatePacket(26 , STATE_PRIORITY_IGNORE_FORCE, true);
			}else 
			if (obj.getVar("miehun").get_vector(0) == 0)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1);
				obj.sq_IntVectPush(102);
				obj.sq_IntVectPush(-1);
				obj.sq_AddSetStatePacket(26 , STATE_PRIORITY_IGNORE_FORCE, true);
			}
			local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, SKILL_GrabblastBlood, true, "Character/ATMage/Resonance/ap_ATMage_element_attack_water.nut", true);				
			if(masterAppendage)
			{
				masterAppendage.sq_SetValidTime(1000);
				sq_HoldAndDelayDie(damager, obj, true, true, true, 100, 200, ENUM_DIRECTION_NEUTRAL , masterAppendage);	
			}
		}
	}
}