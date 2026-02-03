function ProcPassiveSkill_ATGunner(obj, skill_index, skill_level)
{
 switch(skill_index)
 {
 case SKILL_NITROMOTOR://Ò³÷¥å·ì£ÊÆù¬ÔÑ
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atgunner/nitromotor/ap_nitromotor.nut", true);
	}
break;

 case 85://â¢ÒÀïñ÷×
	if(skill_level > 0)
	{
	
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atgunner/atbowgunmastery/ap_atbowgunmastery.nut", true);
	}
break;

case 174://ô÷âúæ½ËÇ
	if(skill_level > 0)
	{
	if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/atgunner/appendage/ap_atgunner_comminterrupt.nut", true);
	}
 break;

case 254://ãêîéü°á¥
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/gunner/latentability/ap_latentability.nut", true);
	}
 break;
 
 }
 return true;
};
