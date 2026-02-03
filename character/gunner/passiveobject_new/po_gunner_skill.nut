

function setCustomData_po_gunner_skill(obj, receiveData)
{
	if(!obj) return;
	local Id = receiveData.readDword();
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	obj.getVar("po_id").clear_vector();
	obj.getVar("po_id").push_vector(Id);
	switch (Id)
	{
		case 0:
			local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/interlocksatellite/interlocksatellitegatling.ani");
			obj.setCurrentAnimation(ani);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(12, -1, 3, 2.0);
			local attackPower = pChrOBJ.sq_GetPowerWithPassive(12, -1, 0, -1, 2.0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonus);
			sq_SetCurrentAttackPower(attackInfo, attackPower);
			local pAni = obj.getCurrentAnimation();
			local count = sq_GetIntData(pChrOBJ, 12, 0);
			local delay = pAni.getDelaySum(false);
			local interval = delay.tointeger() / count.tointeger();
			obj.setTimeEvent(2, (interval- 2).tointeger() , count, true);
			obj.setTimeEvent(1, 620 / 18, 18, true);
		break;
		case 1:
			local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/interlocksatellite/steyrheavyrifle/interlocksatellite_elec_trail_export.ani");
			obj.setCurrentAnimation(ani);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 1);
			local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(40, -1, 3, 1.0);
			local attackPower = pChrOBJ.sq_GetPowerWithPassive(40, -1, 0, 3, 1.0);
			local count = sq_GetIntData(pChrOBJ, 40, 6).tofloat();
			if(count <= 0) count = 1.0;
			local expBonus = pChrOBJ.sq_GetBonusRateWithPassive(40, -1, 4, count);
			local expPower = pChrOBJ.sq_GetPowerWithPassive(40, -1, 1, 4, count);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonus + expBonus);
			sq_SetCurrentAttackPower(attackInfo, attackPower + expPower);
			local pAni = obj.getCurrentAnimation();
			local delay = pAni.getDelaySum(0, 11);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(750);
			obj.getVar("pos").push_vector(200);
			gunner_als(obj, "character/gunner/effect/animation/interlocksatellite/steyrheavyrifle/interlocksatellite_electricity_sub_export_01.ani", 0, 1, 0, 0, 100, 0, 1, 1.3, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 2:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(10);
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
			sq_SetPause(obj, PAUSETYPE_OBJECT, 500);
		break;
		case 3:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(10);
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
		break;
		case 4:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(10);
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
		break;
		case 5:
			local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/gmagnetic/holdingbullet/atg_magnetic_fire_front02.ani");
			obj.setCurrentAnimation(ani);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 5);
			local Skilllevel = sq_GetSkillLevel(pChrOBJ, SKILL_GMagnetic);
			local rate = 1.0 + sq_GetLevelData(pChrOBJ, SKILL_GMagnetic, 0, Skilllevel).tofloat() / 100;
			local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(79, -1, 0, rate);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonus);
		break;
		case 6:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(10);
			obj.getVar("dis").clear_vector();
			obj.getVar("dis").push_vector(receiveData.readDword());
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
		break;
		case 100:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstinger_missile_mainnormal.ani"));
			local angle = 44;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(250);
			obj.getVar("pos").push_vector(120);
			obj.setTimeEvent(6, 100, 1, false);
		break;
		case 101:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstinger_missile_mainnormal.ani"));
			local angle = -90;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstinger_reignite_normal.ani", 0, 1, 0, 0, 100, 0, 1, 1.0, 0);
		break;
		case 102:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstingerboom_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 6);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 75);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 75, 0, level)*30;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(75, 6);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstingerboombottom_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 103:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstinger_missile_mainnormal.ani"));
			local angle = 44;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(250);
			obj.getVar("pos").push_vector(120);
			obj.setTimeEvent(8, 100, 1, false);
		break;
		case 104:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstinger_missile_mainnormal.ani"));
			local angle = -90;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstinger_reignite_normal.ani", 0, 1, 0, 0, 100, 0, 1, 1.0, 0);
		break;
		case 105:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstingerboom_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 6);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 108);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 108, 0, level)*5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(108, 7);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/stinger/105lvequipment/105lvequipment_newstingerboombottom_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 106:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunition_core_sphere_intension.ani"));
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(250);
			obj.getVar("pos").push_vector(150);
			obj.setTimeEvent(15, 150, 1, false);
		break;
		case 107:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/msc7/talisman/missile_01.ani"));
			local angle = 30;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(360);
			obj.getVar("pos").push_vector(50);
		break;
		case 108:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/msc7/talisman/explosion_08.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 7);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 232);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 232, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 232, 2, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/msc7/talisman/explosion_mldrs-95missilebboombottom_00.ani", 0, -1, -280, 0, size, 0, 1, 1.0, 0);
			obj.setTimeEvent(11, 30, 30, false);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 109:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atsolasystem/solasystemenergeball_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 71);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 71, 0, level)/2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(71, 9);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			local sizemove = pChrOBJ.sq_GetIntData(71, 9)-100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(250+sizemove);
			obj.getVar("pos").push_vector(75);
			obj.setTimeEvent(12, 30, 30, false);
			obj.setTimeEvent(13, 155, 1, false);
		break;
		case 110:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atsolasystem/solasystemenergeballex_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 71);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 71, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(71, 9);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atsolasystem/solasystemenergeballexbottom_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 111:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunition_core_sphere_intension.ani"));
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(250);
			obj.getVar("pos").push_vector(150);
			obj.setTimeEvent(16, 150, 1, false);
		break;
		case 112:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atsolasystem/solasystemreinforceshootfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 9);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 71);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 71, 0, level)/5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(71, 9);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atsolasystem/solasystemreinforceshootbottom_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(14, 30, 20, false)
		break;
		case 113:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunitioncorestart_intension_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 234);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 234, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(234, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(17, 30, 30, false);
			obj.setTimeEvent(18, 700, 1, false);
		break;
		case 114:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunitioncoreloop_intension_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 234);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 234, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(234, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(19, 50, 30, false);
			obj.setTimeEvent(20, 1500, 1, false);
		break;
		case 115:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunitioncoreend_intension_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 234);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 234, 1, level)*30;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(234, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 116:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunitioncorestart_intension_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 232);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 232, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(232, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(21, 30, 30, false);
			obj.setTimeEvent(22, 700, 1, false);
		break;
		case 117:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunitioncoreloop_intension_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 232);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 232, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(232, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(23, 50, 30, false);
			obj.setTimeEvent(24, 1500, 1, false);
		break;
		case 118:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/attractammunition/attractammunitioncoreend_intension_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 232);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 232, 1, level)*30;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(232, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 119:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/pt15/equipedtype/pt-15talisman_40.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 234);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 234, 1, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(234, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/pt15/equipedtype/pt-15talisman_13.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			obj.setTimeEvent(25, 1150, 1, false);
		break;
		case 120:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/pt15/equipedtype/pt-15talisman_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 234);
			local size = pChrOBJ.sq_GetIntData(234, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 200:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/crossshootrenewal/fireshoot01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 12);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 48);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 48, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(48, 5);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/crossshootrenewal/fireshoot01.ani", -50, -50, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/crossshootrenewal/fireshoot01.ani", -50, 50, 0, 0, size, 0, 1, 1.0, 0);
			obj.setTimeEvent(26, 30, 30, false);
		break;
		case 201:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/napalmbombrenewal/napalm_bullet_fire01.ani"));
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(220);
			obj.getVar("pos").push_vector(150);
		break;
		case 202:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/napalmbombrenewal/napalm_explosion_fire01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 53);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 53, 0, level)/3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 53, 1, level)/2;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(27, 30, 30, false);
		break;
		case 203:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_start_claymore.ani"));
		break;
		case 204:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_ready_claymore.ani"));
		break;
		case 205:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_loop_claymore.ani"));
		break;
		case 206:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_expl_claymore.ani"));
		break;
		case 207:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_expl_dusta.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level)*12;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(76, 5);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 208:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_start_claymore.ani"));
		break;
		case 209:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_ready_claymore.ani"));
		break;
		case 210:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_loop_claymore.ani"));
		break;
		case 211:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_expl_claymore.ani"));
		break;
		case 212:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/m18claymore/m18claymore_expl_dusta.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 103);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 103, 0, level)*30;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(103, 7);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 213:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/bustershootbomb/newbuster/105lvmusket_buster_bullet_eternalbusters_18.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 109);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 109, 0, level)*100;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(109, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(28, 200, 1, false);
		break;
		case 214:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/crossshootrenewal/air_lightshoot01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 14);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 48);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 48, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(48, 5);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(29, 30, 30, false);
		break;
		case 215:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/napalmbombrenewal/napalm_explosion_light01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 53);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 53, 0, level)/3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 53, 1, level)/2;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(30, 30, 30, false);
		break;
		case 216:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/bustershootbomb/newbuster/105lvmusket_buster_bullet_eternalbusters_18.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 109);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 109, 0, level)*100;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(109, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(31, 200, 1, false);
		break;
		case 217:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atchelli/bullet/atchellibullet_00.ani"));
			local zmove = obj.getZPos();
			local angle = -45+zmove/45;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(220);
			obj.getVar("pos").push_vector(150);
			obj.getVar("pos").push_vector(obj.getZPos());
		break;
		case 218:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atchelli/start/atchelliboomstartbottom_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 251);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 251, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(251, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atchelli/start/atchelliboomstartfront_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atchelli/start/atchelliboomstartback_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(32, 30, 9999, false);
		break;
		case 219:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atchelli/loop/atchellibottomloopbottom_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 251);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 251, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(251, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(33, 30, 9999, false);
			obj.setTimeEvent(34, 1500, 1, false);
		break;
		case 220:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atchelli/loopend/atchellibottomloopendbottom_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 251);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 251, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(251, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atchelli/loopend/atchellibottomloopendfront_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atchelli/loopend/atchellibottomloopendback_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			obj.setTimeEvent(35, 30, 9999, false);
		break;
		case 221:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atchelli/end/atchelliexplosionnonebottom_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 251);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 251, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(251, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atchelli/end/atchelliexplosionlightfront_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atchelli/end/atchelliexplosionlightback_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 222:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/maxwell/monsterstartbottom_00.ani"));
			local size = pChrOBJ.sq_GetIntData(127, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			gunner_als(obj, "character/gunner/effect/animation/maxwell/monsterhitback_00.ani", 0, 0, 110, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "character/gunner/effect/animation/maxwell/monsterhitfront_01.ani", 0, 0, 110, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 223:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/maxwell/monsterloopbottom_00.ani"));
			local size = pChrOBJ.sq_GetIntData(127, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			obj.setTimeEvent(37, 1000, 5, true);
			obj.setTimeEvent(38, 5000, 1, false);
		break;
		case 224:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/maxwell/explosion_firefront.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 17);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 127);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 127, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(127, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(39, 30, 10, false);
			sq_SetMyShake(obj, 8, 300);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/maxwell/explosion_fireback.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
		break;
		case 225:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/maxwell/talisman/talismanback_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 17);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 127);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 127, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(127, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(40, 30, 10, false);
			sq_SetMyShake(obj, 8, 500);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/maxwell/talisman/talismanfront_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/maxwell/talisman/talismanground_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
		break;
		case 300:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/westernfire/outstanding_weternfire_hit_diffusion.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 5);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 5, 0, level)*4;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(5, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 301:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/westernfire/outstanding_weternfire_hit_diffusion.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level1 = sq_GetSkillLevel(pChrOBJ, 5);
			local level2 = sq_GetSkillLevel(pChrOBJ, 20);
			local add =  sq_GetLevelData(pChrOBJ, 20, 0, level2);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 5, 0, level1)*8;
			local addend =  add / 100;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate*addend);
			local size = pChrOBJ.sq_GetIntData(20, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 302:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/wipeout/talisman/wipeouttalismanbulletattack.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 9);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 9, 0, level)*4;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(9, 8);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/wipeout/talisman/shotfront_10.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			obj.setTimeEvent(36, 30, 30, false);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 303:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atairraid/atchainenlighten/chainenlighten_attack2_11.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 35);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 35, 2, level)*6;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(35, 7);
			local sizeRate = size.tofloat() / 100.0;
			local sizemove = pChrOBJ.sq_GetIntData(35, 7)-100;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "character/gunner/effect/animation/atairraid/atchainenlighten/chainenlighten_dust_front2_01.ani", 250+sizemove, 0, 0+sizemove, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 304:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atairraid/atchainenlighten/chainenlighten_attack2_11.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 24);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 24, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(24, 0);
			local sizeRate = size.tofloat() / 100.0;
			local sizemove = pChrOBJ.sq_GetIntData(24, 0)-100;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			gunner_als(obj, "character/gunner/effect/animation/atairraid/atchainenlighten/chainenlighten_dust_front2_01.ani", 250+sizemove, 0, 0+sizemove, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 300);
		break;
	}
}

