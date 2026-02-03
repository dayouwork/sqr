
function enableAuraEffect_AuraThesevensins_Lust(CQSPwZyUrGJt, CQfu59xgK1n)
{
	local CQnUav5Gbb = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	local CQGkkoJuPSWz = CNSquirrelAppendage.sq_IsAppendAppendage(CQfu59xgK1n, CQnUav5Gbb);

	local CQhTJJivk = CQSPwZyUrGJt.getParent();
	local CQp7j6fNiYE = sq_ObjectToSQRCharacter(CQhTJJivk);

	if(!CQp7j6fNiYE)
		return;

	local CQ3VHcCA = CNSquirrelAppendage.sq_AppendAppendage(CQfu59xgK1n, CQp7j6fNiYE, SKILL_THESEVENDEADLYSINS, false, CQnUav5Gbb, true);
	
}

function disableAuraEffect_AuraThesevensins_Lust(CQqDUysWq7, CQKo1Gm9Fxci)
{
	local CQTqi4RX9 = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	CNSquirrelAppendage.sq_RemoveAppendage(CQKo1Gm9Fxci, CQTqi4RX9);
}

function isInAuraRange_AuraThesevensins_Lust(CQslflVIa5q, CQ68SWrz)
{
	if(!sq_IsInBattle())
		return false;
	return true;
}



function sq_AddFunctionName(CQeBYDT6Ya)
{
	CQeBYDT6Ya.sq_AddFunctionName("onStart", "onStart_appendage_thesevensins_lust")
	CQeBYDT6Ya.sq_AddFunctionName("onEnd", "onEnd_appendage_thesevensins_lust")
	CQeBYDT6Ya.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_thesevensins_lust")
	CQeBYDT6Ya.sq_AddFunctionName("proc", "proc_appendage_thesevensins_lust")
}

function onStart_appendage_thesevensins_lust(CQXFS13KL39Z)
{
	if(!CQXFS13KL39Z) return;
	local CQxpYkFQh = CQXFS13KL39Z.getParent();
	CQxpYkFQh = sq_GetCNRDObjectToSQRCharacter(CQxpYkFQh);
	if(!CQxpYkFQh)
	{
		CQXFS13KL39Z.setValid(false);
		return;
	}
	local CQPwCwtkAGT = CQXFS13KL39Z.getVar("info").get_vector(6);	
	
	local CQ9xrPz2 = CQXFS13KL39Z.sq_getChangeStatus("thesevensins_lust");
	if(!CQ9xrPz2)
	{
		CQ9xrPz2 = CQXFS13KL39Z.sq_AddChangeStatus("thesevensins_lust",CQxpYkFQh, CQxpYkFQh, 0, 13, true, -CQPwCwtkAGT);
		CQ9xrPz2 = CQXFS13KL39Z.sq_AddChangeStatus("thesevensins_lust",CQxpYkFQh, CQxpYkFQh, 0, 48, true, -CQPwCwtkAGT);
	}
	else if(CQ9xrPz2)
	{
		CQ9xrPz2.clearParameter();
		CQ9xrPz2.addParameter(13, true, -CQPwCwtkAGT.tofloat());
		CQ9xrPz2.addParameter(48, true, -CQPwCwtkAGT.tofloat());
	}
}

function onEnd_appendage_thesevensins_lust(CQtd7NLpmb)
{
	if(!CQtd7NLpmb) return;
	local CQBMIgpUVSVY = CQtd7NLpmb.getParent();
	CQBMIgpUVSVY = sq_GetCNRDObjectToSQRCharacter(CQBMIgpUVSVY);
	if(!CQBMIgpUVSVY)
	{
		CQtd7NLpmb.setValid(false);
		return;
	}
	
	if(CQBMIgpUVSVY.isMyControlObject())
	{
		local CQvHTqb1l = CQBMIgpUVSVY.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQvHTqb1l)
			CQBMIgpUVSVY.sq_RemoveSkillLoad(SKILL_THESEVENDEADLYSINS);
	}
	
}

function onAttackParent_appendage_thesevensins_lust(CQDaKI9FpY5, CQ1eTCZu, CQUrKfEfe7RD, CQHYqUjB2, CQjR2EMAvIx)
{
	if(!CQDaKI9FpY5 || CQjR2EMAvIx || !CQUrKfEfe7RD) return;
	local CQE2oZAY = CQDaKI9FpY5.getParent();
	CQE2oZAY = sq_GetCNRDObjectToSQRCharacter(CQE2oZAY);
	if(!CQE2oZAY)
	{
		CQDaKI9FpY5.setValid(false);
		return;
	}
	
	
	local CQ4Kg8e8jq = CQDaKI9FpY5.getVar("info").get_vector(3);		
	local CQQIFvkXuaM5 = CQDaKI9FpY5.getVar("info").get_vector(2);	
	if(sq_getRandom(0, 99) < CQ4Kg8e8jq && CQE2oZAY.isMyControlObject())
	{
		local CQLWbo1rC = CQE2oZAY.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQLWbo1rC)
		{
			if(!CQLWbo1rC.isCooling())
			{
				local CQlbDJulqU8 = CQLWbo1rC.getRemainLoadNumber();
				if(CQlbDJulqU8 < CQQIFvkXuaM5)
				{
					CQLWbo1rC.increaseLoadCount(1);
					CQLWbo1rC.setStartCool();
				}
			}
		}
	}
	
	
	
}
