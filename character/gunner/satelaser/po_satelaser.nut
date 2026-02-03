
function setCustomData_po_satelaser(obj, receiveData) {
	if (!obj) return;
	local index = receiveData.readDword();
	obj.getVar("skill").clear_vector();
	obj.getVar("skill").push_vector(index);
	switch (index) {
		case 54:
			local subState = receiveData.readDword();
			obj.getVar("subState").clear_vector();
			obj.getVar("subState").push_vector(subState);
			local chr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
			obj.setMapFollowParent(chr);
			obj.setMapFollowType(1);
			switch(subState){
				case 0:
					local attackBonusRateFirst = receiveData.readDword();
					local attackBonusRate = receiveData.readDword();
					local timeGap = receiveData.readDword();
					local time = receiveData.readDword();
					local secondaryCount = receiveData.readDword();
					local sizeRate = receiveData.readDword();
					local moveSpeed = sq_GetLevelData(chr, SKILL_GUNNER_SATELASER, 6, sq_GetSkillLevel(chr, SKILL_GUNNER_SATELASER));
					obj.getVar("attackBonusRateFirst").clear_vector();
					obj.getVar("attackBonusRateFirst").push_vector(attackBonusRateFirst);
					
					obj.getVar("attackBonusRate").clear_vector();
					obj.getVar("attackBonusRate").push_vector(attackBonusRate);
					
					obj.getVar("timeGap").clear_vector();
					obj.getVar("timeGap").push_vector(timeGap);
					
					obj.getVar("time").clear_vector();
					obj.getVar("time").push_vector(time);
					
					obj.getVar("secondaryCount").clear_vector();
					obj.getVar("secondaryCount").push_vector(secondaryCount);
					
					obj.getVar("sizeRate").clear_vector();
					obj.getVar("sizeRate").push_vector(sizeRate);
					
					obj.getVar("moveSpeed").clear_vector();
					obj.getVar("moveSpeed").push_vector(moveSpeed);
					sizeRate=100;
					local ani = obj.getCustomAnimation(0);
					ani.setImageRateFromOriginal(sizeRate.tofloat()/100, sizeRate.tofloat()/100); 
					ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate.tofloat()/100); 
					obj.setCurrentAnimation(ani);

					if (obj.isMyControlObject())obj.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
				break;
				case 1:
					local attackBonusRateFirst = receiveData.readDword();
					local sizeRate = receiveData.readDword();
					local ani = obj.getCustomAnimation(1);
					
					ani.setImageRateFromOriginal(sizeRate.tofloat()/100, sizeRate.tofloat()/100); 
					ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate.tofloat()/100); 
					obj.setCurrentAnimation(ani);

					obj.sq_PlaySound("SATELLITE_FIRE");
					
					local attackInfo = sq_GetCustomAttackInfo(obj,0);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRateFirst);
				
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_SetMyShake(obj,8,200);
				break;
				case 4:
					local attackBonusRate = receiveData.readDword();
					local timeGap = receiveData.readDword();
					local time = receiveData.readDword();
					local num = receiveData.readDword();
					local secondaryCount = receiveData.readDword();
					local sizeRate = receiveData.readDword();
					obj.getVar("num").clear_vector();
					obj.getVar("num").push_vector(num);
					obj.getVar("timeGap").clear_vector();
					obj.getVar("timeGap").push_vector(timeGap);
					obj.getVar("time").clear_vector();
					obj.getVar("time").push_vector(time);
					obj.getVar("attackBonusRate").clear_vector();
					obj.getVar("attackBonusRate").push_vector(attackBonusRate);
					obj.getVar("secondaryCount").clear_vector();
					obj.getVar("secondaryCount").push_vector(secondaryCount);
					obj.getVar("sizeRate").clear_vector();
					obj.getVar("sizeRate").push_vector(sizeRate);
					
					local ani = obj.getCustomAnimation(4);
					ani.setImageRateFromOriginal(sizeRate.tofloat()/100, sizeRate.tofloat()/100); 
					ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate.tofloat()/100); 
					sq_SetAttackBoundingBoxSizeRate(ani, 0.0, 0.0, 0.0);
					obj.setCurrentAnimation(ani);

					local moveSpeed = sq_GetLevelData(chr, SKILL_GUNNER_SATELASER, 6, sq_GetSkillLevel(chr, SKILL_GUNNER_SATELASER));
					local frequency=500.0/(moveSpeed.tofloat()/100.0);
					obj.setTimeEvent(4,frequency.tointeger(),0,false);
					
					//local attackInfo = sq_GetCustomAttackInfo(obj, 46);
					//sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
					//sq_SetCurrentAttackInfo(obj, attackInfo);
					//obj.sq_AddObjectParticleCreater("particle/satelaserburn.ptl");
				break;
			}
		break;
		default:
		break;
	}
};


