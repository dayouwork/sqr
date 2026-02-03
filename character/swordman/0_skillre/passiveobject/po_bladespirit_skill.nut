
function setCustomData_po_bladespirit_skill(obj, receiveData)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local id = receiveData.readDword();
	obj.getVar("id").clear_vector();
	obj.getVar("id").push_vector(id);
	switch(id)
	{
		case 0:
			local skillLevel = sq_GetSkillLevel(parentChr, 44);
			local SizePx = sq_GetLevelData(parentChr, 44, 0, skillLevel);
			local Time = sq_GetLevelData(parentChr, 44, 1, skillLevel);
			local Ms_Count = sq_GetLevelData(parentChr, 44, 2, skillLevel);
			local TotalNumber = (Time / 1000) * Ms_Count;
			local HitTime = 1000 / Ms_Count;
			obj.setTimeEvent(0, HitTime.tointeger(), TotalNumber.tointeger(), true);
			obj.getVar("mubei").clear_vector();
			obj.getVar("mubei").push_vector(TotalNumber.tointeger());
			obj.getVar("mubei").push_vector(SizePx.tointeger());
		break;
		case 1:
			obj.setDirection(sq_getRandom(0, 1));
			local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/tombstone/tombstone.ani");
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 0);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			local damage = parentChr.sq_GetPowerWithPassive(44, -1, 3, -1, 1.0);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			sq_SetCurrentAttackPower(attackInfo, damage);
			local skillLevel = sq_GetSkillLevel(parentChr, 44);
			local Rate = sq_GetLevelData(parentChr, 44, 5, skillLevel);
			Rate = Rate * 0.1;
			local Level = sq_GetLevelData(parentChr, 44, 4, skillLevel);
			local Time = sq_GetLevelData(parentChr, 44, 6, skillLevel);
			local Vauel = sq_GetLevelData(parentChr, 44, 7, skillLevel);
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, ACTIVESTATUS_CURSE ,Rate.tointeger() , Level, Time, Vauel, 0);
		break;
		case 2:
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar().clear_vector();
			obj.getVar().push_vector(0);
			obj.setMapFollowParent(parentChr);
			obj.setMapFollowType(1);
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(10);
			obj.sendStateOnlyPacket(10);
			obj.flushSetStatePacket();
			sq_ChangeDrawLayer(obj, 2);
		break;
		case 3:
			obj.getVar("flag").clear_vector();
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			obj.getVar("flag").push_vector(receiveData.readDword());
			local state = receiveData.readDword();
			obj.getVar("state").clear_vector();
			obj.getVar("state").push_vector(state);
			obj.getVar().clear_vector();
			obj.getVar().push_vector(0);
			obj.sendStateOnlyPacket(state);
			obj.flushSetStatePacket();
			obj.setMapFollowParent(parentChr);
			obj.setMapFollowType(1);
		break;
		case 4:
			local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/indaramang/talisman/lastexplosionfront_32.ani");
			local sizeRate = receiveData.readDword().tofloat() / 100;
			ani.setImageRateFromOriginal(sizeRate, sizeRate);
			ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(ani, sizeRate, sizeRate, sizeRate);
			obj.setCurrentAnimation(ani);
			local attackInfo = sq_GetCustomAttackInfo(obj, 5);
			sq_SetCurrentAttackInfo(obj, attackInfo);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local attackrate = receiveData.readDword();
			sq_SetCurrentAttackBonusRate(attackInfo, attackrate);
			local LightningProbability = receiveData.readDword();
			local LightningLevel = receiveData.readDword();
			local LightningTime = receiveData.readDword();
			local LightningDamage = receiveData.readDword();
			sq_SetChangeStatusIntoAttackInfo(attackInfo, 0, ACTIVESTATUS_LIGHTNING, LightningProbability, LightningLevel, LightningTime, LightningDamage);
			sq_SetMyShake(obj, 8, 400);
		break;
		case 20:
			local parentChr = obj.getTopCharacter();
			parentChr = sq_GetCNRDObjectToSQRCharacter(parentChr);
			local Group = receiveData.readDword();
			local Unique = receiveData.readDword();
			local damage = receiveData.readDword();
			local X = receiveData.readDword();
			local Z = receiveData.readDword();
			obj.getVar("darkflame").clear_vector();
			obj.getVar("darkflame").push_vector(Group);
			obj.getVar("darkflame").push_vector(Unique);
			obj.getVar("darkflame").push_vector(damage);
			obj.getVar("darkflame").push_vector(X);
			obj.getVar("darkflame").push_vector(Z);
			local damager = sq_GetObject(obj, Group, Unique);
			if(damager)
			damager = sq_GetCNRDObjectToActiveObject(damager);
			sq_moveWithParent(damager, obj);
			local skilllevel = sq_GetSkillLevel(parentChr, 82);
			local delay = sq_GetLevelData(parentChr, 82, 6 ,skilllevel);
			local HitCount = sq_GetLevelData(parentChr, 82, 5 ,skilllevel);
			obj.setTimeEvent(0, delay, HitCount, false);
			obj.sendStateOnlyPacket(10);
			obj.flushSetStatePacket();
		break;
		case 100:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/hardattackcharge/bladepantom_bladepantombody.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 6);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 5);
			local attackBonusRate =  sq_GetLevelData(parentChr, 5, 0, level)*15;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size =  125;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(300);
			obj.getVar("pos").push_vector(300);
			sq_SetMyShake(obj, 5, 300);
		break;
		case 101:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/moonlightslash/moonexplosion_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 7);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 77);
			local attackBonusRate =  sq_GetLevelData(parentChr, 77, 0, level)*3;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(77, 4);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 5, 300);
			obj.setTimeEvent(3, 30, 30, false);
		break;
		case 102:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/slashofboom/ghostwind/ghostwind_1.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 60);
			local attackBonusRate =  sq_GetLevelData(parentChr, 60, 0, level)/4;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(60, 1);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 6, 300);
			obj.setTimeEvent(4, 50, 30, false);
		break;
		case 103:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/slashofboom/ghostwind/ghostwind_1.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 8);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 237);
			local attackBonusRate =  sq_GetLevelData(parentChr, 237, 1, level)/10;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(parentChr, 237, 0, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
			obj.setTimeEvent(5, 50, 30, false);
		break;
		case 200:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/gorecross_awakening/gorecrossm_slash.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 9);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 64);
			local attackBonusRate =  sq_GetLevelData(parentChr, 64, 10, level)*60;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(parentChr, 64, 9, level);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			local bloodProc = sq_GetLevelData(pChrOBJ, 64, 2, sq_GetSkillLevel(pChrOBJ, 64)) / 10;
			local bloodLevel = sq_GetLevelData(pChrOBJ, 64, 3, sq_GetSkillLevel(pChrOBJ, 64));
			local bloodTime = sq_GetLevelData(pChrOBJ, 64, 4, sq_GetSkillLevel(pChrOBJ, 64));
			local bloodDamage = sq_GetLevelData(pChrOBJ, 64, 5, sq_GetSkillLevel(pChrOBJ, 64)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 11, bloodProc.tointeger(), bloodLevel, bloodTime, bloodDamage, 0);
			sq_SetMyShake(obj, 5, 300);
			local movesize = sq_GetLevelData(parentChr, 64, 9, level)-100;
			obj.getVar("pos").clear_vector();
			obj.getVar("pos").push_vector(obj.getXPos());
			obj.getVar("pos").push_vector(150+movesize);
			obj.getVar("pos").push_vector(300);
		break;
		case 201:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/grabblastblood/grabblastbloodm_boom.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 10);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 31);
			local attackBonusRate =  sq_GetLevelData(parentChr, 31, 1, level)*15;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(31, 4);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 7, 300);
		break;
		case 202:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/bloodyrave/bloodyravefinish_03.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 79);
			local attackBonusRate =  sq_GetLevelData(parentChr, 79, 1, level)*2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(79, 12);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			local bloodProc = sq_GetLevelData(pChrOBJ, 79, 2, sq_GetSkillLevel(pChrOBJ, 79)) / 10;
			local bloodLevel = sq_GetLevelData(pChrOBJ, 79, 3, sq_GetSkillLevel(pChrOBJ, 79));
			local bloodTime = sq_GetLevelData(pChrOBJ, 79, 4, sq_GetSkillLevel(pChrOBJ, 79));
			local bloodDamage = sq_GetLevelData(pChrOBJ, 79, 5, sq_GetSkillLevel(pChrOBJ, 79)) * 15;
			sq_SetChangeStatusIntoAttackInfoWithEtc(attackInfo, 0, 11, bloodProc.tointeger(), bloodLevel, bloodTime, bloodDamage, 0);
			sq_SetMyShake(obj, 7, 300);
		break;
		case 203:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/bloodsnatch/bloodsnatchboomf_12.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 11);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 233);
			local attackBonusRate =  sq_GetLevelData(parentChr, 233, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(233, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 300:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/shockwavearea/110lvequipment/wavea_00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 12);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 57);
			local attackBonusRate =  sq_GetLevelData(parentChr, 57, 0, level)*5;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = sq_GetLevelData(parentChr, 57, 4, level)/4;
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/swordman/animation/shockwavearea/110lvequipment/thunder/indaramingthunder_bodylightningfront.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "passiveobject/skillre/swordman/animation/shockwavearea/110lvequipment/thunder/105lvequipment_wave_thunder_bodylightningfront.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 8, 300);
		break;
		case 301:
			obj.setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/shockwavearea/new/awaken/ring/shockwavearearingloopfront_07_02.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 57);
			local attackBonusRate =  sq_GetLevelData(parentChr, 57, 1, level)/2;
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			als_ani(obj, "character/swordman/effect/animation/shockwavearea/new/awaken/ring/shockwavearearingloopback_00_02.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
			obj.setTimeEvent(6, 100, 9999, false);
			obj.setTimeEvent(7, 3000, 1, false);
		break;
		case 302:
			obj.setCurrentAnimation(sq_CreateAnimation("", "character/swordman/effect/animation/shockwavearea/new/awaken/ring/shockwavearearingexplosionfront_05_01.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 13);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 57);
			local attackBonusRate =  sq_GetLevelData(parentChr, 57, 2, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			als_ani(obj, "character/swordman/effect/animation/shockwavearea/new/awaken/ring/shockwavearearingexplosionback_00_01.ani", 0, 0, 0, 0, 100, 0, 0, 1.0);
		break;
		case 303:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/new_skill/3rd/animation/explosionofpath/multihitdummy.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 14);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 134);
			local attackBonusRate =  sq_GetLevelData(parentChr, 134, 1, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(134, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "character/swordman/effect/animation/explosionofpath/startfront_04.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "character/swordman/effect/animation/explosionofpath/start_bottom.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "character/swordman/effect/animation/explosionofpath/tracefront_01.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "character/swordman/effect/animation/explosionofpath/tracefront_02.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			als_ani(obj, "character/swordman/effect/animation/explosionofpath/tracebottom_02.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.sq_PlaySound("ASURA_EOP_MOVE_01");
			obj.sq_PlaySound("ASURA_EOP_MOVE_02");
			obj.sq_PlaySound("ASURA_EOP_MOVE_03");
			sq_SetMyShake(obj, 4, 1200);
			obj.setTimeEvent(8, 50, 30, false);
			obj.setTimeEvent(9, 1200, 1, false);
		break;
		case 304:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/new_skill/3rd/animation/explosionofpath/endfront_27.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 134);
			local attackBonusRate =  sq_GetLevelData(parentChr, 134, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(134, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/new_skill/3rd/animation/explosionofpath/endbottom_05.ani", 0, -1, 0, 0, size, 0, 0, 1.0);
			obj.sq_PlaySound("ASURA_EOP_MOVE_END");
			obj.sq_PlaySound("ASURA_EOP_SHOT");
			sq_SetMyShake(obj, 8, 300);
		break;
		case 400:
			obj.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/mysticequip/mysticequip_shockwave00.ani"));
			sq_SetCurrentAttackInfoFromCustomIndex(obj, 15);
			local attackInfo = sq_GetCurrentAttackInfo(obj);
			local level = sq_GetSkillLevel(parentChr, 253);
			local attackBonusRate =  sq_GetLevelData(parentChr, 253, 0, level);
			sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
			local size = parentChr.sq_GetIntData(253, 0);
			local sizeRate = size.tofloat() / 100.0;
			local currentAni = sq_GetCurrentAnimation(obj);
			currentAni.setImageRateFromOriginal(sizeRate, sizeRate);
			currentAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
			sq_SetAttackBoundingBoxSizeRate(currentAni, sizeRate, sizeRate, sizeRate);
			als_ani(obj, "passiveobject/skillre/swordman/animation/mysticequip/mysticequip_bodyeff.ani", 0, 0, 0, 0, size, 0, 0, 1.0);
			sq_SetMyShake(obj, 5, 300);
		break;
	}
}

function setState_po_bladespirit_skill(obj, state, datas)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local id = obj.getVar("id").get_vector(0);
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(state);
	switch(id)
	{
		case 2:
			local sizeRate = obj.getVar("flag").get_vector(5).tofloat() / 100.0;
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/bladephantom/bladephantom_talisman/bladephantom_talisman_start.ani");
					ani.setImageRateFromOriginal(sizeRate, sizeRate);
					obj.setCurrentAnimation(ani);
				break;
				case 11:
					local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/bladephantom/bladephantom_talisman/bladephantom_talisman_loop.ani");
					ani.setImageRateFromOriginal(sizeRate, sizeRate);
					obj.setCurrentAnimation(ani);
					obj.setTimeEvent(0, obj.getVar("flag").get_vector(7), 0, true);
					obj.setTimeEvent(2, 1000, 0, true);
				break;
				case 12:
					local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/bladephantom/bladephantom_talisman/bladephantom_talisman_end.ani");
					ani.setImageRateFromOriginal(sizeRate, sizeRate);
					obj.setCurrentAnimation(ani);
				break;
			}
		break;
		case 3:
			local sizeRate = obj.getVar("flag").get_vector(5).tofloat() / 100.0;
			switch (state)
			{
				case 10:
					local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/bladephantom/slash1.ani");
					sq_SetAttackBoundingBoxSizeRate(ani, sizeRate, sizeRate, sizeRate);
					ani.setImageRateFromOriginal(sizeRate, sizeRate);
					ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
					obj.setCurrentAnimation(ani);
				break;
				case 11:
					local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/bladephantom/finish_circle.ani");
					sq_SetAttackBoundingBoxSizeRate(ani, sizeRate, sizeRate, sizeRate);
					ani.setImageRateFromOriginal(sizeRate, sizeRate);
					ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
					obj.setCurrentAnimation(ani);
					ani.setSpeedRate(120.0);
					AddaAni_Als(obj, "", "passiveobject/skillre/swordman/animation/bladephantom/slash_before.ani", 0, 1, -90, 0, obj.getVar("flag").get_vector(5), 1.5, 1, 1);
				break;
			}
		break;
		case 20:
			switch(state)
			{
				case 10:
					obj.getVar("po_gq_skill_state").clear_vector();
					obj.getVar("po_gq_skill_state").push_vector(10);
					local ani = sq_CreateAnimation("","passiveobject/skillre/swordman/animation/darkflame.ani");
					obj.setCurrentAnimation(ani);
					local Group = obj.getVar("darkflame").get_vector(0);
					local Unique = obj.getVar("darkflame").get_vector(1);
					local damage = obj.getVar("darkflame").get_vector(2);
					local damager = sq_GetObject(obj, Group, Unique);
					if(damager && damager.isObjectType(OBJECTTYPE_ACTIVE))
					{
						Common_Image_Als(damager,"passiveobject/character/swordman/animation/kalla/firenormal.ani",
							obj.getVar("darkflame").get_vector(3) , 1, obj.getVar("darkflame").get_vector(4), 0, 100, 0, 1.00);
						Common_Image_Als(damager,"passiveobject/character/swordman/animation/kalla/firedodge.ani",
							obj.getVar("darkflame").get_vector(3) , 0, obj.getVar("darkflame").get_vector(4), 0, 100, 0, 1.00);
					}
				break;
			}
		break;
	}
}

function onEndCurrentAni_po_bladespirit_skill(obj)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	switch(id)
	{
		case 100:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 101:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 102:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 103:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 200:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 201:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 202:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 203:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 302:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 304:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 1:
		case 4:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
		case 2:
			if(obj.isMyControlObject())
			{
				switch (state)
				{
					case 10:
						obj.sendStateOnlyPacket(11);
						obj.flushSetStatePacket();
					break;
					case 12:
						sq_SendDestroyPacketPassiveObject(obj);
					break;
				}
			}
		break;
		case 3:
			if(obj.isMyControlObject())
			{
				switch (state)
				{
					case 10:
						obj.sendStateOnlyPacket(11);
						obj.flushSetStatePacket();
					break;
					case 11:
						sq_SendDestroyPacketPassiveObject(obj);
					break;
				}
			}
		break;
		case 20:
			local state = obj.getVar("po_gq_skill_state").get_vector(0);
			switch(state)
			{
				case 10:
					if(obj.isMyControlObject())
					{
						local Group = obj.getVar("darkflame").get_vector(0);
						local Unique = obj.getVar("darkflame").get_vector(1);
						local damage = obj.getVar("darkflame").get_vector(2);
						local damager = sq_GetObject(obj, Group, Unique);
						damager = sq_GetCNRDObjectToActiveObject(damager);
						if(damager && damager.isObjectType(OBJECTTYPE_ACTIVE))
						{
							if (obj.isExistTimeEvent(0) == true)
							{
								obj.sendStateOnlyPacket(10);
								obj.flushSetStatePacket();
							}else
							{
								sq_SendDestroyPacketPassiveObject(obj);
								local Cot = damager.getVar("darkflame").get_vector(0);
								if (Cot > 0)
								{
									damager.getVar("darkflame").set_vector(0, Cot - 1);
								}
							}
						}
					}
				break;
			}
		break;
	}
}

function procAppend_po_bladespirit_skill(obj)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if(!parentChr) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pAni = obj.getCurrentAnimation();
	local currentT = sq_GetCurrentTime(pAni);
	local frameindex = sq_GetCurrentFrameIndex(obj);
	local time = sq_GetObjectTime(obj);
	switch(id)
	{
		case 100:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 200:
			local vx = sq_GetUniformVelocity(0, obj.getVar("pos").get_vector(1), currentT, obj.getVar("pos").get_vector(2));
			local dstX = sq_GetDistancePos(obj.getVar("pos").get_vector(0), obj.getDirection(), vx);
			sq_setCurrentAxisPos(obj, 0, dstX);
		break;
		case 1:
			local z = sq_GetZPos(obj);
			local pAni = obj.getCurrentAnimation();
			local currentT = sq_GetCurrentTime(pAni);
			local zAccel = sq_GetUniformVelocity(z, 0, currentT, 300);
			sq_setCurrentAxisPos(obj, 2, zAccel);
			if (z <= 0 && obj.getVar("mubeieffetc").getBool(0) == false)
			{
				sq_SetMyShake(obj, 3, 25);
				obj.getVar("mubeieffetc").setBool(0, true);
				obj.sq_PlaySound("R_ZIEG_TOMBSTONE");
				AddaAni_Als(obj, "", "passiveobject/character/swordman/animation/tombstonedust.ani", 0, 1, 0, 0, 100, 1.0, 1, 1);
			}
		break;
		case 2:
			sq_SetCurrentPos(obj, sq_GetXPos(parentChr), sq_GetYPos(parentChr), 0);
			switch (state)
			{
				case 10:
					if(currentT >= 150)
						obj.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
				break;
				case 11:
					if(currentT >= obj.getVar("flag").get_vector(2) && obj.getVar().get_vector(0) == 0)
					{
						obj.stopTimeEvent(0);
						obj.stopTimeEvent(2);
						sq_BinaryStartWrite();
						sq_BinaryWriteDword(3);
						sq_BinaryWriteDword(obj.getVar("flag").get_vector(0));
						sq_BinaryWriteDword(obj.getVar("flag").get_vector(1));
						sq_BinaryWriteDword(obj.getVar("flag").get_vector(2));
						sq_BinaryWriteDword(obj.getVar("flag").get_vector(3));
						sq_BinaryWriteDword(obj.getVar("flag").get_vector(4));
						sq_BinaryWriteDword(obj.getVar("flag").get_vector(5));
						sq_BinaryWriteDword(10);
						sq_SendCreatePassiveObjectPacketPos(obj, 24398, 0, sq_GetXPos(parentChr), sq_GetYPos(parentChr), 0);
						obj.getVar().set_vector(0, 1);
					}
					if(currentT >= obj.getVar("flag").get_vector(2) + 1000)
						obj.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
				break;
			}
		break;
		case 3:
			if(state == 10)
				sq_SetCurrentPos(obj, sq_GetXPos(parentChr), sq_GetYPos(parentChr) + 1, 0);
			else if(state == 11)
				sq_SetCurrentPos(obj, sq_GetXPos(parentChr), sq_GetYPos(parentChr) + 1, 90);
			if(frameindex >= 19 && obj.getVar().get_vector(0) == 0)
			{
				local attackInfo = sq_GetCustomAttackInfo(obj, 3);
				sq_SetCurrentAttackInfo(obj, attackInfo);
				local attackInfo = sq_GetCurrentAttackInfo(obj);
				sq_SetCurrentAttackBonusRate(attackInfo, parentChr.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOM, STATE_SWORDMAN_BLADEPHANTOM, 3, 1.0));
				if(obj.isMyControlObject())
					sq_flashScreen(obj, 0, 0, 150, 130, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				obj.getVar().set_vector(0, 1);
			}
		break;
		case 20:
			local Group = obj.getVar("darkflame").get_vector(0);
			local Unique = obj.getVar("darkflame").get_vector(1);
			local damage = obj.getVar("darkflame").get_vector(2);
			local damager = sq_GetObject(obj, Group, Unique);
			damager = sq_GetCNRDObjectToActiveObject(damager);
			if(damager)
			{
				local Cot = damager.getVar("darkflame").get_vector(0);
				if (Cot > 3)
				{
					if(obj.isMyControlObject())
					{
						sq_SendDestroyPacketPassiveObject(obj);
						obj.removeAllTimeEvent();
						damager.getVar("darkflame").set_vector(0, Cot - 1);
					}
				}
			}
			if(damager && !damager.isObjectType(OBJECTTYPE_ACTIVE))
			{
				if(obj.isMyControlObject())
				{
					sq_SendDestroyPacketPassiveObject(obj);
					obj.removeAllTimeEvent();
				}
			}
		break;
	}
}

