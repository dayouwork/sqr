DEBUG <- isDebugMode();
NULL <- null;

SKILL_LATENTABILITY				<- 254

function getDamageRate_HolyMace(obj)
{
	local addRate = 0.0;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
	{
		local SkillLV = sq_GetSkillLevel(obj, 253);
		addRate = sq_GetLevelData(obj, 253, 1, SkillLV)/10;
	}
	return addRate;
}
function getCurrentModuleDamageRate_Character(obj) {
    local MyJob = sq_getJob(obj);
    local rate = 1.0;

    switch (MyJob) {
        case 0: //swordman
            local guishenjiefang = sq_GetSkillLevel(obj, 171);
            if (guishenjiefang > 0) {
                local addRate = sq_GetLevelData(obj, 171, 1, guishenjiefang);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local kuangqiyongdong = sq_GetSkillLevel(obj, 249);
            if (kuangqiyongdong > 0) {
                local addRate = sq_GetLevelData(obj, 249, 3, kuangqiyongdong);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local leishenzhixi = sq_GetSkillLevel(obj, 251);
            if (leishenzhixi > 0) {
                local addRate = sq_GetLevelData(obj, 251, 0, leishenzhixi);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 1: //fighter
            local shenwuzhili = sq_GetSkillLevel(obj, SKILL_SHENWUZHILI);
            if (shenwuzhili > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_SHENWUZHILI, 1, shenwuzhili);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local xinzhinianyi = sq_GetSkillLevel(obj, 138);
            if (xinzhinianyi > 0) {
                local addRate = sq_GetLevelData(obj, 138, 1, xinzhinianyi);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local suijiyingbian = sq_GetSkillLevel(obj, 240);
            if (suijiyingbian > 0) {
                local addRate = sq_GetLevelData(obj, 240, 1, suijiyingbian);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local mengduzhishang = sq_GetSkillLevel(obj, SKILL_MENG_DU_ZHI_SHANG);
            if (mengduzhishang > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_MENG_DU_ZHI_SHANG, 1, mengduzhishang);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 2: //GUNNER
            local jixiezhushou = sq_GetSkillLevel(obj, 119);
            if (jixiezhushou > 0) {
                local addRate = sq_GetLevelData(obj, 119, 1, jixiezhushou);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local zhonghuoqigailiang = sq_GetSkillLevel(obj, 249);
            if (zhonghuoqigailiang > 0) {
                local addRate = sq_GetLevelData(obj, 249, 1, zhonghuoqigailiang);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local zhonghuolizhiyuan = sq_GetSkillLevel(obj, 243);
            if (zhonghuolizhiyuan > 0) {
                local addRate = sq_GetLevelData(obj, 243, 18, zhonghuolizhiyuan);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 3: //MAGE
            rate += getDamageRate_Elementalpotential(obj);
            local kuweibangbangtang = sq_GetSkillLevel(obj, SKILL_KU_WEI);
            if (kuweibangbangtang > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_KU_WEI, 3, kuweibangbangtang);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local jueduizhipei = sq_GetSkillLevel(obj, SKILL_DOMINIONPOWERUP);
            if (jueduizhipei > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_DOMINIONPOWERUP, 0, jueduizhipei);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 4: //PRIEST
            rate += getDamageRate_ChakraOfGod(obj);
            local zhengyichengjie = sq_GetSkillLevel(obj, SKILL_ZHENG_YI_QIAN_NENG);
            if (zhengyichengjie > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_ZHENG_YI_QIAN_NENG, 1, zhengyichengjie);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local yuanzuizhili = sq_GetSkillLevel(obj, SKILL_EVILSTRIKE);
            if (yuanzuizhili > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_EVILSTRIKE, 1, yuanzuizhili);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local shenshengzhiguang = sq_GetSkillLevel(obj, SKILL_SHENSHENGZHIGUANG);
            if (shenshengzhiguang > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_SHENSHENGZHIGUANG, 1, shenshengzhiguang);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 5: //AT_GUNNER
            local qiangrengailiang = sq_GetSkillLevel(obj, SKILL_newtwingunblade);
            if (qiangrengailiang > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_newtwingunblade, 1, qiangrengailiang);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local zhongwuzhuanggaizao = sq_GetSkillLevel(obj, 112);
            if (zhongwuzhuanggaizao > 0) {
                local addRate = sq_GetLevelData(obj, 112, 1, zhongwuzhuanggaizao);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local danbingtuijin = sq_GetSkillLevel(obj, SKILL_NITROMOTOR);
            if (danbingtuijin > 0) {
                local addRate = sq_GetLevelData(obj, SKILL_NITROMOTOR, 0, danbingtuijin);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local gzhuzai = sq_GetSkillLevel(obj, 170);
            if (gzhuzai > 0) {
                local addRate = sq_GetLevelData(obj, 170, 0, gzhuzai);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 6: //thief

            if (getroottable().rawin("getDamageRate_ATPriest"))
                rate += getDamageRate_ATPriest(obj); //两位小数-----女圣?�增伤被??

            break;
        case 7: //AT_FIGHTER
            rate += getDamageRate_SpiralGaleForce(obj);
            local aotianzhinu = sq_GetSkillLevel(obj, 232);
            if (aotianzhinu > 0) {
                local addRate = sq_GetLevelData(obj, 232, 0, aotianzhinu);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local guizhazhidao = sq_GetSkillLevel(obj, 233);
            if (guizhazhidao > 0) {
                local addRate = sq_GetLevelData(obj, 233, 0, guizhazhidao);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local liehuozhipei = sq_GetSkillLevel(obj, 234);
            if (liehuozhipei > 0) {
                local addRate = sq_GetLevelData(obj, 234, 0, liehuozhipei);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 8: //AT_MAGE
            local yitong = sq_GetSkillLevel(obj, 199);
            if (yitong > 0) {
                local addRate = sq_GetLevelData(obj, 199, 1, yitong);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            local bingningzhihun = sq_GetSkillLevel(obj, 198);
            if (bingningzhihun > 0) {
                local addRate = sq_GetLevelData(obj, 198, 0, bingningzhihun);
                return (addRate.tofloat() + 100.0) / 100.0;
            }
            break;
        case 9: //DEMONIC_SWORDMAN 
            if (getroottable().rawin("getCurrentModuleDamageRate_DemonicLancer"))
                rate += getCurrentModuleDamageRate_DemonicLancer(obj) * 0.01;
            break;
        case 10: //CREATOR_MAGE
            if (getroottable().rawin("getCurrentModuleDamageRate_ATSwordman"))
                rate += getCurrentModuleDamageRate_ATSwordman(obj);
            break;
    }

    return rate;
}
function getCurrentModuleDamageRateSkill2nd(obj) {
    local rate = 0.0;
    local MyJob = sq_getJob(obj);
    switch (MyJob) {
        case 0: //swordman
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_reckless.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/swordman/appendage/ap_reckless.nut").getVar("info").get_vector(0)*0.01;
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/swordman/appendage/ap_overdrive.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/swordman/appendage/ap_overdrive.nut").getVar("info").get_vector(0)*0.01;
            break;
        case 1: //fighter
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap__fighter.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "appendage/character/ap__fighter.nut").getVar("info").get_vector(0)*0.01;
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/hearthings.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "appendage/character/hearthings.nut").getVar("info").get_vector(0)*0.01;
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/fighter/appendage/ap_attackspeedup.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/fighter/appendage/ap_attackspeedup.nut").getVar("info").get_vector(0)*0.01;
            break;
        case 7: //atfighter
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap__fighter.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "appendage/character/ap__fighter.nut").getVar("info").get_vector(0)*0.01;
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/hearthings.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "appendage/character/hearthings.nut").getVar("info").get_vector(0)*0.01;
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/fighter/appendage/ap_attackspeedup.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/fighter/appendage/ap_attackspeedup.nut").getVar("info").get_vector(0)*0.01;
            break;
        case 4: //Priest
		    rate += getDamageRate_HolyMace(obj)*0.01;
            if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/priest/appendage/ap_willdriver.nut"))
                rate += CNSquirrelAppendage.sq_GetAppendage(obj, "character/priest/appendage/ap_willdriver.nut").getVar("info").get_vector(0)*0.01;
            break;
    }
    //print("\n\n\n-----rate = " + rate)
    return rate;
}

function getCurrentModuleDamageRate(obj) {
    if (!obj) return 1.0;
    local MyJob = sq_getJob(obj);
    local rate = getCurrentModuleDamageRate_Character(obj);
    if (rate < 1.0) rate = 1.0;
    rate += getCurrentModuleDamageRateSkill2nd(obj);

    local growJob = sq_getGrowType(obj);
    switch (MyJob) {
        case 0: //swordman
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 1: //fighter
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 2: //GUNNER
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 3: //MAGE
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 4: //PRIEST
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 5: //AT_GUNNER
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 6: //thief
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 7: //AT_FIGHTER
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 8: //AT_MAGE
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 9: //DEMONIC_SWORDMAN 
            switch (growJob) {
                case 0:
                    rate *= 0.75;
                    break;
                case 1:
                    rate *= 0.75;
                    break;
                case 2:
                    rate *= 0.75;
                    break;
                case 3:
                    rate *= 0.75;
                    break;
                case 4:
                    rate *= 0.75;
                    break;
                case 5:
                    rate *= 0.75;
                    break;
            }
            break;
        case 10: //CREATOR_MAGE
            switch (growJob) {
                case 0:
                    rate *= 2.0;
                    break;
                case 1:
                    rate *= 1.0;
                    break;
                case 2:
                    rate *= 1.0;
                    break;
                case 3:
                    rate *= 1.0;
                    break;
                case 4:
                    rate *= 1.0;
                    break;
                case 5:
                    rate *= 1.0;
                    break;
            }
            break;
    }
    local SkillLV = sq_GetSkillLevel(obj, 254);
    local huanxing = sq_GetLevelData(obj, 254, 29, SkillLV);

    rate *= (100 + huanxing).tofloat() / 100.0;
    rate *= setDamageRateChangQing(obj);

    //print("rate = " + rate)

    return rate.tofloat();
}

function setDamageRateChangQing(obj)
{	
	if (!obj) return 1.0;
	
    local rate = 1.0;
	
	local stage = sq_GetGlobaludpModuleStage();
	if(!stage) return rate.tofloat();
	local dungeon = sq_GetDungeonByStage(stage);
	if(!dungeon) return rate.tofloat();
	local dungeonIndex = sq_GetDuegonIndex(dungeon);
	if(GLOBALDUNGENINFO.rawin(dungeonIndex))
		rate *= GLOBALDUNGENINFO[dungeonIndex];
	
	return rate.tofloat();
}



function getDamageRate_ChakraOfGod(obj)
{
	local addRate = 0.0;
	local SkillLV = sq_GetSkillLevel(obj, 226);
	if(sq_getJob(obj) == ENUM_CHARACTERJOB_PRIEST && sq_getGrowType(obj) == GROW_TYPE_EXORCIST)
	{ 
		if(SkillLV > 0)
		addRate = sq_GetLevelData(obj, 226, 1, SkillLV)*0.001;
	}
	return addRate;
}

function getDamageRate_SpiralGaleForce(obj)
{
	local addRate = 0.0;
	local SkillLV = sq_GetSkillLevel(obj, 237);
	if(SkillLV > 0)
		addRate = obj.sq_GetLevelData(237, 8, SkillLV)*0.001;
	
	return addRate;
}
function getDamageRate_Elementalpotential(obj)
{
 local addRate = 0.0;
 local SkillLV = sq_GetSkillLevel(obj, 33);
 if(SkillLV > 0)
 addRate = sq_GetLevelData(obj, 33, 7, SkillLV)*0.001;
 return addRate;
}



function requestBuy(obj, skill, nIndex, flag, count)
{
	if(sq_getJob(obj) == ENUM_CHARACTERJOB_PRIEST && sq_getGrowType(obj) == GROW_TYPE_AVENGER) { 
		if(nIndex == SKILL_AVENGER_AWAKENING) { 
			
			sq_requestBuySkill(SKILL_EXECUTION, flag, count); 
		}
	}
	
	return true;
}


function onAttack_PassiveObject(passiveobj, damager, bounding_box, is_stuck)
{
	if(!passiveobj) return -1;
	
	if(getroottable().rawin("onAttack_PassiveObjectDemonicLancer"))
		onAttack_PassiveObjectDemonicLancer(passiveobj, damager, bounding_box, is_stuck);
	if(getroottable().rawin("onPassiveObjectAttack_ATPriest"))
		onPassiveObjectAttack_ATPriest(passiveobj, damager, bounding_box, is_stuck)
	if(getroottable().rawin("onAttack_ATSwordmanPassiveObject"))
		onAttack_ATSwordmanPassiveObject(passiveobj, damager, bounding_box, is_stuck);
		
	setMonsterActAppendageEffect(passiveobj, damager, bounding_box, is_stuck);
	setMonsterActAppendageEffect_New(passiveobj, damager, bounding_box, is_stuck);

	if(passiveobj) {
		local pChr = passiveobj.getTopCharacter();
		
		if(!isGrowTypeAvenger(pChr)) return -1; 

		if(pChr) { 
			
			if(passiveobj.getPassiveObjectIndex() != 24104 && passiveobj.getPassiveObjectIndex() != 24105 &&
			passiveobj.getPassiveObjectIndex() != 24106)
				procDevilStrikeGauge(pChr, passiveobj.getPassiveObjectIndex()); 
		}
	}
	
	return 1;
}


function isEnemyBack(obj,damager)
{
    local objD = sq_GetDirection(obj);
    local damaD = sq_GetDirection(damager);

    local objX = obj.getXPos();
    local damaX = damager.getXPos();

    if (objX > damaX)
    {
        if (damaD ==  ENUM_DIRECTION_LEFT)
        {
            return true;
        }
    }

    if (objX < damaX)
    {
        if (damaD ==  ENUM_DIRECTION_RIGHT)
        {
            return true;
        }
    }

    return false;

}


function drawGrowAvatarAniType(job, growtype, x, y, isOver, is_draw)
{
	
	if(job == ENUM_CHARACTERJOB_PRIEST && growtype == GROW_TYPE_AVENGER) {
		if(isOver == true && is_draw == true) {
			local getvar = CNAvenger.getStaticVar();
			
			local auraAni = null;
			if(getvar) {
				auraAni = getvar.GetAnimationMap("1_aura_normal", "Character/Priest/Effect/Animation/ScytheMastery/1_aura_normal.ani");
			}
			
			
			
			sq_AnimationProc(auraAni);
			sq_drawCurrentFrame(auraAni, x, y, false);
		}
	}
}


function drawAppend_VirtualCharacter(job, growtype, x, y, isOver, is_draw)
{
	if(job == ENUM_CHARACTERJOB_PRIEST && growtype == GROW_TYPE_AVENGER) {
		if(isOver == true) {
			local getvar = CNAvenger.getStaticVar();
			
			local auraAni = null;
			if(getvar) {
				auraAni = getvar.GetAnimationMap("1_aura_normal", "Character/Priest/Effect/Animation/ScytheMastery/1_aura_normal.ani");
			}
			
			
			
			sq_AnimationProc(auraAni);
			sq_drawCurrentFrame(auraAni, x, y, false);
		}
	}
}

function sqr_CreatePooledObject(obj, ani_filename, x, y, z, dir)
{
	if(!obj) return;
	
	local ani = obj.sq_createCNRDAnimation(ani_filename); 
	local pooledObj = obj.sq_createCNRDPooledObject(ani, true);
	if(pooledObj) {
		
		pooledObj.setCurrentDirection(dir);
		pooledObj.setCurrentPos(x, y, z);
		obj.sq_AddObject(pooledObj);
	}
}


function sqr_IsNormalAttack(state)
{



	if(state == STATE_ATTACK || state == STATE_JUMP_ATTACK || state == STATE_DASH_ATTACK) {
		return true;
	}
	
	return false;
}


function getQuadraticFunction(obj,x,b,c)
{
	local a = (-b.tofloat() * 4) /( c.tofloat() * c.tofloat());
	return a.tofloat()*(x.tofloat() - c.tofloat() / 2)*(x.tofloat() - c.tofloat() / 2) + b.tofloat();
}

function CreateAimPointMark(parentObj)
{
	local job = sq_getJob(parentObj);
	local ani = null;
	
	if(job == ENUM_CHARACTERJOB_AT_MAGE)
	{
		ani = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMark.ani");
		ani.setRGBA(0, 78, 255, 255);
	}
	
	return ani;
}

function CNAimPointMarkCustomAnimation(obj, parentObj)
{
	if(!obj)
		return false;
		
	local job = sq_getJob(parentObj);
	
	if(job == ENUM_CHARACTERJOB_AT_MAGE)
	{
		local ani1 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkDisable.ani");
		local ani2 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkVanish.ani");
		local ani3 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkDisableVanish.ani");
		local ani4 = sq_CreateAnimation("", "Common/CommonEffect/Animation/atmage_cussor/AimPointMarkEnable.ani");
		
		if(ani1 && ani2 && ani3 && ani4)
		{
			ani1.setRGBA(0, 78, 255, 255);
			ani2.setRGBA(0, 78, 255, 255);
			ani3.setRGBA(0, 78, 255, 255);
			ani4.setRGBA(0, 78, 255, 255);
			
			obj.addCustomAnimation(ani1);
			obj.addCustomAnimation(ani2);
			obj.addCustomAnimation(ani3);
			obj.addCustomAnimation(ani4);
			
			return true;
		}
	}

	return false;
}



function isMovablePos_CNAimPointMark(obj, parentObj, xPos, yPos)
{
	if(!obj)
		return true;
		
	if(!parentObj)
		return true;
		
	local job = sq_getJob(parentObj);
	
	if(job == ENUM_CHARACTERJOB_AT_MAGE)
	{
		return sq_IsMovablePosCollisionObject(parentObj, xPos, yPos);
	}
	
	return true;
}


function isBattleMode()
{
	local isPvpMode = checkModuleType(MODULE_TYPE_PVP_TYPE);
	local isDungeonMode = checkModuleType(MODULE_TYPE_DUNGEON_TYPE);

	if(!isPvpMode && !isDungeonMode)
	{ 
		return false;
	}
	
	return true;
}

SKILL_HARD_ATTACK		<- 5;
SKILL_TRIPLE_SLASH		<- 8;
SKILL_MOMENTARY_SLASH	<- 9;
SKILL_ASHEN_FORK		<- 16;
SKILL_JUMP_ATTACK_MULTI	<- 17;
SKILL_NORMAL_WAVE		<- 20;
SKILL_ICE_WAVE			<- 21;
SKILL_DARK_FRIENDSHIP	<- 29;
SKILL_GRAB_BLAST_BLOOD	<- 31;
SKILL_UPPER_SLASH		<- 46;
SKILL_VANE_SLASH		<- 58;
SKILL_GHOST_STEP_SLASH  <- 60;
SKILL_GORE_CROSS		<- 64;
SKILL_HOP_SMASH			<- 65;
SKILL_CHARGE_CRASH		<- 68;
SKILL_RAPID_MOVE_SLASH	<- 72;
SKILL_ILLUSION_SLASH	<- 73;
SKILL_WAVE_SPIN_AREA	<- 74;
SKILL_MOONLIGHT_SLASH	<- 77;
SKILL_BLOODY_RAVE		<- 79;
SKILL_OUT_RAGE_BREAK	<- 81;
SKILL_KALLA				<- 82;
SKILL_FLOW_MIND			<- 105;

SKILL_SHOCK_WAVE_AREA	<- 57;
SKILL_GRAND_WAVE		<- 50;
SKILL_REFLECT_GUARD		<- 2;
SKILL_TRIPLE_STAB		<- 112;
SKILL_GHOST_SIDE_WIND	<- 111;
	
	

function sq_LoadSkillEffect_DemonicSwordman(obj, skillIndex)
{
	if (skillIndex == SKILL_GHOST_SIDE_WIND)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostSideWind_DS/00_sword_normal.ani"); 
	}
	else if (skillIndex == SKILL_HARD_ATTACK)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HardAttack1_DS.ani"); 
	}
	else if(skillIndex == SKILL_ICE_WAVE)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash_DS/Move1.ani"); 
	}
	else if (skillIndex == SKILL_RAPID_MOVE_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash_DS/Move1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash_DS/Move2.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash_DS/Slash1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash_DS/Slash2.ani"); 
	}
	else if (skillIndex == SKILL_GHOST_STEP_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash_DS/Move.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash_DS/Slash1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash_DS/Slash2.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash_DS/Skull.ani"); 
	}
	else if (skillIndex == SKILL_TRIPLE_SLASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Slash1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Slash2.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Slash3.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Slash4.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Slash5.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Move1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash_DS/Move2.ani");
	}
	else if (skillIndex == SKILL_MOMENTARY_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_none_under.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash_DS/momentaryslash_blue_ldodge_under.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_none_upper.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash_DS/momentaryslash_blue_ldodge_upper.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_white_ldodge_under.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_white_ldodge_upper.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_red_ldodge_under.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_red_ldodge_upper.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/Charge1.ani");							
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/Charge2.ani");							
	}
	else if (skillIndex == SKILL_ASHEN_FORK)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackHold_DS.ani");
	}
	else if (skillIndex == SKILL_JUMP_ATTACK_MULTI)
	{
		
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash1_katana_under.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash1_katana_upper.ani");
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash2_katana_under.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash2_katana_upper.ani");
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash1_under_effect.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash2_under_effect.ani");
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash1_upper_effect.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattackslash2_upper_effect.ani");

		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti_DS/jumpchainattacknormal_upper_effect.ani");
	}
	else if (skillIndex == SKILL_NORMAL_WAVE)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/NormalWaveSlash_DS.ani");
	}
	else if (skillIndex == SKILL_GRAB_BLAST_BLOOD)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GrabBlastBlood_DS.ani");
	}
	else if (skillIndex == SKILL_UPPER_SLASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/UpperSlash1_DS.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/UpperSlash2_DS.ani");
	}
	else if (skillIndex == SKILL_VANE_SLASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/VaneSlash_DS/Upper.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/VaneSlash_DS/Dust.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/VaneSlash_DS/Smash.ani");
	}
	else if (skillIndex == SKILL_GORE_CROSS)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross_DS/Slash1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross_DS/Slash2.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross_DS/Slash3.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross_DS/Slash4.ani");
	}
	else if (skillIndex == SKILL_HOP_SMASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HopSmash_DS/Sword.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HopSmash_DS/Smash.ani");
	}
	else if (skillIndex == SKILL_MOONLIGHT_SLASH)
	{
		
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MoonlightSlash1_DS.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MoonlightSlash2_DS.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MoonlightSlashFull.ani");
	}
	else if (skillIndex == SKILL_BLOODY_RAVE)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Start1.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Start2.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Loop1.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Loop2.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Line1.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Line2.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Typhoon.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/End.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Sword1.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Sword2.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Sword3.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Sword4.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/(TN)Sword2.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/(TN)Sword4.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave_DS/Hit.ani");		
	}
	else if (skillIndex == SKILL_OUT_RAGE_BREAK)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_ready_ldodge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_ready_none.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_slash_ldodge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_slash_none.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_slash_impact_ldodge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_slash_impact_none.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak_DS/sword_slash_stone.ani");
	}
	else if (skillIndex == SKILL_KALLA)
	{
		local i = 1;
		for(; i <= 4 ; ++i)
			obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/Kalla_DS/FinishReady" + i + ".ani");	
			
		for(local j = 1 ; j <= 3 ; ++j)
		{
			for(i = 1 ; i <= 4 ; ++i)
			{
				obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/Kalla_DS/Finish" + j + "-" + i + ".ani");	
			}
		}
	}
	else if (skillIndex == SKILL_WAVE_SPIN_AREA)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/WaveSpinArea_DS/Circle.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/WaveSpinArea_DS/CircleFront.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/WaveSpinArea_DS/CircleBack.ani");
	}
	else if (skillIndex == SKILL_CHARGE_CRASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash_DS/dash.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash_DS/up-slash.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash_DS/charge.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash_DS/down-slash.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash_DS/dustdash.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash_DS/dustdashlast.ani");	
	}
	else if (skillIndex == SKILL_ILLUSION_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/IllusionSlash_DS/Upper.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/IllusionSlash_DS/Smash.ani");		
	}
	else if (skillIndex == SKILL_SHOCK_WAVE_AREA)
	{
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ShockWaveArea_DS/Cast.ani");
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ShockWaveArea_DS/Smash.ani");
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ShockWaveArea_DS/Area.ani");
	}
	else if (skillIndex == SKILL_GRAND_WAVE)
	{
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/grandWaveOnCharge1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/grandWaveOnCharge2.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/grandWave_DS.ani"); 
	}
	else if (skillIndex == SKILL_REFLECT_GUARD)
	{
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ReflectGuard_DS/charge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ReflectGuard_DS/slash.ani");
	}
	
}



function sq_LoadSkillEffect_Swordman(obj, skillIndex)
{
	if (skillIndex == SKILL_GHOST_SIDE_WIND)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostSideWind/00_sword_normal.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostSideWind/01_sword_dodge.ani");	  
	}
	else if (skillIndex == SKILL_HARD_ATTACK)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HardAttack1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HardAttack2.ani");
	}
	else if (skillIndex == SKILL_RAPID_MOVE_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash/Move1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash/Move2.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash/Slash1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/RapidMoveSlash/Slash2.ani"); 
	}
	else if (skillIndex == SKILL_GHOST_STEP_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash/Move.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash/Slash1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash/Slash2.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GhostStepSlash/Skull.ani"); 
		
	}
	else if (skillIndex == SKILL_TRIPLE_SLASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Slash1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Slash2.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Slash3.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Slash4.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Slash5.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Move1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/TripleSlash/Move2.ani");
	}
	else if (skillIndex == SKILL_MOMENTARY_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_none_under.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_blue_ldodge_under.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_none_upper.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_blue_ldodge_upper.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_white_ldodge_under.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_white_ldodge_upper.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_red_ldodge_under.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/momentaryslash_red_ldodge_upper.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/Charge1.ani");							
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MomentarySlash/Charge2.ani");							
	}
	else if (skillIndex == SKILL_ASHEN_FORK)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackHold.ani");
	}
	else if (skillIndex == SKILL_JUMP_ATTACK_MULTI)
	{
		
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash1_katana_under.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash1_katana_upper.ani");
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash2_katana_under.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash2_katana_upper.ani");
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash1_under_effect.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash2_under_effect.ani");
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash1_upper_effect.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattackslash2_upper_effect.ani");

		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/JumpAttackMulti/jumpchainattacknormal_upper_effect.ani");
	}
	else if (skillIndex == SKILL_NORMAL_WAVE)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/NormalWaveSlash.ani");
	}
	else if (skillIndex == SKILL_GRAB_BLAST_BLOOD)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GrabBlastBlood.ani");
	}
	else if (skillIndex == SKILL_UPPER_SLASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/UpperSlash1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/UpperSlash2.ani");
	}
	else if (skillIndex == SKILL_VANE_SLASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/VaneSlash/Upper.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/VaneSlash/Dust.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/VaneSlash/Smash.ani");
	}
	else if (skillIndex == SKILL_GORE_CROSS)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross/Slash1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross/Slash2.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross/Slash3.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/GoreCross/Slash4.ani");
	}
	else if (skillIndex == SKILL_HOP_SMASH)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HopSmash/Sword.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/HopSmash/Smash.ani");
	}
	else if (skillIndex == SKILL_MOONLIGHT_SLASH)
	{
		
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MoonlightSlash1.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MoonlightSlash2.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/MoonlightSlashFull.ani");
	}
	else if (skillIndex == SKILL_BLOODY_RAVE)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Start1.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Start2.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Loop1.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Loop2.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Line1.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Line2.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Typhoon.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/End.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Sword1.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Sword2.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Sword3.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Sword4.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/(TN)Sword2.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/(TN)Sword4.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/BloodyRave/Hit.ani");		
	}
	else if (skillIndex == SKILL_OUT_RAGE_BREAK)
	{
		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_ready_ldodge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_ready_none.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_slash_ldodge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_slash_none.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_slash_impact_ldodge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_slash_impact_none.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/OutRageBreak/sword_slash_stone.ani");
	}
	else if (skillIndex == SKILL_KALLA)
	{
		for(local i = 1 ; i <= 4 ; ++i)
			obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/Kalla/FinishReady" + i + ".ani");	
			
		for(local j = 1 ; j <= 3 ; ++j)
			for(local i = 1 ; i <= 4 ; ++i)
				obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/Kalla/Finish" + j + "-" + i + ".ani");	
	}
	else if (skillIndex == SKILL_WAVE_SPIN_AREA)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/WaveSpinArea/Circle.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/WaveSpinArea/CircleFront.ani");
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/WaveSpinArea/CircleBack.ani");
	}
	else if (skillIndex == SKILL_CHARGE_CRASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash/dash.ani");			
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash/up-slash.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash/charge.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash/down-slash.ani");	
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash/dustdash.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/ChargeCrash/dustdashlast.ani");	
	}
	else if (skillIndex == SKILL_ILLUSION_SLASH)
	{
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/IllusionSlash/Upper.ani");		
		obj.sq_LoadSkillEffectAni(skillIndex, "Effect/Animation/IllusionSlash/Smash.ani");		
	}
	else if (skillIndex == SKILL_SHOCK_WAVE_AREA)
	{
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ShockWaveArea/Cast.ani");
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ShockWaveArea/Smash.ani");
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ShockWaveArea/Area.ani");
	}
	else if (skillIndex == SKILL_GRAND_WAVE)
	{
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/grandWaveOnCharge1.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/grandWaveOnCharge2.ani"); 
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/grandWave.ani"); 
	}
	else if (skillIndex == SKILL_REFLECT_GUARD)
	{
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ReflectGuard/charge.ani");
		obj.sq_LoadSkillEffectAni(skillIndex,"Effect/Animation/ReflectGuard/slash.ani");
	}
}


