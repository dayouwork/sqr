//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_hitend")
	appendage.sq_AddFunctionName("proc", "proc_appendage_hitend")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_hitend")
}



function sq_AddEffect(appendage)
{

}



function onStart_appendage_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
	parentObj.getVar("hitEndCount").setInt(0, 0);
	parentObj.getVar("appearEffect").setInt(0, 1);
	parentObj.getVar("appearEffect").setInt(1, 1);
	parentObj.getVar("appearEffect").setInt(2, 1);
	parentObj.getVar("appearEffect").setInt(3, 1);
	parentObj.getVar("appearEffect").setInt(4, 1);
	parentObj.getVar("appearEffect").setInt(5, 1);
	parentObj.getVar("appearEffect").setInt(6, 1);
}



function proc_appendage_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!sourceObj || !parentObj || parentObj.isDead())
	{
		appendage.setValid(false);
		return;
	}
	local state = parentObj.sq_GetState();
	if(state == 8)
	{
		hitEndCountIncrease(parentObj, 1);
		hitEndCountIncrease(parentObj, 16);
		hitEndCountIncrease(parentObj, 31);
		hitEndCountIncrease(parentObj, 47);
		hitEndCountIncrease(parentObj, SKILL_SWORDDANCE);
		hitEndCountIncrease(parentObj, 27);
		hitEndCountIncrease(parentObj, 41);
		hitEndCountIncrease(parentObj, 33);
		hitEndCountIncrease(parentObj, 34);
		hitEndCountIncrease(parentObj, 76);
		hitEndCountIncrease(parentObj, 75);
		hitEndCountIncrease(parentObj, 220);
		hitEndCountIncrease(parentObj, 221);
		hitEndCountIncrease(parentObj, 222);
	}
	local hitEndCount = parentObj.getVar("hitEndCount").getInt(0);
	if(hitEndCount >= 7)
		parentObj.getVar("hitEndCount").setInt(0, 7);
}



function onEnd_appendage_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	local parentObj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
}



function hitEndCountIncrease(obj, skillIndex)
{
	if(obj.sq_IsEnterSkill(skillIndex) != -1 && !sq_GetSkill(obj, skillIndex).isInCoolTime())
	{
		local hitEndCount = obj.getVar("hitEndCount").getInt(0);
		local hitBleed = sq_GetSkillLevel(obj, SKILL_HITBLEED);
		//local swift = sq_GetIntData(obj, SKILL_SWIFT, 0);
		local hitend = sq_GetIntData(obj, 9, 10);//1
		if(hitBleed > 0)
		{
			local hitBleed_up = sq_GetIntData(obj, SKILL_HITBLEED, 0);//1
			obj.getVar("hitEndCount").setInt(0, hitEndCount + hitend + hitBleed_up);
		}
		else
			obj.getVar("hitEndCount").setInt(0, hitEndCount + hitend);
		OnAfterSetHitEndCountIncrease(obj);
	}
}



function hitEndCountDecrease(obj)
{
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);
	local appendage = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/silverstream/ap_silverstream.nut");
	appendage = obj.GetSquirrelAppendage("character/thief/1_rogue/silverstream/ap_silverstream.nut");
	if(appendage && appendage.isValid())
	{
		if(hitEndCount > 0)
		{
			local change = sq_GetIntData(obj, 57, 43);
			obj.getVar("hitEndCount").setInt(0, change);
			obj.getVar("appearEffect").setInt(0, 1);
			obj.getVar("appearEffect").setInt(1, 1);
			obj.getVar("appearEffect").setInt(2, 1);
			obj.getVar("appearEffect").setInt(3, 1);
			obj.getVar("appearEffect").setInt(4, 1);
			obj.getVar("appearEffect").setInt(5, 1);
			obj.getVar("appearEffect").setInt(6, 1);
		}
	}else if (!appendage || appendage && !appendage.isValid())
	{
		if(hitEndCount > 0)
		{
			obj.getVar("hitEndCount").setInt(0, 0);
			obj.getVar("appearEffect").setInt(0, 1);
			obj.getVar("appearEffect").setInt(1, 1);
			obj.getVar("appearEffect").setInt(2, 1);
			obj.getVar("appearEffect").setInt(3, 1);
			obj.getVar("appearEffect").setInt(4, 1);
			obj.getVar("appearEffect").setInt(5, 1);
			obj.getVar("appearEffect").setInt(6, 1);
		}
	}
}


