



function onAfterSetState_swordman_flowmindtwo(obj, state, datas, isResetTimer)
{
    if (!obj) return;

	obj.getVar().setBool(0, false);
	local subState = obj.sq_GetVectorData(datas, 0);
	switch (subState)
	{
		case 1:
			local subState2 = obj.sq_GetVectorData(datas, 1) == 0;
			if (subState2)
			{
				obj.sq_StopMove();
				obj.getVar().setBool(0, true);
				obj.sq_SetCurrentAnimation(108);
				local ani = sq_GetCurrentAnimation(obj);
				sq_Rewind(ani);
				//local Object = sq_CreateDrawOnlyObject(obj, "character/swordman/effect/animation/flowmindtwo/fallstate_two_leap.ani", ENUM_DRAWLAYER_NORMAL, true);
				local pooledObj = sq_AddDrawOnlyAniFromParent(obj,"character/swordman/effect/animation/flowmindtwo/fallstate_two_leap.ani", -50, 0, 90);
				obj.sq_AddStateLayerAnimation(1, sq_CreateAnimation("", "character/swordman/effect/animation/flowmindtwo/fallstate_two_air.ani"), 0, 0);
			}
			
			break;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_stateoflimit.nut"))
 	{
		obj.sq_SetSuperArmorUntilTime(obj, obj.sq_GetLevelData(248, 1, sq_GetSkillLevel(obj, 248))); 
 	}
}

function onProcCon_swordman_flowmindtwo(obj)
{
	if(!obj) return;

	local SubState = obj.getSkillSubState();//�o���?�ϥΪ��A
	switch(SubState)
	{
		case 0:
		case 1:
			sq_SetKeyxEnable(obj, E_SKILL_COMMAND, true);//?�m��L����
			if(sq_IsEnterCommand(obj, E_SKILL_COMMAND))//�p�G�O���Uz��
			{
				local isUse = obj.sq_IsUseSkill(109);//�y�ߤ�
				if(isUse)
				{
					//�o�e�y�ߤɪ��A
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0); // substate
					obj.sq_IntVectPush(0); // �T?�O�y���D�L�Ӫ�
					obj.sq_AddSetStatePacket(64, STATE_PRIORITY_USER, true);
				}
			}
			break;
	}
}

function checkCommandEnable_swordman_flowmindtwo(obj)
{
	if(!obj) return false;

	local state = obj.sq_GetState();
	
	if(state == STATE_JUMP)
	{
		if (obj.getWeaponSubType() == 0 || obj.getWeaponSubType() == 1 || obj.getWeaponSubType() == 3 || obj.getWeaponSubType() == 5) {
			return false;
		}
	}
	if(state == STATE_DOWN || state == STATE_DAMAGE)
	{
		return false;
	}
	
	return true;
}

function onKeyFrameFlag_swordman_flowmindtwo(obj, flagIndex)
{
	if(!obj) return false;
	
	local Skill_Level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
	if(Skill_Level > 0)
	{
		local WeaponType = obj.getWeaponSubType();
		if (obj.getZPos() <= 400) {
			if (WeaponType == 5) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 14, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(108, 63, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(41);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
			}
			if (WeaponType == 1) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 5, level);
					local Len1 = obj.sq_GetIntData(SKILL_stateofinvisiblesword, 3);
					local Len2 = Len * Len1;
					local Rate =1.0 + Len2.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(108, 63, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(42);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
			}
			if (WeaponType == 2) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 8, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(108, 63, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(43);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 25, 20-obj.getZPos());
				}
			}
			if (WeaponType == 0) {
				if(flagIndex == 1) {
					local level = sq_GetSkillLevel(obj, SKILL_stateofinvisiblesword);
					local Len = sq_GetLevelData(obj, SKILL_stateofinvisiblesword, 4, level);
					local Rate =1.0 + Len.tofloat() / 100.0;
					local attackBonusRate = obj.sq_GetBonusRateWithPassive(108, 63, 0, Rate);
					obj.sq_StartWrite();
					obj.sq_WriteDword(attackBonusRate);
					obj.sq_WriteDword(44);
					obj.sq_SendCreatePassiveObjectPacket(24396, 0, 0, 0, 0);
				}
			}
		}
	}
	return true;
}