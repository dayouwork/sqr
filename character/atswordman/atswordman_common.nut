

function onStartMap_ATSwordman(obj)
{
	if(!obj) return;
	CNSquirrelAppendage.sq_RemoveAppendage(obj, "character/atswordman/2_darktempler/shadowharvest/ap_shadowharvest.nut");
	
}

function onChangeSkillEffect_ATSwordman(obj, skillIndex, reciveData)
{
	if(!obj) return;
	
	ChangeSkillEffect_ATSwordman(obj, skillIndex, reciveData);
	
	onChangeSkillEffect_AllGrowJob(obj, skillIndex, reciveData);
}

function onStartDungeon_ATSwordman(obj)
{
	if (!obj) return;
	if (sq_IsMyCharacter(obj))
	{
		obj.sq_RemoveSkillLoad(SKILL_ECSTASY);
		if(sq_GetSkillLevel(obj, SKILL_ECSTASY) > 0 && obj.isMyControlObject())
			obj.sq_RemoveSkillLoad(SKILL_ECSTASY);
	}
	onStartDungeon_UsirIcon(obj);
	
	
	foreach(skillId, arr in ATSWODMANSKILLANIMATION)//
	{
		if(sq_GetSkillLevel(obj, skillId) > 0)
		{
			foreach(path in arr)
				createAnimationPooledObject(obj, path, true, -1000, 0, 10000)
		}
	}
	onStartDungeon_AllGrowJob(obj);
}

function onAttack_ATSwordman(obj, damager, bounding_box, is_stuck)
{
	onAttackATSwordman(obj, damager, bounding_box, is_stuck);
}

function resetDungeonStart_ATSwordman(obj, moduleType, resetReason, isDeadTower, isResetSkillUserCount)
{
	if(!obj) return -1;	
	DungeonStart_ATSwordman(obj, moduleType, resetReason, isDeadTower, isResetSkillUserCount);
	
}

function procSkill_ATSwordman(obj)
{
	proSkillATSwordman(obj);
}

function addSetStatePacket_ATSwordman(obj, state, datas)
{
	if(!obj) return -1;
	if(!obj.isMyControlObject()) return -1;
	
	switch(state)
	{
	case 8:
		local data0 = obj.sq_GetVectorData(datas, 0);
		local data1 = obj.sq_GetVectorData(datas, 1);
		if(data0 == 0)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(38, STATE_PRIORITY_IGNORE_FORCE, true);
			return -1;
		}
		break;
	case 15:
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(115, STATE_PRIORITY_IGNORE_FORCE, true);
		return -1;
		break;
	}
	
	if(sq_GetSkillLevel(obj, SKILL_DARKSTRIKE) > 0 && obj.sq_GetIntData(SKILL_DARKSTRIKE, 8) != 0 && obj.isMyControlObject())
	{
		obj.getVar("darkstrikePushLisenPos").clear_vector();
		obj.getVar("darkstrikePushLisen").setBool(0, false);
	}
	return 1;
}

function isCounterState_ATSwordman(obj, isCounter)
{
	if(obj.getState() == STATE_ATGUARD || obj.getState() == STATE_ATAUTOGUARD)
		isCounter = false;
	return isCounter;
}

function getImmuneTypeDamgeRate_ATSwordman(obj,damageRate, attacker)
{
	if(!obj) return damageRate;
	if(obj.getState() == STATE_ATGUARD || obj.getState() == STATE_ATAUTOGUARD)
	{
		local skillLevel = obj.sq_GetSkillLevel(SKILL_ATGUARD);
		local phyRate = obj.sq_GetLevelData(SKILL_ATGUARD, 0, skillLevel);	
		local magRate = obj.sq_GetLevelData(SKILL_ATGUARD, 1, skillLevel);	
		
		local attackerInfo = sq_GetCurrentAttackInfo(attacker);
		if(attackerInfo)
		{
			local attackerType = sq_GetAttackType(attackerInfo);
			if(attackerType < 2)
				damageRate -= (attackerType == 0 ? phyRate:magRate) ;
		}
	}
	return damageRate;
}