function getDist2(x1, y1, x2, y2)
{
	local i = 0;
	
	local dx = x1 - x2;
	
	local dy = y1 - y2;
	
	local sum = (dx * dx) + (dy * dy);

	if (dx < 0)
		dx = -dx;
		
	if (dy < 0)
		dy = -dy;
		
	if (dx > dy)
		i = dx;
	else
		i = dy;
	
	while ((i * i) < sum)
	{
		i = i + 2;
	}
	
	i = i - 1;
	
	if ((i * i) < sum)
		i = i + 1;
		
	return i;
		
}





function CreateAniRate(obj,AniPath,Layer,x,y,z,SizeRate,SpeedRate)
{
	local ani = sq_CreateAnimation("",AniPath);//����ani

	if(SizeRate!=false)//����������������??
	{
		ani.setImageRateFromOriginal(SizeRate, SizeRate);//��ʥΰ������
		ani.setAutoLayerWorkAnimationAddSizeRate(SizeRate);//��ʥals����
	}

	if(SpeedRate!=false)//����������??
		ani.setSpeedRate(SpeedRate);//��ʥ����

	local pooledObj = sq_CreatePooledObject(ani,true);//����
	pooledObj = sq_SetEnumDrawLayer(pooledObj, Layer);//��������
	sq_SetCurrentDirection(pooledObj, obj.getDirection());//����۰��
	pooledObj.setCurrentPos(x,y,z);//�������?
	sq_AddObject(obj, pooledObj, OBJECTTYPE_DRAWONLY, false);//��ʥ����

	return pooledObj;//����
}

