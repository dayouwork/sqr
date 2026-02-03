

function setCustomData_po_fighter_skill(obj, receiveData)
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
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/fighter/animation/crazymountsubbig.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local rate = sq_GetIntData(pChrOBJ, 74, 0).tofloat();
			local subpower = pChrOBJ.sq_GetPowerWithPassive(14, 120, 1, -1, 1.0);
			local Csubpower = pChrOBJ.sq_GetPowerWithPassive(74, 120, 2, -1, 1.0);
			sq_SetCurrentAttackPower(attackInfo, subpower + Csubpower);
			local size = sq_GetLevelData(pChrOBJ, 74, 5, sq_GetSkillLevel(pChrOBJ, 74));
			local sizeRate = size.tofloat() / 100.0 * 3;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, 1.0);
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweapona/mountpoisonattackfront_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0, 0);
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweapona/mountpoisonattackback_00.ani", 0, -1, 0, 0, size, 0, 1, 1.0, 0);
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweapona/mountpoisonattackbottom_00.ani", 60, 0, 0, 0, 100, 0, 2, 1.0, 0);
		break;
		case 1:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/fighter/animation/crazymountsubbig.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 1);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local rate = sq_GetIntData(pChrOBJ, 74, 0).tofloat();
			local subpower = pChrOBJ.sq_GetPowerWithPassive(14, 120, 1, -1, 1.0);
			local Csubpower = pChrOBJ.sq_GetPowerWithPassive(74, 120, 2, -1, 1.0);
			sq_SetCurrentAttackPower(attackInfo, subpower + Csubpower);
			local size = sq_GetLevelData(pChrOBJ, 74, 5, sq_GetSkillLevel(pChrOBJ, 74));
			local sizeRate = size.tofloat() / 100.0 * 3;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, 5.0);
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweaponb/110lvepicmodify/firebombpunch_00.ani", 0, 0, 0, 0, size * 3, 0, 1, 1.0, 0);
			locakonhit(obj, "passiveobject/skillre/fighter/animation/mount/110lvepicweaponb/110lvepicmodify/firebombpunch_bottom00.ani", 0, 0, 0, 0, size * 0.6, 0, 2, 1.0, 0);
		break;
		case 2:
			local flag = receiveData.readDword();
			locakonhit(obj, "passiveobject/skillre/fighter/animation/absorbenergyball/talisman/effectbody_00.ani", 0, 0, 0, 0, 100, 0, 1, 1.5, 0);
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(0);
			obj.getVar("flag").push_vector(flag);
		break;
		case 4:
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(10);
			obj.sendStateOnlyPacket(10);
			obj.flushSetStatePacket();
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(obj.getYPos());
			local endx = receiveData.readDword();
			local endy = receiveData.readDword();
			obj.getVar("pos").push_vector(endx);
			obj.getVar("pos").push_vector(endy);
			if(obj.getXPos() >= endx)
				obj.setDirection(0);
			else
				obj.setDirection(1);
		break;
		case 101:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/crashlowkick/crashlowkick_success_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 4);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level1 = sq_GetSkillLevel(pChrOBJ, 6);
			local level2 = sq_GetSkillLevel(pChrOBJ, 4);
			local level3 = sq_GetSkillLevel(pChrOBJ, 125);
			local attackBonusRate1 =  sq_GetLevelData(pChrOBJ, 6, 1, level1) * 3;
			local attackBonusRate2 =  sq_GetLevelData(pChrOBJ, 6, 2, level1) * 3;
			local attackBonusRate3 =  sq_GetLevelData(pChrOBJ, 4, 1, level2) * 3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate1 + attackBonusRate2 + attackBonusRate3);
			local size =  sq_GetLevelData(pChrOBJ, 125, 2, level3);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/crashlowkick/crashlowkick_dust_00.ani", 30, 50, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 4, 300);
		break;
		case 102:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/closepunch/closepunch02_04.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 5);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 19);
			local attackBonusRate1 =  sq_GetLevelData(pChrOBJ, 19, 0, level) * 2;
			local attackBonusRate2 =  sq_GetLevelData(pChrOBJ, 19, 2, level) * 2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate1 + attackBonusRate2);
			local size =  sq_GetLevelData(pChrOBJ, 19, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 103:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/dashpunchex/attacka_10.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 6);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 102);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 102, 0, level) * 2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 102, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 104:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/lightningdance/hitfront.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 7);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 68);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 68, 1, level) / 2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 68, 2, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/lightningdance/hitback.ani", 0, 0, 0, 0, size, 0, 1.0);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/lightningdance/hitbottom_00.ani", 0, 0, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 4, 300);
		break;
		case 105:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/risinguppernew/risingupper3attackbottomshock_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 83);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 83, 4, level) * 3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 83, 6, level) + 20;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/lightningdance/hitback.ani", 44, 0, 0, 0, size, 0, 1.0);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/lightningdance/hitbottom_00.ani", 44, 0, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 106:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/lightningshift/lightningshifthiteffect02h_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 82);
			local attackBonusRate1 =  sq_GetLevelData(pChrOBJ, 82, 0, level);
			local attackBonusRate2 =  sq_GetLevelData(pChrOBJ, 82, 2, level);
			local count = pChrOBJ.sq_GetIntData(82, 3);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate1 * count + attackBonusRate2);
			local size =  sq_GetLevelData(pChrOBJ, 82, 3, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 107:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/lightningshift/lightningshifthiteffect02h_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 9);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 95);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 95, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(95, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 108:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/chaindestruction/atk04back_01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 231);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 231, 4, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 231, 5, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 201:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattack01_body.ani"));
			obj.setTimeEvent(1, 600, 1, false);
		break;
		case 202:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattackeffect01_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 110);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 110, 4, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 110, 6, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(2, 300, 1, false);
		break;
		case 203:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattack03anew_body.ani"));
			obj.setTimeEvent(3, 1200, 1, false);
		break;
		case 204:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattackeffect03floor_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 12);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 110);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 110, 5, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 110, 6, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj,"passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattackeffect03a_07.ani", 0, 0, 0, 0, size, 0, 1, 1.0);
			als_ani(obj,"passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattackeffect03b_02.ani", 0, 0, 0, 0, size, 0, 1, 1.0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 205:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexabody_body.ani"));
			obj.setTimeEvent(4, 420, 1, false);
		break;
		case 206:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexabody_03.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 81);
			local power =  sq_GetLevelData(pChrOBJ, 81, 2, level) * 2;
			sq_SetCurrentAttackBonusRate(attackInfo, power);
			local size =  sq_GetLevelData(pChrOBJ, 81, 3, level) * 2;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj,"passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexafloor_00.ani", 0, 0, 0, 0, size, 0, 1, 1.0);
			sq_SetMyShake(obj, 6, 300);
			obj.setTimeEvent(5, 500, 1, false);
		break;
		case 207:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexb_body.ani"));
			obj.setTimeEvent(6, 240, 1, false);
		break;
		case 208:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexb_02.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 81);
			local power =  sq_GetLevelData(pChrOBJ, 81, 2, level) * 2;
			sq_SetCurrentAttackBonusRate(attackInfo, power);
			local size =  sq_GetLevelData(pChrOBJ, 81, 3, level) * 2;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 209:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexabody_body.ani"));
			obj.setTimeEvent(7, 420, 1, false);
		break;
		case 210:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexabody_03.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 18);
			local power =  sq_GetLevelData(pChrOBJ, 18, 1, level) * 4;
			sq_SetCurrentAttackBonusRate(attackInfo, power);
			local size =  pChrOBJ.sq_GetIntData(18, 10)* 2;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"character/fighter/effect/animation/jumpsuplex/groundcrash/groundcrashfronteffect_front_08.ani", 0, 0, 0, 0, size / 2, 0, 1.0);
			Common_Image_Als(obj,"character/fighter/effect/animation/jumpsuplex/groundcrash/groundcrash_front_05.ani", 0, 0, 0, 0, size / 2, 0, 1.0);
			Common_Image_Als(obj,"character/fighter/effect/animation/jumpsuplex/groundcrash/groundcrash_back_05.ani", 0, 0, 0, 0, size / 2, 0, 1.0);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/suplex/95lvstabletheultimate/stabletheultimatesuplexafloor_00.ani", 0, 0, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 211:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/elbowthrow/tornado/tornadostartfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 14);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 237);
			local power =  sq_GetLevelData(pChrOBJ, 237, 4, level) / 4;
			sq_SetCurrentAttackBonusRate(attackInfo, power);
			local size =  sq_GetLevelData(pChrOBJ, 237, 7, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/elbowthrow/tornado/tornadostartbottom_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(8, 100, 1, false)
		break;
		case 212:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/elbowthrow/tornado/tornadoloopfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 14);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 237);
			local power =  sq_GetLevelData(pChrOBJ, 237, 4, level) / 4;
			sq_SetCurrentAttackBonusRate(attackInfo, power);
			local size =  sq_GetLevelData(pChrOBJ, 237, 7, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(9, 3000, 1, false);
			obj.setTimeEvent(10, 100, 30, true);
		break;
		case 213:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/elbowthrow/tornado/tornadoendfront_02.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 237);
			local size =  sq_GetLevelData(pChrOBJ, 237, 7, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		break;
		case 214:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattack03bnew_body.ani"));
			obj.setTimeEvent(11, 600, 1, false);
		break;
		case 215:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/shiningwingsflap/shiningwingsflapattack03bnew2_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 238);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 238, 3, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 238, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
		break;
		case 301:
			obj.setCurrentAnimation(sq_CreateAnimation("", "character/fighter/effect/animation/grabexplosion/110lvepicweapona/grabexplosionpoisonfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 3);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 3, 1, level) * 14;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 3, 2, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "character/fighter/effect/animation/grabexplosion/110lvepicweapona/grabexplosionpoisonback_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local burnProc = sq_GetLevelData(pChrOBJ, 3, 4, sq_GetSkillLevel(pChrOBJ, 3)) / 10;
			local burnLevel = sq_GetLevelData(pChrOBJ, 3, 5, sq_GetSkillLevel(pChrOBJ, 3));
			local burnTime = sq_GetLevelData(pChrOBJ, 3, 6, sq_GetSkillLevel(pChrOBJ, 3));
			sq_SetChangeStatusIntoAttackInfo(attackInfo, 0, 9, burnProc, burnLevel, burnTime);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 302:
			obj.setCurrentAnimation(sq_CreateAnimation("", "character/fighter/effect/animation/grabexplosion/110lvepicweapona/grabexplosionpoisonfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 99);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 99, 1, level) * 45;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 99, 2, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "character/fighter/effect/animation/grabexplosion/110lvepicweapona/grabexplosionpoisonback_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 99, 8, sq_GetSkillLevel(pChrOBJ, 99)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 99, 10, sq_GetSkillLevel(pChrOBJ, 99));
			local poisonTime = sq_GetLevelData(pChrOBJ, 99, 11, sq_GetSkillLevel(pChrOBJ, 99));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 99, 9, sq_GetSkillLevel(pChrOBJ, 99)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 303:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/minea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(12, 150, 1, false);
			local sizemove =  sq_GetLevelData(pChrOBJ, 76, 10, level) - 100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(150 + sizemove);
			obj.getVar("pos").push_vector(100);
		break;
		case 304:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/mineb_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_front.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_back.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_bottom.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(13, 300, 1, false);
		break;
		case 305:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/explosionb_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local angle = -25;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosiona_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosionc_bottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 76, 2, sq_GetSkillLevel(pChrOBJ, 76)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 76, 5, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonTime = sq_GetLevelData(pChrOBJ, 76, 3, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 76, 4, sq_GetSkillLevel(pChrOBJ, 76)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 313:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/minea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(14, 150, 1, false);
			local sizemove =  sq_GetLevelData(pChrOBJ, 76, 10, level) - 100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(150 + sizemove);
			obj.getVar("pos").push_vector(100);
		break;
		case 314:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/mineb_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_front.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_back.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_bottom.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(15, 200, 1, false);
		break;
		case 315:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/explosionb_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local angle = -15;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosiona_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosionc_bottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 76, 2, sq_GetSkillLevel(pChrOBJ, 76)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 76, 5, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonTime = sq_GetLevelData(pChrOBJ, 76, 3, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 76, 4, sq_GetSkillLevel(pChrOBJ, 76)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 323:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/minea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(16, 150, 1, false);
			local sizemove =  sq_GetLevelData(pChrOBJ, 76, 10, level) - 100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(150 + sizemove);
			obj.getVar("pos").push_vector(100);
		break;
		case 324:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/mineb_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_front.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_back.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_bottom.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(17, 400, 1, false);
		break;
		case 325:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/explosionb_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local angle = -8;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosiona_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosionc_bottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 76, 2, sq_GetSkillLevel(pChrOBJ, 76)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 76, 5, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonTime = sq_GetLevelData(pChrOBJ, 76, 3, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 76, 4, sq_GetSkillLevel(pChrOBJ, 76)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 333:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/minea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(18, 150, 1, false);
			local sizemove =  sq_GetLevelData(pChrOBJ, 76, 10, level) - 100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(-150 - sizemove);
			obj.getVar("pos").push_vector(100);
		break;
		case 334:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/mineb_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_front.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_back.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_bottom.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(19, 600, 1, false);
		break;
		case 335:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/explosionb_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local angle = 25;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosiona_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosionc_bottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 76, 2, sq_GetSkillLevel(pChrOBJ, 76)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 76, 5, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonTime = sq_GetLevelData(pChrOBJ, 76, 3, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 76, 4, sq_GetSkillLevel(pChrOBJ, 76)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 343:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/minea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(20, 150, 1, false);
			local sizemove =  sq_GetLevelData(pChrOBJ, 76, 10, level) - 100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(-150 - sizemove);
			obj.getVar("pos").push_vector(100);
		break;
		case 344:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/mineb_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_front.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_back.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_bottom.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(21, 700, 1, false);
		break;
		case 345:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/explosionb_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local angle = 15;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosiona_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosionc_bottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 76, 2, sq_GetSkillLevel(pChrOBJ, 76)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 76, 5, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonTime = sq_GetLevelData(pChrOBJ, 76, 3, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 76, 4, sq_GetSkillLevel(pChrOBJ, 76)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 353:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/minea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(22, 150, 1, false);
			local sizemove =  sq_GetLevelData(pChrOBJ, 76, 10, level) - 100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(-150 - sizemove);
			obj.getVar("pos").push_vector(100);
		break;
		case 354:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/mineb_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_front.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_back.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/mineb_bottom.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(23, 500, 1, false);
		break;
		case 355:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/venommine/explosionb_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 76);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 76, 0, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 76, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local angle = 8;
			local rotate = angle.tointeger() * 0.017453;
			obj.setCustomRotate(true,rotate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosiona_00.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/venommine/explosionc_bottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 76, 2, sq_GetSkillLevel(pChrOBJ, 76)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 76, 5, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonTime = sq_GetLevelData(pChrOBJ, 76, 3, sq_GetSkillLevel(pChrOBJ, 76));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 76, 4, sq_GetSkillLevel(pChrOBJ, 76)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 360:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/junkspinobjects/dynamite/junkspinfinishfront_05.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 77);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 77, 6, level) * 5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 77, 10, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(24, 30, 30, false);
			local junkspin = "passiveobject/skillre/fighter/animation/junkspinobjects/dynamite/junkspinfinishback_00.ani";
			image_Create_junkspin(obj, junkspin, ENUM_DRAWLAYER_NORMAL, 0, 0, 0, 0, size, 0, 100, "junkspin", 1.0);
			local poisonProc = sq_GetLevelData(pChrOBJ, 77, 4, sq_GetSkillLevel(pChrOBJ, 77)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 77, 5, sq_GetSkillLevel(pChrOBJ, 77));
			local poisonTime = sq_GetLevelData(pChrOBJ, 77, 1, sq_GetSkillLevel(pChrOBJ, 77));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 77, 2, sq_GetSkillLevel(pChrOBJ, 77)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 7, 500);
		break;
		case 361:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/painkiller/painkillerattackafront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 108);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 108, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 108, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(25, 30, 30, false);
			local poisonProc = sq_GetLevelData(pChrOBJ, 108, 6, sq_GetSkillLevel(pChrOBJ, 108)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 108, 3, sq_GetSkillLevel(pChrOBJ, 108));
			local poisonTime = sq_GetLevelData(pChrOBJ, 108, 7, sq_GetSkillLevel(pChrOBJ, 108));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 108, 5, sq_GetSkillLevel(pChrOBJ, 108)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 7, 500);
		break;
		case 362:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/painkiller/painkillerattackbfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 108);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 108, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 108, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(26, 30, 30, false);
			local poisonProc = sq_GetLevelData(pChrOBJ, 108, 6, sq_GetSkillLevel(pChrOBJ, 108)) / 10;
			local poisonLevel = sq_GetLevelData(pChrOBJ, 108, 3, sq_GetSkillLevel(pChrOBJ, 108));
			local poisonTime = sq_GetLevelData(pChrOBJ, 108, 7, sq_GetSkillLevel(pChrOBJ, 108));
			local poisonDamage = sq_GetLevelData(pChrOBJ, 108, 5, sq_GetSkillLevel(pChrOBJ, 108)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 2, poisonProc.tointeger(), poisonLevel, poisonTime, poisonDamage, 0);
			sq_SetMyShake(obj, 7, 500);
		break;
		case 401:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/skythunderstep/skythunderstep_end_exp_plism.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 17);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 93);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 93, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  150;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 7, 500);
		break;
		case 500:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/fighter/animation/atenergyfield/light_dodge.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 18);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 16);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 16, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 16, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(27, 30, 30, false);
		break;
		case 501:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcem_loop_12.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 20);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 16);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 16, 0, level)/2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  sq_GetLevelData(pChrOBJ, 16, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(28, 30, 30, false);
			obj.setTimeEvent(29, 1200, 1, false);
		break;
		case 502:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcem_end_15.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 16);
			local size =  sq_GetLevelData(pChrOBJ, 16, 4, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
		break;
		case 503:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/fighter/animation/atnenspear/nenspearexplosionbase.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 19);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 117);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 117, 5, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(117, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 7, 500);
		break;
		case 504:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcem_loop_12.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 20);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 117);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 117, 5, level)/10;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(117, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(30, 30, 30, false);
			obj.setTimeEvent(31, 1200, 1, false);
		break;
		case 505:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcem_end_15.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 117);
			local size = pChrOBJ.sq_GetIntData(117, 2);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
		break;
		case 506:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcem_loop_12.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 20);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 251);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 251, 1, level)/10;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(251, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(32, 30, 30, false);
			obj.setTimeEvent(33, 1200, 1, false);
		break;
		case 507:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcem_end_15.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 251);
			local size = pChrOBJ.sq_GetIntData(251, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
		break;
		case 508:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralcolumnex/horizon/target_dodge.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 21);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 120);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 120, 0, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(120, 4);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 7, 400);
			local ani = obj.getCurrentAnimation();
			ani.setSpeedRate(300.0);
			obj.setTimeEvent(33, 30, 30, false);
		break;
		case 509:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atlightningdragon/dodge0_shockwave.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 22);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 90);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 90, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(90, 1);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/atlightningdragon/110lvequipment/tiger/newtiger/equipmentnewatlightingdragon_goldtigerstay.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(34, 900, 1, false);
		break;
		case 510:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atlightningdragon/110lvequipment/tiger/explosion/goldtigerexp.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 22);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 90);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 90, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(90, 1);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 511:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcel_loop_09.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 20);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 90);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 90, 1, level)/5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(90, 1);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/atspiralgaleforce/forcel_end_15.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			local ani = obj.getCurrentAnimation();
			ani.setSpeedRate(200.0);
			obj.setTimeEvent(35, 30, 30, false);
		break;
		case 512:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atglowingtiger/110lvequipment/backtiger.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 23);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 243);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 243, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(243, 8);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/atglowingtiger/110lvequipment/front/atglowingtiger_51.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/atglowingtiger/110lvequipment/bottom/atglowingtigerbottom_00.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/fighter/animation/atglowingtiger/110lvequipment/spark/sparkeffect.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			obj.setTimeEvent(36, 50, 30, false);
			obj.setTimeEvent(37, 2000, 1, false);
		break;
		case 513:
			obj.setCurrentAnimation(sq_CreateAnimation("", "character/fighter/effect/animation/atglowingtiger/frontafter/atglowingtiger_37.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 24);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 243);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 243, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(243, 8);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 500);
		break;
		case 514:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/new_skill/new_atfighter/animation/atglowingtiger/atglowingtigersgf_02.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 23);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 243);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 243, 0, level)/5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(243, 8);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(38, 50, 50, false);
		break;
		case 515:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/moonlighttheearth/endboom_finishboom01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 25);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 221);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 221, 2, level)*10;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(221, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 500);
		break;
		case 600:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atcrashlowkick/lv95limitbrake/atcrashlowkicklb_clklb_fluid.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 4);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level1 = sq_GetSkillLevel(pChrOBJ, 6);
			local level2 = sq_GetSkillLevel(pChrOBJ, 4);
			local level3 = sq_GetSkillLevel(pChrOBJ, 234);
			local attackBonusRate1 =  sq_GetLevelData(pChrOBJ, 6, 1, level1) * 6;
			local attackBonusRate2 =  sq_GetLevelData(pChrOBJ, 6, 2, level1) * 6;
			local attackBonusRate3 =  sq_GetLevelData(pChrOBJ, 4, 1, level2) * 6;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate1 + attackBonusRate2 + attackBonusRate3);
			local size =  sq_GetLevelData(pChrOBJ, 234, 2, level3);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/crashlowkick/crashlowkick_dust_00.ani", 30, 50, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 4, 300);
		break;
		case 601:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atrandomkick/skillhit_01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 26);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 82);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 82, 3, level)*3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(82, 12);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			local sizemove = pChrOBJ.sq_GetIntData(82, 12)-150;
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/atrandomkick/random_kick_last_hit.ani", 0, 0, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 602:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/lightningdance/hitfront.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 7);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 68);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 68, 1, level);
			local count =  sq_GetLevelData(pChrOBJ, 68, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate*count);
			local size = pChrOBJ.sq_GetIntData(68, 4);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/lightningdance/hitback.ani", 0, 0, 0, 0, size, 0, 1.0);
			Common_Image_Als(obj,"passiveobject/skillre/fighter/animation/lightningdance/hitbottom_00.ani", 0, 0, 0, 0, size, 0, 1.0);
			sq_SetMyShake(obj, 4, 300);
		break;
		case 603:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/athurricanespear/finisheff_a_talisman.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 27);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 122);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 122, 1, level)*3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(122, 4);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 604:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atmortalassault/bhitfront_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 28);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 241);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 241, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(241, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/fighter/animation/atmortalassault/bhitfloor_02.ani", 0, 0, 0, 0, 100, 1, 0, 1.0);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 605:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/new_skill/new_atfighter/animation/atmortalassault/bhitback_02.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 29);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 241);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 241, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(241, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 606:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/atshouldercharge/atshoulderchargelb_fluid.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 30);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 1);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 1, 0, level)*5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(1, 4);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 5, 300);
		break;
	}
}