function onTimeEvent_po_satelaser(obj, timeEventIndex, timeEventCount) {
	if (!obj) return false;
	local index = obj.getVar("skill").get_vector(0);
	switch (index) {
		case 54:
			if(timeEventIndex == 1){
				obj.resetHitObjectList();
			}else if(timeEventIndex == 2){
				local stage = sq_GetGlobaludpModuleStage();
				if(!stage) return false;
				local mapIndex = sq_GetMapIndex(stage);
				local last_map=obj.getVar("currentMap").get_vector(0);
				if(mapIndex != last_map){
					obj.getVar("currentMap").clear_vector();
					obj.getVar("currentMap").push_vector(mapIndex);
					local attackBonusRate=obj.getVar("attackBonusRate").get_vector(0);
					local attackInfo = sq_GetCustomAttackInfo(obj, 0);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
					sq_SetCurrentAttackInfo(obj, attackInfo);
				}
			}else if(timeEventIndex == 3){
				local sizeRate=obj.getVar("sizeRate").get_vector(0);
				local randomAni = "passiveobject/overwrite_skill/gunner/satelaser/animation/groundember_01.ani";
				local pooledObj = CreateAniRate(obj,randomAni,ENUM_DRAWLAYER_BOTTOM,obj.getXPos(),obj.getYPos(),obj.getZPos(),sizeRate.tofloat()/100.0,100.0);
			}else if(timeEventIndex == 4){
				local sizeRate=obj.getVar("sizeRate").get_vector(0);
				local randomAni = "passiveobject/overwrite_skill/gunner/satelaser/animation/satelaserburn.ani";
				local pooledObj = CreateAniRate(obj,randomAni,ENUM_DRAWLAYER_BOTTOM,obj.getXPos(),obj.getYPos(),obj.getZPos(),sizeRate.tofloat()/100.0,182.0);
			}
		break;
	}
};


