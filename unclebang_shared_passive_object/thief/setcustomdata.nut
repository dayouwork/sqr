//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////

function setCustomData_po_thief_shared_rogue(obj, receiveData) {
	if (!obj) return;

	local type = receiveData.readDword();
	local id = receiveData.readDword();
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	obj.getVar("type").clear_vector();
	obj.getVar("type").push_vector(type);
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local pAni = obj.getCurrentAnimation();

	switch (type) {
	case 1:
		switch (id) {
		case 0: //hurricane knife
			local bonusRate = receiveData.readDword();
			
			local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/hurricane/hurricaneknife/knife_knife.ani"); 
			obj.setCurrentAnimation(ani);

			local attackInfo = sq_GetCustomAttackInfo(obj, 0);
			sq_SetCurrentAttackInfo(obj, attackInfo);

			local pAttack = sq_GetCurrentAttackInfo(obj);
			local attackBonusRate = parentChr.sq_GetBonusRateWithPassive(SKILL_DEATHHURRICANE, -1, 0, bonusRate.tofloat()/100.0);
			sq_SetCurrentAttackBonusRate(pAttack, attackBonusRate);

			local skillLevel = sq_GetSkillLevel(parentChr, SKILL_DEATHHURRICANE);
			local bleedingRate = sq_GetLevelData(parentChr, SKILL_DEATHHURRICANE, 1, skillLevel);
			local bleedingLevel = sq_GetLevelData(parentChr, SKILL_DEATHHURRICANE, 2, skillLevel);
			local bleedingTime = sq_GetLevelData(parentChr, SKILL_DEATHHURRICANE, 3, skillLevel);
			local bleedingDamage = parentChr.sq_GetPowerWithPassive(SKILL_DEATHHURRICANE, -1, 4, -1, 1.0);
			sq_SetChangeStatusIntoAttackInfo(pAttack, 0, ACTIVESTATUS_BLEEDING, bleedingRate, bleedingLevel, bleedingTime, bleedingDamage);

			local size = 1.0;
			local sizeRate = sq_GetIntData(parentChr, SKILL_DEATHHURRICANE, 1);
			sizeRate = sizeRate.tofloat() / 100.0;
			ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
			sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);

			local knifeCountOrder = receiveData.readDword();
			local angle = (knifeCountOrder%12)*30;
			local rotate=angle;
			if(rotate%90 > 0){
				if( -sq_Sin( sq_ToRadian(angle.tofloat()) ) / sq_Cos( sq_ToRadian(angle.tofloat()) ) > 0)
					rotate=angle+(angle%60==0 ? 30:20);
				else
					rotate=angle -(angle%60==0 ? 30:20);
			}
			angle = angle.tofloat();
			obj.sq_SetMoveParticle("Particle/1_rogue/hurricane/hurricaneknife.ptl", angle, 0.0);
			obj.setCustomRotate(true,-sq_ToRadian(rotate.tofloat()));
		break;
		case 4: //hurricane loop hitend
			local hitbleed_level = receiveData.readDword();
			local size = receiveData.readDword();
			local attackGap = receiveData.readDword();
			local hitEndUpForce = receiveData.readDword();
			local lastTime = receiveData.readDword();
			local hitendRiseTime = receiveData.readDword();
			local bonusRate = receiveData.readDword();
			local aniSpeed = receiveData.readDword();
			
			obj.getVar("hitbleed").clear_vector();
			obj.getVar("hitbleed").push_vector(hitbleed_level);
			obj.getVar("size").clear_vector();
			obj.getVar("size").push_vector(size);
			obj.getVar("attackGap").clear_vector();
			obj.getVar("attackGap").push_vector(attackGap);
			obj.getVar("hitEndUpForce").clear_vector();
			obj.getVar("hitEndUpForce").push_vector(hitEndUpForce);
			obj.getVar("lastTime").clear_vector();
			obj.getVar("lastTime").push_vector(lastTime);
			obj.getVar("hitendRiseTime").clear_vector();
			obj.getVar("hitendRiseTime").push_vector(hitendRiseTime);
			obj.getVar("bonusRate").clear_vector();
			obj.getVar("bonusRate").push_vector(bonusRate);
			obj.getVar("aniSpeed").clear_vector();
			obj.getVar("aniSpeed").push_vector(aniSpeed);
			
			sq_moveWithParent(parentChr, obj);
		break;
		case 5: //excelstrike hitend
			local hitEndCount = receiveData.readDword();
			local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/excelstrike/excelstrikehitlb.ani"); 
			obj.setCurrentAnimation(ani);

			local attackInfo = sq_GetCustomAttackInfo(parentChr, 23);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 47, 4);

			//obj.setCurrentDirection(sq_GetOppositeDirection(parentChr.getDirection()));
			//sq_moveWithParent(parentChr, obj);
			hitEndCountDecrease(parentChr);
		break;
		case 6: //doublepierce hitend
			local hitEndCount = receiveData.readDword();
			local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/doublepierce/doublepiercehitendeff_atk01.ani"); 
			obj.setCurrentAnimation(ani);

			local attackInfo = sq_GetCustomAttackInfo(parentChr, 28);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 27, 3);
			hitEndCountDecrease(parentChr);
		break;
		case 7:  //lightningarrow hitend
			local hitEndCount = receiveData.readDword();
			local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/lightningarrow/inazmakick_hitend_pow.ani"); 
			obj.setCurrentAnimation(ani);

			local attackInfo = sq_GetCustomAttackInfo(obj, 1);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 45, 8);
			hitEndCountDecrease(parentChr);

			local size = 1.0;
			local skill_level = sq_GetSkillLevel(parentChr, 45);
			local sizeRate = sq_GetLevelData(parentChr, 45, 4, skill_level);
			sizeRate = sizeRate.tofloat() / 100.0;
			ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
			sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);
		break;
		case 8: //verticalspiralex hitend
			local hitEndCount = receiveData.readDword();
			local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/verticalspiralex/asheexpa_light_a.ani"); 
			obj.setCurrentAnimation(ani);

			local attackInfo = sq_GetCustomAttackInfo(obj, 2);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 75, 2);
			hitEndCountDecrease(parentChr);

			local size = 1.0;
			local skill_level = sq_GetSkillLevel(parentChr, 75);
			local sizeRate = sq_GetLevelData(parentChr, 75, 3, skill_level);
			sizeRate = sizeRate.tofloat() / 100.0;
			ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
			sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);
			THals_ani(obj, "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/verticalspiralex/asheexpb_f_a.ani", 0, 0, 0,sizeRate*100.0, 1.0, 0, 0, 0);
			
			obj.sq_PlaySound("VERTICAL_SPIRALEX_HITEND");
		break;
		case 9: //chainsawex hitend
			local hitEndCount = receiveData.readDword();
			local hitNum = receiveData.readDword();
			local timeGap = receiveData.readDword();
			local pAniDelay= receiveData.readDword();
			
			obj.getVar("hitNum").clear_vector();
			obj.getVar("hitNum").push_vector(hitNum);
			obj.getVar("timeGap").clear_vector();
			obj.getVar("timeGap").push_vector(timeGap);
			obj.setTimeEvent(0, pAniDelay / 4, 4, false);
			obj.setTimeEvent(1,hitNum*timeGap, 1, false);
			
			local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/chainsawexhitend/chainsawexhitendfinish.ani"); 
			obj.setCurrentAnimation(ani);
			
			local aniSpeed = (sq_GetDelaySum(ani).tofloat() /pAniDelay.tofloat() ) * 100.0;
			ani.setSpeedRate(aniSpeed);
			
			local attackInfo = sq_GetCustomAttackInfo(obj, 3);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			setHitEndAttackBonusRate(obj, 9, 9 + hitEndCount, 76, 8);
			
			local size = 1.0;
			local sizeRate = 100;
			sizeRate = sizeRate.tofloat() / 100.0;
			ani.setImageRateFromOriginal(size * sizeRate, size * sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(size * sizeRate);
			sq_SetAttackBoundingBoxSizeRate(ani, size * sizeRate, size * sizeRate, size * sizeRate);
			
			obj.sq_PlaySound("CHAINSAWEX_HITEND");
		break;
		case 10: //chainsaw
			local hitbleed_level = receiveData.readDword();
			local bonusRate = receiveData.readDword();
			local aniSpeed = receiveData.readDword();
			local chainsawType = receiveData.readDword();
			
			obj.getVar("hitbleed").clear_vector();
			obj.getVar("hitbleed").push_vector(hitbleed_level);
			obj.getVar("aniSpeed").clear_vector();
			obj.getVar("aniSpeed").push_vector(aniSpeed);
			obj.getVar("chainsawType").clear_vector();
			obj.getVar("chainsawType").push_vector(chainsawType);
			
			if(hitbleed_level==0)
				sq_moveWithParent(parentChr, obj);
			switch(chainsawType){
				case 21:
					obj.setCurrentDirection(parentChr.getDirection());
					local ani = parentChr.sq_GetCustomAni(CUSTOM_ANI_RORENTOCUT_ILLUSION_1);
					parentChr.sq_SetCurrentTimeByFrame(ani,0);
					
					ani.setSpeedRate(aniSpeed.tofloat());
					local speed_delay = ani.getDelaySum(false);
					obj.getVar("totalTime").clear_vector();
					obj.getVar("totalTime").push_vector((speed_delay.tofloat()/4*3).tointeger());
					obj.setCurrentAnimation(ani);
					
					local attackInfo = sq_GetCustomAttackInfo(parentChr, 16);
					local attackBonusRate = parentChr.sq_GetBonusRateWithPassive(41, -1, 0, bonusRate.tofloat()/100.0);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					
					local attackNum=sq_GetLevelData(parentChr, 41, 1, sq_GetSkillLevel(parentChr, 41));
					obj.setTimeEvent(0, speed_delay/attackNum/2, attackNum, false);
					
					obj.sendStateOnlyPacket(10);
				break;
				case 22:
					obj.setCurrentDirection(parentChr.getDirection());
					local ani = parentChr.sq_GetCustomAni(CUSTOM_ANI_RORENTOCUT_ILLUSION_2);
					parentChr.sq_SetCurrentTimeByFrame(ani,0);
					
					ani.setSpeedRate(aniSpeed.tofloat());
					local speed_delay = ani.getDelaySum(false);
					obj.getVar("totalTime").clear_vector();
					obj.getVar("totalTime").push_vector((speed_delay.tofloat()/4*3).tointeger());
					obj.setCurrentAnimation(ani);
					
					local attackInfo = sq_GetCustomAttackInfo(parentChr, 16);
					local attackBonusRate = parentChr.sq_GetBonusRateWithPassive(41, -1, 2, bonusRate.tofloat()/100.0);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					
					local attackNum=sq_GetLevelData(parentChr, 41, 3, sq_GetSkillLevel(parentChr, 41));
					obj.setTimeEvent(0, speed_delay/attackNum/2, attackNum, false);
					
					obj.sendStateOnlyPacket(11);
				break;
			}
		break;
		case 11: //vanishingillusion
			local subType = receiveData.readDword();
			obj.getVar("subType").push_vector(subType);
			if(subType==10){
				local attackBonusRate = receiveData.readDword();
				local aniSpeed = receiveData.readDword();
				
				local ani = sq_CreateAnimation("", "passiveobject/unclebang_shared_passive_object/thief/animation/1_rogue/vanishingillusion/illusiondummy.ani"); 
				local size = 1.0;
				local sizeRate = sq_GetIntData(parentChr,SKILL_THIEF_VANISHINGILLUSION,1);
				sizeRate = sizeRate.tofloat() / 100.0;
				ani.setImageRateFromOriginal(size, size);
				sq_SetAttackBoundingBoxSizeRate(ani, size, size * sizeRate, size);
				ani.setSpeedRate(aniSpeed.tofloat());
				obj.setCurrentAnimation(ani);
				
				local attackInfo = sq_GetCustomAttackInfo(obj, 6);
				sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
				sq_SetCurrentAttackInfo(obj, attackInfo);
				
				local speed_delay = ani.getDelaySum(false);
				local attackNum=sq_GetIntData(parentChr,SKILL_THIEF_VANISHINGILLUSION,6);
				obj.setTimeEvent(0, speed_delay /attackNum, attackNum, false);
			}else if(subType==11){
				local aniIndex = receiveData.readDword();
				local aniSpeed = receiveData.readDword();
				local ani = parentChr.sq_GetCustomAni(aniIndex);
				sq_Rewind(ani);
				ani.setSpeedRate(aniSpeed.tofloat());
				obj.setCurrentAnimation(ani);
				
				switch(aniIndex){
					case CUSTOM_ANI_VANISHINGILLUSION_TYPEA_00:
						if(obj.isMyControlObject()){
							parentChr.sq_StartWrite();
							parentChr.sq_WriteDword(1);
							parentChr.sq_WriteDword(11); 
							parentChr.sq_WriteDword(11);
							parentChr.sq_WriteDword(CUSTOM_ANI_VANISHINGILLUSION_TYPEA_01);
							parentChr.sq_WriteDword(aniSpeed);
							sq_SendCreatePassiveObjectPacketPos(parentChr, 24346, 0, x, y, z);
						}
						break;
					case CUSTOM_ANI_VANISHINGILLUSION_TYPEB_00:
						if(obj.isMyControlObject()){
							parentChr.sq_StartWrite();
							parentChr.sq_WriteDword(1);
							parentChr.sq_WriteDword(11); 
							parentChr.sq_WriteDword(11);
							parentChr.sq_WriteDword(CUSTOM_ANI_VANISHINGILLUSION_TYPEB_01);
							parentChr.sq_WriteDword(aniSpeed);
							sq_SendCreatePassiveObjectPacketPos(parentChr, 24346, 0, x, y, z);
							
							parentChr.sq_StartWrite();
							parentChr.sq_WriteDword(1);
							parentChr.sq_WriteDword(11); 
							parentChr.sq_WriteDword(11);
							parentChr.sq_WriteDword(CUSTOM_ANI_VANISHINGILLUSION_TYPEB_02);
							parentChr.sq_WriteDword(aniSpeed);
							sq_SendCreatePassiveObjectPacketPos(parentChr, 24346, 0, x, y, z);
						}
						break;
					case CUSTOM_ANI_VANISHINGILLUSION_TYPEC_00:
						if(obj.isMyControlObject()){
							parentChr.sq_StartWrite();
							parentChr.sq_WriteDword(1);
							parentChr.sq_WriteDword(11); 
							parentChr.sq_WriteDword(11);
							parentChr.sq_WriteDword(CUSTOM_ANI_VANISHINGILLUSION_TYPEC_01);
							parentChr.sq_WriteDword(aniSpeed);
							sq_SendCreatePassiveObjectPacketPos(parentChr, 24346, 0, x, y, z);
						}
						break;
				}
			}
		break;
		}
	break;
	}
}

