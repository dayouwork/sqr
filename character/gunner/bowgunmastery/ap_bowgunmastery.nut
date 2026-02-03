function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_bowgunmastery")
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_bowgunmastery")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_bowgunmastery")
}

function sq_AddEffect(appendage)
{
}

function proc_appendage_bowgunmastery(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
}

function onStart_appendage_bowgunmastery(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(obj);
	if(sqrChr.getWeaponSubType() == 4)
	{
		local skillLevel = sqrChr.sq_GetSkillLevel(100);
		local magicalAttackBonus = sq_GetLevelData(sqrChr, 100, 2, skillLevel);
		local attackSpeed = sq_GetLevelData(sqrChr, 100, 7, skillLevel);
		local change_appendage = appendage.sq_getChangeStatus("bowgunmastery");
		if(!change_appendage)
		{
			change_appendage = appendage.sq_AddChangeStatus("bowgunmastery",obj, obj, 0, CHANGE_STATUS_TYPE_MAGICAL_ATTACK_BONUS, true, magicalAttackBonus);
		}
		if(change_appendage)
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(CHANGE_STATUS_TYPE_MAGICAL_ATTACK_BONUS, true, magicalAttackBonus.tofloat());
			change_appendage.addParameter(CHANGE_STATUS_TYPE_ATTACK_SPEED, false, attackSpeed.tofloat());
		}
	}
}

function onEnd_appendage_bowgunmastery(appendage)
{
	if(!appendage) return;
	local obj = appendage.getParent();
}
