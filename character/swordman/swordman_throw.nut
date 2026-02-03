
function onAfterSetState_swordmanBuff(obj, state, datas, isResetTimer) {
    if (!obj) return;
    local substate = obj.sq_GetVectorData(datas, 0);
    obj.setSkillSubState(substate);

    if (substate == 40) {
        local time = obj.sq_GetLevelData(40, 0, sq_GetSkillLevel(obj, 40));
        local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 40, true, "character/swordman/appendage/ap_reckless.nut", false);
        appendage.sq_SetValidTime(time);
        CNSquirrelAppendage.sq_Append(appendage, obj, obj, false);
        appendage.getVar("info").clear_vector();
        appendage.getVar("info").push_vector(obj.sq_GetLevelData(40, 14, sq_GetSkillLevel(obj, 40)));
    }
    else if (substate == 38) {
        local time = obj.sq_GetLevelData(38, 0, sq_GetSkillLevel(obj, 38));
        local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 38, true, "character/swordman/appendage/ap_overdrive.nut", false);
        appendage.sq_SetValidTime(time);
        CNSquirrelAppendage.sq_Append(appendage, obj, obj, false);
        appendage.getVar("info").clear_vector();
        appendage.getVar("info").push_vector(obj.sq_GetLevelData(38, 4, sq_GetSkillLevel(obj, 38)));
    }
}

function onAfterSetState_swordman_throw(obj, state, datas, isResetTimer)
{
	if (!obj)
		return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	switch (index)
	{
	case 47:
		if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_wavemark.nut"))
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/swordman/appendage/ap_wavemark.nut");
		local B1elsuoYkfk2 = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 47, true, "character/swordman/appendage/ap_wavemark.nut", false);
		CNSquirrelAppendage.sq_Append(B1elsuoYkfk2, obj, obj, false);
		break;
	case 82:
		if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_kalla.nut"))
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/swordman/appendage/ap_kalla.nut");
		local bKLY0tjG9yYJjF = obj.sq_GetLevelData(82, 0, sq_GetSkillLevel(obj, 82));
		local B1elsuoYkfk2 = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 82, true, "character/swordman/appendage/ap_kalla.nut", false);
		B1elsuoYkfk2.sq_SetValidTime(bKLY0tjG9yYJjF);
		CNSquirrelAppendage.sq_Append(B1elsuoYkfk2, obj, obj, false);
		switch (throwState)
			{
				case 1:
					obj.getVar("kalla").clear_ct_vector();
					obj.getVar("kalla").push_ct_vector();
					local time = obj.getVar("kalla").get_ct_vector(0);
					time.Reset();
					time.Start(sq_GetLevelData(obj, 82, 0, obj.sq_GetSkillLevel(82)), 0);
				break;
			}
		break;
	case 18:
		if (CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_ghoststep.nut"))
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/swordman/appendage/ap_ghoststep.nut");
		local bKLY0tjG9yYJjF = obj.sq_GetLevelData(18, 0, sq_GetSkillLevel(obj, 18));
		local B1elsuoYkfk2 = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 18, true, "character/swordman/appendage/ap_ghoststep.nut", false);
		B1elsuoYkfk2.sq_SetValidTime(bKLY0tjG9yYJjF);
		CNSquirrelAppendage.sq_Append(B1elsuoYkfk2, obj, obj, false);
		switch (throwState)
			{
				case 1:
					obj.getVar("GhostStep").clear_ct_vector();
					obj.getVar("GhostStep").push_ct_vector();
					local time = obj.getVar("GhostStep").get_ct_vector(0);
					time.Reset();
					time.Start(sq_GetLevelData(obj, 18, 0, obj.sq_GetSkillLevel(18)),0);
				break;
			}
		break;
	}
}

function onSetState_swordman_throw(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local index = obj.getThrowIndex();
	local throwState = obj.getThrowState();
	local subState0 = obj.sq_GetVectorData(datas, 0);
	local subState1 = obj.sq_GetVectorData(datas, 1);
	local subState2 = obj.sq_GetVectorData(datas, 2);
	switch (index)
	{
		case 32:
		if(obj.sq_GetSkillLevel(251) > 0)
		{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(156, STATE_PRIORITY_USER, true);
		}
		break;
		case 44:
		if(obj.sq_GetSkillLevel(171) > 0)
		{
			sq_IntVectorClear(sq_GetGlobalIntVector());
			sq_IntVectorPush(sq_GetGlobalIntVector(), 44);
			sq_AddSetStatePacketActiveObject(obj, 101, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		}
		break;
	}
}

function onKeyFrameFlag_swordman_throw(obj, flagIndex)
{
	if(!obj) return false;

	local throwIndex = obj.getThrowIndex();
	switch(throwIndex)
	{
		case 32:
			switch(flagIndex)
			{
				case 10001:
					if(obj.isMyControlObject())
					{
						local skill = sq_GetSkill(obj, SKILL_FORCETHUNDERER);
						local forceThunderer = sq_GetSkillLevel(obj, SKILL_FORCETHUNDERER);
						if(forceThunderer > 0)
						{
							obj.sq_StartWrite();
							obj.sq_WriteDword(10);
							obj.sq_SendCreatePassiveObjectPacket(24389, 0, 0, 0, 0);
						}
						else
						{
							obj.sq_StartWrite();
							obj.sq_WriteDword(9);
							obj.sq_SendCreatePassiveObjectPacket(24389, 0, 0, 0, 0);
						}
					}
				break;
			}
		break;
	}
	return true;
}


function onProcCon_swordman_throw(obj)
{
	if (!obj)
		return;
	local Kw9GQrKIvf1xUJj = obj.getThrowIndex();
	if (Kw9GQrKIvf1xUJj == 74)
	{

		if (!sq_GetSkill(obj, 57).isInCoolTime())
		{
			obj.setSkillCommandEnable(57, true);
			if (obj.sq_IsEnterSkill(57) != -1)
			{
				local iQ9QDdh2EP = obj.sq_IsUseSkill(57);
				if (iQ9QDdh2EP)
				{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(31, STATE_PRIORITY_USER, true);
				}
			}
		}

		if (!sq_GetSkill(obj, 62).isInCoolTime())
		{
			obj.setSkillCommandEnable(62, true);
			if (obj.sq_IsEnterSkill(62) != -1)
			{
				local iQ9QDdh2EP = obj.sq_IsUseSkill(62);
				if (iQ9QDdh2EP)
				{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(34, STATE_PRIORITY_USER, true);
				}
			}
		}
	}
}