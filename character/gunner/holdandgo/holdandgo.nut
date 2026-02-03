function checkExecutableSkill_holdandgo(obj)
{
	if(!obj) return false;
	local isUse = obj.sq_IsUseSkill(HOLDANDGO);
	if(isUse)
	{
		local skill = sq_GetSkill(obj, HOLDANDGO);
		if(skill.isSealActiveFunction() == false)
		{
			skill.setSealActiveFunction(true);
			return true;
		}else
		if(skill.isSealActiveFunction() == true)
		{
			skill.setSealActiveFunction(false);
			return true;
		}
	}
	return false;
}

function checkCommandEnable_holdandgo(obj)
{
	if(!obj) return false;
	return true;
}