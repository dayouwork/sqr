
function setCustomData_po_mage_skill(obj, receiveData)
{
	if(!obj) return;
	local id = receiveData.readDword();
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local mage = sq_ObjectToSQRCharacter(pChrOBJ);
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	switch (id)
	{
		case 0:
			obj.setDirection(ENUM_DIRECTION_RIGHT);
			local state = receiveData.readDword();
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			obj.getVar("time").clear_vector();
			obj.getVar("time").push_vector(receiveData.readDword());
			local parentObj = obj.getParent();
			obj.setMapFollowParent(parentObj);
			obj.setMapFollowType(1);
			sq_ChangeDrawLayer(obj, 1);
			obj.getVar("targetObj").clear_obj_vector();
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(state, pIntVec, STATE_PRIORITY_AUTO, false, "");
		break;
		case 1:
			local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/hailloop_00.ani");
			obj.setCurrentAnimation(ani);
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 6);
			local Term = receiveData.readDword();
			local attackBonusRate = parentChr.sq_GetPowerWithPassive(99, -1, 4, -1, 2.5);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackPower(attackInfo, attackBonusRate);
			obj.setTimeEvent(0, Term, 0, true);
			sq_moveWithParent(obj.getParent(), obj);
			obj.getVar("Parent").clear_obj_vector();
			obj.getVar("Parent").push_obj_vector(obj.getParent());
		break;
		case 2:
			local random = sq_getRandom(0, 2);
			obj.getVar("type").clear_vector();
			obj.getVar("type").push_vector(random);
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
		break;
		case 3:
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
		break;
		case 4:
			mage.getVar("chaser").push_obj_vector(obj);
			obj.getVar("time").clear_vector();
			obj.getVar("time").push_vector(xuanwenchixushijian);
			obj.getVar("ChaserTimer").clear_ct_vector();
			obj.getVar("ChaserTimer").push_ct_vector();
			obj.getVar("wavetimer").clear_ct_vector();
			obj.getVar("wavetimer").push_ct_vector();
			obj.getVar("wavetimer").get_ct_vector(0).Reset();
			obj.getVar("wavetimer").get_ct_vector(0).Start(200,0);
			obj.getVar("ChaserXWaveState").clear_vector();
			obj.getVar("ChaserXWaveState").push_vector(0);
			obj.getVar("ChaserZWaveState").clear_vector();
			obj.getVar("ChaserZWaveState").push_vector(0);
			obj.getVar("ChaserXWave").clear_vector();
			obj.getVar("ChaserXWave").push_vector(0);
			obj.getVar("ChaserZWave").clear_vector();
			obj.getVar("ChaserZWave").push_vector(0);
			local pIntVec = sq_GetGlobalIntVector();
			sq_IntVectorClear(pIntVec);
			obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
			local parentObj = obj.getParent();
			obj.setMapFollowParent(parentObj);
			obj.setMapFollowType(1);
		break;
		case 100:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/swing/swingarmonia_shoot_precencia.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 13);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 13, 0, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(13, 1);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			local ani = obj.getCurrentAnimation();
			ani.setSpeedRate(200.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 101:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/swing/swingarmonia_shoot_precencia.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 244);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 244, 0, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(244, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			local ani = obj.getCurrentAnimation();
			ani.setSpeedRate(200.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 102:
			obj.setCurrentAnimation(sq_CreateAnimation("", "character/mage/animation/precencia/chasersexplosion/precencia/chaserexplosionfront_07.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 1);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 10);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 10, 0, level)*1500;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(10, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate*2, sizeRate*2, sizeRate*2);
			als_ani(obj, "character/mage/animation/precencia/chasersexplosion/precencia/chaserexplosionbottom_09.ani", 0, -1, 0, 0, size, 1, 0, 2.0);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 103:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/strengthhandstrike/shootingstar.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 2);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 68);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 68, 1, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(68, 5);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(1000);
			obj.getVar("pos").push_vector(350);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 104:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/strengthhandstrike/shootingstarexplosion_04.ani"));
		break;
		case 105:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/dragondance/dragonspear_exp_03.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 3);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 69);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 69, 7, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(69, 1);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 9, 400);
		break;
		case 106:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/quasarexplosion/precencia/precencia_quasarexplosion_boom.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 4);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 247);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 247, 0, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(247, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 9, 500);
		break;
		case 107:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/chasercluster/bigone/chaserclusterbigonestart_00.ani"));
			local size = pChrOBJ.sq_GetIntData(242, 0);
			local sizeRate = size.tofloat() / 130.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		break;
		case 108:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/chasercluster/bigone/chaserclusterbigoneloop_00.ani"));
			local size = pChrOBJ.sq_GetIntData(242, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			local level = sq_GetSkillLevel(pChrOBJ, 242);
			local time =  sq_GetLevelData(pChrOBJ, 242, 2, level);
			obj.setTimeEvent(0, time, 1, false);
		break;
		case 109:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/chasercluster/bigone/chaserclusterbigoneend_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 5);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 242);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 242, 0, level)*5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(242, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(1, 30, 30, false)
			sq_SetMyShake(obj, 9, 500);
		break;
		case 110:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/precencia/primitivechaser/start/ccon_00.ani"));
			local size = pChrOBJ.sq_GetIntData(123, 12);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(300);
			obj.getVar("pos").push_vector(100);
		break;
		case 111:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/precencia/primitivechaser/loop/cc_00.ani"));
			local size = pChrOBJ.sq_GetIntData(123, 12);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			obj.setTimeEvent(2, 300, 1, false);
		break;
		case 112:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/precencia/primitivechaser/explosion/ccpp_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 5);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 123);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 123, 4, level)*600;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(123, 12);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 113:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/mage/animation/doubleswing/double_swing_sub_up_dodge.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 9);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 125);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 125, 0, level)*4;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 125, 3, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/character/mage/animation/doubleswing/double_swing_sub_down_dodge.ani", 0, -1, 0, 0, size, 1, 0, 1.0);
			sq_SetMyShake(obj, 5, 300);
		break;
		case 114:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/character/mage/animation/doubleswing/double_swing_sub_up_dodge.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 9);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 125);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 125, 1, level)*4;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 125, 3, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/character/mage/animation/doubleswing/double_swing_sub_down_dodge.ani", 0, -1, 0, 0, size, 1, 0, 1.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 200:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/lavapotion/lava_potion_throw_d_up.ani"));
			als_ani(obj, "passiveobject/skillre/mage/animation/lavapotion/lava_potion_throw_n_down.ani", 0, -1, 0, 0, 100, 1, 0, 1.0);
			obj.setTimeEvent(3, 180, 1, false);
		break;
		case 201:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/lavapotion/lavapotionfail_22.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 101);
			local attackBonusRate =  pChrOBJ.sq_GetPowerWithPassive(101, -1, 2, -1, 25.0);
			sq_SetCurrentAttackPower(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(101, 9);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/mage/animation/lavapotion/lavapotionfailbottom_01.ani", 0, -1, 0, 0, size, 1, 0, 1.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 202:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/transformflapperex/flyflapex_land_ground_crack.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 95);
			local attackBonusRate =  pChrOBJ.sq_GetPowerWithPassive(95, -1, 0, -1, 5.0);
			sq_SetCurrentAttackPower(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(95, 9);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/mage/animation/transformflapperex/flyflapex_land_front.ani", 0, -1, 0, 0, size, 1, 0, 1.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 203:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/transformflapperex/flyflapex_land_ground_crack.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 115);
			local attackBonusRate =  pChrOBJ.sq_GetPowerWithPassive(115, -1, 0, -1, 5.0);
			sq_SetCurrentAttackPower(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(115, 10);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/mage/animation/transformflapperex/flyflapex_land_front.ani", 0, -1, 0, 0, size, 1, 0, 1.0);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 300:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/void/lv95assimilate/start_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 12);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 26);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 26, 1, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 26, 5, level);
			local sizeRate = size.tofloat() / 1000.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(4, 30, 999, false);
			obj.setTimeEvent(5, 360, 1, false);
		break;
		case 301:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/void/lv95assimilate/loop_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 12);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 26);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 26, 1, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 26, 5, level);
			local sizeRate = size.tofloat() / 1000.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(6, 30, 999, false);
			obj.setTimeEvent(7, 3000, 1, false);
		break;
		case 302:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/void/lv95assimilate/end_04.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 26);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 26, 1, level)*10;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 26, 5, level);
			local sizeRate = size.tofloat() / 1000.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 303:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/flamestrike/lv95assimilate/flamestrikebottoma_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 14);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 57);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 57, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 57, 1, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
			sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
		break;
		case 304:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/flamestrike/lv95assimilate/flamestrikea_00.ani"));
			local level = sq_GetSkillLevel(pChrOBJ, 57);
			local size = sq_GetLevelData(pChrOBJ, 57, 1, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.setTimeEvent(8, 1000, 1, false);
		break;
		case 305:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/flamestrike/lv95assimilate/flamestrikeb_02.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 57);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 57, 0, level)*5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(pChrOBJ, 57, 1, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
		break;
		case 306:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/mage/animation/thunderrage/thunderrage_cast_end_shot_back_05.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 16);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(pChrOBJ, 111);
			local attackBonusRate =  sq_GetLevelData(pChrOBJ, 111, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = pChrOBJ.sq_GetIntData(111, 6);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "character/mage/effect/animation/thunderrage/thunderrage_cast_end_shot_front_00.ani", -5, 1, 5, 0, size, 1, 0, 1.0);
			local ani = obj.getCurrentAnimation();
			ani.setSpeedRate(150.0);
			sq_SetMyShake(obj, 8, 400);
			obj.setTimeEvent(9, 25, 30, false);
		break;
	}
}

