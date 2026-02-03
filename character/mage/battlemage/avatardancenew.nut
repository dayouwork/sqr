function onSetState_avatardancenew(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	if(substate == 0)
	{
			obj.sq_SetCurrentAnimation(197);
			obj.sq_SetCurrentAttackInfo(39);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(243, -1, 0, 2.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 5, 150);
	}
	if(substate == 1)
	{
			obj.sq_SetCurrentAnimation(198);
			obj.sq_SetCurrentAttackInfo(40);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(243, -1, 1, 2.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 5, 150);
	}
	if(substate == 2)
	{
			obj.sq_SetCurrentAnimation(199);
			obj.sq_SetCurrentAttackInfo(41);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(243, -1, 2, 2.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 5, 150);
	}
	if(substate == 3)
	{
			obj.sq_SetCurrentAnimation(200);
			obj.sq_SetCurrentAttackInfo(42);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(243, -1, 3, 2.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 5, 150);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(obj.getXPos());
	}
	if(substate == 4)
	{
			obj.sq_SetCurrentAnimation(201);
			obj.sq_SetCurrentAttackInfo(43);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(243, -1, 4, 2.0);
			obj.sq_SetCurrentAttackBonusRate(attackBonusRate);
			sq_SetMyShake(obj, 8, 500);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(obj.getXPos());
	}
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
	SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_avatardancenew(obj)
{
	local substate = obj.getSkillSubState();
	if(substate == 0)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(1)
		obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 1)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(2)
		obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 2)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(3)
		obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 3)
	{
		obj.sq_IntVectClear()
		obj.sq_IntVectPush(4)
		obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
	}
	if(substate == 4)
	{
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
	}
}


function onProc_avatardancenew(obj)
{
	if(!obj) return;
	local substate = obj.getSkillSubState();
	local Ani = obj.sq_GetCurrentAni();
	local currentT = sq_GetCurrentTime(Ani);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	if (substate == 3)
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
	if (substate == 4)
	{
			local ani = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(ani);//ÔðÓðÓ×îñãÁÊà
			local fireT = ani.getDelaySum(false);//õÅãÁÊà
			local objVar = obj.getVar();//ÔðÓð
			local startX = objVar.get_vector(0);
			if(startX != 0)
			{
				local dstX = sq_GetDistancePos(startX, obj.getDirection(), sq_GetUniformVelocity(0, 80, currentT, fireT/10));
				if(obj.isMovablePos(dstX, obj.getYPos()))//ñ¦øöÊ¦ÓðÓ¹
					sq_setCurrentAxisPos(obj, 0, dstX);//ì¹ÔÑxñ¦øö
				//ÚãñýÜôÊ¦ÓðÓ¹ËÇ?0 Üôî¢ì¹ÔÑ
				else
					objVar.set_vector(0,0);
			}
	}
}