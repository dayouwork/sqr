

function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_thief_hurricane")
	appendage.sq_AddFunctionName("proc", "proc_appendage_thief_hurricane")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_thief_hurricane")
}



function onStart_appendage_thief_hurricane(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	if(!parentObj)
	{
		appendage.setValid(false);
		return;
	}
}



function proc_appendage_thief_hurricane(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	if(!parentObj)
	{
		appendage.setValid(false);
		return;
	}
	local parentObj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local soften_number = sq_GetLevelData(parentObj, SKILL_HITBLEED, 2, sq_GetSkillLevel(parentObj, SKILL_HITBLEED));
	local cooltime = sq_GetLevelData(parentObj, SKILL_HITBLEED, 3, sq_GetSkillLevel(parentObj, SKILL_HITBLEED));

	local loadSlot = parentObj.sq_GetSkillLoad(SKILL_THIEF_HURRICANE);
	if(!loadSlot)
	{
		parentObj.sq_AddSkillLoad(SKILL_THIEF_HURRICANE, 173, soften_number, cooltime);
		loadSlot = parentObj.sq_GetSkillLoad(SKILL_THIEF_HURRICANE);
	}
	else
	{
		local remain_number = loadSlot.getRemainLoadNumber();
		if(!loadSlot.isCooling())
		{
			if(remain_number < soften_number)
			{
				loadSlot.increaseLoadCount(1);
				if(loadSlot.getRemainLoadNumber() < soften_number)
					loadSlot.setStartCool();
			}
		}
		
		if(remain_number==0){
			parentObj.setSkillCommandEnable(SKILL_THIEF_HURRICANE, false);
			parentObj.getVar("hurricaneSlot").setBool(0, false);
		}
		else if(remain_number>0 && !parentObj.getVar("hurricaneSlot").getBool(0)){
			parentObj.setSkillCommandEnable(SKILL_THIEF_HURRICANE, true);
			parentObj.getVar("hurricaneSlot").setBool(0, true);
		}
	}
}



function onEnd_appendage_thief_hurricane(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	if(!parentObj)
	{
		appendage.setValid(false);
		return;
	}
	local parentObj = sq_GetCNRDObjectToSQRCharacter(parentObj);
	local loadSlot = parentObj.sq_GetSkillLoad(SKILL_THIEF_HURRICANE);
	if(loadSlot)
		parentObj.sq_RemoveSkillLoad(SKILL_THIEF_HURRICANE);
}