function onKeyFrameFlag_po_bladespirit_skill(obj, flagIndex)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if(!parentChr) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	switch (id)
	{
		case 3:
			switch(flagIndex)
			{
				case 1:
					obj.resetHitObjectList();
					local attackInfo = sq_GetCustomAttackInfo(obj, 2);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, parentChr.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOM, STATE_SWORDMAN_BLADEPHANTOM, 2, 1.0));
				break;
			}
		break;
	}
	return true;
}

function onAttack_po_bladespirit_skill(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	local id = obj.getVar("id").get_vector(0);
	switch(id)
	{
		case 300:
		if(!damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
		local masterAppendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, 57, false, "character/swordman/shockwaveareanew/ap_shockwaveareanew.nut", true);
		if(masterAppendage)
		{
			sq_HoldAndDelayDie(damager, obj, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, masterAppendage);
			masterAppendage.sq_SetValidTime(3500);
		}
		local x = sq_GetCenterXPos(boundingBox);
		local z = sq_GetCenterZPos(boundingBox);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(301);
		sq_SendCreatePassiveObjectPacketPos(obj, 24398, 0, x, damager.getYPos(), z);
		break;
		case 20:
			//sq_EffectLayerAppendage(damager, sq_RGB(0,0,0), 255, 0, 0, 200);
		break;
	}
}