function als_ani(obj, aniFilename, disX, disY, disZ, imgangle, imgRate, Parent, layer, SpeedRate)
{
	local angle = imgangle;
	local ani = sq_CreateAnimation("", aniFilename);
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat()));
	
	local sizeRate = imgRate;
	local size = sizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size, size);
	ani.setAutoLayerWorkAnimationAddSizeRate(size);

	ani.setSpeedRate(100.0 * SpeedRate);
	
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());

	if(Parent == 1)
	{
		sq_moveWithParent(obj, pooledObj);
	}
	else if(layer == 2)
	{
		sq_ChangeDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	}
	else if(layer == 1)
	{
		sq_ChangeDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	}
	else if(layer == 0)
	{
		sq_ChangeDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	}
	sq_AddObject(obj, pooledObj, 2, false);
	obj.getVar("aniobj").push_obj_vector(pooledObj);
}

function setState_dragonslayerlaser(obj, state, datas, isResetTimer)//��ͯأ��?
{
	return;
	if(!obj) return;
		if(state == 17)
		{
			local useskill = obj.sq_IsEnterSkill(180);
			if(useskill != -1)
			{
				local skill_01 = sq_GetSkill(obj, 180);
				local skill_level_01 = sq_GetSkillLevel(obj, 180);
				if(skill_01 && skill_level_01 > 0)
				{
								obj.sq_SendCreatePassiveObjectPacket(19564, 0, 0, 0, 0);
								obj.sq_SendCreatePassiveObjectPacket(700037, 0, 0, 0, 0);
				}
			}
		}
}