function THals_ani(obj, aniFilename, x, y, z, imageSizeRate, SpeedRate, imageAngle, moveWithParent, imageLayer) {
	local ani = sq_CreateAnimation("", aniFilename);

	local pooledObj = sq_CreatePooledObject(ani, true);
	local distanceXPos = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), x);
	pooledObj.setCurrentPos(distanceXPos, obj.getYPos() + y, obj.getZPos() + z);
	pooledObj.setCurrentDirection(obj.getDirection());

	local size = 1.0;
	imageSizeRate = imageSizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size * imageSizeRate, size * imageSizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(size * imageSizeRate);

	ani.setSpeedRate(100.0 * SpeedRate);

	local angle = imageAngle;
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat()));

	if (moveWithParent == 1) {
		sq_moveWithParent(obj, pooledObj);
	}
	if (imageLayer == 2) {
		sq_ChangeDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	}
	if (imageLayer == 1) {
		sq_ChangeDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	}
	if (imageLayer == 0) {
		sq_ChangeDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	}
	sq_AddObject(obj, pooledObj, 2, false);
	obj.getVar("aniobj").push_obj_vector(pooledObj);
}

function removeAni(obj) {
	local var = obj.getVar("aniobj");
	local aniObjCount = var.get_obj_vector_size();
	for (local i = 0; i < aniObjCount; i++) {
		local aniObj = var.get_obj_vector(i);
		if (aniObj) aniObj.setValid(false);
	}
	obj.getVar("aniobj").clear_obj_vector();
}