function setState_po_mage_skill(obj, state, datas)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local id = obj.getVar("id").get_vector(0);
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(state);
	switch(id)
	{
		case 0:
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudstart_body.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 11:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudstay_body.ani");
					obj.setCurrentAnimation(ani);
					local Term = sq_GetIntData(parentChr, 99, 13) / 4;
					obj.setTimeEvent(1, Term / 2, 0, true);
					obj.setTimeEvent(2, sq_GetIntData(parentChr, 99, 13), 0, true);
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(1);
					sq_BinaryWriteDword(Term);
					sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, obj.getXPos(), obj.getYPos(), obj.getZPos());
					obj.sq_PlaySound("REDCANDY_HAIL_LOOP",243361);
				break;
				case 12:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudmovea_body.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 13:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudmoveb_body.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 14:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudattackstart_body.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 15:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudattackloop_body.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 16:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudattackend_body.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 17:
					obj.sq_PlaySound("R_REDCANDY_JACKFROST_02");
					obj.sq_PlaySound("REDCANDY_DISAPPEAR_02");
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/acidcloudend_body.ani");
					obj.setCurrentAnimation(ani);
					local ani = sq_CreateAnimation("", "character/mage/effect/animation/acidcloud/redcandy/acidcloudendfront_02.ani");
					local pooledObj = sq_CreatePooledObject(ani, true);
					pooledObj = sq_SetEnumDrawLayer(pooledObj, 1);
					pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos() + 1, obj.getZPos());
					sq_AddObject(obj,pooledObj,2,false);
					obj.stopSound(243361);
					pChrOBJ.stopSound(243361);
					local count = obj.getMyPassiveObjectCount(24336);
					for (local i = 0; i < count; i++)
					{
						local acidcloud = obj.getMyPassiveObject(24336, i);
						if(!acidcloud) continue;
						if (acidcloud && sq_IsMyControlObject(acidcloud))
						{
							if(acidcloud.getVar("id").get_vector(0) == 1)
							{
								sq_SendDestroyPacketPassiveObject(obj);
							}
						}
					}
				break;
			}
		break;
		case 2:
			local type = ["a", "b", "c"];
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("","character/mage/effect/animation/acidcloud/redcandy/hailobject"+ type[obj.getVar("type").get_vector(0)] +"_00.ani");
					obj.setCurrentAnimation(ani);
					obj.sq_SetMoveParticle("particle/hail.ptl", 0.0, 0.0);
				break;
				case 11:
					local ani = sq_CreateAnimation("","character/mage/effect/animation/acidcloud/redcandy/hailobjectground"+ type[obj.getVar("type").get_vector(0)] +"_00.ani");
					obj.setCurrentAnimation(ani);
					local ani = sq_CreateAnimation("", "character/mage/effect/animation/acidcloud/redcandy/hailobjectbottom_00.ani");
					local pooledObj = sq_CreatePooledObject(ani, true);
					pooledObj = sq_SetEnumDrawLayer(pooledObj, 2);
					pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
					sq_AddObject(obj,pooledObj,2,false);
				break;
			}
		break;
		case 3:
			switch (state)
			{
				case 10:
					obj.setDirection(sq_getRandom(0, 1));
					local ani = sq_CreateAnimation("","character/mage/effect/animation/acidcloud/redcandy/icefrag_00.ani");
					obj.setCurrentAnimation(ani);
					obj.sq_SetMoveParticle("particle/hailstonefall.ptl", 0.0, 0.0);
				break;
				case 11:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/acidcloud/redcandy/hailstoneattack.ani");
					obj.setCurrentAnimation(ani);
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 7);
					local attackBonusRate = parentChr.sq_GetPowerWithPassive(99, -1, 1, -1, 2.5);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackPower(attackInfo, attackBonusRate);

					local ani = sq_CreateAnimation("", "character/mage/effect/animation/acidcloud/redcandy/iceexplosionbottom_00.ani");
					local pooledObj = sq_CreatePooledObject(ani, true);
					pooledObj = sq_SetEnumDrawLayer(pooledObj, 2);
					pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
					sq_AddObject(obj,pooledObj,2,false);

					local ani = sq_CreateAnimation("", "character/mage/effect/animation/acidcloud/redcandy/iceexplosion_01.ani");
					local pooledObj = sq_CreatePooledObject(ani, true);
					pooledObj = sq_SetEnumDrawLayer(pooledObj, 1);
					pooledObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos());
					sq_AddObject(obj,pooledObj,2,false);
				break;
			}
		break;
		case 4:
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/precencia/primitivechaser/start/ccon_00.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 11:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/precencia/primitivechaser/loop/cc_00.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 12:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/precencia/primitivechaser/end/ccoff_00.ani");
					obj.setCurrentAnimation(ani);
				break;
				case 13:
					local mage = sq_ObjectToSQRCharacter(pChrOBJ);
					mage.getVar("chaser").remove_obj_vector(obj);
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/precencia/primitivechaser/attack/attack_00.ani");
					obj.setCurrentAnimation(ani);
					obj.getVar("pos").clear_vector();
					obj.getVar("pos").push_vector(obj.getXPos());
					obj.getVar("pos").push_vector(obj.getYPos());
					obj.getVar("pos").push_vector(obj.getZPos());
					obj.getVar("pos").push_vector(sq_GetVectorData(datas, 0));
					obj.getVar("pos").push_vector(sq_GetVectorData(datas, 1));
					obj.getVar("pos").push_vector(sq_GetVectorData(datas, 2));
					obj.getVar("pos").push_vector(300);
					sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
					local attackBonus = mage.sq_GetPowerWithPassive(83, -1, 11, -1, 1.0);
					sq_SetCurrentAttackPower(sq_GetCurrentAttackInfo(obj), attackBonus);
				break;
				case 14:
					local ani = sq_CreateAnimation("","passiveobject/skillre/mage/animation/precencia/primitivechaser/explosion/ccpp_00.ani");
					obj.setCurrentAnimation(ani);
				break;
			}
		break;
	}
}