function setState_po_gunner_skill(obj, state, datas)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	obj.getVar("state").set_vector(0, state);
	switch (Id)
	{
		case 2:
			local Skilllevel = sq_GetSkillLevel(pChrOBJ, 59);
			local count = sq_GetLevelData(pChrOBJ, 59, 2, Skilllevel);
			local time = 60;
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atmechadrop/mdshadowstart_00.ani");
					obj.setCurrentAnimation(ani);
					sq_ChangeDrawLayer(obj, 2);
					ani.setFrameDelay(8, 200, true);
					obj.getVar("flag").clear_vector();
					obj.getVar("flag").push_vector(count);
					obj.getVar("flag").push_vector(time);
					obj.getVar("flag").push_vector(0);
				break;
				case 11:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atmechadrop/atmechadropdummy.ani");
					obj.setCurrentAnimation(ani);
					Aniadd_var(obj, "passiveobject/skillre/gunner/animation/atmechadrop/mdshadowroof.ani", 0, 0, 0, 0, 100, 0, 2, 1.0, "mechadrop");
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 2);
					local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(59, -1, 5, 3.0);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonus);
					obj.setTimeEvent(3, time.tointeger(), count, false);
				break;
			}
		break;
		case 3:
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atmechadrop/mdfalling02_00.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 11:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/atmechadrop/mdexplosion02_00.ani");
					obj.setCurrentAnimation(ani);
				break;
			}
		break;
		case 4:
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/sparrowfactory/appearbody.ani");
					obj.setCurrentAnimation(ani);
					ani.addLayerAnimation(1, sq_CreateAnimation("","passiveobject/skillre/gunner/animation/sparrowfactory/appeareffect.ani"),true);
				break;
				case 11:
					obj.sq_PlaySound("SPARROW_CREATE");
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/sparrowfactory/solarlight01_02.ani");
					obj.setCurrentAnimation(ani);
					ani.addLayerAnimation(-10001, sq_CreateAnimation("","passiveobject/skillre/gunner/animation/sparrowfactory/effect.ani"),true);
					ani.addLayerAnimation(-10002, sq_CreateAnimation("","passiveobject/skillre/gunner/animation/sparrowfactory/body.ani"),true);
				break;
				case 12:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/sparrowfactory/solarlight02_03.ani");
					obj.setCurrentAnimation(ani);
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 3);
					ani.addLayerAnimation(-10001, sq_CreateAnimation("","passiveobject/skillre/gunner/animation/sparrowfactory/effect.ani"),true);
					ani.addLayerAnimation(-10002, sq_CreateAnimation("","passiveobject/skillre/gunner/animation/sparrowfactory/body.ani"),true);
					local Skilllevel = sq_GetSkillLevel(pChrOBJ, 83);
					local delaytime = sq_GetLevelData(pChrOBJ, 83, 0, Skilllevel);
					local interval = sq_GetIntData(pChrOBJ, 83, 5);
					local count = sq_GetIntData(pChrOBJ, 83, 2);
					local shootcount = sq_GetIntData(pChrOBJ, 83, 6);
					local rate = delaytime / interval * (count * shootcount);
					local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(83, -1, 3, rate.tofloat() * 2);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonus);
					sq_SetMyShake(obj, 4, 800);
				break;
				case 13:
					local ani = sq_CreateAnimation("", "passiveobject/character/gunner/animation/grenadelightbombfloordodge.ani");
					obj.setCurrentAnimation(ani);
					obj.sq_PlaySound("R_SPARROW_SUICIDE_EXP");
					obj.sq_PlaySound("FLASH_GRENADE_BOMB");
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 4);
					local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(83, -1, 5, 3.0);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonus);
					ani.addLayerAnimation(-1, sq_CreateAnimation("","passiveobject/character/gunner/animation/grenadelightbombfloornormal.ani"),true);
					local particleCreater = obj.sq_var.GetparticleCreaterMap("sparrowfactory","passiveobject/character/gunner/particle/sparrowfactorydestroy.ptl", obj);
					particleCreater.Restart(0);
					particleCreater.SetPos(x, y, z);
					sq_AddParticleObject(obj, particleCreater);
					local particleCreater = obj.sq_var.GetparticleCreaterMap("sparrowfactory1","passiveobject/character/gunner/particle/sparrowfactorydestroy.ptl", obj);
					particleCreater.Restart(0);
					particleCreater.SetPos(x, y, z);
					sq_AddParticleObject(obj, particleCreater);
					sq_SetMyShake(obj, 5, 300);
				break;
			}
		break;
		case 6:
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/gmagnetic/lv95passive/g_magneticlv95passiveball_00.ani");
					obj.setCurrentAnimation(ani);
					obj.sq_SetMoveParticle("particle/gmagneticmicrocontrolattractionbullet.ptl", 0.0, 0.0);
				break;
				case 11:
					local ani = sq_CreateAnimation("", "passiveobject/skillre/gunner/animation/gmagnetic/lv95passive/g_magneticlv95passivefront_00.ani");
					obj.setCurrentAnimation(ani);
					local size = sq_GetIntData(pChrOBJ, SKILL_GMagnetic, 0);
					local sizerate = size.tofloat() / 100;
					ani.setImageRateFromOriginal(sizerate, sizerate);
					ani.setAutoLayerWorkAnimationAddSizeRate(sizerate);
					sq_SetAttackBoundingBoxSizeRate(ani, sizerate, sizerate, sizerate);
					gunner_als(obj, "passiveobject/skillre/gunner/animation/gmagnetic/lv95passive/g_magneticlv95passivefront_01.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
					gunner_als(obj, "passiveobject/skillre/gunner/animation/gmagnetic/lv95passive/g_magneticlv95passivefront_02.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
					gunner_als(obj, "passiveobject/skillre/gunner/animation/gmagnetic/lv95passive/g_magneticlv95passiveback_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
					gunner_als(obj, "passiveobject/skillre/gunner/animation/gmagnetic/lv95passive/g_magneticlv95passivebottom_00.ani", 0, 0, 0, 0, size, 0, 2, 1.0, 0);
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 5);
					local attackBonus = pChrOBJ.sq_GetBonusRateWithPassive(SKILL_GMagnetic, -1, 0, 1.0);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, attackBonus);
					obj.getVar("flag").clear_vector();
					obj.getVar("flag").push_vector(0);
					sq_SetMyShake(obj, 7, 300);
				break;
				case 12:
					local Skilllevel = sq_GetSkillLevel(pChrOBJ, SKILL_GMagnetic);
					local delaytime = sq_GetLevelData(pChrOBJ, SKILL_GMagnetic, 2, Skilllevel);
					local interval = sq_GetLevelData(pChrOBJ, SKILL_GMagnetic, 1, Skilllevel);
					obj.setTimeEvent(5, interval, delaytime / interval, true);
					obj.getVar("flag").clear_vector();
					obj.getVar("flag").push_vector(delaytime);
					obj.getVar("flag").push_vector(interval);
					obj.getVar("flag").push_vector(delaytime / interval);
					obj.getVar("flag").push_vector(0);
				break;
			}
		break;
	}
}