function onBeforeDamage_ATSwordman(obj)
{
	if(!obj) return;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/atautoguard/ap_atautoguard.nut") && obj.isMyControlObject())
	{
		local pState = obj.getState();
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/1_swordmaster/atautoguard/ap_atautoguard.nut");
		if(appendage && (pState == 0 || pState == 14 || pState == 8 || pState == 7))
		{
			local prob = appendage.getVar("info").getInt(0);
			local rad = sq_getRandom(0, 99);
			if(rad < prob)
			{
				obj.sq_IntVectClear();
				obj.sq_IntVectPush(10);
				obj.sq_AddSetStatePacket(STATE_ATAUTOGUARD, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
	}
}

function getCurrentModuleDamageRate_ATSwordman(obj)
{
	local rate = 0.0;
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_blademasterybuff.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_blademasterybuff.nut");
		rate += appendage.getVar("info").get_vector(0)*0.01;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut") && obj.getWeaponSubType() == 0)	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut");
		rate += appendage.getVar("damageRate").getInt(0)*0.001;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_bluntmasterybuff.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_bluntmasterybuff.nut");
		rate += appendage.getVar("info").get_vector(0)*0.001;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_heavyswordmasterybuff.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_heavyswordmasterybuff.nut");
		rate += appendage.getVar("info").get_vector(0)*0.001;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_bladesoulbuff.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/1_swordmaster/appendage/ap_bladesoulbuff.nut");
		rate += appendage.getVar("info").get_vector(2)*appendage.getVar("info").get_vector(0)*0.001;
	}
	
	rate += sq_GetLevelData(obj, SKILL_USIRICON, 3, sq_GetSkillLevel(obj, SKILL_USIRICON))*0.001;
	rate += sq_GetLevelData(obj, SKILL_EVOLVE, 1, sq_GetSkillLevel(obj, SKILL_EVOLVE))*0.001;	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/2_darktempler/congest/ap_congest.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/2_darktempler/congest/ap_congest.nut");
		rate += appendage.getVar("info").get_vector(0)*0.01;
	}
	rate += sq_GetLevelData(obj, SKILL_VESPERS, 4, sq_GetSkillLevel(obj, SKILL_VESPERS))*0.001;	
	
	rate += sq_GetLevelData(obj, SKILL_CALLDAIMUS, 5, sq_GetSkillLevel(obj, SKILL_CALLDAIMUS))*0.001;	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/3_demonslayer/atfrenzy/ap_atfrenzy.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/3_demonslayer/atfrenzy/ap_atfrenzy.nut");
		rate += appendage.getVar("info").get_vector(0)*0.01;
	}
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/3_demonslayer/appendage/ap_greedbuff.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/3_demonslayer/appendage/ap_greedbuff.nut");
		rate += appendage.getVar("info").get_vector(0)*appendage.getVar("info").get_vector(1)*0.001;
	}
	rate += sq_GetLevelData(obj, SKILL_DEVILSWORDTECH, 9, sq_GetSkillLevel(obj, SKILL_DEVILSWORDTECH))*0.001;	
	
	rate += sq_GetLevelData(obj, SKILL_THREEFLOWER, 0, sq_GetSkillLevel(obj, SKILL_THREEFLOWER))*0.001;	
	rate += sq_GetLevelData(obj, SKILL_BUDCLIMB, 0, sq_GetSkillLevel(obj, SKILL_BUDCLIMB))*0.001;	
	
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/5_blade/trace/ap_trace.nut"))	
	{
		local appendage = CNSquirrelAppendage.sq_GetAppendage(obj, "character/atswordman/5_blade/trace/ap_trace.nut");
		rate += appendage.getVar("info").get_vector(0)*0.01;
	}
	rate += sq_GetLevelData(obj, SKILL_INFAMOUS, 0, sq_GetSkillLevel(obj, SKILL_INFAMOUS))*0.001;	

	return rate;
}



function getDashAttackSlideStopFrame_ATSwordman(obj)
{
	if(!obj) return null;
	local index = -1;
	index = 9;
	return index;
}
function getJumpAttackInfo_ATSwordman(obj)
{
	if(!obj) return null;
	local atk = obj.sq_GetJumpAttackInfo();
	if(sq_GetSkillLevel(obj, SKILL_HIDDENBLADE) > 0)	
		atk = sq_GetCustomAttackInfo(obj, ATSWORDMAN_ATK_HIDDENBLADE_JUMPATTACK);
	else if(sq_GetSkillLevel(obj, ATSWORDMAN_ATK_BLADEJUMPATTACK) > 0)	
		
	return atk;
}

function getMoveAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetMoveAni();
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_MOVE_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_MOVE_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_MOVE_BLADE);
	return ani;
}
function getStayAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetStayAni();
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_STAY_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_STAY_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_STAY_BLADE);
	return ani;
}
function getRestAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetRestAni();
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_REST_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_REST_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_BLADE2NDEFFECT_BODY);
	
	if(sq_GetSkillLevel(obj, SKILL_BLADESOUL) > 0)	
	{
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_CHALLENGE2NDSWORDMASTER);
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
			ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_CHALLENGE2NDSWORDMASTER_ICE));
	}
	else if(sq_GetSkillLevel(obj, SKILL_LOYALSLAVE) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_CHALLENGE2NDDARKTEMPLER);
	else if(sq_GetSkillLevel(obj, SKILL_GREED) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_CHALLENGE2NDDEMONSLAYER);
	else if(sq_GetSkillLevel(obj, SKILL_ECSTASY) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_CHALLENGE2NDVEGABOND);
	
	return ani;
}
function getSitAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetSitAni();
	
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_SIT);	
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}
function getDamageAni_ATSwordman(obj, index)
{
	if(!obj) return null;
	local ani = obj.sq_GetDamageAni(index);
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, index == 0 ? ATSWORDMAN_ANI_DAMAGE1_ICE:ATSWORDMAN_ANI_DAMAGE2_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(index == 0 ? ATSWORDMAN_ANI_DAMAGE1_CALLDAIMUS:ATSWORDMAN_ANI_DAMAGE2_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(index == 0 ? ATSWORDMAN_ANI_DAMAGE1_BLADE:ATSWORDMAN_ANI_DAMAGE2_BLADE);
	return ani;
}
function getDownAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetDownAni();
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_DOWN_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_DOWN_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_DOWN_BLADE);
	return ani;
}
function getOverturnAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetOverturnAni();
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_OVERTURN_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_OVERTURN_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_OVERTURN_BLADE);
	return ani;
}
function getJumpAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetJumpAni();
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		ani = obj.sq_GetCustomAni(geChangQingBasicMagicSword(obj, ATSWORDMAN_ANI_JUMP_ICE));
	else if(sq_GetSkillLevel(obj, SKILL_CALLDAIMUS) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_JUMP_CALLDAIMUS);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_JUMP_BLADE);
	return ani;
}
function getJumpAttackAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetJumpAttackAni();
	if(sq_GetSkillLevel(obj, SKILL_HIDDENBLADE) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_HIDDENBLADE_JUMPATTACK);
	else if(sq_GetSkillLevel(obj, SKILL_PROFESSIONAL) > 0)	
		ani = obj.sq_GetCustomAni(ATSWORDMAN_ANI_BLADEJUMPATTACK_BODY);
		
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_JUMP_ATTACK);	
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}
function getDashAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetDashAni();
	
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_DASH);	
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}
function getDashAttackAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetDashAttackAni();
	
	return ani;
}
function getBuffAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetBuffAni();
	
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_BUFF);	
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}
function getGetItemAni_ATSwordman(obj)
{
	if(!obj) return null;
	local ani = obj.sq_GetGetItemAni();
	
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_GET_ITEM);	
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}
function getThrowChargeAni_ATSwordman(obj, index)
{
	if(!obj) return null;
	local ani = obj.sq_GetThrowChargeAni(index > 1 ? 1:index);
	
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_THROW);	
		sq_BinaryWriteDword(index > 1 ? 1:index);			
		sq_BinaryWriteDword(1);
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}
function getThrowShootAni_ATSwordman(obj, index)
{
	if(!obj) return null;
	local ani = obj.sq_GetThrowShootAni(index > 1 ? 1:index);
	
	if(obj.isMyControlObject())
	{
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(STATE_THROW);	
		sq_BinaryWriteDword(index > 1 ? 1:index);			
		sq_BinaryWriteDword(2);
		sq_SendChangeSkillEffectPacket(obj, SKILL_CHANGESWORD);
	}
	return ani;
}


