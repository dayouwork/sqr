function checkExecutableSkill_DarkBurst(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_DARKBURST);
	if (isUse)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 0);
		sq_AddSetStatePacketActiveObject(obj, STATE_DARKBURST, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkBurst(obj)
{
	return true;
}

function onSetState_DarkBurst(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(subState);
	local id = sq_GetObjectId(obj);
	obj.sq_StopMove();
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	if(subState == 0)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DARKBURST_READY_BODY);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/1_Ready/Back/DarkBurst_Ready_Back.ani"), 0, 0);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/1_Ready/Front/DarkBurst_Ready_Front.ani"), 0, 0);
		local appendage = sq_AttractToMe(obj, 550, 120, 1500);//1���������� 2��x?ƫ�Ƶ��������ĵ�  3������ǿ��
		obj.getVar("darkbuster").setAppendage(0,appendage);
		locakonhit(obj, "passiveobject/actionobject/new/demonicswordman/animation/darkburst_ds/talisman/talismanswingspin_b_00.ani", 120, -1, 0, 0, 100, 1, 1, 1.0, 0);
	}
	if(subState == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DARKBURST_SWING_BODY);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/2_Swing/Back/DarkBurst_Swing_Back.ani"), 0, 0);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/2_Swing/Front/DarkBurst_Swing_Front.ani"), 0, 0);
		obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_INFO_DARKBURSTPUSH);
		obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 0.9, 0.9);
		sq_SetCurrentAttackeHitStunTime(sq_GetCurrentAttackInfo(obj), 0);
		local damage = obj.sq_GetBonusRateWithPassive(SKILL_DARKBURST, STATE_DARKBURST, 0, 0.1);
		obj.sq_SetCurrentAttackBonusRate(damage);

	}
	if(subState == 2)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DARKBURST_SMASH_BODY);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/3_Smash/Back/DarkBurst_Smash_Back.ani"), 0, 0);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/3_Smash/Front/DarkBurst_Smash_Blade01.ani"), 0, 0);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/DarkBurst_Smash_Back_ScreenGlow.ani"), 0, 0);
		local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_DARKBURST, STATE_DARKBURST, 0, 1.0);
		obj.sq_StartWrite();
		obj.sq_WriteDword(8);
		obj.sq_WriteDword(id);
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_SendCreatePassiveObjectPacket(24338, 0, 0, 0, 0);
		obj.sq_PlaySound("DARKBUSTER_EXP_TALI");
		sq_SetMyShake(obj, 8, 500);
		local appendage = obj.getVar("darkbuster").getAppendage(0);
		if(appendage)
			appendage.setValid(false);
	}
	if(subState == 3)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_DARKBURST_FINISH_BODY);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/4_Finish/DarkBurst_Finish_Front_Glow01.ani"), 0, 0);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/DarkBurst_DS/4_Finish/DarkBurst_Finish_Front_Glow02.ani"), 0, 0);
	}
}

function onEndCurrentAni_DarkBurst(obj)
{
	local substate = obj.getSkillSubState();
	if (substate < 3)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), substate + 1);
		sq_AddSetStatePacketActiveObject(obj, STATE_DARKBURST, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
	if (substate == 3)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onEndState_DarkBurst(obj, new_state)
{
	if(!obj) return;
	if(new_state != STATE_DARKBURST)
	{
		local appendage = obj.getVar("darkbuster").getAppendage(0);
		if(appendage)
			appendage.setValid(false);
	}
}

function onKeyFrameFlag_DarkBurst(obj,flagIndex)
{
	local substate = obj.getSkillSubState();
	local id = sq_GetObjectId(obj);
	if (substate == 1)
	{
		if (flagIndex == 0)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(9);
			obj.sq_WriteDword(id);
			obj.sq_SendCreatePassiveObjectPacket(24338, 0, 0, 0, 0);
		}
	}
	return true;
}