function onAttack_po_gunner_skill(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	switch (Id)
	{
		case 6:
			switch (state)
			{
				case 11:
					if(!damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
					local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, SKILL_GMagnetic, false, "character/atgunner/gmagnetic/ap_gmagnetic.nut", true);
					if(masterAppendage)
					{
						sq_HoldAndDelayDie(damager, obj, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, masterAppendage);
						masterAppendage.sq_SetValidTime(10000);
					}
					if(!obj.getVar("enemy").is_obj_vector(damager))
						obj.getVar("enemy").push_obj_vector(damager);
				break;
			}
		break;
	}
}

function onTimeEvent_po_gunner_skill(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if(timeEventIndex == 0)
	{
		obj.resetHitObjectList();
	}
	if(timeEventIndex == 1)
	{
		local offsetX = sq_getRandom(-190, 210);
		local offsetY = sq_getRandom(-35, 35);
		local rotate = sq_getRandom(1,5);
		local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), offsetX);
		local posY = obj.getYPos() + offsetY;
		local pooledObj = createAnimationPooledObject(obj, "character/gunner/effect/animation/interlocksatellite/interlocksatellite_mark_trs.ani", true, posX, posY, obj.getZPos());
		local ani = pooledObj.getCurrentAnimation();
		ani.setFrameDelay(0, 160, true);
		local pooledObj = createAnimationPooledObject(obj, "character/gunner/effect/animation/interlocksatellite/interlocksatellite_mark_ground.ani", true, posX, posY, obj.getZPos());
		pooledObj.setCustomRotate(true, rotate.tofloat() / 10.0);
		local ani = pooledObj.getCurrentAnimation();
		ani.setFrameDelay(0, 160, true);
		local pooledObj = createAnimationPooledObject(obj, "character/gunner/effect/animation/interlocksatellite/interlocksatellite_tan_export.ani", true, posX, posY, obj.getZPos());
		pooledObj.setCustomRotate(true, rotate.tofloat() / 10.0);
	}
	if(timeEventIndex == 2)
	{
		obj.resetHitObjectList();
		sq_SetMyShake(obj, 1, 80);
	}
	if(timeEventIndex == 3)
	{
		obj.resetHitObjectList();
		if(timeEventCount == obj.getVar("flag").get_vector(0))
		{
			Removeani(obj, "mechadrop");
			sq_SendDestroyPacketPassiveObject(obj);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/atmechadrop/mdshadowend_00.ani", 0, -1, 0, 0, 100, 0, 2, 1.0, 0);
		}
	}
	if(timeEventIndex == 4)
	{
		if(obj.isMyControlObject())
		{
			local x = sq_GetXPos(obj);
			local y = sq_GetYPos(obj);
			local randNumX = sq_getRandom(-230, 245);
			local randNumY = sq_getRandom(-60, 60);
			local xpos = x + randNumX;
			local ypos = y + randNumY;
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(3);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, xpos, ypos, 312);
		}
	}
	if(timeEventIndex == 5)
	{
		for(local i = 0; i < obj.getVar("enemy").get_obj_vector_size(); i++)
		{
			local damager = obj.getVar("enemy").get_obj_vector(i);
			sq_SendHitObjectPacket(obj, damager, 0, 0, sq_GetObjectHeight(damager) / 2);
			if(timeEventCount == 1)
			{
				local masterAppendage = CNSquirrelAppendage.sq_GetAppendage(damager, "character/atgunner/gmagnetic/ap_gmagnetic.nut");
				sq_MoveToAppendageForce(damager, obj, obj, 0, 0, -20, 500, false, masterAppendage);
			}
		}
		if(timeEventCount >= obj.getVar("flag").get_vector(2) || obj.getVar("enemy").get_obj_vector_size() <= 0)
		{
			onDeleteAllVarAp(obj, "enemy", "character/atgunner/gmagnetic/ap_gmagnetic.nut");
			sq_SendDestroyPacketPassiveObject(obj);
		}
	}
	if(timeEventIndex == 6)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(101);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 8)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(104);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 11)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 12)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 13)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(110);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z-70);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 14)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 15)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(113);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 16)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(116);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 17)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 18)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(114);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 19)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 20)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(115);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 21)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 22)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(117);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 23)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 24)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(118);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 25)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(120);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y-1, z);
	}
	if(timeEventIndex == 26)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 27)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 28)
	{
			local size = pChrOBJ.sq_GetIntData(109, 2);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/bustershootbomb/newbuster/fire/105lvmusket_fire_bustershoot_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/bustershootbomb/newbuster/fire/105lvmusket_fire_bustershoot_boom_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
	}
	if(timeEventIndex == 29)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 30)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 31)
	{
			local size = pChrOBJ.sq_GetIntData(109, 2);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/bustershootbomb/newbuster/light/105lvmusket_light_bustershoot_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			gunner_als(obj, "passiveobject/skillre/gunner/animation/bustershootbomb/newbuster/light/105lvmusket_light_bustershoot_boom_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			sq_SetMyShake(obj, 8, 400);
	}
	if(timeEventIndex == 32)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 33)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 34)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(220);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 35)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 36)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 37)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(224);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
	}
	if(timeEventIndex == 38)
	{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(225);
			sq_BinaryWriteDword(0);
			sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
			sq_SendDestroyPacketPassiveObject(obj);
	}
	if(timeEventIndex == 39)
	{
			obj.resetHitObjectList();
	}
	if(timeEventIndex == 40)
	{
			obj.resetHitObjectList();
	}
}