function sq_GetMapStrongestEnemyTarget(obj) {
	local objectManager = obj.getObjectManager();
	if (!objectManager) return null;
	for (local i = 0; i < objectManager.getCollisionObjectNumber(); i += 1) {
		local object = objectManager.getCollisionObject(i);
		if (object && obj.isEnemy(object) && object.isObjectType(OBJECTTYPE_ACTIVE)) {
			local activeObj = sq_GetCNRDObjectToActiveObject(object);
			if (sq_IsBoss(activeObj)) {
				return activeObj;
			} else if (sq_IsNamed(activeObj)) {
				return activeObj;
			} else if (activeObj.isCommonChampion() && activeObj.isChampion()) {
				return activeObj;
			} else {
				return activeObj;
			}
		}
	}
}

function Aniadd_var(obj, aniFilename, disX, disY, disZ, imgangle, imgRate, Parent, layer, SpeedRate, var)
{
	local angle = imgangle;
	local ani = sq_CreateAnimation("", aniFilename);
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat()));
	local sizeRate = imgRate;
	local size = sizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size, size);
	ani.setAutoLayerWorkAnimationAddSizeRate(size);
	ani.setSpeedRate(100.0 * SpeedRate);
	local pooledObj = sq_CreatePooledObject(ani, true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX, obj.getYPos() + disY, obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	if(Parent == 1)
	{
		sq_moveWithParent(obj, pooledObj);
	}
	sq_SetEnumDrawLayer(pooledObj, layer);
	sq_AddObject(obj, pooledObj, 2, false);
	obj.getVar(var).push_obj_vector(pooledObj);
}

