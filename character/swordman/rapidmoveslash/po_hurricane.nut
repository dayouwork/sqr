function setCustomData_po_hurricane(obj, receiveData) {
	if (!obj) return;
	local id = receiveData.readDword();
	local chr = obj.getTopCharacter();
	//?�������̪��11
	local hitNum = 10;
	//��̰����
	local timeGap = 50;
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	//������̪��
	obj.getVar("hitNum").clear_vector();
	obj.getVar("hitNum").push_vector(hitNum);

	obj.getVar("timeGap").clear_vector();
	obj.getVar("timeGap").push_vector(timeGap);
	local PosX = sq_GetXPos(obj);
	local PosY = sq_GetYPos(obj);
	local PosZ = sq_GetZPos(obj);
	if (id == 0) {
		local TargetId = receiveData.readDword();
		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, 100);
		local activeObj = sq_GetObjectByObjectId(obj, TargetId);
		local Enemy = sq_GetCNRDObjectToActiveObject(activeObj);
		sq_SendHitObjectPacketWithNoStuck(obj, Enemy, 0, 0, 0);
		sq_SendDestroyPacketPassiveObject(obj);
	}
	else if (id == 1) {
		local attackBonus = receiveData.readDword();
		local ani = obj.getCustomAnimation(0);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 0);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		local pAttack = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(pAttack, attackBonus);
		local sizeRate = 100;
		local imageRate = sizeRate.tofloat() / 100.0;
		local currentAni = obj.getCurrentAnimation();
		currentAni.Proc();
		currentAni.setImageRateFromOriginal(imageRate, imageRate);
		currentAni.setAutoLayerWorkAnimationAddSizeRate(imageRate);
		sq_SetAttackBoundingBoxSizeRate(currentAni, imageRate, imageRate, imageRate);
		obj.setTimeEvent(0, 250, 10, false);
	}
	else if (id == 2) {
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/stateoflimit/state_of_limit_dragon_end1.ani"));
	}
}


function procAppend_po_hurricane(obj) {
	if (!obj) return;
	local id = obj.getVar("id").get_vector(0);
	local hitNum = obj.getVar("hitNum").get_vector(0);
	local timeGap = obj.getVar("timeGap").get_vector(0);

	local pAni = obj.getCurrentAnimation();
	local frmIndex = sq_GetAnimationFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
	local objX = sq_GetXPos(obj);
	local objY = sq_GetYPos(obj);
	local parentObj = obj.getParent();
	local parentChr = obj.getTopCharacter();
	local chr_pAni = parentChr.getCurrentAnimation();
	local chr_frmIndex = sq_GetAnimationFrameIndex(chr_pAni);
	local PosX = sq_GetXPos(obj);
	local PosY = sq_GetYPos(obj);
	local PosZ = sq_GetZPos(obj);
	if (id == 1) {
		local Target = sq_GetMapStrongestEnemyTarget(obj);
		if (Target) {
			local XDistance = 0;
			local YDistance = 0;
			if (obj.getXPos() > Target.getXPos()) {
				XDistance = obj.getXDistance(Target);
				obj.setDirection(ENUM_DIRECTION_LEFT);
			} else {
				XDistance = obj.getXDistance(Target);
				obj.setDirection(ENUM_DIRECTION_RIGHT);
			}

			if (obj.getYPos() > Target.getYPos()) YDistance = -obj.getYDistance(Target);
			else YDistance = obj.getYDistance(Target);

			local uX = sq_GetUniformVelocity(0, XDistance, 300, 3000);
			local uY = sq_GetUniformVelocity(0, YDistance, 300, 3000);
			local DistX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), uX);
			local DistY = sq_GetDistancePos(obj.getYPos(), 1, uY);
			sq_setCurrentAxisPos(obj, 0, DistX);
			sq_setCurrentAxisPos(obj, 1, DistY);
		}
		//��1.5��?����������� �ʥ߾?����̪���������
		if (currentT >= 2000) {
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(2);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24303, 0, PosX, PosY, PosZ);
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}
}



function onTimeEvent_po_hurricane(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local hitNum = obj.getVar("hitNum").get_vector(0);
	local isTouch = obj.getVar("isTouch").get_vector(0);
	local cHitNum = obj.getVar("cHitNum").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	switch(id)
	{
		case 1:
			switch(timeEventIndex)
			{
				case 0:
					obj.resetHitObjectList();
				break;
			}
		break;
	}
}


function onEndCurrentAni_po_hurricane(obj)
{
	if(!obj) return;
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if (id == 2) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
}