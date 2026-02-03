function onSetState_dragondancenew(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(187);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(188);
			obj.sq_SetCurrentAttackInfo(40);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(69, -1, 6, 1.5);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(obj.getXPos());
	}
	if(substate == 2)
	{
			obj.sq_SetCurrentAnimation(189);
			obj.sq_SetCurrentAttackInfo(41);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(69, -1, 7, 1.5);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(obj.getXPos());
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_dragondancenew(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(156, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(2)
		obj.sq_AddSetStatePacket(156, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 2)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}

function onKeyFrameFlag_dragondancenew(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	if(substate == 1)
	{
		if (flagIndex == 1)
		{
		obj.resetHitObjectList();
		}
		else if (flagIndex == 2)
		{
		obj.resetHitObjectList();
		}
		else if (flagIndex == 3)
		{
		obj.resetHitObjectList();
		}
		else if (flagIndex == 4)
		{
		obj.resetHitObjectList();
		}
		else if (flagIndex == 5)
		{
		obj.resetHitObjectList();
		}
	}
	if(substate == 2)
	{
		if (flagIndex == 10001)
		{
			obj.sq_StartWrite();
			obj.sq_WriteDword(105);
			obj.sq_SendCreatePassiveObjectPacket(24336, 0, 250, 0, 0);
			locakonhit(obj, "character/mage/animation/precencia/dragonspear/precencia/dragondance_finish_00.ani", 0, 0, 0, 0, 100, 0, 1, 1.0, 0);
			locakonhit(obj, "character/mage/animation/precencia/dragonspear/precencia/dragondance_finish_01.ani", 0, -1, 0, 0, 100, 0, 1, 1.0, 0);
			locakonhit(obj, "character/mage/animation/precencia/dragonspear/precencia/dragondance_finish_24.ani", 0, 0, 0, 0, 100, 0, 1, 1.0, 0);
			locakonhit(obj, "character/mage/animation/precencia/dragonspear/precencia/dragondance_finish_25.ani", 0, -1, 0, 0, 100, 0, 1, 1.0, 0);
		}
	}
	return true;
}

function onProc_dragondancenew(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local Ani = obj.sq_GetCurrentAni();
	local currentT = sq_GetCurrentTime(Ani);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	if (substate == 1)
	{
			local ani = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(ani);//ÔðÓðÓ×îñãÁÊà
			local fireT = ani.getDelaySum(false);//õÅãÁÊà
			local objVar = obj.getVar();//ÔðÓð
			local startX = objVar.get_vector(0);
			if(startX != 0)
			{
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 130, currentT, fireT));
				if(obj.isMovablePos(dstX, obj.getYPos()))//ñ¦øöÊ¦ÓðÓ¹
					sq_setCurrentAxisPos(obj, 0, dstX);//ì¹ÔÑxñ¦øö
				//ÚãñýÜôÊ¦ÓðÓ¹ËÇ?0 Üôî¢ì¹ÔÑ
				else
					objVar.set_vector(0,0);
			}
	}
	if (substate == 2)
	{
			local ani = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(ani);//ÔðÓðÓ×îñãÁÊà
			local fireT = ani.getDelaySum(false);//õÅãÁÊà
			local objVar = obj.getVar();//ÔðÓð
			local startX = objVar.get_vector(0);
			if(startX != 0)
			{
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 30, currentT, fireT/10));
				if(obj.isMovablePos(dstX, obj.getYPos()))//ñ¦øöÊ¦ÓðÓ¹
					sq_setCurrentAxisPos(obj, 0, dstX);//ì¹ÔÑxñ¦øö
				//ÚãñýÜôÊ¦ÓðÓ¹ËÇ?0 Üôî¢ì¹ÔÑ
				else
					objVar.set_vector(0,0);
			}
	}
}