function setState_po_fighter_skill(obj, state, datas)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	obj.getVar("state").set_vector(0, state);
	local state = obj.getVar("state").get_vector(0);
	switch (Id)
	{
		case 3:
			switch (state)
			{
				case 10:
					local attackInfo = sq_GetCustomAttackInfo(obj, 2);
					sq_SetCurrentAttackBonusRate(attackInfo, pChrOBJ.sq_GetBonusRateWithPassive(SKILL_FIGHTER_ABSORBENERGYBALL, STATE_FIGHTER_ABSORBENERGYBALL, 2, 1.0));
					sq_SetCurrentAttackInfo(obj, attackInfo);
					sq_SetCurrentAttackeHitStunTime(sq_GetCurrentAttackInfo(obj), 0);
					local ani = sq_CreateAnimation("", "passiveobject/skillre/fighter/animation/absorbenergyball/lv1_start_shootinhaledenergy_00_normal.ani");
					obj.setCurrentAnimation(ani);
					sq_SetMyShake(obj, 8, 400);
					local size = 160;
					local pAni = obj.getCurrentAnimation();
					pAni.setImageRateFromOriginal(size.tofloat() / 100.0, size.tofloat() / 100.0);
					pAni.setAutoLayerWorkAnimationAddSizeRate(size.tofloat() / 100.0);
					sq_SetAttackBoundingBoxSizeRate(ani, 1.526923076923077 * size.tofloat() / 100.0, 1.5 * size.tofloat() / 100.0, 1.0 * size.tofloat() / 100.0);
					locakonhit(obj, "character/fighter/effect/animation/inhaledenergyshot/talisman/absorbenergyball_08.ani", 100, 0, 0, 0, size, 0, 1, 1.0, 0);
					locakonhit(obj, "passiveobject/skillre/fighter/animation/absorbenergyball/lv1_loop_shootinhaledenergy_01_normal.ani", -1, 0, 0, 0, size, 0, 1, 1.0, 0);
					locakonhit(obj, "passiveobject/skillre/fighter/animation/absorbenergyball/lv1_end_shootinhaledenergy_01_normal.ani", -1, 0, 0, 0, size, 0, 1, 1.0, 0);
					local count = sq_GetLevelData(pChrOBJ, SKILL_FIGHTER_ABSORBENERGYBALL, 3, sq_GetSkillLevel(pChrOBJ, SKILL_FIGHTER_ABSORBENERGYBALL));
					local delay = ani.getDelaySum(0, 6);
					obj.setTimeEvent(0, delay / count, count, true);
				break;
			}
		break;
		case 4:
			switch (state)
			{
			case 10:
					local ani = sq_CreateAnimation("", "monster/fighter/animation/illusionbomb/instilwilltonen/illusionbombrun.ani");
					obj.setCurrentAnimation(ani);
				 break;
		case 11:
					local power = pChrOBJ.sq_GetPowerWithPassive(69, 13, 0, -1, 1.0);
					local rate = pChrOBJ.sq_GetIntData(69, 0);
					local sizeRate = rate.tointeger();
					local explosionInfo = sq_getNewAttackInfoPacket();
					explosionInfo.sizeRate = sizeRate;
					explosionInfo.power = power;
					explosionInfo.useWeapon = true;
					local zpos = 50;
					local xadd = 0;
					if(obj.getDirection() == 1)
					xadd = -obj.getXPos() / 20;
					else
					xadd = obj.getXPos() / 15;
					sq_createCommonElementalAttack(obj, ENUM_ELEMENT_LIGHT, 0, 0, 50, explosionInfo);
					sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		break;
	}
}

