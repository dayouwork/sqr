
function ProcPassiveSkill_ATSwordman(obj, skill_index, skill_level)
{
	switch(skill_index)
	{
	case 254:
		if(skill_level>0)
			CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/latentability/ap_latentability.nut", true);
		break;
	case 174:
		if(skill_level>0)
			CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/spinslash/ap_spinslash.nut", true);
		break;
	case SKILL_SHORTSWORDMASTERY:	
		if(obj.getWeaponSubType() == 0 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_shortswordmastery.nut", true);

			local attack = sq_GetLevelData(obj, skill_index, 4, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("Shortswordmastery");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("Shortswordmastery",obj, obj, 0, 4, true, attack );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(4, true, attack.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_shortswordmastery.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("Shortswordmastery");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_BLADEMASTERY:	
		if(obj.getWeaponSubType() == 1 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_blademastery.nut", true);

			local attack = sq_GetLevelData(obj, skill_index, 7, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("blademastery");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("blademastery",obj, obj, 0, 4, true, attack );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(4, true, attack.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_blademastery.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("blademastery");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_HEAVYSWORDMASTERY:	
		if(obj.getWeaponSubType() == 3 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_heavyswordmastery.nut", true);

			local attack = sq_GetLevelData(obj, skill_index, 9, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("heavyswordmastery");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("heavyswordmastery",obj, obj, 0, 4, true, attack );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(4, true, attack.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_heavyswordmastery.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("heavyswordmastery");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_BLUNTMASTERY:	
		if(obj.getWeaponSubType() == 2 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_bluntmastery.nut", true);

			local attack = sq_GetLevelData(obj, skill_index, 8, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("bluntmastery");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("bluntmastery",obj, obj, 0, 4, true, attack );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(4, true, attack.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_bluntmastery.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("bluntmastery");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_INNERBLADE:	
		if(skill_level == 0) break;	
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
			obj.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		break;
	case SKILL_DRAWSWORD:	
		if(skill_level == 0) break;
		CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_drawsword.nut", true);
		break;
	case SKILL_PROMISEOFANTIQUITY:	
		if(skill_level <= 0) break;	
		local weaponType = obj.getWeaponSubType();
		if(weaponType < 0) break;
		local GENUINE_ATTACK = sq_GetLevelData(obj, SKILL_PROMISEOFANTIQUITY, [0, 2, 4, 6, 0][weaponType], skill_level)/10;
		
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/1_swordmaster/appendage/ap_promiseofantiquity.nut", true);
		if(appendage)
		{
			local change_appendage = appendage.sq_getChangeStatus("Promiseofantiquity");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("Promiseofantiquity",obj, obj, 0, 4, true, GENUINE_ATTACK);
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(4, true, GENUINE_ATTACK.tofloat());
			}
		}
		break;
	case SKILL_EVOLVE:	
		if(skill_level == 0) break;	
		CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/2_darktempler/appendage/ap_evolve.nut", true);
		break;
	case SKILL_LOYALSLAVE:	
		if(skill_level == 0) break;	
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/2_darktempler/appendage/ap_loyalslave.nut", true);
		if(appendage)
		{
			appendage.getVar("info").clear_vector();
			appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 0, skill_level));	
			appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 1, skill_level));	
			appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 2, skill_level));	
			appendage.getVar("info").push_vector(sq_GetIntData(obj, skill_index, 0));					
			
			local magicRate = sq_GetLevelData(obj, skill_index, 4, skill_level)/10;
			local magicBnous = sq_GetLevelData(obj, skill_index, 3, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("loyalslave");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("loyalslave",obj, obj, 0, 16, false, magicRate);
				change_appendage = appendage.sq_AddChangeStatus("loyalslave",obj, obj, 0, 51, false, magicBnous);
			}
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(16, false, magicRate.tofloat());
				change_appendage.addParameter(51, false, magicBnous.tofloat());
			}
		}
		break;
	case SKILL_CALLDAIMUS:	
		if(skill_level == 0) break;	
		obj.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/3_demonslayer/appendage/ap_calldaimus.nut", true);
		if(appendage)
		{
			local stuck = sq_GetLevelData(obj, skill_index, 3, skill_level)/10;
			local recovery = sq_GetLevelData(obj, skill_index, 4, skill_level);
			
			appendage.getVar("info").clear_vector();
			appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 0, skill_level)/10);		
			appendage.getVar("info").push_vector(sq_GetSkillLevel(obj, 174));								
			appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 1, skill_level));		
			appendage.getVar("info").push_vector(obj.sq_GetBonusRateWithPassive(skill_index, -1, 2,1.0));	
			
			local change_appendage = appendage.sq_getChangeStatus("calldaimus");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("calldaimus",obj, obj, 0, 33, false, -stuck);
				change_appendage = appendage.sq_AddChangeStatus("calldaimus",obj, obj, 0, 34, false, recovery);
			}
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(33, false, -stuck.tofloat());
				change_appendage.addParameter(34, false, recovery.tofloat());
			}
		}
		break;
	case SKILL_CONTROLDEMONSWORD:	
		if(skill_level == 0) break;	
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/3_demonslayer/appendage/ap_controldemonsword.nut", true);
		if(appendage)
		{
			local atkAdd = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;
			local phy = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;
			
			local change_appendage = appendage.sq_getChangeStatus("controldemonsword");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("controldemonsword",obj, obj, 0, 4, true, atkAdd);
				change_appendage = appendage.sq_AddChangeStatus("controldemonsword",obj, obj, 0, 15, false, phy);
			}
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(4, true, atkAdd.tofloat());
				change_appendage.addParameter(15, false, phy.tofloat());
			}
		}
		break;
	case SKILL_GREED:	
		if(skill_level == 0) break;	
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/3_demonslayer/appendage/ap_greed.nut", true);
		local prob = sq_GetLevelData(obj, skill_index, 0, skill_level);
		appendage.getVar("info").clear_vector();
		appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 0, skill_level));	
		appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 1, skill_level));	
		appendage.getVar("info").push_vector(sq_GetLevelData(obj, skill_index, 2, skill_level));	
		appendage.getVar("info").push_vector(sq_GetIntData(obj, skill_index, 1));					
		appendage.getVar("info").push_vector(sq_GetIntData(obj, skill_index, 0));					
		appendage.getVar("info").push_vector(skill_level);											
		appendage.getVar("info").push_vector(sq_getJob(obj));										
		break;
	case SKILL_ATEQUIPLIGHTSWORD:	
		if(obj.getWeaponSubType() == 5 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/4_vegabond/appendage/ap_atequiplightsword.nut", true);

			local cool = sq_GetIntData(obj, SKILL_ATEQUIPLIGHTSWORD, 0);
			local change_appendage = appendage.sq_getChangeStatus("controldemonsword");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("controldemonsword",obj, obj, 0, 49, true, -cool);
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(49, true, -cool.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/4_vegabond/appendage/ap_atequiplightsword.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("controldemonsword");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_TWOHANDWEAPON:	
		if(skill_level == 0) break;	
		updateVegabondWeapon(obj);
		getChangeStutsVegabond(obj);
		break;
	case SKILL_THREEFLOWER:	
		if(skill_level == 0) break;	
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/4_vegabond/appendage/ap_threeflower.nut", true);
		if(appendage)
		{
			local CRITICAL = sq_GetLevelData(obj, SKILL_THREEFLOWER, 1, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("threeflower");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("threeflower",obj, obj, 0, 15, false, CRITICAL);
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(15, false, CRITICAL.tofloat());
			}
		}
		break;
	case SKILL_OLDFASHIONED:	
		if(obj.getWeaponSubType() == 1 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_oldfashioned.nut", true);

			local attack = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;
			local stuck = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("oldfashioned");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("oldfashioned",obj, obj, 0, 6, true, attack );
				change_appendage = appendage.sq_AddChangeStatus("oldfashioned",obj, obj, 0, 33, false, -stuck );
			}
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(6, true, attack.tofloat());
				change_appendage.addParameter(33, false, -stuck.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_oldfashioned.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("oldfashioned");
					if(change_appendage)
					{
						change_appendage.clearParameter();
						change_appendage.addParameter(6, true, attack.tofloat());
					}
				}
			}
		}
		break;
	case SKILL_VINTAGE:	
		if(obj.getWeaponSubType() == 1 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_vintage.nut", true);
			local bonusRate = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;
			local bonus = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("license");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("license",obj, obj, 0, 50, false, bonus );
				change_appendage = appendage.sq_AddChangeStatus("license",obj, obj, 0, 15, false, bonusRate);
			}
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(50, false, bonus.tofloat());
				change_appendage.addParameter(15, false, bonusRate.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_vintage.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("license");
					if(change_appendage)
					{
						change_appendage.clearParameter();
						change_appendage.addParameter(50, false, bonus.tofloat());
					}
				}
			}
		}
		break;
	case SKILL_LICENSE:	
		if(obj.getWeaponSubType() == 1 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_license.nut", true);
			local speed = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("license");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("license",obj, obj, 0, 10, false, speed );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(10, false, speed.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_license.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("license");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_INFAMOUS:	
		if(obj.getWeaponSubType() == 1 && skill_level > 0)
		{
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_infamous.nut", true);

			local cool = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;
			local change_appendage = appendage.sq_getChangeStatus("infamous");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("infamous",obj, obj, 0, 49, true, -cool );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(49, true, -cool.tofloat());
			}
		}
		else
		{
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_infamous.nut", true);
				if(appendage)
				{
					local change_appendage = appendage.sq_getChangeStatus("infamous");
					if(change_appendage)
						change_appendage.clearParameter();
				}
			}
		}
		break;
	case SKILL_PROFESSIONAL:
		if(skill_level == 0) break;	
		CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atswordman/5_blade/appendage/ap_deepdusk.nut", true);
		break;
	}
	return true;
}
