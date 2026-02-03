
function sq_AddFunctionName(CQMHZacpIb7k)
{
	CQMHZacpIb7k.sq_AddFunctionName("proc", "proc_appendage_DrawSword")
	CQMHZacpIb7k.sq_AddFunctionName("onStart", "onStart_appendage_DrawSword")
	CQMHZacpIb7k.sq_AddFunctionName("onEnd", "onEnd_appendage_DrawSword")
	CQMHZacpIb7k.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DrawSword")
	CQMHZacpIb7k.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_Drawsword")
}


function Attack_BlademasteryDrawsword(CQnawX6j3Da7ho, CQGr49J2ydn, CQhYEbUFZWB14, CQpv4pfnjA)
{
	if(!CQnawX6j3Da7ho || CQpv4pfnjA || !CQnawX6j3Da7ho.isMyControlObject()) return;
	
	local CQ3gEKCRS86O = sq_GetSkillLevel(CQnawX6j3Da7ho, SKILL_BLADEMASTERY);
	if(CQ3gEKCRS86O > 0 && CQnawX6j3Da7ho.getWeaponSubType() == 1)
	{
		local CQq3j7sB7eEuMi = sq_GetSkillLevel(CQnawX6j3Da7ho, SKILL_DRAWSWORD);
		local CQKLGYqypLg = sq_GetIntData(CQnawX6j3Da7ho, SKILL_BLADEMASTERY, 3);
		local CQTOnugYN6Dl1 = sq_GetLevelData(CQnawX6j3Da7ho, SKILL_DRAWSWORD, 0, CQq3j7sB7eEuMi) + sq_GetLevelData(CQnawX6j3Da7ho, SKILL_BLADEMASTERY, 6, CQ3gEKCRS86O);
		
		local CQstMHD9xQ = 1;
		local CQ6bu4WPJJZ1 = 0;
		if(CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").size_vector() > 0)
			CQ6bu4WPJJZ1 = CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").get_vector(0);
		else
			CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").push_vector(0);
		
		
		local CQehdzlrRhqKBb = CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").get_ct_vector(0);
		if(!CQehdzlrRhqKBb)
		{
			CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").clear_ct_vector();
			CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").push_ct_vector();
			CQehdzlrRhqKBb = CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").get_ct_vector(0);
			CQehdzlrRhqKBb.Reset();
			CQehdzlrRhqKBb.Start(10000,0);
		}
		else
			CQstMHD9xQ = CQehdzlrRhqKBb.Get();
		
		if((CQstMHD9xQ - CQ6bu4WPJJZ1) > 1000)
			CQnawX6j3Da7ho.getVar("BlademasteryDrawswordCount").setInt(0, 0);
		
		local CQX4yt38Wm1 = CQnawX6j3Da7ho.getVar("BlademasteryDrawswordCount").getInt(0);
		if(CQX4yt38Wm1 == CQKLGYqypLg)
		{
			CQnawX6j3Da7ho.getVar("BlademasteryDrawswordCount").setInt(0, 0);
			local CQxZdDFZ4GuuF = CQnawX6j3Da7ho.sq_GetSkillLoad(SKILL_DRAWSWORD);
			if(CQxZdDFZ4GuuF)
			{
				local CQPPA2tsnR = CQxZdDFZ4GuuF.getRemainLoadNumber();
				if(CQPPA2tsnR < CQTOnugYN6Dl1)
				{
					CQxZdDFZ4GuuF.increaseLoadCount(1);
					if(CQxZdDFZ4GuuF.getRemainLoadNumber() < CQTOnugYN6Dl1)
						CQxZdDFZ4GuuF.setStartCool();
				}
			}
		}
		else
			CQnawX6j3Da7ho.getVar("BlademasteryDrawswordCount").setInt(0, CQX4yt38Wm1 + 1);
		
		CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").clear_vector();
		CQnawX6j3Da7ho.getVar("BlademasteryDrawswordTime").push_vector(CQstMHD9xQ);
	}
}

function onAttackParent_appendage_Drawsword(CQAL7OkC6lT, CQBDEzfkVR5AV1, CQjPgrrEbjZ9j, CQep4UXpjJEuC, CQL1F7RmOP)
{
	if(!CQAL7OkC6lT) return;
	local CQlJbcV2jChH = CQAL7OkC6lT.getParent();
	local CQlJbcV2jChH = sq_GetCNRDObjectToSQRCharacter(CQlJbcV2jChH);
	if(!CQlJbcV2jChH) return;
	Attack_BlademasteryDrawsword(CQlJbcV2jChH, CQjPgrrEbjZ9j, CQep4UXpjJEuC, CQL1F7RmOP);
}

function onVaildTimeEnd_appendage_DrawSword(CQ7ItHqiXIY)
{
	if(!CQ7ItHqiXIY) return;

	local CQrW94gRm5Xn4 = CQ7ItHqiXIY.getParent();
	local CQCvtzBNDT = CQ7ItHqiXIY.getSource();

	if(!CQCvtzBNDT || !CQrW94gRm5Xn4) {
		CQ7ItHqiXIY.setValid(false);
		return;
	}

}

function onStart_appendage_DrawSword(CQcg9tWSzE28)
{
	if(!CQcg9tWSzE28)	return;
	local CQA3ODlYE3uNMl = CQcg9tWSzE28.getParent();
	CQA3ODlYE3uNMl = sq_GetCNRDObjectToSQRCharacter(CQA3ODlYE3uNMl);
	if(!CQA3ODlYE3uNMl || !CQA3ODlYE3uNMl.isMyControlObject()) 
	{
		CQcg9tWSzE28.setValid(false);
		return;
	}
	
	local CQdLz249Mjd = 0;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQA3ODlYE3uNMl, "character/atswordman/1_swordmaster/timeslash/ap_timeslash.nut"))
		CQdLz249Mjd = CNSquirrelAppendage.sq_GetAppendage(CQA3ODlYE3uNMl, "character/atswordman/1_swordmaster/timeslash/ap_timeslash.nut").getVar("info").get_vector(0);
	
	local CQyOZkGAroOI1 = sq_GetLevelData(CQA3ODlYE3uNMl, SKILL_DRAWSWORD, 0, sq_GetSkillLevel(CQA3ODlYE3uNMl, SKILL_DRAWSWORD) + CQdLz249Mjd);
	local CQNtweyWKM = 0;
	if(sq_GetSkillLevel(CQA3ODlYE3uNMl, SKILL_BLADEMASTERY) > 0)
		CQNtweyWKM = sq_GetLevelData(CQA3ODlYE3uNMl, SKILL_BLADEMASTERY, 6, sq_GetSkillLevel(CQA3ODlYE3uNMl, SKILL_BLADEMASTERY));
	
	CQyOZkGAroOI1 += CQNtweyWKM;
	local CQbb5AxzgbHU = sq_GetLevelData(CQA3ODlYE3uNMl, SKILL_DRAWSWORD, 1, sq_GetSkillLevel(CQA3ODlYE3uNMl, SKILL_DRAWSWORD) + CQdLz249Mjd);
	local CQFjENZXPunTVk = sq_GetIntData(CQA3ODlYE3uNMl, SKILL_BLADEMASTERY, 2);
	CQbb5AxzgbHU -= CQFjENZXPunTVk;
	
	local CQg54hEI5BB = CQA3ODlYE3uNMl.sq_GetSkillLoad(SKILL_DRAWSWORD);
	if(!CQg54hEI5BB)
		CQA3ODlYE3uNMl.sq_AddSkillLoad(SKILL_DRAWSWORD, 50, CQyOZkGAroOI1, CQbb5AxzgbHU);
	
	CQcg9tWSzE28.getVar("skillLoadInfo").clear_vector();
	CQcg9tWSzE28.getVar("skillLoadInfo").push_vector(CQyOZkGAroOI1);
	CQcg9tWSzE28.getVar("skillLoadInfo").push_vector(CQbb5AxzgbHU);
	
	return;
}

