function checkExecutableSkill_ateam(obj)
{
	if(!obj || obj.getVar("HS_1_bool").getBool(0) == true && obj.getVar("HS_1_bool").getBool(1) == true) return false;
	local useskill = obj.sq_IsUseSkill(123);
	if (useskill)
	{
		local level = sq_GetSkillLevel(obj, 123);
		local lv = sq_GetLevelData(obj, 123, 0, sq_GetSkillLevel(obj, 123));
		if (level > 0)
		{
			obj.getVar("HS1summotype").set_vector(1, 2);
			SetOldSkill_HS_1(obj, 60002, lv, 5, 130, -1, 0);
			SetOldSkill_HS_1(obj, 60002, lv, 5, 230, -1, 0);
		}
		return true;
	}
	return false;
}

function checkCommandEnable_ateam(obj)
{
	if (!obj || obj.getVar("HS_1_bool").getBool(0) == true && obj.getVar("HS_1_bool").getBool(1) == true)
	{
		return false;
	}
	return true;
}

function checkExecutableSkill_RobotTempester(obj)
{
	if (!obj)
	{
		return false;
	}
	local useskill = obj.sq_IsUseSkill(63);
	if (useskill)
	{
		local level = sq_GetSkillLevel(obj, 119);
		local lv = sq_GetLevelData(obj, 63, 0, sq_GetSkillLevel(obj, 63));
		if (level > 0)
		{
			SetOldSkill_HS_1(obj, 60018, lv, 0, 130, -1, 0);
		}
		return true;
	}
	return false;
}

function checkExecutableSkill_RobotExsEx(obj)
{
	if (!obj)
	{
		return false;
	}
	local useskill = obj.sq_IsUseSkill(106);
	if (useskill)
	{
		local level = sq_GetSkillLevel(obj, 119);
		local lv = sq_GetLevelData(obj, 106, 0, sq_GetSkillLevel(obj, 106));
		if (level > 0)
		{
			SetOldSkill_HS_1(obj, 60062, lv, 0, 130, -1, 0);
		}
		return true;
	}
	return false;
}

function checkExecutableSkill_RobotExs(obj)
{
	if (!obj)
	{
		return false;
	}
	local useskill = obj.sq_IsUseSkill(29);
	if (useskill)
	{
		local level = sq_GetSkillLevel(obj, 119);
		local lv = sq_GetLevelData(obj, 29, 0, sq_GetSkillLevel(obj, 29));
		if (level > 0)
		{
			SetOldSkill_HS_1(obj, 60004, lv, 0, 130, -1, 0);
		}
		return true;
	}
	return false;
}

function checkExecutableSkill_RobotRX78(obj)
{
	if (!obj) return false;
	local UseSkill = obj.sq_IsUseSkill(27);
	if (UseSkill)
	{
		local HS1 = sq_GetSkillLevel(obj, 119);
		local lv = sq_GetLevelData(obj, 27, 0, sq_GetSkillLevel(obj, 27));
		local crisisPer = sq_GetLevelData(obj,42,1, sq_GetSkillLevel(obj, 42))/50;
		crisisPer = crisisPer.tointeger();
		local random = sq_getRandom(0, 20);
		if (HS1 > 0)
		{
			if(crisisPer>=random)
			{
				SetOldSkill_HS_1(obj, 60002, lv, 1, 110, -20, 0);
				SetOldSkill_HS_1(obj, 60002, lv, 1, 210, -20, 0);
			}
			else
			{
				SetOldSkill_HS_1(obj, 60002, lv, 0, 120, -1, 0);
				SetOldSkill_HS_1(obj, 60002, lv, 0, 220, -1, 0);
			}
		}
		return true;
	}
	return false;
}


function checkExecutableSkill_RobotEz8(obj)
{
	if (!obj)
	{
		return false;
	}
	local UseSkill = obj.sq_IsUseSkill(28);
	if (UseSkill)
	{
		local level = sq_GetSkillLevel(obj, 119);
		local lv = sq_GetLevelData(obj, 28, 0, sq_GetSkillLevel(obj, 28));
		if (level > 0)
		{
			SetOldSkill_HS_1(obj, 60003, lv, 0, 130, -1, 0);
		}
		return true;
	}
	return false;
}

function checkExecutableSkill_RobotEz8Ex(obj)
{
	if (!obj)
	{
		return false;
	}
	local UseSkill = obj.sq_IsUseSkill(105);
	if (UseSkill)
	{
		local level = sq_GetSkillLevel(obj, 119);
		local lv = sq_GetLevelData(obj, 105, 0, sq_GetSkillLevel(obj, 105));
		if (level > 0)
		{
			SetOldSkill_HS_1(obj, 60060, lv, 0, 130, -1, 0);
		}
		return true;
	}
	return false;
}