function onTimeEvent_po_bladespirit_skill(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return;
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local pChrOBJ = obj.getTopCharacter();
	local parentChr = sq_GetCNRDObjectToSQRCharacter(pChrOBJ);
	if(!parentChr) 
	{
		sq_SendDestroyPacketPassiveObject(obj);
		return;
	}
	local id = obj.getVar("id").get_vector(0);
	local state = obj.getVar("state").get_vector(0);
	switch(id)
	{
		case 101:
			switch(timeEventIndex)
			{
				case 3:
					obj.resetHitObjectList();
				break;
			}
		break;
		case 102:
			switch(timeEventIndex)
			{
				case 4:
					obj.resetHitObjectList();
				break;
			}
		break;
		case 103:
			switch(timeEventIndex)
			{
				case 5:
					obj.resetHitObjectList();
				break;
			}
		break;
		case 301:
			switch(timeEventIndex)
			{
				case 6:
					obj.resetHitObjectList();
				break;
				case 7:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(302);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacketPos(obj, 24398, 0, x, y, z);
					sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		case 303:
			switch(timeEventIndex)
			{
				case 8:
					obj.resetHitObjectList();
				break;
				case 9:
					sq_BinaryStartWrite();
					sq_BinaryWriteDword(304);
					sq_BinaryWriteDword(0);
					sq_SendCreatePassiveObjectPacket(obj, 24398, 0, -130, 0, 0, sq_GetOppositeDirection(obj.getDirection()));
					sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		break;
		case 0:
			switch (timeEventIndex)
			{
				case 0:
					if(obj.isMyControlObject())
					{
						local x = sq_GetXPos(obj);
						local y = sq_GetYPos(obj);
						local SizePx = obj.getVar("mubei").get_vector(1);
						SizePx = SizePx.tointeger();
						if(SizePx <= 100)
						SizePx = 100;
						local NumX = SizePx * 10 / 13;
						local NumY = SizePx / 4;
						local randNumX = sq_getRandom(-NumX.tointeger(), NumX.tointeger());
						local randNumY = sq_getRandom(-NumY.tointeger(), NumY.tointeger());
						local xpos = x + randNumX;
						local ypos = y + randNumY;
						parentChr.sq_StartWrite();
						parentChr.sq_WriteDword(1);
						sq_SendCreatePassiveObjectPacketPos(obj, 24398, 0, xpos, ypos, 314);
					}
					if (timeEventCount >= obj.getVar("mubei").get_vector(0))
						sq_SendDestroyPacketPassiveObject(obj);
				break;
			}
		break;
		case 2:
			switch(timeEventIndex)
			{
				case 0:
					local attackInfo = sq_GetCustomAttackInfo(obj, 1);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local attackInfo = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackBonusRate(attackInfo, parentChr.sq_GetBonusRateWithPassive(SKILL_SWORDMAN_BLADEPHANTOM, STATE_SWORDMAN_BLADEPHANTOM, 1, 1.0));
					local XPos = obj.getVar("flag").get_vector(3);
					local YPos = obj.getVar("flag").get_vector(6);
					local xPos = obj.getXPos();
					local yPos = obj.getYPos();
					local zPos = obj.getZPos();
					for(local i = 0; i < 1; i++)
					{
						local RandomX = sq_getRandom(XPos / -1, XPos);
						local RandomY = sq_getRandom(YPos / -1, YPos);
						local Direction = (RandomX > 0) ? ENUM_DIRECTION_RIGHT : ENUM_DIRECTION_LEFT;
						local ani = sq_CreateAnimation("", "passiveobject/skillre/swordman/animation/bladephantom/ghost_dash.ani");
						ani.setSpeedRate(150.0);
						local pooledObj = sq_CreatePooledObject(ani, true);
						pooledObj = sq_SetEnumDrawLayer(pooledObj, 0);
						pooledObj.setCurrentPos(xPos + RandomX, yPos + RandomY - 50, zPos);
						sq_SetCurrentDirection(pooledObj, Direction);
						sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);
					}
					if(!obj.isMyControlObject())break;
					local objectManager = obj.getObjectManager();
					for(local i = 0; i < objectManager.getCollisionObjectNumber(); i++)
					{
						local object = objectManager.getCollisionObject(i);
						if(object
						   && object.isObjectType(OBJECTTYPE_ACTIVE)
						   && obj.isEnemy(object)
						   && object.isInDamagableState(obj)
						   && sq_GetDistanceObject(object, obj, false) <= XPos
						   && sq_Abs(object.getZPos() - zPos) <= 300)
						{
							local activeObj = sq_GetCNRDObjectToActiveObject(object);
							if(!activeObj.isDead())
							{
								sq_SendHitObjectPacket(obj, object, 0, 0, sq_GetObjectHeight(object) / 2);
							}
						}
					}
				break;
				case 2:
					obj.sq_PlaySound("PHANTOMBLADE_GHOST");
				break;
			}
		break;
		case 3:
			switch(timeEventIndex)
			{
				case 0:
					obj.resetHitObjectList();
				break;
			}
		break;
		case 20:
			switch (timeEventIndex)
			{
				case 0:
					local Group = obj.getVar("darkflame").get_vector(0);
					local Unique = obj.getVar("darkflame").get_vector(1);
					local damage = obj.getVar("darkflame").get_vector(2);
					local damager = sq_GetObject(obj, Group, Unique);
					if(damager)
						damager = sq_GetCNRDObjectToActiveObject(damager);
					local attackInfo = sq_GetCustomAttackInfo(obj, 4);
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local atk = sq_GetCurrentAttackInfo(obj);
					sq_SetCurrentAttackPower(atk, damage);
	sq_SendHitObjectPacket(obj,damager,obj.getVar("darkflame").get_vector(3),0,obj.getVar("darkflame").get_vector(4));
				break;
			}
		break;
	}
}