function procAppend_po_mage_skill(obj)
{
	if(!obj) return;
	local id = obj.getVar("id").get_vector(0);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local mage = sq_ObjectToSQRCharacter(pChrOBJ);
	if(!parentChr) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	local state = obj.getVar("state").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	local time = sq_GetObjectTime(obj);
	switch (id)
	{
		case 0:
			if(state != 17 && time >= obj.getVar("time").get_vector(0))
			{
				obj.stopTimeEvent(0);
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				obj.addSetStatePacket(17, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
			switch (state)
			{
				case 11:
					local targetObj = onGetTarget_jackfall(obj, 1000);
					if(targetObj)
					{
						obj.sq_PlaySound("R_REDCANDY_JACKFROST_01");
						obj.getVar("targetObj").push_obj_vector(targetObj);
						obj.setTimeEvent(0, 20, 0, true);
					}
				break;
			}
		break;
		case 1:
			if(!obj.getVar("Parent").get_obj_vector(0) || obj.getParent().getVar("attack").getBool(0) == false)
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 2:
		case 3:
			if(state == 10)
			{
				if(z <= 0)
				{
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(11, pIntVec, STATE_PRIORITY_AUTO, false, "");
				}
			}
		break;
		case 4:
			local chasertimer = obj.getVar("ChaserTimer").get_ct_vector(0);
			local chasertime = 0;
			if(chasertimer)
				chasertime = chasertimer.Get();
			local chaserIndex = mage.getVar("chaser").get_obj_vector_index(obj);
			local wavetimer = obj.getVar("wavetimer").get_ct_vector(0).Get();
			local XWaveState = obj.getVar("ChaserXWaveState").get_vector(0);
			local ZWaveState = obj.getVar("ChaserZWaveState").get_vector(0);
			local Xwave = obj.getVar("ChaserXWave").get_vector(0);
			local Zwave = obj.getVar("ChaserZWave").get_vector(0);
			if(wavetimer > 36)
			{		
				obj.getVar("wavetimer").get_ct_vector(0).Reset();
				obj.getVar("wavetimer").get_ct_vector(0).Start(200,0);	
				if(XWaveState == 0)
				{
					if(Xwave < 3)
					{
						Xwave += 2;
						if(Xwave >= 2)
							obj.getVar("ChaserXWaveState").set_vector(0,1);
					}
				}
				else
				{
					if(Xwave > -2)
					{
						Xwave -= 1;
						if(Xwave <= -2)
							obj.getVar("ChaserXWaveState").set_vector(0,0);
					}
				}
				obj.getVar("ChaserXWave").set_vector(0,Xwave);
				if(ZWaveState == 0)
				{
					if(Zwave < 3)
					{
						Zwave += 1;
						if(Zwave >= 3)
							obj.getVar("ChaserZWaveState").set_vector(0,1);
					}
				}
				else
				{
					if(Zwave > -3)
					{
						Zwave -= 1;
						if(Zwave <= -3)
							obj.getVar("ChaserZWaveState").set_vector(0,0);
					}
				}
				obj.getVar("ChaserZWave").set_vector(0,Zwave);
			}
			else
			{
				 Xwave = 0;
				 Zwave = 0;
			}
			local groupIndex = chaserIndex / 3;
			local rankIndex = chaserIndex % 3;
			local Zoff = 70;
			if(rankIndex == 0)
				Zoff += 25;
			else if(rankIndex == 1)
				Zoff -= 20;
			local Xoff = -50;
			if(rankIndex == 1)
				Xoff += 10;
			else if(rankIndex == 2)
				Xoff += 15;
			local addx = -0;
			if(mage.getDirection() == 1) addx = 20;
			local centerXPos = sq_GetDistancePos(mage.getXPos(), mage.getDirection(), addx + Xoff + -30 * (groupIndex + 1));
			local centerYPos = mage.getYPos();
			local centerZPos = mage.getZPos() + Zoff;
			local selfXPos = obj.getXPos();
			local selfZPos = obj.getZPos();
			local targetXPos = sq_GetAccel(selfXPos - Xwave / 2, centerXPos, chasertime, 200, true);
			local targetZPos = sq_GetUniformVelocity(selfZPos - Zwave / 2, centerZPos , chasertime, 150);
			chasertimer.Reset();
			chasertimer.Start(200,0);
			if(state < 13)
				sq_SetCurrentPos(obj, targetXPos + Xwave , centerYPos, targetZPos+ Zwave);
			if(state < 12 && time >= obj.getVar("time").get_vector(0))
			{
				mage.getVar("chaser").remove_obj_vector(obj);
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				obj.addSetStatePacket(12, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}
			if(state == 13)
			{
				if(currentT <= obj.getVar("pos").get_vector(6))
				{
					local x = sq_GetUniformVelocity(obj.getVar("pos").get_vector(0), obj.getVar("pos").get_vector(3) , currentT, obj.getVar("pos").get_vector(6));
					local y = sq_GetUniformVelocity(obj.getVar("pos").get_vector(1), obj.getVar("pos").get_vector(4) , currentT, obj.getVar("pos").get_vector(6));
					local z = sq_GetUniformVelocity(obj.getVar("pos").get_vector(2), obj.getVar("pos").get_vector(5) , currentT, obj.getVar("pos").get_vector(6));
					sq_SetCurrentPos(obj, x , y, z);
				}else
				{
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(14, pIntVec, STATE_PRIORITY_AUTO, false, "");
				}
			}
		break;
		case 103:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 110:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
	}
}


function onTimeEvent_po_mage_skill(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if(!parentChr) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	switch(id)
	{
		case 0:
			switch (timeEventIndex)
			{
				case 0:
					local targetObj = obj.getVar("targetObj").get_obj_vector(0);
					local isEnd = false;
					local isMy = obj.isMyControlObject();
					local activeObj  = sq_GetCNRDObjectToActiveObject(targetObj);
					if(targetObj && !activeObj.isDead())
					{
						local objx = obj.getXPos();
						local objy = obj.getYPos();
						local targetObjx = targetObj.getXPos() + 10;
						local targetObjy = targetObj.getYPos() + 5;
						local distanceX = sq_Abs(objx - targetObjx);
						local distanceY = sq_Abs(objy - targetObjy);
						if(obj.getVar("attack").getBool(0) == false)
						{
							local Term = sq_GetIntData(parentChr, 99, 13) / 4;
							sq_BinaryStartWrite();
							sq_BinaryWriteDword(1);
							sq_BinaryWriteDword(Term);
							sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, obj.getXPos(), obj.getYPos(), obj.getZPos());
							obj.getVar("attack").setBool(0, true);
						}
						if(distanceX <= 100 && distanceY <= 50)
						{
							if(state != 14 && state != 15)
							{
								local pIntVec = sq_GetGlobalIntVector();
								sq_IntVectorClear(pIntVec);
								obj.addSetStatePacket(14, pIntVec, STATE_PRIORITY_AUTO, false, "");
							}
						}else
						{
							local pIntVec = sq_GetGlobalIntVector();
							sq_IntVectorClear(pIntVec);
							if(targetObjx > objx && state != 12)
								obj.addSetStatePacket(12, pIntVec, STATE_PRIORITY_AUTO, false, "");
							else if(targetObjx < objx && state != 13)
								obj.addSetStatePacket(13, pIntVec, STATE_PRIORITY_AUTO, false, "");
						}
						if(distanceX > 0)
						{
							local offsetX = distanceX / 60 + 1;
							if(objx > targetObjx) offsetX /= -1;
							sq_setCurrentAxisPos(obj, 0, objx + offsetX);
						}
						if(distanceY > 0)
						{
							local offsetY = distanceY / 60 + 1;
							if(objy > targetObjy) offsetY /= -1;
							sq_setCurrentAxisPos(obj, 1, objy + offsetY);
						}
						obj.getVar("pos").set_vector(0, targetObjx);
						obj.getVar("pos").set_vector(1, targetObjy);
					}
					else
						isEnd = true;
					if(isEnd == true && isMy)
					{
						local targetObj = onGetTarget_jackfall(obj, 300);
						if(targetObj)
						{
							obj.getVar("targetObj").clear_obj_vector();
							obj.getVar("targetObj").push_obj_vector(targetObj);
							obj.stopTimeEvent(0);
							obj.setTimeEvent(0, 20, 0, true);
						}
						else
						{
							obj.stopTimeEvent(0);
							obj.getVar("attack").setBool(0, false);
							local pIntVec = sq_GetGlobalIntVector();
							sq_IntVectorClear(pIntVec);
							obj.addSetStatePacket(16, pIntVec, STATE_PRIORITY_AUTO, false, "");
						}
					}
				break;
				case 1:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(2);
					sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, obj.getXPos() + sq_getRandom(-115, 115), obj.getYPos() + sq_getRandom(-20, -1), obj.getZPos()-30);
				break;
				case 2:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(3);
					sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, obj.getXPos() + sq_getRandom(-100, 100), obj.getYPos() + sq_getRandom(-15, -1), obj.getZPos()-90);
				break;
			}
		break;
		case 1:
			switch (timeEventIndex)
			{
				case 0:
					obj.resetHitObjectList();
				break;
			}
		break;
		case 108:
			if(timeEventIndex == 0)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(109);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 109:
			if(timeEventIndex == 1)
			{
				obj.resetHitObjectList();
			}
		break;
		case 111:
			if(timeEventIndex == 2)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(112);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 200:
			if(timeEventIndex == 3)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(201);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacket(obj, 24336, 0, 160, 0, 0, obj.getDirection());
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 300:
			if(timeEventIndex == 4)
			{
				obj.resetHitObjectList();
			}
			if(timeEventIndex == 5)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(301);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 301:
			if(timeEventIndex == 6)
			{
				obj.resetHitObjectList();
			}
			if(timeEventIndex == 7)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(302);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 304:
			if(timeEventIndex == 8)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(305);
				sq_BinaryWriteDword(0);
				sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 306:
			if(timeEventIndex == 9)
			{
				obj.resetHitObjectList();
			}
		break;
	}
}