function onTimeEvent_po_fighter_skill(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	switch (Id)
	{
		case 3:
		if(timeEventIndex == 0)
			{
				obj.resetHitObjectList();
			}
		break;
		case 201:
		if(timeEventIndex == 1)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(202);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacket(obj, 24333, 0, 0, 0, 0 + 30, sq_GetOppositeDirection(obj.getDirection()));
			}
		break;
		case 202:
		if(timeEventIndex == 2)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(203);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z - 110);
			}
		break;
		case 203:
			if(timeEventIndex == 3)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(204);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
			}
		break;
		case 205:
			if(timeEventIndex == 4)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(206);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
			}
		break;
		case 206:
			if(timeEventIndex == 5)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(207);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacket(obj, 24333, 0, -70, 0, 0 + 65, sq_GetOppositeDirection(obj.getDirection()));
			}
		break;
		case 207:
			if(timeEventIndex == 6)
			{
				local level = sq_GetSkillLevel(pChrOBJ, 81);
				local size =  sq_GetLevelData(pChrOBJ, 81, 3, level) - 100;
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(208);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacket(obj, 24333, 0, -70 - size, 0, 0, obj.getDirection());
			}
		break;
		case 209:
			if(timeEventIndex == 7)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(210);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
			}
		break;
		case 211:
			if(timeEventIndex == 8)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(212);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 212:
			if(timeEventIndex == 9)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(213);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
			else if(timeEventIndex == 10)
			{
				obj.resetHitObjectList();
			}
		break;
		case 214:
		if(timeEventIndex == 11)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(215);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacket(obj, 24333, 0, 0, 0, 100, sq_GetOppositeDirection(obj.getDirection()));
			}
		break;
		case 303:
		if(timeEventIndex == 12)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(304);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 304:
		if(timeEventIndex == 13)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(305);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 313:
		if(timeEventIndex == 14)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(314);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 314:
		if(timeEventIndex == 15)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(315);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 323:
		if(timeEventIndex == 16)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(324);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 324:
		if(timeEventIndex == 17)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(325);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 333:
		if(timeEventIndex == 18)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(334);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 334:
		if(timeEventIndex == 19)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(335);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 343:
		if(timeEventIndex == 20)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(344);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 344:
		if(timeEventIndex == 21)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(345);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 353:
		if(timeEventIndex == 22)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(354);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 354:
		if(timeEventIndex == 23)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(355);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 360:
		if(timeEventIndex == 24)
			{
				obj.resetHitObjectList();
			}
		break;
		case 361:
		if(timeEventIndex == 25)
			{
				obj.resetHitObjectList();
			}
		break;
		case 362:
		if(timeEventIndex == 26)
			{
				obj.resetHitObjectList();
			}
		break;
		case 500:
		if(timeEventIndex == 27)
			{
				obj.resetHitObjectList();
			}
		break;
		case 501:
		if(timeEventIndex == 28)
			{
				obj.resetHitObjectList();
			}
		else if(timeEventIndex == 29)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(502);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 504:
		if(timeEventIndex == 30)
			{
				obj.resetHitObjectList();
			}
		else if(timeEventIndex == 31)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(505);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 506:
		if(timeEventIndex == 32)
			{
				obj.resetHitObjectList();
			}
		else if(timeEventIndex == 33)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(507);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 508:
		if(timeEventIndex == 33)
			{
				obj.resetHitObjectList();
			}
		break;
		case 509:
		if(timeEventIndex == 34)
			{
				local sizemove = pChrOBJ.sq_GetIntData(90, 1)-100;
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(510);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(511);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z+110+sizemove);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 511:
		if(timeEventIndex == 35)
			{
				obj.resetHitObjectList();
			}
		break;
		case 512:
		if(timeEventIndex == 36)
			{
				obj.resetHitObjectList();
			}
		else if(timeEventIndex == 37)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(513);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 514:
		if(timeEventIndex == 38)
			{
				obj.resetHitObjectList();
			}
		break;
	}
}