function procAppend_po_gunner_skill(obj)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	local frameindex = sq_GetAnimationFrameIndex(pAni);
	local time = sq_GetObjectTime(obj);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	switch (Id)
	{
		case 1:
			local v = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), v);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 2:
			switch (state)
			{
				case 10:
					local count = obj.getVar("flag").get_vector(0);
					local time = obj.getVar("flag").get_vector(1);
					if(frameindex == 8 && obj.getVar("flag").get_vector(2) == 0)
					{
						obj.setTimeEvent(4, time.tointeger(), count, false);
						obj.getVar("flag").set_vector(2, 1);
					}
				break;
			}
		break;
		case 3:
			switch (state)
			{
				case 10:
					local z = sq_GetZPos(obj);
					local zAccel = sq_GetUniformVelocity(z, 0, currentT, 1000);
					sq_setCurrentAxisPos(obj, 2, zAccel);
					if (z <= 13)
					{
						obj.sendStateOnlyPacket(11);
						obj.flushSetStatePacket();
					}
				break;
			}
		break;
		case 6:
			switch (state)
			{
				case 10:
					if(currentT >= obj.getVar("dis").get_vector(0))
					{
						obj.sendStateOnlyPacket(11);
						obj.flushSetStatePacket();
						obj.sq_RemoveMoveParticle();
					}
				break;
				case 11:
					if(frameindex >= 7 && obj.getVar("flag").get_vector(0) == 0)
					{
						local count = obj.getVar("enemy").get_obj_vector_size();
						for(local i = 0; i < count; i++)
						{
							local damager = obj.getVar("enemy").get_obj_vector(i);
							if(!damager) continue;
							local masterAppendage = CNSquirrelAppendage.sq_GetAppendage(damager, "character/atgunner/gmagnetic/ap_gmagnetic.nut");
							sq_MoveToAppendageForce(damager, obj, obj, 0, 0, -60, 100, false, masterAppendage);
						}
						obj.getVar("flag").set_vector(0, 1);
					}
				break;
			}
		break;
		case 100:
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 350, currentT, 350);
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 2, zAccel);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 101:
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 350);
			sq_setCurrentAxisPos(obj, 2, zAccel);
					if (z <= 70)
					{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(102);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z-70);
					sq_SendDestroyPacketPassiveObject(obj);
					}
		break;
		case 103:
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 350, currentT, 350);
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 2, zAccel);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 104:
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 350);
			sq_setCurrentAxisPos(obj, 2, zAccel);
					if (z <= 70)
					{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(105);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z-70);
					sq_SendDestroyPacketPassiveObject(obj);
					}
		break;
		case 106:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 107:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 360, currentT, 60);
			sq_setCurrentAxisPos(obj, 2, zAccel);
					if (z >= 270)
					{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(108);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
					}
		break;
		case 109:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 111:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 201:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 150);
			sq_setCurrentAxisPos(obj, 2, zAccel);
					if (z <= 15)
					{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(202);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z-15);
					sq_SendDestroyPacketPassiveObject(obj);
					}
		break;
		case 217:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(3), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local zAccel = sq_GetUniformVelocity(obj.getVar("pos").get_vector(3), 0, currentT, 150);
			sq_setCurrentAxisPos(obj, 2, zAccel);
					if (z <= 15)
					{
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(218);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z-15);
					sq_SendDestroyPacketPassiveObject(obj);
					}
		break;
	}
}


