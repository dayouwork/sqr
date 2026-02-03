function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_DarkBlade")
	appendage.sq_AddFunctionName("proc", "proc_appendage_DarkBlade")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkBlade")
}



function proc_appendage_DarkBlade(appendage)
{
	if(!appendage)
	{
		return;
	}

}


function onStart_appendage_DarkBlade(appendage)
{
	if(!appendage)
	{
		return;
	}

	local obj = appendage.getParent();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(obj);
	local skillLevel = sqrChr.sq_GetSkillLevel(SKILL_DARK_BLADE);

	local criticalDamage = sqrChr.sq_GetLevelData(SKILL_DARK_BLADE, 1, skillLevel);
	local changeAppendage = appendage.sq_getChangeStatus("DarkBlade");

	if(!changeAppendage)
	{
		changeAppendage = appendage.sq_AddChangeStatus("DarkBlade",obj, obj, 0, CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_DAMAGE_RATE, false, (criticalDamage.tofloat() / 10.0).tointeger());
		changeAppendage = appendage.sq_AddChangeStatus("DarkBlade",obj, obj, 0, CHANGE_STATUS_TYPE_MAGICAL_CRITICAL_DAMAGE_RATE, false, (criticalDamage.tofloat() / 10.0).tointeger());
	}

	else if(changeAppendage)
	{
		changeAppendage.clearParameter();
		changeAppendage.addParameter(CHANGE_STATUS_TYPE_PHYSICAL_CRITICAL_DAMAGE_RATE, false, criticalDamage.tofloat() / 10.0);
		changeAppendage.addParameter(CHANGE_STATUS_TYPE_MAGICAL_CRITICAL_DAMAGE_RATE, false, criticalDamage.tofloat() / 10.0);
	}

}


function onEnd_appendage_DarkBlade(appendage)
{
	if(!appendage) return;
	local parentObj = appendage.getParent();
	if(!parentObj) 
	{
		appendage.setValid(false);
		return;
	}
}