function setState_po_satelaser(obj, state, datas) {
	if (!obj) return;
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(state);
	local index = obj.getVar("skill").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	switch (index) {
		case 54:
			switch (state)
			{
				//on case 10,do nothing,waiting for the end of current animation
				case 11:
					local secondaryCount=obj.getVar("secondaryCount").get_vector(0);
					local sizeRate=obj.getVar("sizeRate").get_vector(0);
					local timeGap=obj.getVar("timeGap").get_vector(0);
					local time=obj.getVar("time").get_vector(0);
					local attackBonusRate=obj.getVar("attackBonusRate").get_vector(0);
					obj.getVar("timeGap").clear_vector();
					obj.getVar("timeGap").push_vector(timeGap);
					obj.getVar("time").clear_vector();
					obj.getVar("time").push_vector(time);
					obj.getVar("attackBonusRate").clear_vector();
					obj.getVar("attackBonusRate").push_vector(attackBonusRate);
					local ani = obj.getCustomAnimation(2);
					local atkSize=1.6;
					ani.setImageRateFromOriginal(sizeRate.tofloat()/100.0, sizeRate.tofloat()/100.0); 
					ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate.tofloat()/100.0); 
					sq_SetAttackBoundingBoxSizeRate(ani, atkSize*(sizeRate.tofloat()/100.0), atkSize*(sizeRate.tofloat()/100.0), atkSize*(sizeRate.tofloat()/100.0));
					obj.setCurrentAnimation(ani);
					obj.sq_PlaySound("SATELLITE_LOOP");
					local attackInfo = sq_GetCustomAttackInfo(obj, 0);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
					sq_SetCurrentAttackInfo(obj, attackInfo);	
					obj.getVar("subState").clear_vector();
					obj.getVar("subState").push_vector(2);
	
					local stage = sq_GetGlobaludpModuleStage();
					local mapIndex = sq_GetMapIndex(stage);
					obj.getVar("currentMap").clear_vector();
					obj.getVar("currentMap").push_vector(mapIndex);
					obj.setTimeEvent(2,300,0,false);

					for(local i=1;i<=secondaryCount;i++){
						sq_BinaryStartWrite();
						sq_BinaryWriteDword(54);
						sq_BinaryWriteDword(4);
						sq_BinaryWriteDword(attackBonusRate); 
						sq_BinaryWriteDword(timeGap); 
						sq_BinaryWriteDword(time); 
						sq_BinaryWriteDword(i); //num
						sq_BinaryWriteDword(secondaryCount); //num
						sq_BinaryWriteDword(sizeRate); //size
						//sq_SendCreatePassiveObjectPacket(obj, 24322, 0, 0, 0, 0, obj.getDirection());
						sq_SendCreatePassiveObjectPacketPos(pChr, 24322, 0, x, y, 0);
					}
					obj.setTimeEvent(1,timeGap/secondaryCount,0,false);
	
					local moveSpeed = obj.getVar("moveSpeed").get_vector(0);
					local frequency=500.0/(moveSpeed.tofloat()/100.0);
					obj.setTimeEvent(3,frequency.tointeger(),0,false);
					//obj.sq_AddObjectParticleCreater("particle/satelaserburnmain.ptl");
				break;
				case 13:
					local subState=obj.getVar("subState").get_vector(0);
					if(subState==2){
						local ani = obj.getCustomAnimation(3);
						obj.setCurrentAnimation(ani);
						obj.sq_PlaySound("SATELLITE_BEAM_FADEOUT");
					}else if(subState==4){
						local ani = obj.getCustomAnimation(5);
						obj.setCurrentAnimation(ani);
						obj.sq_PlaySound("SATELLITE_BEAM_FADEOUT");
					}
				break;
			}
		break;
	}
};