function OnAfterSetHitEndCountIncrease(obj)
{
	if(!obj) return;
	
	local skill_level = sq_GetSkillLevel(obj, 56);
	
	if(obj.isMyControlObject() && skill_level>0 && !CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/moonarc/ap_moonarc.nut"))
	{
		local prob = sq_GetLevelData(obj, 56, 0, skill_level)*0.1;
		local random_prob = sq_getRandom(0, 99).tofloat();
		if(random_prob >prob)
			return;
		local STUCK = -sq_GetLevelData(obj, 56, 1, skill_level);
		local ACTIVEPROPERTY_STUCK = sq_GetLevelData(obj, 56, 2, skill_level);
		local PHYSICAL_CRITICAL_HIT_RATE = sq_GetLevelData(obj, 56, 3, skill_level);
		local time = sq_GetLevelData(obj, 56, 4, skill_level);
		local EQUIPMENT_PHYSICAL_ATTACK = sq_GetLevelData(obj, 56, 5, skill_level) * 0.1;
		
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 56, false, "character/thief/1_rogue/moonarc/ap_moonarc.nut", false);
		appendage.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(obj), 56, skill_level);
		appendage.sq_SetValidTime(time);
		CNSquirrelAppendage.sq_Append(appendage, obj, obj);
		local change_appendage = appendage.sq_getChangeStatus("HitEndCountIncrease");
		if(!change_appendage)
		{
			change_appendage = appendage.sq_AddChangeStatus("HitEndCountIncrease",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_ATTACK, false, 0);
		}
		if(change_appendage)
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(CHANGE_STATUS_TYPE_STUCK, false, STUCK.tofloat());
			change_appendage.addParameter(CHANGE_STATUS_TYPE_ACTIVEPROPERTY_STUCK, false, ACTIVEPROPERTY_STUCK.tofloat());
			change_appendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_HIT_RATE, false, PHYSICAL_CRITICAL_HIT_RATE.tofloat());
			change_appendage.addParameter(CHANGE_STATUS_TYPE_EQUIPMENT_PHYSICAL_ATTACK, true, EQUIPMENT_PHYSICAL_ATTACK.tofloat());
		}
	}
}


function ThiefHitendContact(obj, skillIndex)
{
	local currentMp = obj.getMp();
	local skill = sq_GetSkill(obj, skillIndex);
	local consumeMp = skill.getSpendMp(obj, -1);
	if(!skill.isInCoolTime() && currentMp > consumeMp)
	{
		TheifEnableAni(obj);
		sq_SetKeyxEnable(obj, E_SKILL_COMMAND, true);
		obj.setSkillCommandEnable(skillIndex, true);
		if(sq_IsEnterCommand(obj, E_SKILL_COMMAND) || obj.sq_IsEnterSkill(skillIndex) != -1){
			obj.sendSetMpPacket(currentMp - consumeMp);
			return true;
		}
	}
	return false;
}


function TheifEnableAni(obj) {
	local pooledFrontObj= obj.getVar("TheifEnableAni").get_obj_vector(0);
	local pooledBackObj= obj.getVar("TheifEnableAni").get_obj_vector(1);
	
	if(pooledFrontObj || pooledBackObj)
		return;
	
	local front_ani = sq_CreateAnimation("", "character/thief/effect/animation/linkedblastinputtimingfront.ani");
	local pooledFrontObj = sq_CreatePooledObject(front_ani, true);
	pooledFrontObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos()+50);
	sq_moveWithParent(obj, pooledFrontObj);
	sq_ChangeDrawLayer(pooledFrontObj, ENUM_DRAWLAYER_BOTTOM);
	sq_AddObject(obj, pooledFrontObj, 2, false);

	local back_ani = sq_CreateAnimation("", "character/thief/effect/animation/linkedblastinputtimingbackdodge.ani");
	local pooledBackObj = sq_CreatePooledObject(back_ani, true);
	pooledBackObj.setCurrentPos(obj.getXPos(), obj.getYPos(), obj.getZPos()+50);
	sq_moveWithParent(obj, pooledBackObj);
	sq_ChangeDrawLayer(pooledBackObj, ENUM_DRAWLAYER_BOTTOM);
	sq_AddObject(obj, pooledBackObj, 2, false);
	
	obj.getVar("TheifEnableAni").clear_obj_vector();
	obj.getVar("TheifEnableAni").push_obj_vector(pooledFrontObj);
	obj.getVar("TheifEnableAni").push_obj_vector(pooledBackObj);
}