function Removeani(obj, var)
{
	local AniObjVar  = obj.getVar(var);
	local AniCount = AniObjVar.get_obj_vector_size();
	for(local i=0;i<AniCount;i++)
	{
		local aniobj = AniObjVar.get_obj_vector(i);
		if(aniobj)
			aniobj.setValid(false);
	}
	obj.getVar(var).clear_obj_vector();
}

function onDeleteAllVarAp(obj, var, ap)
{
	local count = obj.getVar(var).get_obj_vector_size();
	if(count <= 0)return;
	local objAtkVar = obj.getVar(var);
	for(local i = 0; i < count; i++)
	{
		local damager = objAtkVar.get_obj_vector(i);
		if(!damager) continue;
		if(CNSquirrelAppendage.sq_IsAppendAppendage(damager, ap))
			CNSquirrelAppendage.sq_RemoveAppendage(damager, ap);
	}
	obj.getVar(var).clear_obj_vector();
}

function Common_Image_Als(obj,aniFilename, disX, disY, disZ, imgangle, imgRate, Parent, SpeedRate)
{
	local angle = imgangle;
	local ani = sq_CreateAnimation("",aniFilename);
	sq_SetfRotateAngle(ani, sq_ToRadian(-angle.tofloat()));
	local sizeRate = imgRate;
	local size = sizeRate.tofloat() / 100.0;
	ani.setImageRateFromOriginal(size, size);
	ani.setAutoLayerWorkAnimationAddSizeRate(size);
	local setSpeedRateF = 100 * SpeedRate;
	ani.setSpeedRate(setSpeedRateF.tofloat()); 
	local pooledObj = sq_CreatePooledObject(ani,true);

	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	if (Parent == 1) 
	{
		sq_moveWithParent(obj, pooledObj);
	}
		sq_AddObject(obj,pooledObj,2,false);
}


