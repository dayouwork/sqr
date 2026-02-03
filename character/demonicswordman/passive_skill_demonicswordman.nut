function ProcPassiveSkill_DemonicSwordman(obj, skill_index, skill_level)
{
 switch(skill_index)
 {
case 174://�������
	if(skill_level > 0)
	{
	if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/demonicswordman/appendage/ap_demonicswordman_comminterrupt.nut", true);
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