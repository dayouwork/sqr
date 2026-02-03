

function ProcPassiveSkill_DemonicLancer(obj, skill_index, skill_level)
{
	switch(skill_index)
	{
	case 254:
		if(skill_level > 0)
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/latentability/ap_latentability.nut", true);
		break;
	case SKILL_IMPACTSMASH:
		if(skill_level > 0)
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_impactsmash.nut", true);
		break;
	case SKILL_DEMONICLANCECONTROL:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_demoniclancecontrol.nut", true);
		if(!appendage) break;
		local phy_atk = sq_GetLevelData(obj, skill_index, 6, skill_level)/10;	
		local atk_speed = sq_GetLevelData(obj, skill_index, 1, skill_level);	
		local stuck = sq_GetLevelData(obj, skill_index, 8, skill_level)/10;	
		
		local change_appendage = appendage.sq_getChangeStatus("demoniclancecontro");
		if(!change_appendage)
		{
			if(obj.getWeaponSubType() == 1)
			{
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 4, true, phy_atk );
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 10, false, atk_speed );
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 33, false, -stuck );
			}
		}
		else
		{
			change_appendage.clearParameter();
			if(obj.getWeaponSubType() == 1)
			{
				change_appendage.addParameter(4, true, phy_atk.tofloat());
				change_appendage.addParameter(10, false, atk_speed.tofloat());
				change_appendage.addParameter(33, false, -stuck.tofloat());
			}
		}	
		break;
	case SKILL_SPEARMASTERY:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_spearmastery.nut", true);
		if(!appendage) break;
		local phy_atk = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;	
		local atk_speed = sq_GetLevelData(obj, skill_index, 1, skill_level);	
		local stuck = sq_GetLevelData(obj, skill_index, 2, skill_level)/10;		
		local cool = sq_GetLevelData(obj, skill_index, 3, skill_level)/10;		
		
		local change_appendage = appendage.sq_getChangeStatus("demoniclancecontro");
		if(!change_appendage)
		{
			if(obj.getWeaponSubType() == 0)
			{
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 4, true, phy_atk );
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 10, false, atk_speed );
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 33, false, -stuck );
				change_appendage = appendage.sq_AddChangeStatus("demoniclancecontro",obj, obj, 0, 49, true, -cool );
			}
		}
		else
		{
			change_appendage.clearParameter();
			if(obj.getWeaponSubType() == 0)
			{
				change_appendage.addParameter(4, true, phy_atk.tofloat());
				change_appendage.addParameter(10, false, atk_speed.tofloat());
				change_appendage.addParameter(33, false, -stuck.tofloat());
				change_appendage.addParameter(49, true, -cool.tofloat());
			}
		}	
		break;
	case SKILL_FORMLESSSPEARMAN:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_formlessspearman.nut", true);
		if(!appendage) break;
		local phy_cri = sq_GetLevelData(obj, skill_index, 11, skill_level)/10.0;
		
		local change_appendage = appendage.sq_getChangeStatus("formlessspearman");
		if(!change_appendage)
			change_appendage = appendage.sq_AddChangeStatus("formlessspearman",obj, obj, 0, 15, false, phy_cri.tointeger());
		else
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(15, false, phy_cri);
		}
		break;
	case SKILL_PARTISANMASTERY:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_partisanmastery.nut", true);
		if(!appendage) break;
		local mag_atk = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;	
		local atk_speed = sq_GetLevelData(obj, skill_index, 1, skill_level);	
		local criRate = sq_GetLevelData(obj, skill_index, 3, skill_level)/10;		
		
		local change_appendage = appendage.sq_getChangeStatus("partisanmastery");
		if(!change_appendage)
		{
			if(obj.getWeaponSubType() == 2)
			{
				change_appendage = appendage.sq_AddChangeStatus("partisanmastery",obj, obj, 0, 31, true, mag_atk);
				change_appendage = appendage.sq_AddChangeStatus("partisanmastery",obj, obj, 0, 10, false, atk_speed);
				change_appendage = appendage.sq_AddChangeStatus("partisanmastery",obj, obj, 0, 16, false, criRate);
			}
		}
		else
		{
			change_appendage.clearParameter();
			if(obj.getWeaponSubType() == 2)
			{
				change_appendage.addParameter(31, true, mag_atk.tofloat());
				change_appendage.addParameter(10, false, atk_speed.tofloat());
				change_appendage.addParameter(16, false, criRate.tofloat());
			}
		}	
		break;
	case SKILL_ENCHANTPARTISAN:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_enchantpartisan.nut", true);
		if(!appendage) break;
		local criHit = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;	
		local stuck = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;		
		
		local change_appendage = appendage.sq_getChangeStatus("enchantpartisan");
		if(!change_appendage)
		{
			change_appendage = appendage.sq_AddChangeStatus("enchantpartisan",obj, obj, 0, 50, false, criHit );
			change_appendage = appendage.sq_AddChangeStatus("enchantpartisan",obj, obj, 0, 51, false, criHit );
			change_appendage = appendage.sq_AddChangeStatus("enchantpartisan",obj, obj, 0, 33, false, -stuck );
		}
		else
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(50, false, criHit.tofloat());
			change_appendage.addParameter(51, false, criHit.tofloat());
			change_appendage.addParameter(33, false, -stuck.tofloat());
		}	
		break;
	case SKILL_FORCEOFSOURCE:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_forceofsource.nut", true);
		if(!appendage) break;
		local atkSpeed = sq_GetLevelData(obj, skill_index, 1, skill_level);	
		local stuck = sq_GetLevelData(obj, skill_index, 2, skill_level)/10;		
		
		local change_appendage = appendage.sq_getChangeStatus("enchantpartisan");
		if(!change_appendage)
		{
			change_appendage = appendage.sq_AddChangeStatus("enchantpartisan",obj, obj, 0, 10, false, atkSpeed );
			change_appendage = appendage.sq_AddChangeStatus("enchantpartisan",obj, obj, 0, 33, false, -stuck );
		}
		else
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(10, false, atkSpeed.tofloat());
			change_appendage.addParameter(33, false, -stuck.tofloat());
		}	
		break;
	case SKILL_ENCROACH:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_encroach.nut", true);
		if(!appendage) break;
		local dark = sq_GetLevelData(obj, skill_index, 4, skill_level);		
		
		local change_appendage = appendage.sq_getChangeStatus("encroach");
		if(!change_appendage)
			change_appendage = appendage.sq_AddChangeStatus("encroach",obj, obj, 0, 44, false, dark );
		else
		{
			change_appendage.clearParameter();
			change_appendage.addParameter(44, false, dark.tofloat());
		}	
		break;
	case SKILL_DARKJAVELINMASTERY:
		if(skill_level < 1) break;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demoniclancer/appendage/ap_darkjavelinmastery.nut", true);
		if(!appendage) break;
		local mag_atk = sq_GetLevelData(obj, skill_index, 0, skill_level)/10;	
		local stuck = sq_GetLevelData(obj, skill_index, 1, skill_level)/10;		
		
		local change_appendage = appendage.sq_getChangeStatus("darkjavelinmastery");
		if(!change_appendage)
		{
			if(obj.getWeaponSubType() == 3)
			{
				change_appendage = appendage.sq_AddChangeStatus("darkjavelinmastery",obj, obj, 0, 31, true, mag_atk);
				change_appendage = appendage.sq_AddChangeStatus("darkjavelinmastery",obj, obj, 0, 33, false, -stuck);
			}
		}
		else
		{
			change_appendage.clearParameter();
			if(obj.getWeaponSubType() == 3)
			{
				change_appendage.addParameter(31, true, mag_atk.tofloat());
				change_appendage.addParameter(33, false, -stuck.tofloat());
			}
		}	
		break;
	}
	return true;
}


function onUseSkillPassiveSkill_DemonicLancer(obj,skillIndex, skillLevel)
{
	if(!obj)
		return;		

}




