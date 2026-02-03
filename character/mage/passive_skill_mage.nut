
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????¬à?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?¬Ö{???????A???|?i?H???{?C

function ProcPassiveSkill_Mage111(sMZrHMLdf4EOYt, bzFAnM_wbn2ZihpPA9N5, pZUVAjneYuKZGwe4XW)
{
 if(!sMZrHMLdf4EOYt) return;
 if(pZUVAjneYuKZGwe4XW <= 0) return;
 switch(bzFAnM_wbn2ZihpPA9N5)
 {
 case 248: //üÜ×£Õ¯Ùñ
 local dFsYD5WB4dZmO9 = CNSquirrelAppendage.sq_AppendAppendage(sMZrHMLdf4EOYt, sMZrHMLdf4EOYt, bzFAnM_wbn2ZihpPA9N5, false, "character/mage/dragondance/ap_dragondance_proc_skill.nut", true);
 break;
 }
} 



function ProcPassiveSkill_Mage(obj, skill_index, skill_level)
{
	ProcPassiveSkill_Mage111(obj, skill_index, skill_level) //üÜ×£Õ¯Ùñ
 switch(skill_index)
 {
case 128://îúÖÄíÖÒö
	if(skill_level > 0)
	{
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/mage/zhanlingqianneng/ap_zhanlingqianneng.nut", true);
	}
 break;

case 174://ô÷âúæ½ËÇ
	if(skill_level > 0)
	{
			if(!obj || sq_isPVPMode()) return;
		local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, skill_index, false, "character/mage/appendage/ap_mage_comminterrupt.nut", true);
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
} ;

