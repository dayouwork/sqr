

function onSetState_risingupper(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();

	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(225);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			locakonhit(obj, "character/fighter/effect/animation/risingupper/new/risingupper1floorwind1_02.ani", 0, 0, 0, 0, 150, 0, 1, 1.0, 0);
			locakonhit(obj, "character/fighter/effect/animation/risingupper/new/risingupper1floorwind2_00.ani", 0, 0, 0, 0, 150, 0, 1, 1.0, 0);
			locakonhit(obj, "character/fighter/effect/animation/risingupper/new/risingupper1tornado_00.ani", 0, 0, 0, 0, 150, 0, 1, 1.0, 0);
			local appendage = sq_AttractToMe(obj, 550, 20, 3000);
			obj.getVar("risingupper").setAppendage(0,appendage);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(226);
			obj.sq_SetCurrentAttackInfo(109);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(83, -1, 1, 1.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			locakonhit(obj, "character/fighter/effect/animation/risingupper/new/risingupper2dust_04.ani", 0, 0, 0, 0, 150, 0, 1, 1.0, 0);
			createrisingupperwind(obj);
			obj.setTimeEvent(0, 10, 8, true);
			sq_SetZVelocity(obj, 500, 1000);
			sq_SetMyShake(obj, 6, 300);
			local appendage = obj.getVar("risingupper").getAppendage(0);
			if(appendage)
			appendage.setValid(false);
	}
	if(substate == 2)
	{
			obj.sq_SetCurrentAnimation(227);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			locakonhit(obj, "character/fighter/effect/animation/risingupper/new/risingupper3tornado_00.ani", 0, 0, 0, 0, 150, 1, 1, 1.0, 0);
			locakonhit(obj, "character/fighter/effect/animation/risingupper/new/risingupper3tornado2_00.ani", 0, 0, 0, 0, 150, 1, 1, 1.0, 0);
			sq_SetZVelocity(obj, -6000, 0);
	}
}

function onEndCurrentAni_risingupper(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(153, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(substate == 1)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(2);
		obj.sq_AddSetStatePacket(153, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(substate == 2)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onKeyFrameFlag_risingupper(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 2)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(105);
			obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 0);
		}
	}
	return true;
}

function onTimeEvent_risingupper(obj, timeEventIndex, timeEventCount)
{
	local substate = obj.getSkillSubState();
	
	if (substate == 1)
	{
		if (timeEventIndex == 0)
		{
				obj.resetHitObjectList();
		}
	}
}

function onEndState_risingupper(obj, new_state)
{
	if(!obj) return;
	if(new_state != 153)
	{
		local appendage = obj.getVar("risingupper").getAppendage(0);
		if(appendage)
			appendage.setValid(false);
	}
}

function createrisingupperwind(obj)
{
	local ani = sq_CreateAnimation("","character/fighter/effect/animation/risingupper/new/risingupper2tornado_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	pooledObj.setCurrentPos(obj.getXPos() ,obj.getYPos(), 0);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,0,false);
}