function procAppend_po_satelaser(obj) {
	if (!obj) return;
	local index = obj.getVar("skill").get_vector(0);
	switch (index) {
	case 54:
		local subState = obj.getVar("subState").get_vector(0);
		local pChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
		local state = obj.getState(); 
		local timeGap = obj.getVar("timeGap").get_vector(0);
		local time = obj.getVar("time").get_vector(0);
		if (subState == 2 && state == 11) {
			local frameIndex = sq_GetCurrentFrameIndex(obj);
			if (frameIndex >= 0 && !obj.getVar().getBool(0)) {
				local attackBonusRateFirst = obj.getVar("attackBonusRateFirst").get_vector(0);
				local attackBonusRate = obj.getVar("attackBonusRate").get_vector(0);
				local timeGap = obj.getVar("timeGap").get_vector(0);
				local time = obj.getVar("time").get_vector(0);
				local sizeRate = obj.getVar("sizeRate").get_vector(0);
				local sizeOriginal=1.6;
				sizeRate=sizeOriginal*sizeRate;
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(54);
				sq_BinaryWriteDword(1); 
				sq_BinaryWriteDword(attackBonusRateFirst); 
				sq_BinaryWriteDword(sizeRate.tointeger()); 
				sq_SendCreatePassiveObjectPacket(obj, 24322, 0, 0, 0, 0, obj.getDirection());
				obj.getVar().setBool(0, true); 
			}
		}
		if (subState == 4) {
			local baseRadius = 225;
			local baseAxisMagnifyRate = 112.5;
			local secondaryCount = obj.getVar("secondaryCount").get_vector(0);
			local sizeRate = obj.getVar("sizeRate").get_vector(0);
			local pAni = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(pAni);
			if (currentT >= time) {
				obj.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, ""); 
			}
			local num = obj.getVar("num").get_vector(0);
			local timeGap = obj.getVar("timeGap").get_vector(0);
			local direction = obj.getDirection(); 
			local currentT = sq_GetObjectTime(obj); 
			local currentSpeedRate = 1.0; 
			local defaultRoundTime = timeGap; 
			local radius = 200 * (sizeRate.tofloat() / 100); 
			local base100Angle = (0 + (num * (360 / secondaryCount))) * 100; 

			if (pChr && !obj.getVar().getBool(0)) {
				local mainObj = pChr.getVar("satelaserMain").get_obj_vector(0);
				obj.getVar().clear_obj_vector(mainObj)
				obj.getVar().push_obj_vector(mainObj);
				obj.getVar().setBool(0, true);
			}

			local mainObj = obj.getVar().get_obj_vector(0);
			if (mainObj) {
				local baseX = mainObj.getXPos(); 
				local baseY = mainObj.getYPos();
				obj.getVar("baseX").clear_vector();
				obj.getVar("baseY").clear_vector();
				obj.getVar("baseX").push_vector(baseX);
				obj.getVar("baseY").push_vector(baseY);
			}
			local baseY = obj.getVar("baseY").get_vector(0); 
			local baseX = obj.getVar("baseX").get_vector(0); 

			local current100Angle = (base100Angle + (36000 * currentSpeedRate * currentT / defaultRoundTime)) % 36000; 
			local angle = (current100Angle.tofloat() / 100.0); 
			local disMovLen = radius * sq_CosTable(angle.tointeger()); 
			local mov_x = sq_GetDistancePos(baseX, sq_GetOppositeDirection(obj.getDirection()), disMovLen.tointeger()); 
			local axisMagnifyRate = 25 * (sizeRate.tofloat() / 100); 
			local upMovLen = radius * sq_SinTable(angle.tointeger()) * axisMagnifyRate / 100;
			local mov_y = baseY + upMovLen.tointeger(); 

			sq_setCurrentAxisPos(obj, 0, mov_x);
			sq_setCurrentAxisPos(obj, 1, mov_y);

			break;
		} else if (subState == 2) {

			if (obj && pChr && !obj.getVar("satelaserMainObj").getBool(0)) {
				pChr.getVar("satelaserMain").clear_obj_vector(obj);
				pChr.getVar("satelaserMain").push_obj_vector(obj);
				obj.getVar("satelaserMainObj").setBool(0, true);
			}
			local Target = sq_GetMapStrongestEnemyTarget(obj);
			if (Target) {
				local XDistance = obj.getXDistance(Target);
				local YDistance = obj.getYDistance(Target);
				
				if(!isSameObject(obj.getVar("enemy").getObject(0),Target) || !obj.getVar("update").getBool(0)){
					obj.getVar("enemy").setObject(0,Target);
					obj.getVar("moveParam").clear_vector();
					obj.getVar("moveParam").push_vector(obj.getXPos());
					obj.getVar("moveParam").push_vector(obj.getYPos());
					obj.getVar("moveParam").push_vector(Target.getXPos());
					obj.getVar("moveParam").push_vector(Target.getYPos());
					local moveSpeed=obj.getVar("moveSpeed").get_vector(0);
					local total_time=0;
					if(XDistance > YDistance){
						total_time=XDistance.tofloat()*6.0/(moveSpeed.tofloat()/100.0);
					}else{
						total_time=YDistance.tofloat()*12.0/(moveSpeed.tofloat()/100.0);
					}
					obj.getVar("moveParam").push_vector(total_time.tointeger());
					obj.getVar("moveParam").push_vector(sq_GetObjectTime(obj));
					obj.getVar("update").setBool(0, true);
				}
				
				local startX=obj.getVar("moveParam").get_vector(0); 
				local startY=obj.getVar("moveParam").get_vector(1); 
				local endX=obj.getVar("moveParam").get_vector(2); 
				local endY=obj.getVar("moveParam").get_vector(3); 
				local end_time=obj.getVar("moveParam").get_vector(4); 
				local startT=obj.getVar("moveParam").get_vector(5); 
				local currentT = sq_GetObjectTime(obj);
				local sizeRate=obj.getVar("sizeRate").get_vector(0);
				
				if((currentT-startT).tofloat()>=end_time.tofloat()*1.05 && (XDistance.tofloat()>150.0*(sizeRate.tofloat()/100.0) || YDistance.tofloat()>75.0*(sizeRate.tofloat()/100.0))) 
					obj.getVar("update").setBool(0, false);
				if(obj.getVar("update").getBool(0)){
					local dstx = sq_GetUniformVelocity(startX, endX, currentT-startT, end_time);
					local dsty = sq_GetUniformVelocity(startY, endY, currentT-startT, end_time);
					sq_setCurrentAxisPos(obj, 0, dstx);
					sq_setCurrentAxisPos(obj, 1, dsty);
				}
			}
			local pAni = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(pAni);
			if (currentT >= time) {
				obj.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, ""); 
			}
		}
		break;
	}
};