function onAttack_po_mage_skill(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	switch(id)
	{
		case 1:
			local Skilllevel = sq_GetSkillLevel(pChrOBJ, 99);
			local lifeTime = sq_GetLevelData(pChrOBJ, 99, 5, Skilllevel);
			local attackdown = sq_GetLevelData(pChrOBJ, 99, 6, Skilllevel);
			local defencedown = sq_GetLevelData(pChrOBJ, 99, 7, Skilllevel);
			local watertolerancedown = sq_GetLevelData(pChrOBJ, 99, 8, Skilllevel);
			local appendage = sq_CreateChangeStatus(CHANGE_STATUS_TYPE_EQUIPMENT_PHYSICAL_ATTACK, false, -attackdown.tofloat(), lifeTime);
			if(appendage)
			{
				appendage.sq_AddChangeStatus(CHANGE_STATUS_TYPE_EQUIPMENT_PHYSICAL_DEFENSE, false, -defencedown.tofloat());
				appendage.sq_AddChangeStatus(CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_WATER, false, -watertolerancedown.tofloat());
				appendage.sq_Append(damager, obj, 99);
			}
		break;
		case 4:
			switch (state)
			{
				case 13:
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(14, pIntVec, STATE_PRIORITY_AUTO, false, "");
				break;
			}
		break;
		case 103:
		local x = sq_GetCenterXPos(boundingBox);
		local z = sq_GetCenterZPos(boundingBox);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(104);
		sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, damager.getYPos(), z);
		break;
		case 201:
			local Skilllevel = sq_GetSkillLevel(pChrOBJ, 101);
			local lifeTime = sq_GetLevelData(pChrOBJ, 101, 0, Skilllevel);
			local movedown = sq_GetLevelData(pChrOBJ, 101, 11, Skilllevel);
			local jumpdown = sq_GetLevelData(pChrOBJ, 101, 12, Skilllevel);
			local firetolerancedown = sq_GetLevelData(pChrOBJ, 101, 13, Skilllevel);
			local appendage = sq_CreateChangeStatus(CHANGE_STATUS_TYPE_MOVE_SPEED, false, -movedown.tofloat(), lifeTime);
			if(appendage)
			{
				appendage.sq_AddChangeStatus(CHANGE_STATUS_TYPE_JUMP_POWER, false, -jumpdown.tofloat());
				appendage.sq_AddChangeStatus(CHANGE_STATUS_TYPE_ELEMENT_TOLERANCE_FIRE, false, -firetolerancedown.tofloat());
				appendage.sq_Append(damager, obj, 101);
			}
		break;
		case 303:
		if(!damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
		local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 57, false, "character/swordman/shockwaveareanew/ap_shockwaveareanew.nut", true);
		if(masterAppendage)
		{
			sq_HoldAndDelayDie(damager, obj, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, masterAppendage);
			masterAppendage.sq_SetValidTime(2500);
		}
		local x = sq_GetCenterXPos(boundingBox);
		local z = sq_GetCenterZPos(boundingBox);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(304);
		sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, damager.getYPos(), 0);
		break;
	}
}

