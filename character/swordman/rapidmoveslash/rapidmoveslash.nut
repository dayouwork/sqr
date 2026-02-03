

function onAfterSetState_swordman_rapidmoveslash(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	local Vector = obj.sq_GetVectorData(datas, 0);
	if(Vector == 1)
	{
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(Vector);
		obj.setTimeEvent(0, 100, 0, true);
		createRaipdMoveSlashSlashEffect1(obj, 0, 0, 0);
		createRaipdMoveSlashSlashEffect2(obj, 0, 0, 0);
		createRaipdMoveSlashSlashEffect3(obj, 0, 0, 0);
		createRaipdMoveSlashSlashEffect4(obj, 0, 0, 0);
		local data = obj.sq_GetIntData(169, 40);
		if(data == 0)
		{
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_stateoflimit.nut"))
			{
				if(obj.sq_IsMyControlObject())
				{
					obj.sq_StartWrite();
					obj.sq_WriteDword(248);
					obj.sq_WriteDword(3);
					obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(248, state, 3, 1.0));
					obj.sq_WriteDword(obj.sq_GetDelaySum());
					obj.sq_SendCreatePassiveObjectPacket(24370, 0, 0, 0, 0);
				}
			}
		}
		if(data == 1)
		{
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_stateoflimit.nut"))
			{
				if(obj.sq_IsMyControlObject())
				{
					obj.sq_StartWrite();
					obj.sq_WriteDword(1);
					obj.sq_WriteDword(obj.sq_GetBonusRateWithPassive(248, state, 3, 1.0));
					obj.sq_SendCreatePassiveObjectPacket(24303, 0, 10, 0, 0);
				}
			}
		}
	}
}



function checkExecutableSkill_swordman_rapidmoveslash(obj) {
	if (!obj) return false;

	local isUse = obj.sq_IsUseSkill(72);
	if (isUse) {
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(39, STATE_PRIORITY_USER, true);
		return true;
	}

	return false;
}

function onProc_swordman_rapidmoveslash(obj) {
	local currentAni = sq_GetCurrentAnimation(obj);
	if (currentAni) {
		//		local multiHitSpeed100Rate = obj.sq_GetIntData(72, 7);
		//		currentAni.setSpeedRate(multiHitSpeed100Rate.tofloat());
	}

}

function checkCommandEnable_swordman_rapidmoveslash(obj) {

	return true;
}

function setCharacterFristAnimation_swordman_rapidmoveslash(obj) {
	local level = sq_GetSkillLevel(obj, 72);
	if (level > 0) {

		createFristAnimationPooledObject(obj, "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_00.ani");
		createFristAnimationPooledObject(obj, "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_01.ani");
		createFristAnimationPooledObject(obj, "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_02.ani");
		createFristAnimationPooledObject(obj, "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_03.ani");
		createFristAnimationPooledObject(obj, "character/swordman/effect/animation/rapidmoveslash/smoke_eff_00.ani");
	}
}

function createRaipdMoveSlashSlashEffect1(obj, disX, disY, disZ) {
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_00.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_moveWithParent(obj, pooledObj);
	sq_AddObject(obj, pooledObj, 2, false);

}

function createRaipdMoveSlashSlashEffect2(obj, disX, disY, disZ) {
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_01.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_moveWithParent(obj, pooledObj);
	sq_AddObject(obj, pooledObj, 2, false);

}

function createRaipdMoveSlashSlashEffect3(obj, disX, disY, disZ) {
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_02.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_moveWithParent(obj, pooledObj);
	sq_AddObject(obj, pooledObj, 2, false);

}

function createRaipdMoveSlashSlashEffect4(obj, disX, disY, disZ) {
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/rapidmoveslash/rmatka_eff_03.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_moveWithParent(obj, pooledObj);
	sq_AddObject(obj, pooledObj, 2, false);

}

function createRaipdMoveSlashDustEffect(obj) {
	local ani = sq_CreateAnimation("", "character/swordman/effect/animation/rapidmoveslash/smoke_eff_00.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos() + 1, obj.getZPos());
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj, pooledObj, 2, false);
}

function onTimeEvent_swordman_rapidmoveslash(obj, timeEventIndex, timeEventCount) {
	local state = obj.getVar("state").get_vector(0);
	if (state == 1) {
		if (timeEventIndex == 0) {
			createRaipdMoveSlashDustEffect(obj);

		}
	}
}