
function enableAuraEffect_AuraThesevensins_Envy(CQkpj8Cl, CQwQHve4EjAO)
{
	local CQZzniTJf = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	local CQz9MJ2qrHK = CNSquirrelAppendage.sq_IsAppendAppendage(CQwQHve4EjAO, CQZzniTJf);

	local CQONu5Dj = CQkpj8Cl.getParent();
	local CQ8GfxWHbn = sq_ObjectToSQRCharacter(CQONu5Dj);

	if(!CQ8GfxWHbn)
		return;

	local CQWESyloPFt1 = CNSquirrelAppendage.sq_AppendAppendage(CQwQHve4EjAO, CQ8GfxWHbn, SKILL_THESEVENDEADLYSINS, false, CQZzniTJf, true);
	
}

function disableAuraEffect_AuraThesevensins_Envy(CQVecFKnk, CQYcA3oMuta)
{
	local CQSfclvD = "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensinstar.nut";
	CNSquirrelAppendage.sq_RemoveAppendage(CQYcA3oMuta, CQSfclvD);
}

function isInAuraRange_AuraThesevensins_Envy(CQf1Cr8yq9, CQu2rSLdFrYz)
{
	if(!sq_IsInBattle())
		return false;
	return true;
}



function sq_AddFunctionName(CQMK61EV9)
{
	CQMK61EV9.sq_AddFunctionName("onStart", "onStart_appendage_thesevensins_envy")
	CQMK61EV9.sq_AddFunctionName("onEnd", "onEnd_appendage_thesevensins_envy")
	CQMK61EV9.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_thesevensins_envy")
	CQMK61EV9.sq_AddFunctionName("proc", "proc_appendage_thesevensins_envy")
}

function onStart_appendage_thesevensins_envy(CQnIsjhPa7w)
{
	if(!CQnIsjhPa7w) return;
	
	local CQGWTwNc = CQnIsjhPa7w.getParent();
	CQGWTwNc = sq_GetCNRDObjectToSQRCharacter(CQGWTwNc);
	if(!CQGWTwNc)
	{
		CQnIsjhPa7w.setValid(false);
		return;
	}
	local CQhvKOP7WK = CQnIsjhPa7w.getVar("info").get_vector(0);	
	local CQpgkBwZLjdu = CQnIsjhPa7w.getVar("info").get_vector(6);	
	local CQ33Jgjeh = CQnIsjhPa7w.getVar("info").get_vector(9);	
	
	local CQqLmmMTAHl = CQnIsjhPa7w.sq_getChangeStatus("thesevensins_envy");
	if(!CQqLmmMTAHl)
	{
		CQqLmmMTAHl = CQnIsjhPa7w.sq_AddChangeStatus("thesevensins_envy",CQGWTwNc, CQGWTwNc, 0, 24, false, -CQpgkBwZLjdu);
		CQqLmmMTAHl = CQnIsjhPa7w.sq_AddChangeStatus("thesevensins_envy",CQGWTwNc, CQGWTwNc, 0, 46, false, CQ33Jgjeh);
	}
	else if(CQqLmmMTAHl)
	{
		CQqLmmMTAHl.clearParameter();
		CQqLmmMTAHl.addParameter(24, false, -CQpgkBwZLjdu.tofloat());
		CQqLmmMTAHl.addParameter(46, false, CQ33Jgjeh.tofloat());
	}
}

function onEnd_appendage_thesevensins_envy(CQKO2syL)
{
	if(!CQKO2syL) return;
	local CQ6toCxaUu = CQKO2syL.getParent();
	CQ6toCxaUu = sq_GetCNRDObjectToSQRCharacter(CQ6toCxaUu);
	if(!CQ6toCxaUu)
	{
		CQKO2syL.setValid(false);
		return;
	}
	
	if(CQ6toCxaUu.isMyControlObject())
	{
		local CQenRc6mV = CQ6toCxaUu.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQenRc6mV)
			CQ6toCxaUu.sq_RemoveSkillLoad(SKILL_THESEVENDEADLYSINS);
	}
	
}

function onAttackParent_appendage_thesevensins_envy(CQXjDuJ3lfW, CQz5vGiHpt6S, CQOXD4Yid, CQ8AvzCge9g, CQWuVWsM)
{
	if(!CQXjDuJ3lfW || CQWuVWsM || !CQOXD4Yid) return;
	local CQVUWDmDvZ = CQXjDuJ3lfW.getParent();
	CQVUWDmDvZ = sq_GetCNRDObjectToSQRCharacter(CQVUWDmDvZ);
	if(!CQVUWDmDvZ)
	{
		CQXjDuJ3lfW.setValid(false);
		return;
	}
	
	
	local CQYm82RvO6Z4 = CQXjDuJ3lfW.getVar("info").get_vector(3);		
	local CQSTOkVdj = CQXjDuJ3lfW.getVar("info").get_vector(2);	
	if(sq_getRandom(0, 99) < CQYm82RvO6Z4 && CQVUWDmDvZ.isMyControlObject())
	{
		local CQf7leIVuK1 = CQVUWDmDvZ.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQf7leIVuK1)
		{
			if(!CQf7leIVuK1.isCooling())
			{
				local CQuVLAlW = CQf7leIVuK1.getRemainLoadNumber();
				if(CQuVLAlW < CQSTOkVdj)
				{
					CQf7leIVuK1.increaseLoadCount(1);
					CQf7leIVuK1.setStartCool();
				}
			}
		}
	}
	
	
	
}
