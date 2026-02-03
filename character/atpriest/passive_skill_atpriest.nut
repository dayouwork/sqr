
function ProcPassiveSkill_ATPriest(obj, skill_index, skill_level)
{
    switch(skill_index)
    {
    case 254:
        if(skill_level > 0)
         CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/latentability/ap_latentability.nut", true);
        break;
    case SKILL_GRACEOFDEVINE:
        if(skill_level > 0)
        {
            local path = "character/atpriest/appendage/ap_graceofdevine.nut";
            local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, path, true);
            local TOLERANCE_LIGHT = obj.sq_GetIntData(SKILL_GRACEOFDEVINE, 2);
            local ACTIVESTATUS_TOLERANCE = obj.sq_GetIntData(SKILL_GRACEOFDEVINE, 3);

            local change_appendage = appendage.sq_getChangeStatus("GraceOfDevine");
            if(!change_appendage)
            {
                change_appendage = appendage.sq_AddChangeStatus("GraceOfDevine", obj, obj, 0, 23, false, TOLERANCE_LIGHT );
                change_appendage = appendage.sq_AddChangeStatus("GraceOfDevine", obj, obj, 0, 26, false, ACTIVESTATUS_TOLERANCE);
            }
            else if(change_appendage)
            {
                change_appendage.clearParameter();
                change_appendage.addParameter(23, false, TOLERANCE_LIGHT.tofloat());
                change_appendage.addParameter(26, false, ACTIVESTATUS_TOLERANCE.tofloat());
            }
        }
        break;
    case SKILL_CRUSADE:
        if(skill_level > 0)
        {
            local path = "character/atpriest/appendage/ap_crusade.nut";
            local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, path, true);
            local ATTACK_SPEED = sq_GetLevelData(obj, SKILL_CRUSADE, 5, skill_level);

            local change_appendage = appendage.sq_getChangeStatus("Crusade");
            if(!change_appendage)
            {
                change_appendage = appendage.sq_AddChangeStatus("Crusade", obj, obj, 0, 10, false, ATTACK_SPEED );
            }
            else if(change_appendage)
            {
                change_appendage.clearParameter();
                change_appendage.addParameter(10, false, ATTACK_SPEED.tofloat());
            }
        }
        break;
    case SKILL_ARIA:
        if(skill_level > 0)
        {
            local path = "character/atpriest/appendage/ap_aria.nut";
            local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, path, true);
            local MAGICAL_ATTACK = sq_GetLevelData(obj, SKILL_ARIA, 0, skill_level);

            local change_appendage = appendage.sq_getChangeStatus("Aria");
            if(!change_appendage)
            {
                change_appendage = appendage.sq_AddChangeStatus("Aria", obj, obj, 0, 1, false, MAGICAL_ATTACK );
            }
            else if(change_appendage)
            {
                change_appendage.clearParameter();
                change_appendage.addParameter(1, false, MAGICAL_ATTACK.tofloat());
            }
        }
        break;
    case SKILL_CROSSMASTERY:
        if(skill_level > 0)
        {
            local GENUINE_ATTACK = sq_GetLevelData(obj, SKILL_CROSSMASTERY, 0, skill_level) / 10;
            local CAST_SPEED = sq_GetLevelData(obj, SKILL_CROSSMASTERY, 1, skill_level);
            local MAGICAL_HIT_RATE = sq_GetLevelData(obj, SKILL_CROSSMASTERY, 2, skill_level) / 10;
            if(obj.getWeaponSubType() == 0)
            {
                local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atpriest/appendage/ap_crossmastery.nut", true);
                local change_appendage = appendage.sq_getChangeStatus("CrossMastery");
                if(!change_appendage)
                {
                    change_appendage = appendage.sq_AddChangeStatus("CrossMastery", obj, obj, 0, 53, true, GENUINE_ATTACK);
                    change_appendage = appendage.sq_AddChangeStatus("CrossMastery", obj, obj, 0, 54, true, GENUINE_ATTACK);
                    change_appendage = appendage.sq_AddChangeStatus("CrossMastery", obj, obj, 0, 12, false, CAST_SPEED);
                    change_appendage = appendage.sq_AddChangeStatus("CrossMastery", obj, obj, 0, 16, false, MAGICAL_HIT_RATE);
                }
                else
                {
                    change_appendage.clearParameter();
                    change_appendage.addParameter(53, true, GENUINE_ATTACK.tofloat());
                    change_appendage.addParameter(54, true, GENUINE_ATTACK.tofloat());
                    change_appendage.addParameter(12, false, CAST_SPEED.tofloat());
                    change_appendage.addParameter(16, false, MAGICAL_HIT_RATE.tofloat());

                }
            }
            else
            {
                if(skill_level > 0)
                {
                    local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atpriest/appendage/ap_crossmastery.nut", true);
                    if(appendage)
                    {
                        local change_appendage = appendage.sq_getChangeStatus("CrossMastery");
                        if(change_appendage)
                            change_appendage.clearParameter();
                    }
                }
            }
        }
        break;
	case SKILL_BLESSOFRAPHAEL:	
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_blessofraphael.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
		}
		break;
	case SKILL_WILLOFINQUISITOR:	
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_willofinquisitor.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
			local speed = sq_GetIntData(obj, SKILL_WILLOFINQUISITOR, 15);
			local change_appendage = appendage.sq_getChangeStatus("WillOfInquisitor");
			if(!change_appendage)
				change_appendage = appendage.sq_AddChangeStatus("WillOfInquisitor",obj, obj, 0, 11, false, speed );
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(11, false, speed.tofloat());
			}
		}
		break;
    case SKILL_BATTLEAXEMASTERY:
        if(skill_level > 0)
        {
            local ATTACK_SPEED = sq_GetLevelData(obj, SKILL_CROSSMASTERY, 0, skill_level);
            local STUCK = sq_GetLevelData(obj, SKILL_CROSSMASTERY, 1, skill_level)/10;
            local PHY_ATTACK = sq_GetLevelData(obj, SKILL_CROSSMASTERY, 2, skill_level)/10;
			
            if(obj.getWeaponSubType() == 4)
            {
                local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atpriest/appendage/ap_battleaxemastery.nut", true);
                local change_appendage = appendage.sq_getChangeStatus("BattlEaxeMastery");
                if(!change_appendage)
                {
                    change_appendage = appendage.sq_AddChangeStatus("BattlEaxeMastery", obj, obj, 0, 10, false, ATTACK_SPEED);
                    change_appendage = appendage.sq_AddChangeStatus("BattlEaxeMastery", obj, obj, 0, 33, false, -STUCK);
                    change_appendage = appendage.sq_AddChangeStatus("BattlEaxeMastery", obj, obj, 0, 4, true, PHY_ATTACK);
                }
                else
                {
                    change_appendage.clearParameter();
                    change_appendage.addParameter(10, false, ATTACK_SPEED.tofloat());
                    change_appendage.addParameter(33, false, -STUCK.tofloat());
                    change_appendage.addParameter(4, true, PHY_ATTACK.tofloat());
                }
            }
            else
            {
                if(skill_level > 0)
                {
                    local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atpriest/appendage/ap_battleaxemastery.nut", true);
                    if(appendage)
                    {
                        local change_appendage = appendage.sq_getChangeStatus("BattlEaxeMastery");
                        if(change_appendage)
                            change_appendage.clearParameter();
                    }
                }
            }
        }
        break;
	case SKILL_CINTAMANI:	
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_cintamani.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
		}
		break;
	case SKILL_POWEROFTHEDRAGON:	
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_powerofthedragon.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
		}
		break;
	case SKILL_MIKOMASTERY:	
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_mikomastery.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
			
			local CRITICAL_DAMAGE_RATE = sq_GetLevelData(obj, SKILL_MIKOMASTERY, 0, skill_level)/10;
			local CRITICAL_HIT_RATE = sq_GetLevelData(obj, SKILL_MIKOMASTERY, 1, skill_level)/10;
			local STUCK = sq_GetLevelData(obj, SKILL_MIKOMASTERY, 2, skill_level)/10;
			local CAST_SPEED = sq_GetLevelData(obj, SKILL_MIKOMASTERY, 3, skill_level);
			local change_appendage = appendage.sq_getChangeStatus("MikoMastery");
			if(!change_appendage)
			{
				change_appendage = appendage.sq_AddChangeStatus("MikoMastery",obj, obj, 0, 50, false, CRITICAL_DAMAGE_RATE );
				change_appendage = appendage.sq_AddChangeStatus("MikoMastery",obj, obj, 0, 51, false, CRITICAL_DAMAGE_RATE );
				change_appendage = appendage.sq_AddChangeStatus("MikoMastery",obj, obj, 0, 15, false, CRITICAL_HIT_RATE );
				change_appendage = appendage.sq_AddChangeStatus("MikoMastery",obj, obj, 0, 16, false, CRITICAL_HIT_RATE );
				change_appendage = appendage.sq_AddChangeStatus("MikoMastery",obj, obj, 0, 33, false, -STUCK.tointeger() );
				change_appendage = appendage.sq_AddChangeStatus("MikoMastery",obj, obj, 0, 12, false, CAST_SPEED );
			}
			else
			{
				change_appendage.clearParameter();
				change_appendage.addParameter(50, false, CRITICAL_DAMAGE_RATE.tofloat());
				change_appendage.addParameter(51, false, CRITICAL_DAMAGE_RATE.tofloat());
				change_appendage.addParameter(15, false, CRITICAL_HIT_RATE.tofloat());
				change_appendage.addParameter(16, false, CRITICAL_HIT_RATE.tofloat());
				change_appendage.addParameter(33, false, -STUCK.tofloat());
				change_appendage.addParameter(12, false, CAST_SPEED.tofloat());
			}
		}
		break;
	case SKILL_BODYPRESSEDSIN:
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_bodypressedsin.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
			local STUCK = sq_GetLevelData(obj, SKILL_BODYPRESSEDSIN, 1, skill_level);
			appendage.getVar("info").clear_vector();
			appendage.getVar("info").push_vector(STUCK);
		}
		break;
	case SKILL_SCYTHEMASTERY:	
        if(skill_level > 0)
        {
            local ATTACK_SPEED = sq_GetLevelData(obj, SKILL_SCYTHEMASTERY, 0, skill_level);
            local MOVE_SPEED = sq_GetLevelData(obj, SKILL_SCYTHEMASTERY, 4, skill_level);
            local STUCK = sq_GetLevelData(obj, SKILL_SCYTHEMASTERY, 1, skill_level)/10;
            local MAG_ATTACK = sq_GetLevelData(obj, SKILL_SCYTHEMASTERY, 2, skill_level)/10;
			
            if(obj.getWeaponSubType() == 3)
            {
                local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atpriest/appendage/ap_scythemastery.nut", true);
                local change_appendage = appendage.sq_getChangeStatus("scythemastery");
                if(!change_appendage)
                {
                    change_appendage = appendage.sq_AddChangeStatus("scythemastery", obj, obj, 0, 10, false, ATTACK_SPEED);
                    change_appendage = appendage.sq_AddChangeStatus("scythemastery", obj, obj, 0, 11, false, MOVE_SPEED);
                    change_appendage = appendage.sq_AddChangeStatus("scythemastery", obj, obj, 0, 33, false, -STUCK);
                    change_appendage = appendage.sq_AddChangeStatus("scythemastery", obj, obj, 0, 7, true, MAG_ATTACK);
                }
                else
                {
                    change_appendage.clearParameter();
                    change_appendage.addParameter(10, false, ATTACK_SPEED.tofloat());
                    change_appendage.addParameter(11, false, MOVE_SPEED.tofloat());
                    change_appendage.addParameter(33, false, -STUCK.tofloat());
                    change_appendage.addParameter(7, true, MAG_ATTACK.tofloat());
                }
            }
            else
            {
                if(skill_level > 0)
                {
                    local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atpriest/appendage/ap_scythemastery.nut", true);
                    if(appendage)
                    {
                        local change_appendage = appendage.sq_getChangeStatus("scythemastery");
                        if(change_appendage)
                            change_appendage.clearParameter();
                    }
                }
            }
        }
		break;
	case SKILL_SINSAYER:	
		if(skill_level > 0)
		{
			local apPath = "character/atpriest/appendage/ap_sinsayer.nut";
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, apPath, true);
		}
		break;
    }

    return true;
}

