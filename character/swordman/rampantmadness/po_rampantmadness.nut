function setCustomData_po_qq1741449942_SwordmanPassiveObj(obj, receiveData)
{
	if(!obj)
		return;
		
	local attackBonusRate = receiveData.readDword();
	local id = receiveData.readDword();
		
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
		
	obj.getVar("attack").clear_vector();
	obj.getVar("attack").push_vector(attackBonusRate);
	
	if (id == 31)
	{

		local ani = obj.getCustomAnimation(31);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 31);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len31").clear_vector();
		obj.getVar("len31").push_vector(0);
	}
	if (id == 32)
	{

		local ani = obj.getCustomAnimation(32);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 32);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
	}
	if (id == 33)
	{

		local ani = obj.getCustomAnimation(33);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 33);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len33").clear_vector();
		obj.getVar("len33").push_vector(0);
	}
	if (id == 34)
	{

		local ani = obj.getCustomAnimation(34);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 34);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
	}
	if (id == 35)
	{

		local ani = obj.getCustomAnimation(35);
		obj.setCurrentAnimation(ani);
	}
	if (id == 36)
	{

		local ani = obj.getCustomAnimation(36);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 36);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
		
		obj.getVar("len36").clear_vector();
		obj.getVar("len36").push_vector(0);
	}
	if (id == 37)
	{

		local ani = obj.getCustomAnimation(37);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 37);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len37").clear_vector();
		obj.getVar("len37").push_vector(0);
	}
	if (id == 38)
	{

		local ani = obj.getCustomAnimation(38);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 38);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len38").clear_vector();
		obj.getVar("len38").push_vector(0);
	}
	if (id == 39)
	{

		local ani = obj.getCustomAnimation(39);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 39);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len39").clear_vector();
		obj.getVar("len39").push_vector(0);
	}
	if (id == 40)
	{

		local ani = obj.getCustomAnimation(40);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 40);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len40").clear_vector();
		obj.getVar("len40").push_vector(0);
	}
	if (id == 41)
	{

		local ani = obj.getCustomAnimation(41);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 41);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
	}
	if (id == 42)
	{

		local ani = obj.getCustomAnimation(42);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 42);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.setTimeEvent(0, 150, 0, true);
	}
	if (id == 43)
	{

		local ani = obj.getCustomAnimation(43);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 43);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
		
		obj.getVar("len43").clear_vector();
		obj.getVar("len43").push_vector(0);
	}
	if (id == 44)
	{

		local ani = obj.getCustomAnimation(44);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 44);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.getVar("len44").clear_vector();
		obj.getVar("len44").push_vector(0);
	}
	if (id == 45)
	{

		local ani = obj.getCustomAnimation(45);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 45);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
	}
	if (id == 46)
	{

		local ani = obj.getCustomAnimation(46);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 46);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
		
		obj.setTimeEvent(0, 150, 0, true);
	}
	if (id == 47)
	{

		local ani = obj.getCustomAnimation(47);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 47);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_COVER);
	}
	if (id == 48)
	{

		local ani = obj.getCustomAnimation(48);
		obj.setCurrentAnimation(ani);
		local attackInfo = sq_GetCustomAttackInfo(obj, 48);
		sq_SetCurrentAttackInfo(obj, attackInfo);
		attackInfo = sq_GetCurrentAttackInfo(obj);
		sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
	}
}


function onTimeEvent_po_qq1741449942_SwordmanPassiveObj(obj, timeEventIndex, timeEventCount)
{
	local attackBonusRate = obj.getVar("attack").get_vector(0);
	
	if (obj.getVar("id").get_vector(0) == 42)
	{
		if (timeEventIndex == 0)
		{
			obj.resetHitObjectList();
		}
	}
	if (obj.getVar("id").get_vector(0) == 46)
	{
		if (timeEventIndex == 0)
		{
			obj.resetHitObjectList();
		}
	}
}

