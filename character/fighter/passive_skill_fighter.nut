function ProcPassiveSkill_Fighter(obj, skill_index, skill_level)
{
 switch(skill_index)
 {
case 252://��Գ
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, AP_RAPPLING, true);
	}
 break;

case 174://�������
	if(skill_level > 0)
	{
		if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/fighter/appendage/ap_fighter_comminterrupt.nut", true);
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