function onEndCurrentAni_po_gunner_skill(obj)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	switch (Id)
	{
		case 0:
		case 1:
		case 3:
		case 5:
		case 102:
		case 105:
		case 106:
		case 108:
		case 110:
		case 111:
		case 112:
		case 115:
		case 118:
		case 119:
		case 120:
		case 200:
		case 202:
		sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 203:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(204);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 204:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(205);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 205:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(206);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(207);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 206:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 207:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 208:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(209);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 209:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(210);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 210:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(211);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(212);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 211:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 212:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 213:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 214:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 215:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 218:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(219);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 220:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(221);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 222:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(223);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24334, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 224:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 225:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 300:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 301:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 302:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 303:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 304:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 2:
			switch (state)
			{
				case 10:
					obj.sendStateOnlyPacket(11);
					obj.flushSetStatePacket();
				break;
			}
		break;
		case 4:
			switch (state)
			{
				case 10:
					obj.sendStateOnlyPacket(11);
					obj.flushSetStatePacket();
				break;
				case 11:
					obj.sendStateOnlyPacket(12);
					obj.flushSetStatePacket();
				break;
				case 12:
					obj.sendStateOnlyPacket(13);
					obj.flushSetStatePacket();
				break;
				case 13:
					sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		break;
		case 6:
			switch (state)
			{
				case 11:
					if(obj.getVar("enemy").get_obj_vector_size() <= 0)
						sq_SendDestroyPacketPassiveObject(obj);
					else
					{
						obj.sendStateOnlyPacket(12);
						obj.flushSetStatePacket();
					}
				break;
			}
		break;
	}
}

function gunner_als(obj, aniFilename, disX, disY, disZ, imgangle, imgRate, Parent, layer, SpeedRate, Direction)
{
	local angle = imgangle;
	local ani = sq_CreateAnimation("", aniFilename);
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat() / 100));
	local sizeRate = imgRate;
	local size = sizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size, size);
	ani.setAutoLayerWorkAnimationAddSizeRate(size);
	ani.setSpeedRate(100.0 * SpeedRate);
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	if(Direction == 0)
		pooledObj.setCurrentDirection(obj.getDirection());
	if(Direction == 1)
		pooledObj.setCurrentDirection(sq_GetOppositeDirection(sq_GetDirection(obj)));
	if(Parent == 1)
	{
		sq_moveWithParent(obj, pooledObj);
	}
	sq_SetEnumDrawLayer(pooledObj, layer);
	sq_AddObject(obj, pooledObj, 2, false);
}
