
function enableAuraEffect_AuraThesevensins_Rage(CQvAQmBbUI, CQDS4aOfV5ln)
{
	local CQ1iEXlBTqJ = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	local CQUmjd4t = CNSquirrelAppendage.sq_IsAppendAppendage(CQDS4aOfV5ln, CQ1iEXlBTqJ);

	local CQHlGbGc93 = CQvAQmBbUI.getParent();
	local CQj8hpy8wUWH = sq_ObjectToSQRCharacter(CQHlGbGc93);

	if(!CQj8hpy8wUWH)
		return;

	local CQEBGKxO1 = CNSquirrelAppendage.sq_AppendAppendage(CQDS4aOfV5ln, CQj8hpy8wUWH, SKILL_THESEVENDEADLYSINS, false, CQ1iEXlBTqJ, true);
	
}

function disableAuraEffect_AuraThesevensins_Rage(CQ4Fn75eYRa, CQQpMYEl)
{
	local CQLQyunZhS = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	CNSquirrelAppendage.sq_RemoveAppendage(CQQpMYEl, CQLQyunZhS);
}

function isInAuraRange_AuraThesevensins_Rage(CQlzdHday9cz, CQI9A5XTX)
{
	if(!sq_IsInBattle())
		return false;
	return true;
}



function sq_AddFunctionName(CQ7Ncza4mPQ)
{
	CQ7Ncza4mPQ.sq_AddFunctionName("onStart", "onStart_appendage_thesevensins_rage")
	CQ7Ncza4mPQ.sq_AddFunctionName("onEnd", "onEnd_appendage_thesevensins_rage")
	CQ7Ncza4mPQ.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_thesevensins_rage")
	CQ7Ncza4mPQ.sq_AddFunctionName("proc", "proc_appendage_thesevensins_rage")
}

function onStart_appendage_thesevensins_rage(CQrGAtmH)
{
	if(!CQrGAtmH) return;
	local CQCExD1mlw = CQrGAtmH.getParent();
	CQCExD1mlw = sq_GetCNRDObjectToSQRCharacter(CQCExD1mlw);
	if(!CQCExD1mlw)
	{
		CQrGAtmH.setValid(false);
		return;
	}
	local CQcwX2ShpI9i = CQrGAtmH.getVar("info").get_vector(6);			
	local CQAxeTrMN = CQrGAtmH.getVar("info").get_vector(7);		
	
	local CQdd6eTieqT = CQrGAtmH.sq_getChangeStatus("thesevensins_rage");
	if(!CQdd6eTieqT)
	{
		CQdd6eTieqT = CQrGAtmH.sq_AddChangeStatus("thesevensins_rage",CQCExD1mlw, CQCExD1mlw, 0, 3, true, -CQcwX2ShpI9i);
		CQdd6eTieqT = CQrGAtmH.sq_AddChangeStatus("thesevensins_rage",CQCExD1mlw, CQCExD1mlw, 0, 32, true, -CQcwX2ShpI9i);
		CQdd6eTieqT = CQrGAtmH.sq_AddChangeStatus("thesevensins_rage",CQCExD1mlw, CQCExD1mlw, 0, 51, false, CQAxeTrMN);
	}
	else if(CQdd6eTieqT)
	{
		CQdd6eTieqT.clearParameter();
		CQdd6eTieqT.addParameter(3, true, -CQcwX2ShpI9i.tofloat());
		CQdd6eTieqT.addParameter(32, true, -CQcwX2ShpI9i.tofloat());
		CQdd6eTieqT.addParameter(51, false, CQAxeTrMN.tofloat());
	}
}

function onEnd_appendage_thesevensins_rage(CQy1aA2b)
{
	if(!CQy1aA2b) return;
	local CQN2kMDfR3 = CQy1aA2b.getParent();
	CQN2kMDfR3 = sq_GetCNRDObjectToSQRCharacter(CQN2kMDfR3);
	if(!CQN2kMDfR3)
	{
		CQy1aA2b.setValid(false);
		return;
	}
	
	if(CQN2kMDfR3.isMyControlObject())
	{
		local CQbKJhYSOUVL = CQN2kMDfR3.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQbKJhYSOUVL)
			CQN2kMDfR3.sq_RemoveSkillLoad(SKILL_THESEVENDEADLYSINS);
	}
	
}

function onAttackParent_appendage_thesevensins_rage(CQFIkQ7t4, CQ2WJOKc, CQmvUVpCCb, CQJg1RbOTSRx, CQk3iU9xF)
{
	if(!CQFIkQ7t4 || CQk3iU9xF || !CQmvUVpCCb) return;
	local CQaLRaO68rx = CQFIkQ7t4.getParent();
	CQaLRaO68rx = sq_GetCNRDObjectToSQRCharacter(CQaLRaO68rx);
	if(!CQaLRaO68rx)
	{
		CQFIkQ7t4.setValid(false);
		return;
	}
	
	
	local CQ5ODXQL = CQFIkQ7t4.getVar("info").get_vector(3);		
	local CQwtY9hwM7 = CQFIkQ7t4.getVar("info").get_vector(2);	
	if(sq_getRandom(0, 99) < CQ5ODXQL && CQaLRaO68rx.isMyControlObject())
	{
		local CQZbSbNkcw1D = CQaLRaO68rx.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQZbSbNkcw1D)
		{
			if(!CQZbSbNkcw1D.isCooling())
			{
				local CQzhYpP3s = CQZbSbNkcw1D.getRemainLoadNumber();
				if(CQzhYpP3s < CQwtY9hwM7)
				{
					CQZbSbNkcw1D.increaseLoadCount(1);
					CQZbSbNkcw1D.setStartCool();
				}
			}
		}
	}
	
	
	
}