function onEndCurrentAni_po_satelaser(obj) {
	if (!obj) return;
	local index = obj.getVar("skill").get_vector(0);
	switch (index) {
		case 54:
			local state = obj.getState(); 
			local subState = obj.getVar("subState").get_vector(0);
			switch (state) {
				case 10:
					if (obj.isMyControlObject()){
						obj.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
					}
				break;
				case 13:
					if (obj.isMyControlObject()){
						sq_SendDestroyPacketPassiveObject(obj); 
					}
				break;
				default:
					if (obj.isMyControlObject() && subState ==1){ //Destroy the Dust Obj
						sq_SendDestroyPacketPassiveObject(obj); 
					}
				break;
			}
		break;
	}
};

function onAttack_po_satelaser(obj, damager, boundingBox, isStuck){
	if(!obj) return;

	local index = obj.getVar("skill").get_vector(0);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());

	switch(index)
	{
		case 54:
			if(parentChr && damager && damager.isObjectType(OBJECTTYPE_ACTIVE))
			{
				damager = sq_GetCNRDObjectToActiveObject(damager);
				local decreaseLight = sq_GetLevelData(parentChr, SKILL_GUNNER_SATELASER, 8, sq_GetSkillLevel(parentChr, SKILL_GUNNER_SATELASER));
				if (!damager.isDead() &&  !CNSquirrelAppendage.sq_IsAppendAppendage(damager, "character/gunner/satelaser/ap_satelaser.nut") && decreaseLight!=0)
				{
					local last_time = sq_GetLevelData(parentChr, SKILL_GUNNER_SATELASER,9, sq_GetSkillLevel(parentChr, SKILL_GUNNER_SATELASER));
					local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, parentChr, SKILL_GUNNER_SATELASER, false,  "character/gunner/satelaser/ap_satelaser.nut",false);
					local change_appendage = appendage.sq_getChangeStatus("changeStatus");
					if(!change_appendage)
						change_appendage = appendage.sq_AddChangeStatus("changeStatus",damager, parentChr, last_time, CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_LIGHT, false, decreaseLight);
				}
			}
		break;
	}
};