function onEndCurrentAni_po_mage_skill(obj)
{
	if(!obj) return;
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	pChrOBJ = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	switch (id)
	{
		case 0:
			switch (state)
			{
				case 10:
				case 14:
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(state + 1, pIntVec, STATE_PRIORITY_AUTO, false, "");
				break;
				case 12:
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(12, pIntVec, STATE_PRIORITY_AUTO, false, "");
				break;
				case 13:
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(13, pIntVec, STATE_PRIORITY_AUTO, false, "");
				break;
				case 16:
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(11, pIntVec, STATE_PRIORITY_AUTO, false, "");
				break;
				case 17:
					sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		break;
		case 2:
		case 3:
			if(state == 11)
				sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 4:
			switch (state)
			{
				case 10:
					local pIntVec = sq_GetGlobalIntVector();
					sq_IntVectorClear(pIntVec);
					obj.addSetStatePacket(state + 1, pIntVec, STATE_PRIORITY_AUTO, false, "");
				break;
				case 12:
				case 14:
					sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		break;
		case 100:
		case 101:
		case 102:
		case 103:
		case 104:
		case 105:
		case 106:
		case 109:
		case 112:
		case 113:
		case 114:
		case 201:
		case 202:
		case 203:
		case 302:
		case 303:
		case 305:
		case 306:
			sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 107:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(108);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
		case 110:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(111);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24336, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
		break;
	}
}

function onGetTarget_jackfall(obj, distance)
{
	if(!obj) return null;
	local objectManager = obj.getObjectManager();
	if (objectManager == null)
		return null;
	local minDistance = 0;
	local target = null;
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); i+=1)
	{
		local object = objectManager.getCollisionObject(i);
		if (object && obj.isEnemy(object) && object.isInDamagableState(obj) && object.isObjectType(OBJECTTYPE_ACTIVE))
		{
			local activeObj = sq_GetCNRDObjectToActiveObject(object);
			if(!activeObj.isDead())
			{
				if(sq_GetDistanceObject(obj, object, false) < distance)
				{
					if (target == null || sq_GetDistanceObject(obj, object, false) < minDistance)
					{
						target = activeObj;
						minDistance = sq_GetDistanceObject(obj, object, false);
					}
				}
			}
		}
	}
	return target;
}