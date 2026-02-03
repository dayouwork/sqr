function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_new_damagenum_enemy")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_new_damagenum_enemy")
	//appendage.sq_AddFunctionName("onApplyHpDamage", "onApplyHpDamage_appendage_new_damagenum_enemy")
}



function sq_AddEffect(appendage)
{
	if(!appendage)
		return;
	//appendage.sq_AddEffectFront("Character/Mage/Effect/Animation/ATManaBurst/00_mana_dodge_loop.ani")
}



function onApplyHpDamage_appendage_new_damagenum_enemy(appendage, newHpDamage, attacker)
{
	local obj = appendage.getParent();

	
	if(!obj)
		return newHpDamage;
	local obj = appendage.getParent();
	local chr = appendage.getSource();
	local objatt = sq_GetCNRDObjectToCharacter(chr);
	local damage = newHpDamage ;
	//Chr_SkllCoolTimeReset(objatt)
	local X = obj.getXPos();
	local Y = obj.getYPos();
	local Z = obj.getZPos();
	local attack_info = sq_GetCurrentAttackInfo(attacker);
	local eType = sq_GetAttackType(attack_info);
	
	local UpT = sq_GetIntData(objatt, 174, 1);
	UpT = UpT.tofloat() * 0.01
	local damageUp = damage.tofloat() + (damage.tofloat() * UpT.tofloat());
	//print(" UpT:" + UpT.tointeger());
	//print(" damage:" + damage.tointeger());
	//print(" damageUp:" + damageUp.tointeger());
	

	local randNum = sq_getRandom(0, 100);
	
	if(eType == 0 || eType == 1) 
	{
		local sq_var = obj.getVar("NewDamage");
		local objectsSize = sq_var.get_obj_vector_size();
		for(local i = 0;i < objectsSize;++i)
		{
			local damager = sq_var.get_obj_vector(i);
			local X = damager.getXPos();
			local Y = damager.getYPos();
			local Z = damager.getZPos();
			damager.setCurrentPos(X,Y,Z + 15);
		}
		local sq_var2 = obj.getVar("Maxdamage");
		local objectsSize2 = sq_var2.get_obj_vector_size();
		for(local i = 0;i < objectsSize2;++i)
		{
			local damager = sq_var2.get_obj_vector(i);
			local X = damager.getXPos();
			local Y = damager.getYPos();
			local Z = damager.getZPos();
			damager.setCurrentPos(X,Y,Z + 25);
		}
		if(randNum <= 35) 
		{
				local newDamage = damageUp.tointeger() * 1.0;
				BJ_DamageNumber(obj,0,0,sq_GetObjectHeight(obj) / 2 + 35,newDamage.tointeger(),90);
				return newDamage.tointeger();
		}
		else
		{
				ZC_DamageNumber(obj,0,0,sq_GetObjectHeight(obj) / 2 + 15,damageUp.tointeger(),100);
			return damageUp.tointeger();
		}
	}
	else if(eType == 2 && damageUp < 90900000) 
	{
		
		if (IsInterval(obj, 100))
		{

			FJ_DamageNumber(obj,0,-1,sq_GetObjectHeight(obj) / 2 + -8,damage.tointeger(),75);
			local sq_var = obj.getVar("NewDamage");
			local objectsSize = sq_var.get_obj_vector_size();
			for(local i = 0;i < objectsSize;++i)
			{
				local damager = sq_var.get_obj_vector(i);
				local X = damager.getXPos();
				local Y = damager.getYPos();
				local Z = damager.getZPos();
				damager.setCurrentPos(X,Y,Z + 15);
			}
		}
			return damage.tointeger();
	}

}