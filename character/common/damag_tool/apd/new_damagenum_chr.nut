function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_new_damagenum_chr")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_new_damagenum_chr")
	appendage.sq_AddFunctionName("onApplyHpDamage", "onApplyHpDamage_appendage_new_damagenum_chr")
}


function sq_AddEffect(appendage)
{
	if(!appendage)
		return;
	//appendage.sq_AddEffectFront("Character/Mage/Effect/Animation/ATManaBurst/00_mana_dodge_loop.ani")
}


function onApplyHpDamage_appendage_new_damagenum_chr(appendage, newHpDamage, attacker)
{
	local obj = appendage.getParent();

	
	if(!obj)
		return newHpDamage;
	local obj = appendage.getParent();
	local chr = appendage.getSource();
	local objf = appendage.getSource();
	local damage = newHpDamage * 1;
	local X = obj.getXPos();
	local Y = obj.getYPos();
	local Z = obj.getZPos();
	
	local sq_var2 = obj.getVar("CHR_NewDamage");
	local objectsSize2 = sq_var2.get_obj_vector_size();
	for(local i = 0;i < objectsSize2;++i)
	{
		local damager = sq_var2.get_obj_vector(i);
		local X = damager.getXPos();
		local Y = damager.getYPos();
		local Z = damager.getZPos();
		damager.setCurrentPos(X,Y,Z + 25);
	}
	print(" damage:" + damage);
	ChrDamageNumber(obj,0,0,sq_GetObjectHeight(obj) / 2,damage.tointeger(),100);
	
	
	return damage.tointeger();
}
