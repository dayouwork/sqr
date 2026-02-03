function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onSetHp", "onSetHp_Damage_Test")
	appendage.sq_AddFunctionName("onApplyHpDamage", "onApplyHpDamage_Damage_Test")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_Damage_Test")
}

function onApplyHpDamage_Damage_Test(appendage, newHpDamage, attacker)
{
	if(!appendage) return newHpDamage;
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!parentObj.getVar("onApplyHpDamage").getBool(0))
	{
		if(newHpDamage > 0)
		{
			local value = parentObj.getVar("Damage_Test").getInt(0);
			parentObj.getVar("Damage_Test").setInt(0, value + newHpDamage);
		}
	}
	return newHpDamage;
}

function onSetHp_Damage_Test(appendage, hp, attacker)
{
	if(!appendage) return hp;
	local obj = appendage.getParent();
		return obj.getHp();
	return hp;
}

function onEnd_appendage_Damage_Test(appendage)
{
	if(!appendage) {
		appendage.setValid(false);
		return;
	}
	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj) {
		appendage.setValid(false);
		return;
	}
}