function procAppend_po_fighter_skill(obj)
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
	switch (Id)
	{
		case 303:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
		break;
		case 313:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
		break;
		case 323:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
		break;

		case 333:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
		break;
		case 343:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
		break;
		case 353:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			local vz = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(4), currentT, obj.getVar("pos").get_vector(5));
			sq_setCurrentAxisPos(obj, 0, dstX);
			local z = sq_GetZPos(obj);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
		break;
		case 2:
			if(frameindex >= 25 && obj.getVar("flag").get_vector(0) == 0)
			{
				if(obj.getVar("flag").get_vector(1) == 1)
					locakonhit(obj, "passiveobject/skillre/fighter/animation/absorbenergyball/talisman/absorbenergyballup_04.ani", 0, 0, 0, 0, 100, 0, 1, 1.5, 0);
				else
					locakonhit(obj, "passiveobject/skillre/fighter/animation/absorbenergyball/talisman/absorbenergyballdown_04.ani", 0, -1, 0, 0, 100, 0, 1, 1.5, 0);
				obj.getVar("flag").set_vector(0, 1);
			}
		break;
		case 3:
			if(time > 900 && state != 10)
			{
				obj.getVar("state").clear_vector();
				obj.getVar("state").push_vector(10);
				obj.sendStateOnlyPacket(10);
				obj.flushSetStatePacket();
			}
		break;
		case 4:
			switch (state)
			{
				case 10:
					local startX = obj.getVar("pos").get_vector(0);
					local startY = obj.getVar("pos").get_vector(1);
					local maxX = obj.getVar("pos").get_vector(2);
					local maxY = obj.getVar("pos").get_vector(3);
					local maxT = 300;
					local dstX = sq_GetAccel(startX, maxX, currentT, maxT, false);
					local dstY = sq_GetAccel(startY, maxY, currentT, maxT, false);
					if(currentT <= maxT)
					{
						sq_setCurrentAxisPos(obj, 0, dstX);
						sq_setCurrentAxisPos(obj, 1, dstY);
					}
					if(currentT > maxT)
					{
						obj.getVar("state").clear_vector();
						obj.getVar("state").push_vector(11);
						obj.sendStateOnlyPacket(11);
						obj.flushSetStatePacket();
					}
				break;
			}
		break;
	}
}

