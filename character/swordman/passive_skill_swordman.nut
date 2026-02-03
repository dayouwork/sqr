
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C

function ProcPassiveSkill_Swordman111(L06dWGKb5aI3r7H7QSrA5ibM, qRL2OhIGB0ACo7fcn9, owopnnnCcIX)
{
 
 switch(qRL2OhIGB0ACo7fcn9)
 {
 case 248: //п������
 if(owopnnnCcIX > 0)
 {
 local m7HQwMxfC_uu65riRJ = CNSquirrelAppendage.sq_AppendAppendage(L06dWGKb5aI3r7H7QSrA5ibM, L06dWGKb5aI3r7H7QSrA5ibM, qRL2OhIGB0ACo7fcn9, false, "character/swordman/appendage/ap_stateoflimit.nut", true);
 if(m7HQwMxfC_uu65riRJ)
 {
 }
 }
 break;
 }
 return true;
} 


function ProcPassiveSkill_Swordman(obj, skill_index, skill_level)
{
	ProcPassiveSkill_Swordman111(obj, skill_index, skill_level) //п������
switch(skill_index)
{

	case SKILL_FORCETHUNDERER://��������
			if(skill_level > 0)
			{
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/swordman/appendage/ap_forcethunderer.nut", true);
				if(appendage)
				{
					local skill_level = sq_GetSkillLevel(obj, SKILL_FORCETHUNDERER);
					local ELEMENT_ATTACK_LIGHT = sq_GetLevelData(obj, SKILL_FORCETHUNDERER, 5, skill_level);

					ELEMENT_ATTACK_LIGHT = ELEMENT_ATTACK_LIGHT;

					local change_appendage = appendage.sq_getChangeStatus("forcethunderer");
					if(!change_appendage)
					{
						change_appendage = appendage.sq_AddChangeStatus("forcethunderer",obj, obj, 0, CHANGE_STATUS_TYPE_ELEMENT_ATTACK_LIGHT, false, ELEMENT_ATTACK_LIGHT);
					}
					if(change_appendage)
					{
						change_appendage.clearParameter();
						change_appendage.addParameter(CHANGE_STATUS_TYPE_ELEMENT_ATTACK_LIGHT, false, ELEMENT_ATTACK_LIGHT.tofloat());
					}
				}
			}
		break;


	case 174://�������
	if(skill_level > 0)
	{
			if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/swordman/appendage/ap_swordman_comminterrupt.nut", true);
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

