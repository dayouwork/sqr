function useSkill_after_Priest(obj, skillIndex, consumeMp, consumeItem, oldSkillMpRate)
{
	if(!obj) return false;
	local skillLevel = sq_GetSkillLevel(obj, SKILL_CHAKRAOFGOD);
	if(skillLevel > 0)
	{
		//47����:֭��
		//48����:���
		if(skillIndex == 47)
		{
			local lieyanLevel = sq_GetSkillLevel(obj, 47);
			local time = sq_GetLevelData(obj, 47, 0, lieyanLevel);
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 47, false, "character/new_priest/shishenzhili/ap_mailun_lieyan.nut", false);
			appendage.sq_SetValidTime(time);
			CNSquirrelAppendage.sq_Append(appendage, obj, obj);
		}
		else if(skillIndex == 48)
		{
			local shengguangLevel = sq_GetSkillLevel(obj, 48);
			local time = sq_GetLevelData(obj, 48, 0, shengguangLevel);
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 48, false, "character/new_priest/shishenzhili/ap_mailun_shengguang.nut", false);
			appendage.sq_SetValidTime(time);
			CNSquirrelAppendage.sq_Append(appendage, obj, obj);
		}
	}
	return true;
}