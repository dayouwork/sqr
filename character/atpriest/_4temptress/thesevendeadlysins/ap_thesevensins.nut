function sq_AddFunctionName(CQbBXANQraZ)
{
	CQbBXANQraZ.sq_AddFunctionName("onStart", "onStart_appendage_thesevensins")
	CQbBXANQraZ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_thesevensins")
	CQbBXANQraZ.sq_AddFunctionName("onEnd", "onEnd_appendage_thesevensins")
	CQbBXANQraZ.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_thesevensins")
	CQbBXANQraZ.sq_AddFunctionName("proc", "proc_appendage_thesevensins")
}


function onStart_appendage_thesevensins(CQiKq9XFy)
{
	if(!CQiKq9XFy) return;
	local CQLG1WjR = CQiKq9XFy.getParent();
	CQLG1WjR = sq_GetCNRDObjectToSQRCharacter(CQLG1WjR);
	if(!CQLG1WjR)
	{
		CQiKq9XFy.setValid(false);
		return;
	}
}

function proc_appendage_thesevensins(CQdOKqpRs)
{
	if(!CQdOKqpRs) return;
	if(!CQdOKqpRs.getParent())
	{
		CQdOKqpRs.setValid(false);
		return;
	}
	
}

function onEnd_appendage_thesevensins(CQI6i8XN)
{
	if(!CQI6i8XN) return;
	local CQ7CRvaSaz = CQI6i8XN.getParent();
	CQ7CRvaSaz = sq_GetCNRDObjectToSQRCharacter(CQ7CRvaSaz);
	if(!CQ7CRvaSaz)
	{
		CQI6i8XN.setValid(false);
		return;
	}
	
	if(CQ7CRvaSaz.isMyControlObject())
	{
		local CQrVDoUY1sjA = CQ7CRvaSaz.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
		if(CQrVDoUY1sjA)
			CQ7CRvaSaz.sq_RemoveSkillLoad(SKILL_THESEVENDEADLYSINS);
	}
	
}

function onVaildTimeEnd_appendage_thesevensins(CQCDYJf9W)
{
	if(!CQCDYJf9W) return;
	if(!CQCDYJf9W.getParent())
	{
		CQCDYJf9W.setValid(false);
		return;
	}
}

function onAttackParent_appendage_thesevensins(CQcoS6CCLTY, CQyqYcIrhE, CQNlVyTzA2wf, CQb8WG2X5, CQFB73DsUoi)
{
	if(!CQcoS6CCLTY || CQFB73DsUoi || !CQNlVyTzA2wf) return;
	local CQgFIlWQ = CQcoS6CCLTY.getParent();
	CQgFIlWQ = sq_GetCNRDObjectToSQRCharacter(CQgFIlWQ);
	if(!CQgFIlWQ)
	{
		CQcoS6CCLTY.setValid(false);
		return;
	}

	local CQoplWl5lR = sq_GetSkillLevel(CQgFIlWQ, SKILL_THESEVENDEADLYSINS);
	local CQ2QLS3JGylQ = sq_GetLevelData(CQgFIlWQ, SKILL_THESEVENDEADLYSINS, 0, CQoplWl5lR);
	local CQmzT1opd = sq_GetLevelData(CQgFIlWQ, SKILL_THESEVENDEADLYSINS, 1, CQoplWl5lR)/10;
	local CQJdKkvjecn = CQgFIlWQ.sq_GetSkillLoad(SKILL_THESEVENDEADLYSINS);
	if(sq_getRandom(0, 99) < CQmzT1opd && CQgFIlWQ.isMyControlObject())
	{
		if(CQJdKkvjecn)
		{
			if(!CQJdKkvjecn.isCooling())
			{
				local CQkMqw82 = CQJdKkvjecn.getRemainLoadNumber();
				if(CQkMqw82 < CQ2QLS3JGylQ)
				{
					CQJdKkvjecn.increaseLoadCount(1);
					CQJdKkvjecn.setStartCool();
				}
			}
		}
		else
		{
			local CQaH3PZFvX = CQgFIlWQ.sq_GetIntData(SKILL_THESEVENDEADLYSINS, 0);
			CQgFIlWQ.sq_AddSkillLoad(SKILL_THESEVENDEADLYSINS, 109, 1, CQaH3PZFvX);
		}
	}
	
	CQyqYcIrhE = sq_GetCNRDObjectToCollisionObject(CQyqYcIrhE);
	if(!CQyqYcIrhE) return;
	local CQ5apBEnOz6V = CQyqYcIrhE.getCollisionObjectIndex();
	print(CQyqYcIrhE.getVar("skill").get_vector(0))
	if(CQ5apBEnOz6V == 24382 && CQyqYcIrhE.getVar("skill").get_vector(0) == SKILL_HEAVYSIN)	
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQgFIlWQ, "character/atpriest/_4temptress/thesevendeadlysins/ap_thesevensins_lust.nut"))
		{
			local CQweggnRj = sq_GetLevelData(CQgFIlWQ, SKILL_THESEVENDEADLYSINS, 10, CQoplWl5lR)/10;
			local CQZcFqNByLg = CQgFIlWQ.getHpMax()*CQweggnRj/100.0;
			local CQzfbsPy = CQcoS6CCLTY.sq_GetCNChangeHp("ThesevensinsHP");
			if (!CQzfbsPy)
				CQzfbsPy = CQcoS6CCLTY.sq_AddCNChangeHp("ThesevensinsHP", CQgFIlWQ, CQgFIlWQ, 0, CQZcFqNByLg.tofloat(), 600);
		}

		if(!sq_IsHoldable(CQgFIlWQ,CQNlVyTzA2wf) || sq_IsFixture(CQNlVyTzA2wf))
			return;
		local CQORFCwYmE = sq_GetLevelData(CQgFIlWQ, SKILL_THESEVENDEADLYSINS, 15, CQoplWl5lR);
		local CQ82bfjVD2Zh = sq_GetLevelData(CQgFIlWQ, SKILL_THESEVENDEADLYSINS, 18, CQoplWl5lR);
		local CQWKBnMPz = 0;
		if(CQJdKkvjecn && CQgFIlWQ.isMyControlObject())
			CQWKBnMPz = CQJdKkvjecn.getRemainLoadNumber();
		CQORFCwYmE = CQ82bfjVD2Zh*CQWKBnMPz + CQORFCwYmE;
		local CQVItEArEo2 = "character/atpriest/heavysin/ap_heavysin.nut";
		local CQfW9Zx8 = CNSquirrelAppendage.sq_AppendAppendage(CQNlVyTzA2wf, CQgFIlWQ, SKILL_HEAVYSIN, false, CQVItEArEo2, false);
		CQfW9Zx8.sq_SetValidTime(CQORFCwYmE);
		CNSquirrelAppendage.sq_Append(CQfW9Zx8, CQNlVyTzA2wf, CQgFIlWQ, true);
		sq_HoldAndDelayDie(CQNlVyTzA2wf, CQgFIlWQ, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQfW9Zx8);
	}

}