function image_Create(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,Xpos,Ypos,Zpos,angle,sizeRate,Parent,Speed,Push_obj)
{

	local image = sq_CreateDrawOnlyObject(obj,aniFilename,ENUM_DRAWLAYER_NORMAL,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), Xpos);
	image.setCurrentPos(posX,obj.getYPos() + Ypos,obj.getZPos() + Zpos);
	local rotate = angle.tointeger() * 0.017453;
	image.setCustomRotate(true,rotate);
	local imageAni = image.getCurrentAnimation();
	local size = sizeRate.tofloat() / 100.0;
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

	imageAni.setSpeedRate(Speed.tofloat()); 
	if (Parent == 0) 
	{
		sq_moveWithParent(obj, image);
	}

}


function SetIsInterval(obj, CoolTime, name)
{
	if (!obj) return false;
	local timer = obj.getVar(name).get_ct_vector(0);
	if (!timer)
	{
		obj.getVar(name).clear_ct_vector();
		obj.getVar(name).push_ct_vector();
		timer = obj.getVar(name).get_ct_vector(0);
		timer.Reset();
		timer.Start(10000,0);
		return true;
	}
	local currentT = timer.Get();
	if(currentT > CoolTime)
	{
		timer.Reset();
		timer.Start(10000,0);
		return true;
	}
	return false;
}

function IsInterval(obj, interval)
{
	if (!obj)
		return false;

	// �⺻���� Ÿ�̸� 
	local t = obj.getVar().get_ct_vector(0);

	if (!t)
	{
		obj.getVar().clear_ct_vector();
		obj.getVar().push_ct_vector(); 
		t = obj.getVar().get_ct_vector(0);
		t.Reset();
		t.Start(10000,0);

		return true;
	}

	local currentT = t.Get();
	if(currentT > interval)
	{ 
		t.Reset();
		t.Start(10000,0);

		return true;
	}


	return false;
}