

function enable_FanZhongLi(obj)
{
    	local skillLevel = sq_GetSkillLevel(obj, 70);
	if(skillLevel<=0) return;
	    //åýÍýãÀÒ³Ûö£¬ãÀØªÔ³
	if (sq_getJob(obj) == ENUM_CHARACTERJOB_MAGE && sq_getGrowType(obj) == 4)
	{
			//üòö¢Ó×îñÐüÒöøºûÜ
		local index = obj.getCurrentSkillIndex();
		local skill_level = sq_GetSkillLevel(obj, 70);
		if(skill_level >0)
		{
			//ÚãñìÕô÷­â¢
			if (index == 103) 
			{
				if (!CNSquirrelAppendage.sq_IsAppendAppendage ( obj, "character/mage/homunculus/ap_antigravitystarter.nut" )) 
				{
					CNSquirrelAppendage.sq_AppendAppendage ( obj, obj, index, false, "character/mage/homunculus/ap_antigravitystarter.nut", true );
				}
			} 
			else 
			{
				if (CNSquirrelAppendage.sq_IsAppendAppendage ( obj, "character/mage/homunculus/ap_antigravitystarter.nut" )) 
				{
					CNSquirrelAppendage.sq_RemoveAppendage ( obj, "character/mage/homunculus/ap_antigravitystarter.nut" );
				}
			}
		}
	}
}