function procAppend_po_qq1741449942_SwordmanPassiveObj(obj)
{
	local attackBonusRate = obj.getVar("attack").get_vector(0);
		
	if (obj.getVar("id").get_vector(0) == 31)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 3 && obj.getVar("len31").get_vector(0) == 0)
		{
			sq_SetShake(obj, 1, 80);
			
			obj.getVar("len31").set_vector( 0, 1);
		}
		
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 33)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 5 && obj.getVar("len33").get_vector(0) == 0)
		{
			sq_SetShake(obj, 2, 150);
			
			obj.getVar("len33").set_vector( 0, 1);
		}
	}
	if (obj.getVar("id").get_vector(0) == 34)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 35)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 36)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local num = 0;
		local num1 = 150;
		local num2 = -150;
		if (obj.getDirection() == ENUM_DIRECTION_LEFT)
		{
			num = num1;
		}else{
			num = num2;
		}
		//local v1 = sq_GetAccel(startX, chrX + num, currentT, currentT, true);
		//local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		//local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		//obj.setCurrentPos(v1, v2, v3);
		obj.setCurrentPos(startX, startY, startZ);
		
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 4 && obj.getVar("len36").get_vector(0) == 0)
		{
			sq_SetShake(obj, 3, 280);
			
			obj.getVar("len36").set_vector( 0, 1);
		}
	}
	if (obj.getVar("id").get_vector(0) == 37)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 2 && obj.getVar("len37").get_vector(0) == 0)
		{
			sq_SetShake(obj, 1, 10);
			
			obj.getVar("len37").set_vector( 0, 1);
		}
		
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 38)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 4 && obj.getVar("len38").get_vector(0) == 0)
		{
			sq_SetShake(obj, 1, 10);
			
			obj.getVar("len38").set_vector( 0, 1);
		}
	}
	if (obj.getVar("id").get_vector(0) == 39)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 1 && obj.getVar("len39").get_vector(0) == 0)
		{
			sq_SetShake(obj, 1, 10);
			
			obj.getVar("len39").set_vector( 0, 1);
		}
		
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		//local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		//local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		//local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		//obj.setCurrentPos(v1, v2, v3);
		obj.setCurrentPos(startX, startY, startZ);
	}
	if (obj.getVar("id").get_vector(0) == 40)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 3 && obj.getVar("len40").get_vector(0) == 0)
		{
			sq_SetShake(obj, 1, 10);
			
			obj.getVar("len40").set_vector( 0, 1);
		}
		
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 41)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 42)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 43)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 4 && obj.getVar("len43").get_vector(0) == 0)
		{
			sq_SetShake(obj, 3, 320);
			
			obj.getVar("len43").set_vector( 0, 1);
		}
	}
	if (obj.getVar("id").get_vector(0) == 44)
	{
		local pAni = obj.getCurrentAnimation();
		local frameIndex = pAni.GetCurrentFrameIndex();
		if(frameIndex == 2 && obj.getVar("len44").get_vector(0) == 0)
		{
			sq_SetShake(obj, 1, 10);
			
			obj.getVar("len44").set_vector( 0, 1);
		}
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 45)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 46)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 47)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local v1 = sq_GetAccel(startX, chrX, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
	if (obj.getVar("id").get_vector(0) == 48)
	{
		local swordman = obj.getTopCharacter();
		swordman = sq_ObjectToSQRCharacter(swordman);
		
		local startX = obj.getXPos();
		local startY = obj.getYPos();
		local startZ = obj.getZPos();
		local chrX = swordman.getXPos();
		local chrY = swordman.getYPos();
		local chrZ = swordman.getZPos();
		
		local pAni = obj.getCurrentAnimation();
		local currentT = sq_GetCurrentTime(pAni);
		
		local num = 0;
		local num1 = 100;
		local num2 = -100;
		if (obj.getDirection() == ENUM_DIRECTION_LEFT)
		{
			num = num1;
		}else{
			num = num2;
		}
		
		local v1 = sq_GetAccel(startX, chrX + num, currentT, currentT, true);
		local v2 = sq_GetAccel(startY, chrY, currentT, currentT, true);
		local v3 = sq_GetAccel(startZ, chrZ, currentT, currentT, true);
		obj.setCurrentPos(v1, v2, v3);
	}
}


function onAttack_po_qq1741449942_SwordmanPassiveObj(obj,damager, boundingBox, isStuck)
{
	if (!obj)
		return 0;
		
	local attackBonusRate = obj.getVar("attack").get_vector(0);
		
}


function onKeyFrameFlag_po_qq1741449942_SwordmanPassiveObj(obj, flagIndex)
{
	local attackBonusRate = obj.getVar("attack").get_vector(0);
	
	return true;
}

function onEndCurrentAni_po_qq1741449942_SwordmanPassiveObj(obj)
{
	local attackBonusRate = obj.getVar("attack").get_vector(0);
	
	if (obj.getVar("id").get_vector(0) == 31)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 32)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 33)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 34)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 35)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 36)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 37)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 38)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 39)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 40)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 41)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 42)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 43)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 44)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 45)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 46)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 47)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
	if (obj.getVar("id").get_vector(0) == 48)
	{
		sq_SendDestroyPacketPassiveObject(obj);
	}
}



