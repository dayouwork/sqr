

function checkExecutableSkill_AccelationTrigger(obj)  
{
	if (!obj) return false;

	local isUseSkill = obj.sq_IsUseSkill(SKILL_ACCELATIONTRIGGER);
	if (isUseSkill) 
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(0);
		obj.sq_AddSetStatePacket(STATE_ACCELATIONTRIGGER, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}



function checkCommandEnable_AccelationTrigger(obj)
{

	return true;

}


function onSetState_AccelationTrigger(obj, state, datas, isResetTimer)
{
		local state = obj.getVar("state").get_vector(0);
		local skilllevel = sq_GetSkillLevel(obj, SKILL_ACCELATIONTRIGGER);
		obj.sq_StopMove();
		if(state == 0)
		{
		obj.getVar("len").clear_vector();
		obj.getVar("len").push_vector( obj.sq_GetIntData(SKILL_ACCELATIONTRIGGER, 2) );
		obj.getVar("posX").clear_vector();
		obj.getVar("posX").push_vector(obj.getXPos());
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ACCELATIONTRIGGER_START);
			local attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_ACCELATIONTRIGGER, STATE_ACCELATIONTRIGGER, 0, 0.46368);
			local attackSpeedRate = 200;
			obj.sq_StartWrite();
			obj.sq_WriteDword(attackBonusRate);
			obj.sq_WriteDword(0);
			obj.sq_WriteDword(obj.sq_GetIntData(SKILL_ACCELATIONTRIGGER, 0) );
			obj.sq_WriteDword(attackSpeedRate);
			obj.sq_SendCreatePassiveObjectPacket(24328, 0, 0, 0, 0);
			//obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			}else if(state == 1)
			{
		obj.getVar("intPos").clear_vector();
		obj.getVar("intPos").push_vector( obj.getXPos() );
		obj.getVar("intPos").push_vector( obj.getYPos() );
		obj.getVar("intPos").push_vector( obj.getDirection() );
			obj.sq_SetCurrentAnimation(CUSTOM_ANI_ACCELATIONTRIGGER_END);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			}


}

function onKeyFrameFlag_AccelationTrigger(obj,flagIndex)
{
	local state = obj.getVar("state").get_vector(0);
	if(state == 0)
	{
	if( flagIndex == 1)
	{
		createStartDust(obj);
	return true;
	}else if( flagIndex == 2)
	{
		sq_SetMyShake(obj,3,160);
	return true;
	}else if( flagIndex == 3)
	{
		createMoveDustBack(obj ,0 ,0 ,0 );
	return true;
	}
	}else if(state == 1)
	{
	if( flagIndex == 1)
	{
	setCurrentPosWithAccelationTriggerByOffset(obj,62,0);

	return true;
	}else if( flagIndex == 3)
	{
		createFinishDust(obj ,0 ,0 ,0 );
	return true;
	}else if( flagIndex == 4)
		{
		sq_flashScreen(obj,0,0,200,127, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
		createShootDustFront_1(obj ,0 ,1 ,0);
		createShootDustBottom_1(obj ,48 ,0 ,4 );
		local attackBonusRate = 0;
		attackBonusRate = obj.sq_GetBonusRateWithPassive(SKILL_ACCELATIONTRIGGER, STATE_ACCELATIONTRIGGER, 1, 0.46368);
		obj.sq_StartWrite();
		obj.sq_WriteDword(attackBonusRate);
		obj.sq_WriteDword(4);
		obj.sq_SendCreatePassiveObjectPacket(24328, 0, -73, 0, 90);
		if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT )
		{
			obj.setCurrentDirection(ENUM_DIRECTION_LEFT);
		}else{
			obj.setCurrentDirection(ENUM_DIRECTION_RIGHT);
			}
		sq_SetMyShake(obj,5,300);
	return true;
		}
	}
	return true;
}

function onEndCurrentAni_AccelationTrigger(obj)
{
		local state = obj.getVar("state").get_vector(0);
		if(state == 0)
		{
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(1);
			obj.sq_AddSetStatePacket(STATE_ACCELATIONTRIGGER, STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(state == 1)
		{

			obj.sq_AddSetStatePacket(0, STATE_PRIORITY_USER, false);
		}

}

function onProc_AccelationTrigger(obj)
{
	local state = obj.getVar("state").get_vector(0);
	local pAni = obj.sq_GetCurrentAni();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	if (state == 0 )
	{
		local delayT = pAni.getDelaySum(false);
		local len = obj.getVar("len").get_vector(0);
		local v = sq_GetAccel(0, len, currentT , delayT, true);
		local srcX = obj.getVar("posX").get_vector(0);
		local dstX = sq_GetDistancePos(srcX, obj.getDirection(), v);
		if(obj.isMovablePos(dstX, obj.getYPos() ))
		{
			sq_setCurrentAxisPos(obj, 0, dstX);
		}
	}
	return true;
}


function createStartDust(obj)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/accelationtrigger/accelationtriggerstartdustfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj.setCurrentPos(obj.getXPos(),obj.getYPos(),obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	
}

function createMoveDustBack(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/chunjie/gunner/animation/accelationtrigger/accelationtriggermovedustback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());

	sq_AddObject(obj,pooledObj,2,false);
}

function setCurrentPosWithAccelationTriggerByOffset(obj,offsetX,offsetY)
{
	local startX = obj.getVar("intPos").get_vector(0);
	local startY = obj.getVar("intPos").get_vector(1);
	local startDir = obj.getVar("intPos").get_vector(2);

	local posX = sq_GetDistancePos(startX, startDir, offsetX);
	local posY = startY + offsetY;
	obj.sq_SetfindNearLinearMovablePos(posX posY,obj.getXPos(), obj.getYPos(), 10);
		return true;
}

function createFinishDust(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/accelationtrigger/accelationtriggerenddustfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createShootDustFront_1(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/accelationtrigger/accelationtriggershootdfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);	
}

function createShootDustBottom_1(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/accelationtrigger/accelationtriggerenddustbottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}


