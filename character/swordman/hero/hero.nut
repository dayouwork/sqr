function checkExecutableSkill_hero(obj)
{
	if(!obj) return false;
	local isUse = obj.sq_IsUseSkill(171);
	if(isUse)
	{
		inituseBuffSkills2(obj);
		return true;
	}
	return false;
}

function checkCommandEnable_hero(obj)
{
	if(!obj) return false;

	return true;
}

function inituseBuffSkills2(obj)
{
	obj.getVar("herokills").setBool(0,true);
	obj.getVar("herokills").clear_vector();
	obj.getVar("herokills").push_vector(0);
	obj.getVar("passBuffSkills").setBool(0,false);
	obj.getVar("realBuffSkills").clear_vector();
	local skillArray = [25, 41, 75, 36, 82, 84, 30, 18];

	for(local i=0;i<skillArray.len();++i)
	{
		local skillIndex = skillArray[i];
		local skillLevel = sq_GetSkillLevel(obj, skillIndex);
		if(skillLevel <= 0) continue;
		local skill = sq_GetSkill(obj, skillIndex);
		local isCool = skill.isInCoolTime();
		if(isCool) continue;
		obj.getVar("realBuffSkills").push_vector(skillIndex);
	}
}


function useBuffSkills2(obj)
{
	local size = obj.getVar("realBuffSkills").size_vector();
	if(!size) return;
	local interval = 200;
	local castT1 = interval/2;
	local castT2 = interval/2;

	if(obj.getVar("herokills").getBool(0))
	{
		if(!IsInterval(obj, interval)) return;
		local index = obj.getVar("herokills").get_vector(0);
		if(index >= size)
		{
			obj.getVar("herokills").setBool(0, false);
			obj.setEnableChangeState(true);
			return;
		}
		local skillIndex = obj.getVar("realBuffSkills").get_vector(index);
		local isUse = obj.sq_IsUseSkill(skillIndex);
		if(!isUse && !obj.getVar("passBuffSkills").getBool(0))
		{
			obj.getVar("herokills").set_vector(0, index+1);
		}
		else
		{
			local aniIndex = 2;
			if(skillIndex == 82)
				aniIndex = 3;
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(skillIndex);
			obj.sq_IntVectPush(castT1);
			obj.sq_IntVectPush(castT2);
			obj.sq_IntVectPush(0);
			obj.sq_IntVectPush(4);
			obj.sq_IntVectPush(4);
			obj.sq_AddSetStatePacket(13, STATE_PRIORITY_USER, true);
			obj.getVar("herokills").set_vector(0, index+1);
			obj.getVar("passBuffSkills").setBool(0,false);
		}
	}
}
