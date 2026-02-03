function ProcPassiveSkill_jubingjingtong(obj, skill_index, skill_level)//��ܲ����
{
	if (skill_index == 82)
	{
		if(obj.getWeaponSubType() == WEAPON_SUBTYPE_BATTLE_AXE && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "Appendage/character/bigweapon_mastery.nut", true);
		
				print(" expression appendage:" + appendage);
			if(appendage)
			{
				local MagicalAttack = sq_GetLevelData(obj, skill_index, 3, skill_level) / 10;
				local SkillCoolTime = - sq_GetLevelData(obj, skill_index, 4, skill_level) /1000.0;

				local change_appendage = appendage.sq_getChangeStatus("BigWeaponMastery");
				
				if(!change_appendage) {
					change_appendage = appendage.sq_AddChangeStatus("BigWeaponMastery",obj, obj, 0, CHANGE_STATUS_TYPE_MAGICAL_ATTACK, false, MagicalAttack);
				}
				
				
				if(change_appendage)
				{
					change_appendage.clearParameter();

					print(" MagicalAttack == " + MagicalAttack.tofloat() + "\nSkillCoolTime == " + SkillCoolTime.tofloat());
					change_appendage.addParameter(CHANGE_STATUS_TYPE_EQUIPMENT_MAGICAL_ATTACK, true, MagicalAttack.tofloat());
					change_appendage.addParameter(CHANGE_STATUS_TYPE_COOLTIME_DECLINE, false, SkillCoolTime.tofloat());
				}
			}
		}else
		{
			CNSquirrelAppendage.sq_RemoveAppendage(obj, "Appendage/character/bigweapon_mastery.nut");
		}
	}
}


function ProcPassiveSkill_Priest(obj, skill_index, skill_level)
{
	ProcPassiveSkill_jubingjingtong(obj, skill_index, skill_level) //��ܲ����
 switch(skill_index)
 {

case 174://�������
	if(skill_level > 0)
	{
			if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/priest/appendage/ap_priest_comminterrupt.nut", true);
	}
 break;
case 170://�������
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/new_priest/zhengyichengjie/ap_zhengyichengjie.nut", true);
	}
 break;
case 254://�������
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/latentability/ap_latentability.nut", true);
	}
 break;
 
 }
 return true;
};