function onEndCurrentAni_po_fighter_skill(obj)
{
	if(!obj) return;
	local Id = obj.getVar("po_id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	switch (Id)
	{
		case 0:
		case 1:
		case 2:
		case 3:
		case 4:
		case 101:
		case 102:
		case 103:
		case 104:
		case 105:
		case 106:
		case 107:
		case 108:
		case 201:
		case 202:
		case 203:
		case 204:
		case 205:
		case 206:
		case 207:
		case 208:
		case 209:
		case 210:
		case 213:
		case 214:
		case 215:
		case 301:
		case 302:
		case 305:
		case 315:
		case 325:
		case 335:
		case 345:
		case 355:
		case 360:
		case 361:
		case 362:
		case 401:
		case 500:
		case 502:
		case 503:
		case 505:
		case 507:
		case 508:
		case 511:
		case 513:
		case 514:
		case 515:
		case 600:
		case 601:
		case 602:
		case 603:
		case 604:
		case 605:
		case 606:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
	}
}

function image_Create_junkspin(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,Xpos,Ypos,Zpos,angle,sizeRate,Parent,Speed,Push_obj,SpeedRate)
{
	local image = sq_CreateDrawOnlyObject(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), Xpos);
	image.setCurrentPos(posX,obj.getYPos() + Ypos,obj.getZPos() + Zpos);
	local rotate = angle.tointeger() * 0.017453;
	image.setCustomRotate(true,rotate);
	local imageAni = image.getCurrentAnimation();
	local size = sizeRate.tofloat() / 100.0;
	imageAni.setSpeedRate(100.0 * SpeedRate);
	imageAni.Proc();
	imageAni.setImageRateFromOriginal(size, size);
	imageAni.setAutoLayerWorkAnimationAddSizeRate(size);
	if (Speed == 101) 
	{
			image.setCurrentDirection(0);
	}
	if (Speed == 102) 
	{
			image.setCurrentDirection(1);
	}
	else
	{
			image.setCurrentDirection(obj.getDirection());
	}
}