function proc_appendage_DrawSword(CQoXEQnQncrMD)
{
	if(!CQoXEQnQncrMD)	return;
	local CQ2AjId5CP = CQoXEQnQncrMD.getParent();
	local CQmuGVXKTCEL = CQoXEQnQncrMD.getSource();
	local CQJUnRapFzgAP3 = sq_GetCNRDObjectToSQRCharacter(CQ2AjId5CP);
	if(!CQmuGVXKTCEL || !CQJUnRapFzgAP3 || !CQJUnRapFzgAP3.isMyControlObject()) 
	{
		CQoXEQnQncrMD.setValid(false);
		return;
	}
	
	local CQkkMUkj9sS = CQoXEQnQncrMD.getVar("skillLoadInfo").get_vector(0);
	local CQw6ua12w5xqA = CQoXEQnQncrMD.getVar("skillLoadInfo").get_vector(1);
	
	local CQZCfZSG1TLz = CQJUnRapFzgAP3.sq_GetSkillLoad(SKILL_DRAWSWORD);
	if(!CQZCfZSG1TLz)
	{
		CQJUnRapFzgAP3.sq_AddSkillLoad(SKILL_DRAWSWORD, 50, 0, CQw6ua12w5xqA);
		CQZCfZSG1TLz = CQJUnRapFzgAP3.sq_GetSkillLoad(SKILL_DRAWSWORD);
	}
	else
	{
		if(!CQZCfZSG1TLz.isCooling())
		{
			if(CQZCfZSG1TLz.getRemainLoadNumber() < CQkkMUkj9sS)
			{
				CQZCfZSG1TLz.increaseLoadCount(1);
				if(CQZCfZSG1TLz.getRemainLoadNumber() < CQkkMUkj9sS)
					CQZCfZSG1TLz.setStartCool();
			}
		}
	}
	
	return;
}

function onEnd_appendage_DrawSword(CQzVy9rnYEqfSe)
{
	if(!CQzVy9rnYEqfSe)	return;
	
	local CQODdbTRI21 = CQzVy9rnYEqfSe.getParent();
	CQODdbTRI21 = sq_GetCNRDObjectToSQRCharacter(CQODdbTRI21);
	if(!CQODdbTRI21 || !CQODdbTRI21.isMyControlObject()) return;
	
	local CQ8oAo2FhUyLi = CQODdbTRI21.sq_GetSkillLoad(SKILL_DRAWSWORD);
	if(CQ8oAo2FhUyLi)
		CQODdbTRI21.sq_RemoveSkillLoad(SKILL_DRAWSWORD);
	
	return;
}
