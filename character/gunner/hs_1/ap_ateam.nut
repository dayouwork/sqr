function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_ateam")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_ateam")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_ateam")
	appendage.sq_AddFunctionName("prepareDraw", "prepareDraw_appendage_ateam")
}

function prepareDraw_appendage_ateam(appendage)
{
	if(!appendage)
	{
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
	local pAni = sq_GetCurrentAnimation(parentObj);
	if(!pAni)
	{
		appendage.setValid(false);
		return;
	}
	local time = appendage.getVar("time").get_vector(0) - 3000;
	local currentT = appendage.getTimer().Get();
	if(pAni && currentT >= time)
	{
		local fireT = 350;
		local timer = appendage.getVar("change").get_ct_vector(0);
		local T = timer.Get();
		if(T / fireT % 2 == 1)
		{
			T = fireT - T % fireT;
		}
		else
			T = T % fireT;
		local al = sq_GetUniformVelocity(10,170, T, fireT);
		local alpha = sq_ALPHA(al);
		local rgb = sq_RGB(255, 50, 50);
		pAni.setEffectLayer(true, GRAPHICEFFECT_NONE, true, rgb, alpha, true, false);
	}else
	{
		local timer = appendage.getVar("change").get_ct_vector(0);
		if(!timer)return;
		timer.Reset();
		timer.Start(999999,0);
	}
}

function onStart_appendage_ateam(appendage)
{
	if(!appendage)
	{
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(sourceObj);
	appendage.getVar("state").clear_vector();
	appendage.getVar("state").push_vector(0);
	appendage.getVar("state").push_vector(0);
	appendage.getVar("state").push_vector(0);
	appendage.getVar("state").push_vector(0);
	appendage.getVar("state").push_vector(0);
	appendage.getVar("state").push_vector(0);
	appendage.getVar("change").clear_ct_vector();
	appendage.getVar("change").push_ct_vector();
	local attackBonusRate = 0;
	if(parentObj.getCollisionObjectIndex() == 600121)
		attackBonusRate = sqrChr.sq_GetBonusRateWithPassive(123, -1, 6, 1.0);
	if(parentObj.getCollisionObjectIndex() == 600120)
		attackBonusRate = sqrChr.sq_GetBonusRateWithPassive(123, -1, 5, 1.0);
	if(parentObj.getCollisionObjectIndex() == 600119)
		attackBonusRate = sqrChr.sq_GetBonusRateWithPassive(123, -1, 2, 1.0);
	if(parentObj.getCollisionObjectIndex() == 600118)
		attackBonusRate = sqrChr.sq_GetBonusRateWithPassive(123, -1, 3, 1.0);
	if(parentObj.getCollisionObjectIndex() == 600117)
		attackBonusRate = sqrChr.sq_GetBonusRateWithPassive(123, -1, 4, 1.0);
	appendage.getVar("attackBonusRate").clear_vector();
	appendage.getVar("attackBonusRate").push_vector(attackBonusRate);
	local skillLevel = sqrChr.sq_GetSkillLevel(123);
	local time = sq_GetLevelData(sqrChr, 123, 1, skillLevel);
	appendage.getVar("time").clear_vector();
	appendage.getVar("time").push_vector(time);
	appendage.getVar("time").push_vector(0);
}

function proc_appendage_ateam(appendage)
{
	if(!appendage)
	{
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(sourceObj);
	if(!sourceObj || !parentObj) 
	{
		appendage.setValid(false);
		return;
	}
	local T = appendage.getTimer().Get();
	if(appendage.getVar("state").get_vector(0) == 1)
	{
		local startX = appendage.getVar("state").get_vector(1);
		local startY = appendage.getVar("state").get_vector(2);
		local maxX = appendage.getVar("state").get_vector(3);
		local maxY = appendage.getVar("state").get_vector(4);
		local currentT = T - appendage.getVar("time").get_vector(1);
		local maxT = 450;
		if(currentT <= maxT)
		{
			local v = sq_GetUniformVelocity(startX, maxX, currentT, maxT);
			//local dstX = sq_GetDistancePos(startX, parentObj.getDirection(), v);
			local v1 = sq_GetUniformVelocity(startY, maxY, currentT, maxT);
			local v2 = sq_GetUniformVelocity(0, maxX, currentT, maxT);
			local dstZ = getQuadraticFunction(parentObj, v2 , 120, maxX);
			if(sqrChr.isMovablePos(v, parentObj.getYPos()) && !appendage.getVar("state").get_vector(5))
			{
				sq_setCurrentAxisPos(parentObj, 0, v);
			}else
			{
				appendage.getVar("state").set_vector(5, 1);
				local offset = v - parentObj.getXPos();
				if(offset != 0) 
				{
					if(offset < 0) 
					offset = -offset;
					local totalLen = appendage.getVar("state").get_vector(3);
					appendage.getVar("state").set_vector(3, totalLen - offset);
				}
			}
			if (sqrChr.isMovablePos(sqrChr.getXPos(), v1))
				sq_setCurrentAxisPos(parentObj, 1, v1);
			sq_setCurrentAxisPos(parentObj, 2, dstZ.tointeger());
		}
		if(currentT > maxT)
			appendage.getVar("state").set_vector(0, 2);
	}
	if(appendage.getVar("state").get_vector(0) == 2)
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(21);
		sq_BinaryWriteDword(appendage.getVar("attackBonusRate").get_vector(0));
		sq_BinaryWriteDword(1);
		sq_SendCreatePassiveObjectPacketPos(sqrChr, 24240, 0, sq_GetDistancePos(parentObj.getXPos(), parentObj.getDirection(), 40), parentObj.getYPos() + 1, parentObj.getZPos() - 20);
		appendage.setValid(false);
	}
	if(appendage.getVar("state").get_vector(0) == 0)
	{
		if(parentObj.getState() != 8 && T >= appendage.getVar("time").get_vector(0))
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(21);
			sq_BinaryWriteDword(appendage.getVar("attackBonusRate").get_vector(0));
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(sqrChr, 24240, 0, parentObj.getXPos(), parentObj.getYPos() + 1, parentObj.getZPos() - 20);
			appendage.setValid(false);
		}else
		if(parentObj.getState() != 8 && sq_GetDistanceObject(sqrChr, parentObj, false) <= sq_GetLevelData(sqrChr, 50, 0, sq_GetSkillLevel(sqrChr, 50)) / 2
			&& sqrChr.getCurrentSkillIndex() == 50 && sqrChr.getVar("substate").get_vector(0) == 1 && sqrChr.getVar("exppointmark").get_vector(0) == 0)
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(21);
			sq_BinaryWriteDword(appendage.getVar("attackBonusRate").get_vector(0));
			sq_BinaryWriteDword(1);
			sq_SendCreatePassiveObjectPacketPos(sqrChr, 24240, 0, parentObj.getXPos(), parentObj.getYPos() + 1, parentObj.getZPos() - 20);
			appendage.setValid(false);
		}else
		if(parentObj.getState() == 8)
		{
			local ani = sq_GetCurrentAnimation(parentObj);
			local frameindex = sq_GetAnimationFrameIndex(ani);
			if(parentObj.getCollisionObjectIndex() != 600119 && frameindex >= 6 || parentObj.getCollisionObjectIndex() == 600119 && frameindex >= 5)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(21);
				sq_BinaryWriteDword(appendage.getVar("attackBonusRate").get_vector(0));
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(sqrChr, 24240, 0, sq_GetDistancePos(parentObj.getXPos(), parentObj.getDirection(), 40), parentObj.getYPos() + 1, parentObj.getZPos() - 20);
				appendage.setValid(false);
			}
		}else
		if(parentObj.getState() != 8 && sqrChr.getCurrentSkillIndex() == 50 && sqrChr.getVar("substate").get_vector(0) == 1 && sqrChr.getVar("exppointmark").get_vector(0) == 1)
		{
			local activeObj = sq_GetCNRDObjectToActiveObject(parentObj);
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			sq_IntVectorPush(pIntVec, 0);
			sq_AddSetStatePacketActiveObject(activeObj, 8, pIntVec, STATE_PRIORITY_FORCE);
			activeObj.flushSetStatePacket();
			appendage.getVar("time").set_vector(1, T);
			appendage.getVar("state").set_vector(0, 1);
			appendage.getVar("state").set_vector(1, parentObj.getXPos());
			appendage.getVar("state").set_vector(2, parentObj.getYPos());
			appendage.getVar("state").set_vector(3, sqrChr.getVar("exppointmark").get_vector(1));
			appendage.getVar("state").set_vector(4, sqrChr.getVar("exppointmark").get_vector(2));
			if(parentObj.getXPos() > sqrChr.getVar("exppointmark").get_vector(1))
				parentObj.setDirection(ENUM_DIRECTION_LEFT);
			else
				parentObj.setDirection(ENUM_DIRECTION_RIGHT);
			
		}
	}
}

function onEnd_appendage_ateam(appendage)
{
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(sourceObj);
	parentObj.sendDestroyPacket(true);
}