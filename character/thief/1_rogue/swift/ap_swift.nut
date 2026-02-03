//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_swift")
	appendage.sq_AddFunctionName("proc", "proc_appendage_swift")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_swift")
	appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_swift")
}



function sq_AddEffect(appendage)
{

}



function onStart_appendage_swift(appendage)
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
	parentObj.getVar("hitEndEnergy").setInt(0, 0);
	parentObj.getVar("energyAppearEffect").setInt(0, 1);
	parentObj.getVar("energyAppearEffect").setInt(1, 1);
	parentObj.getVar("energyAppearEffect").setInt(2, 1);
	parentObj.getVar("energyAppearEffect").setInt(3, 1);
}



function proc_appendage_swift(appendage)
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
	local hitEndCount = parentObj.getVar("hitEndCount").getInt(0);
	local hitEndEnergy = parentObj.getVar("hitEndEnergy").getInt(0);
	if(hitEndEnergy >= 24 && hitEndCount < 7)
	{
		local jixian = sq_GetSkillLevel(parentObj, SKILL_HITBLEED);
		//local swift = sq_GetIntData(parentObj, SKILL_SWIFT, 0);
		if(jixian >= 1)
		{
			local hitBleed_up = sq_GetIntData(parentObj, SKILL_HITBLEED, 0);//1
			parentObj.getVar("hitEndCount").setInt(0, hitEndCount + 1 + hitBleed_up);
			OnAfterSetHitEndCountIncrease(parentObj);
		}else
		{
			parentObj.getVar("hitEndCount").setInt(0, hitEndCount + 1);
			OnAfterSetHitEndCountIncrease(parentObj);
		}
		parentObj.getVar("energyAppearEffect").setInt(0, 1);
		parentObj.getVar("energyAppearEffect").setInt(1, 1);
		parentObj.getVar("energyAppearEffect").setInt(2, 1);
		parentObj.getVar("energyAppearEffect").setInt(3, 1);
		parentObj.getVar("hitEndEnergy").setInt(0, 0);
	}
	local state = parentObj.sq_GetState();
	if(state == 0
	 || state == 1
	 || state == 2
	 || state == 3
	 || state == 4
	 || state == 5
	 || state == 6
	 || state == 7
	 || state == 8
	 || state == 9
	 || state == 10
	 || state == 11
	 || state == 12
	 || state == 13
	 || state == 14
	 || state == 15
	 || state == 16
	 || state == 17
	 || state == 18
	 || state == 45
	 || state == STATE_SHAKEDOWN) return;
	
	CommandEnable(parentObj, 1, 20);
	CommandEnable(parentObj, 3, 22);
	CommandEnable(parentObj, 16, 31);
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(parentObj, "character/thief/1_rogue/hurricane/ap_hurricane.nut") || parentObj.sq_GetState()!=STATE_THIEF_HURRICANE)
		CommandEnable(parentObj, 31, 54);
	CommandEnable(parentObj, 47, 38);
	CommandEnable(parentObj, SKILL_SWORDDANCE, STATE_SWORDDANCE);
	CommandEnable(parentObj, 27, 52);
	CommandEnable(parentObj, 41, 34);
	CommandEnable(parentObj, 33, 56);
	CommandEnable(parentObj, 34, 57);
	CommandEnable(parentObj, 76, 66);
	CommandEnable(parentObj, 75, 65);
	CommandEnable(parentObj, 45, 37);
	CommandEnable(parentObj, 220, 220);
	CommandEnable(parentObj, 221, 221);
	CommandEnable(parentObj, 222, 222);
	CommandEnable(parentObj, SKILL_THIEF_VANISHINGILLUSION, STATE_THIEF_VANISHINGILLUSION);

	SwiftSetState(parentObj, 1, [0], 20);
	SwiftSetState(parentObj, 3, [3,0,parentObj.getDirection()], 22);
	SwiftSetState(parentObj, 16, [0], 31);
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(parentObj, "character/thief/1_rogue/hurricane/ap_hurricane.nut")  || parentObj.sq_GetState()!=STATE_THIEF_HURRICANE)
		SwiftSetState(parentObj, 31, [0], 54);
	SwiftSetState(parentObj, 47, [40, parentObj.getDirection()], 38);
	SwiftSetState(parentObj, SKILL_SWORDDANCE, [0], STATE_SWORDDANCE);
	SwiftSetState(parentObj, 27, [0], 52);
	SwiftSetState(parentObj, 41, [26], 34);
	SwiftSetState(parentObj, 33, [0], 56);
	SwiftSetState(parentObj, 34, [0], 57);
	SwiftSetState(parentObj, 76, [116], 66);
	SwiftSetState(parentObj, 75, [0], 65);
	local damager = parentObj.getVar("lightningArrowDamager").get_obj_vector(0);
	LightningArrowSetState(parentObj, 45, [34, 529, sq_GetUniqueId(damager), 1], 37);
	SwiftSetState(parentObj, 220, [0,parentObj.sq_GetIntData(220, 0),1], 220);
	SwiftSetState(parentObj, 221, [0], 221);
	SwiftSetState(parentObj, 222, [(parentObj.getState() == STATE_JUMP || parentObj.getState() == STATE_JUMP_ATTACK) ? 0:1], 222);
	SwiftSetState(parentObj, SKILL_THIEF_VANISHINGILLUSION, [0], STATE_THIEF_VANISHINGILLUSION);
}



function onEnd_appendage_swift(appendage)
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



