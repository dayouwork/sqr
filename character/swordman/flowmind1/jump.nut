function onAfterSetState_swordman_jump(obj, state, datas, isResetTimer)
{
	if (!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	local subState2 = obj.sq_GetVectorData(datas, 1) == 1;
	obj.getVar().setBool(0, subState2);
}

function onProcCon_swordman_jump(obj)
{
	if (!obj || obj.getVar().getBool(0) == true) return;
	local WeaponSubType = obj.getWeaponSubType();
	if (WeaponSubType != 2 && !sq_GetSkill(obj, 107).isInCoolTime())
	{
		obj.setSkillCommandEnable(107, true);
		obj.setSkillCommandEnable(105, true);

		if ((!sq_IsKeyDown(OPTION_HOTKEY_ATTACK, ENUM_SUBKEY_TYPE_ALL) && obj.sq_IsEnterSkill(107) != -1) || obj.sq_IsEnterSkill(105) != -1)
		{
			local UseSkill = obj.sq_IsUseSkill(107);
			if (UseSkill)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(0);
				obj.sq_IntVectPush(0);
				obj.sq_AddSetStatePacket(62, STATE_PRIORITY_USER, true);
			return;
			}
		}
	}
	if (WeaponSubType == 2 && !sq_GetSkill(obj, 108).isInCoolTime())
	{
		obj.setSkillCommandEnable(108, true);
		obj.setSkillCommandEnable(105, true);
		if ((!sq_IsKeyDown(OPTION_HOTKEY_JUMP, ENUM_SUBKEY_TYPE_ALL) && obj.sq_IsEnterSkill(108) != -1) || obj.sq_IsEnterSkill(105) != -1)
		{
			local UseSkill = obj.sq_IsUseSkill(108);
			if (UseSkill)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1);
				obj.sq_IntVectPush(0);
				obj.sq_AddSetStatePacket(63, STATE_PRIORITY_USER, true);
				return;
			}
		}
	}
}

//dofile("SoundPacks/flowmind_proc.f");