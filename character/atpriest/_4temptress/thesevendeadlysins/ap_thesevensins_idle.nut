
function enableAuraEffect_AuraThesevensins_Idle(CQ6wFZZ3P9p, CQexb9aG5r)
{
	local CQXdNvUUUZAj = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	local CQxMyoMgC = CNSquirrelAppendage.sq_IsAppendAppendage(CQexb9aG5r, CQXdNvUUUZAj);

	local CQPHdKANTwL = CQ6wFZZ3P9p.getParent();
	local CQ9aP6eu = sq_ObjectToSQRCharacter(CQPHdKANTwL);

	if(!CQ9aP6eu)
		return;

	local CQtsxckv9j = CNSquirrelAppendage.sq_AppendAppendage(CQexb9aG5r, CQ9aP6eu, SKILL_THESEVENDEADLYSINS, false, CQXdNvUUUZAj, true);
	
}


function disableAuraEffect_AuraThesevensins_Idle(CQBrPu19wmtW, CQvYxGSA1)
{
	local CQDRZ4cWYgs = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	CNSquirrelAppendage.sq_RemoveAppendage(CQvYxGSA1, CQDRZ4cWYgs);
}

function isInAuraRange_AuraThesevensins_Idle(CQR3wz69, CQiL5WKXhD)
{
	if(!sq_IsInBattle())
		return false;
	return true;
}



function sq_AddFunctionName(CQ1OaDoIyfY1)
{
	CQ1OaDoIyfY1.sq_AddFunctionName("onStart", "onStart_appendage_thesevensins_idle")
	CQ1OaDoIyfY1.sq_AddFunctionName("onEnd", "onEnd_appendage_thesevensins_idle")
	CQ1OaDoIyfY1.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_thesevensins_idle")
	CQ1OaDoIyfY1.sq_AddFunctionName("proc", "proc_appendage_thesevensins_idle")
}

function onStart_appendage_thesevensins_idle(CQUtk1vz6)
{
	if(!CQUtk1vz6) return;
	local CQHbHk85mCw = CQUtk1vz6.getParent();
	CQHbHk85mCw = sq_GetCNRDObjectToSQRCharacter(CQHbHk85mCw);
	if(!CQHbHk85mCw)
	{
		CQUtk1vz6.setValid(false);
		return;
	}
	local CQjhjeIK = CQUtk1vz6.getVar("info").get_vector(6);	
	
	local CQE4HPqQlr = CQUtk1vz6.sq_getChangeStatus("thesevensins_idle");
	if(!CQE4HPqQlr)
	{
		CQE4HPqQlr = CQUtk1vz6.sq_AddChangeStatus("thesevensins_idle",CQHbHk85mCw, CQHbHk85mCw, 0, 10, false, -CQjhjeIK);
		CQE4HPqQlr = CQUtk1vz6.sq_AddChangeStatus("thesevensins_idle",CQHbHk85mCw, CQHbHk85mCw, 0, 11, false, -CQjhjeIK);
	}
	else if(CQE4HPqQlr)
	{
		CQE4HPqQlr.clearParameter();
		CQE4HPqQlr.addParameter(10, false, -CQjhjeIK.tofloat());
		CQE4HPqQlr.addParameter(11, false, -CQjhjeIK.tofloat());
	}
}

function onEnd_appendage_thesevensins_idle(CQ4ZUNgjpZcl)
{
	if(!CQ4ZUNgjpZcl) return;
	local CQQP1hB2N = CQ4ZUNgjpZcl.getParent();
	CQQP1hB2N = sq_GetCNRDObjectToSQRCharacter(CQQP1hB2N);
	if(!CQQP1hB2N)
	{
		CQ4ZUNgjpZcl.setValid(false);
		return;
	}
	
	if(CQQP1hB2N.isMyControlObject())
	{
		local CQLyuqOpeQQ = CQQP1hB2N.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQLyuqOpeQQ)
			CQQP1hB2N.sq_RemoveSkillLoad(SKILL_THESEVENDEADLYSINS);
	}
	
}

function onAttackParent_appendage_thesevensins_idle(CQ7nfIQUJK, CQrjSV4RRjuP, CQC5YfGFO, CQcXSUyu4GO, CQAVcExf)
{
	if(!CQ7nfIQUJK || CQAVcExf || !CQC5YfGFO) return;
	local CQ9DCZ5BCu = CQ7nfIQUJK.getParent();
	CQ9DCZ5BCu = sq_GetCNRDObjectToSQRCharacter(CQ9DCZ5BCu);
	if(!CQ9DCZ5BCu)
	{
		CQ7nfIQUJK.setValid(false);
		return;
	}
	
	
	local CQtor9HAkBn = CQ7nfIQUJK.getVar("info").get_vector(3);		
	local CQBq7vnc = CQ7nfIQUJK.getVar("info").get_vector(2);	
	if(sq_getRandom(0, 99) < CQtor9HAkBn && CQ9DCZ5BCu.isMyControlObject())
	{
		local CQvlsod88t = CQ9DCZ5BCu.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQvlsod88t)
		{
			if(!CQvlsod88t.isCooling())
			{
				local CQD8TKXXQC5S = CQvlsod88t.getRemainLoadNumber();
				if(CQD8TKXXQC5S < CQBq7vnc)
				{
					CQvlsod88t.increaseLoadCount(1);
					CQvlsod88t.setStartCool();
				}
			}
		}
	}
	
	
	
}
