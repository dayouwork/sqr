

function onAfterSetState_swordman_flowmindthree(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	switch(subState)
	{
		case 0:
			local isflowmindtwo = obj.sq_GetVectorData(datas, 1);//�T?�O�y�� �D�L�Ӫ�
			if(isflowmindtwo == 0 && obj.sq_IsMyControlObject())
			{
				//�o�e�y�ߤɪ��A
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(1); // substate
				obj.sq_AddSetStatePacket(64, STATE_PRIORITY_USER, true);
				obj.flushSetStatePacket();//��s�o�e�����A?
			}
			
			break;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_stateoflimit.nut"))
 	{
		obj.sq_SetSuperArmorUntilTime(obj, obj.sq_GetLevelData(248, 1, sq_GetSkillLevel(obj, 248))); 
 	}
}

function SetSkill_Swordman(obj,skillId,subArr,state)
{
	local skill = sq_GetSkill(obj, skillId);
	if(!skill.isInCoolTime())
	{
		obj.setSkillCommandEnable(skillId, true);
		if(obj.sq_IsEnterSkill(skillId) != -1)
		{
			local IsUse = obj.sq_IsUseSkill(skillId);
			if(IsUse)
			{
				obj.sq_IntVectClear();
				local ObjListSize = subArr.len();
				if(ObjListSize<1)
				{
					obj.sq_AddSetStatePacket(state, STATE_PRIORITY_USER, true);
					return;
				}
				foreach(substate in subArr)
					obj.sq_IntVectPush(substate);
				obj.sq_AddSetStatePacket(state, STATE_PRIORITY_USER, true);
			}
		}
	}
}



function onKeyFrameFlag_swordman_flowmindthree(obj, flagIndex)
{
	if(!obj) return false;
	
	local Skill_Level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
	if(Skill_Level > 0)
	{
		local WeaponType = obj.getWeaponSubType();
		if (WeaponType == 5) {
			if(flagIndex == 1) {
				local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
				local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 15, level);
				local Rate =1.0 + Len.tofloat() / 100.0;
				local attackBonusRate = obj.sq_GetBonusRateWithPassive(109, 64, 0, Rate);
				obj.sq_StartWrite();
				obj.sq_WriteDword(attackBonusRate);
				obj.sq_WriteDword(45);
				obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
			}
		}
		if (WeaponType == 1) {
			if(flagIndex == 1) {
				local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
				local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 6, level);
				local Len1 = obj.sq_GetIntData(SKILL_stateofinvisiblesword, 5);
				local Len2 = Len * Len1;
				local Rate =1.0 + Len2.tofloat() / 100.0;
				local attackBonusRate = obj.sq_GetBonusRateWithPassive(109, 64, 0, Rate);
				obj.sq_StartWrite();
				obj.sq_WriteDword(attackBonusRate);
				obj.sq_WriteDword(46);
				obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
			}
		}
		if (WeaponType == 3) {
			if(flagIndex == 1) {
				local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
				local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 13, level);
				local Rate =1.0 + Len.tofloat() / 100.0;
				local attackBonusRate = obj.sq_GetBonusRateWithPassive(109, 64, 0, Rate);
				obj.sq_StartWrite();
				obj.sq_WriteDword(attackBonusRate);
				obj.sq_WriteDword(47);
				obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
			}
		}
	}
	return true;
}