function onAttackParent_appendage_swift(appendage, realAttacker, damager, boundingBox, isStuck)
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
	parentObj.getVar("lightningArrowDamager").push_obj_vector(damager);
	onAttack_Thief_HitendEnergy(parentObj);
}


function CommandEnable(obj, skillIndex, skillState)
{
	if(obj.sq_GetState() == skillState) return false;
	
	local exception_state={[222]=true};
	if(obj.getZPos()>0 || obj.sq_GetState() in exception_state) {
		obj.setSkillCommandEnable(skillIndex, false);
		return false;
	}
	
	local currentMp = obj.getMp();
	local skill = sq_GetSkill(obj, skillIndex);
	local consumeMp = skill.getSpendMp(obj, -1);
	if(!skill.isInCoolTime() && currentMp > consumeMp)
	{
		obj.setSkillCommandEnable(skillIndex, true);
		return true;
	}
}


function SwiftSetState(obj, skillIndex, Arr, skillState)
{
	if(obj.sq_GetState() == skillState) return false;
	local currentMp = obj.getMp();
	local skill = sq_GetSkill(obj, skillIndex);
	local consumeMp = skill.getSpendMp(obj, -1);
	if(obj.sq_IsEnterSkill(skillIndex) != -1)
	{
		obj.sendSetMpPacket(currentMp - consumeMp);
		obj.startSkillCoolTime(skillIndex, 1, -1);
		obj.sq_IntVectClear();
		if(Arr.len() < 1)
		{
			obj.sq_AddSetStatePacket(skillState, STATE_PRIORITY_IGNORE_FORCE, true);
			return true;
		}
		else
		{
			foreach(skillSubState in Arr)
			obj.sq_IntVectPush(skillSubState);
			obj.sq_AddSetStatePacket(skillState, STATE_PRIORITY_IGNORE_FORCE, true);
			local swift1 = sq_GetIntData(obj, SKILL_SWIFT, 2);//6
			local swift2 = sq_GetIntData(obj, SKILL_SWIFT, 3);//12
			local hitBleed = sq_GetSkillLevel(obj, SKILL_HITBLEED);
			if(hitBleed > 0)
				hitEndEnergyIncrease(obj, swift2);
			else
				hitEndEnergyIncrease(obj, swift1);
			return true;
		}
	}
}



function hitEndEnergyIncrease(obj, addEnergy)
{
	local hitEndEnergy = obj.getVar("hitEndEnergy").getInt(0);
	if(hitEndEnergy < 25)
		obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + addEnergy);
}



function LightningArrowSetState(obj, skillIndex, Arr, skillState)
{
	if(obj.sq_GetState() == skillState) return false;
	local currentMp = obj.getMp();
	local skill = sq_GetSkill(obj, skillIndex);
	local consumeMp = skill.getSpendMp(obj, -1);
	if(obj.sq_IsEnterSkill(skillIndex) != -1)
	{
		obj.sendSetMpPacket(currentMp - consumeMp);
		obj.startSkillCoolTime(skillIndex, 1, -1);
		obj.sq_IntVectClear();
		if(Arr.len() < 1)
		{
			obj.sq_AddSetStatePacket(skillState, STATE_PRIORITY_IGNORE_FORCE, true);
			return true;
		}
		else
		{
			foreach(skillSubState in Arr)
			obj.sq_IntVectPush(skillSubState);
			obj.sq_AddSetStatePacket(skillState, STATE_PRIORITY_IGNORE_FORCE, true);
			obj.getVar("lightningArrowDamager").clear_obj_vector();
			return true;
		}
	}
}


function onAttack_Thief_HitendEnergy(obj)
{
	local xunying = sq_GetSkillLevel(obj, 72);
	if(xunying >= 1)
	{
		local hitEndCount = obj.getVar("hitEndCount").getInt(0);
		local hitEndEnergy = obj.getVar("hitEndEnergy").getInt(0);
		local jixian = sq_GetSkillLevel(obj, SKILL_HITBLEED);
		local hitBleed = sq_GetIntData(obj, SKILL_HITBLEED, 1);//1
		local swift = sq_GetIntData(obj, SKILL_SWIFT, 0);//1
		local yuelunwu = sq_GetIntData(obj, SKILL_SWIFT, 1);//1
		if(jixian >= 1)
		{
			if(hitEndCount == 7 && hitEndEnergy >= 24)
			{
				obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + 0);
			}else if(hitEndEnergy < 25)
			{
				local appendage = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/silverstream/ap_silverstream.nut");
				appendage = obj.GetSquirrelAppendage("character/thief/1_rogue/silverstream/ap_silverstream.nut");
				if(appendage && appendage.isValid())
				{
					obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + swift + yuelunwu + hitBleed);
				}else if (!appendage || appendage && !appendage.isValid())
				{
					obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + swift + hitBleed);
				}
			}
		}else
		{
			if(hitEndCount == 7 && hitEndEnergy >= 24)
			{
				obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + 0);
			}else if(hitEndEnergy < 25)
			{
				local appendage = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/silverstream/ap_silverstream.nut");
				appendage = obj.GetSquirrelAppendage("character/thief/1_rogue/silverstream/ap_silverstream.nut");
				if(appendage && appendage.isValid())
				{
					obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + swift + yuelunwu);
				}else if (!appendage || appendage && !appendage.isValid())
				{
					obj.getVar("hitEndEnergy").setInt(0, hitEndEnergy + swift);
				}
			}
		}
	}
}
