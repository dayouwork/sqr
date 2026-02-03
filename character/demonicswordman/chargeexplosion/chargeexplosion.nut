
function checkExecutableSkill_ChargeExplosion(obj)
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_CHARGEEXPLOSION);
	if (isUse)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), 0);
		sq_AddSetStatePacketActiveObject(obj, STATE_CHARGEEXPLOSION, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
		return true;
	}
	return false;
}

function checkCommandEnable_ChargeExplosion(obj)
{
	return true;
}

function onSetState_ChargeExplosion(obj, state, datas, isResetTimer)
{	
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("ChargeExplosionsubstate").clear_vector();
	obj.getVar("ChargeExplosionsubstate").push_vector(subState);
	obj.setSkillSubState(subState);
	local id = sq_GetObjectId(obj);
	obj.sq_StopMove();
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED, SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
	if(subState == 0)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_CHARGEEXPLOSIONDASH01);
		obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_INFO_CHARGEEXPLOSIONATTACK1);
		local damage = obj.sq_GetBonusRateWithPassive(SKILL_CHARGEEXPLOSION, STATE_CHARGEEXPLOSION, 0, 1.0);
		obj.sq_SetCurrentAttackBonusRate(damage);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/ChargeExplosion_DS/Move03.ani"), 0, 0);
		local len = 400;
		local ani = obj.sq_GetCurrentAni();
		local delay = ani.getDelaySum(false);
		obj.getVar("len").clear_vector();
		obj.getVar("len").push_vector(len);
		obj.getVar("len").push_vector(delay);
		obj.getVar("len").push_vector(obj.getXPos());
	}
	if(subState == 1)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_CHARGEEXPLOSIONDASH02);
		obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_INFO_CHARGEEXPLOSIONATTACK2);
		local damage = obj.sq_GetBonusRateWithPassive(SKILL_CHARGEEXPLOSION, STATE_CHARGEEXPLOSION, 1, 1.0);
		obj.sq_SetCurrentAttackBonusRate(damage);
		obj.sq_AddStateLayerAnimation(0, obj.sq_CreateCNRDAnimation("Effect/Animation/ChargeExplosion_DS/Move03.ani"), 0, 0);
		obj.sq_SetCurrentDirection(sq_GetOppositeDirection(obj.getDirection()));
		local len = 400;
		local ani = obj.sq_GetCurrentAni();
		local delay = ani.getDelaySum(false);
		obj.getVar("len").clear_vector();
		obj.getVar("len").push_vector(len);
		obj.getVar("len").push_vector(delay);
		obj.getVar("len").push_vector(obj.getXPos());
	}
	if(subState == 2)
	{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_CHARGEEXPLOSIONUPPER);
		obj.sq_SetCurrentDirection(sq_GetOppositeDirection(obj.getDirection()));

		local xDistance = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 60);
		local ani = obj.sq_GetCurrentAni();
		local delay = ani.getDelaySum(0, 1);
		obj.getVar("len").clear_vector();
		obj.getVar("len").push_vector(xDistance);
		obj.getVar("len").push_vector(delay);
		obj.getVar("len").push_vector(0);
	}
}

function onAttack_ChargeExplosion(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	if(substate == 1)
	{
		if(damager.isObjectType(OBJECTTYPE_ACTIVE) && obj.isEnemy(damager) && !sq_IsFixture(damager))
		{
			obj.getVar("ChargeExplosion").push_obj_vector(damager);
			local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, SKILL_CHARGEEXPLOSION, false, "character/demonicswordman/chargeexplosion/ap_chargeexplosion.nut", true);
			if(masterAppendage) 
			{
				sq_HoldAndDelayDie(damager, obj, true, true, true, 0, 300, ENUM_DIRECTION_NEUTRAL , masterAppendage);
			}
		}
	}
}

function onDeleteAllAp_ChargeExplosion(obj)
{
	if(!obj) return;
	local count = obj.getVar("ChargeExplosion").get_obj_vector_size();
	if(count <= 0)return;
	local objAtkVar = obj.getVar("ChargeExplosion");
	for(local i = 0; i < count; i++)
	{
		local damager = objAtkVar.get_obj_vector(i);
		if(!damager) continue;
		if(CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/demonicswordman/chargeexplosion/ap_chargeexplosion.nut"))
			CNSquirrelAppendage.sq_RemoveAppendage(damager, "character/demonicswordman/chargeexplosion/ap_chargeexplosion.nut");
	}
}

function onProc_ChargeExplosion(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local pAni = obj.sq_GetCurrentAni();
	local currentT = sq_GetCurrentTime(pAni);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	if (substate == 0)
	{
		local posX = obj.getVar("len").get_vector(2);
		local delayT = obj.getVar("len").get_vector(1);
		local len = obj.getVar("len").get_vector(0);
		local v = sq_GetAccel(0, len, currentT, delayT, true);
		local srcX = posX;
		local dstX = sq_GetDistancePos(srcX, obj.getDirection(), v);
		sq_setCurrentAxisPos(obj, 0, dstX);
	}
	if (substate == 1)
	{
		local posX = obj.getVar("len").get_vector(2);
		local delayT = obj.getVar("len").get_vector(1);
		local len = obj.getVar("len").get_vector(0);
		local v = sq_GetAccel(0, len, currentT, delayT, true);
		local srcX = posX;
		local dstX = sq_GetDistancePos(srcX, obj.getDirection(), v);
		sq_setCurrentAxisPos(obj, 0, dstX);
	}
	if(substate == 2)
	{
		local xAccel = sq_GetUniformVelocity(sq_GetXPos(obj), obj.getVar("len").get_vector(0), currentT, obj.getVar("len").get_vector(1));
		sq_MoveToNearMovablePos(obj, xAccel, sq_GetYPos(obj), 0, sq_GetXPos(obj), sq_GetYPos(obj), sq_GetZPos(obj), 0, -1, 3);
		if(obj.getVar("len").get_vector(2) == 0 && frameindex >= 1)
		{
			onDeleteAllAp_ChargeExplosion(obj);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_CHARGEEXPLOSION, STATE_CHARGEEXPLOSION, 2, 1.0);
			obj.sq_StartWrite();
			obj.sq_WriteDword(10);
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(attackBonusRate);
			obj.sq_SendCreatePassiveObjectPacket(24338, 0, 0, 0, 50);
			obj.sq_StartWrite();
			obj.sq_WriteDword(11);
			obj.sq_WriteDword(0);
			obj.sq_SendCreatePassiveObjectPacket(24338, 0, 0, -1, 50);
			obj.getVar("len").set_vector(2, 1);
		sq_SetMyShake(obj, 8, 300);
		}
	}
}

function onEndState_ChargeExplosion(obj, new_state)
{
	if(!obj) return;
	if(new_state != STATE_CHARGEEXPLOSION)
	{
		onDeleteAllAp_ChargeExplosion(obj);
	}
}

function onEndCurrentAni_ChargeExplosion(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	if (substate < 2)
	{
		sq_IntVectorClear(sq_GetGlobalIntVector());
		sq_IntVectorPush(sq_GetGlobalIntVector(), substate + 1);
		sq_AddSetStatePacketActiveObject(obj, STATE_CHARGEEXPLOSION, sq_GetGlobalIntVector(), STATE_PRIORITY_FORCE);
	}
	if (substate == 2)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}