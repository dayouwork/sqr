
function sq_AddFunctionName(CQRuVtSq7)
{
	CQRuVtSq7.sq_AddFunctionName("proc", "proc_appendage_ImpactSmash")
	CQRuVtSq7.sq_AddFunctionName("onStart", "onStart_appendage_ImpactSmash")
	CQRuVtSq7.sq_AddFunctionName("onEnd", "onEnd_appendage_ImpactSmash")
	CQRuVtSq7.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ImpactSmash")
	CQRuVtSq7.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_ImpactSmash")
}

function onAttackParent_appendage_ImpactSmash(CQiUWFW4qtL, CQ1k727J, CQj6rTKpx9, CQEC7roha, CQ4SIAv1RZ8)
{
	if(!CQiUWFW4qtL)	return;
	local CQQiTf8o = CQiUWFW4qtL.getParent();
	CQQiTf8o = sq_GetCNRDObjectToSQRCharacter(CQQiTf8o);
	if(!CQQiTf8o)
	{
		CQiUWFW4qtL.setValid(false);
		return;
	}
	
	if(CQ1k727J.isObjectType(273))
	{
		if(IMPACTSMASH_SKILL_LTABLE.rawin(CQQiTf8o.getState()))
			CQQiTf8o.getVar("ImpactSmashValible").setBool(0, true);
	}
}


function onVaildTimeEnd_appendage_ImpactSmash(CQLmKULbLw)
{
	if(!CQLmKULbLw) return;

	local CQlTqEq = CQLmKULbLw.getParent();
	local CQI73ZgDP = CQLmKULbLw.getSource();

	if(!CQI73ZgDP || !CQlTqEq) {
		CQLmKULbLw.setValid(false);
		return;
	}

}

function onStart_appendage_ImpactSmash(CQ7Vp9Nt5q7)
{
	if(!CQ7Vp9Nt5q7)	return;
	local CQrF2vPc = CQ7Vp9Nt5q7.getParent();
	
	return;
}

function proc_appendage_ImpactSmash(CQCGoowVVg)
{
	if(!CQCGoowVVg)	return;
	local CQcEgJj = CQCGoowVVg.getParent();
	CQcEgJj = sq_GetCNRDObjectToSQRCharacter(CQcEgJj);
	if(!CQcEgJj)
	{
		CQCGoowVVg.setValid(false);
		return;
	}
	
	local CQAwF6GeG = sq_GetSkillLevel(CQcEgJj, SKILL_IMPACTSMASH);	
	local CQdxbcy7dfX = sq_GetIntData(CQcEgJj, SKILL_IMPACTSMASH, 3);		
	CQdxbcy7dfX += sq_GetLevelData(CQcEgJj, SKILL_VETERAN, 11, sq_GetSkillLevel(CQcEgJj, SKILL_VETERAN));	
	CQdxbcy7dfX += sq_GetIntData(CQcEgJj, SKILL_DEMONICLANCEAWAKENING, 3);								
	local CQydByxZ = sq_GetLevelData(CQcEgJj, SKILL_IMPACTSMASH, 5, CQAwF6GeG);	
	
	local CQNMtG5a2A = CQcEgJj.sq_GetSkillLoad(SKILL_IMPACTSMASH);
	if(!CQNMtG5a2A)
	{
		CQcEgJj.sq_AddSkillLoad(SKILL_IMPACTSMASH, 105, CQdxbcy7dfX, CQydByxZ);
		CQNMtG5a2A = CQcEgJj.sq_GetSkillLoad(SKILL_IMPACTSMASH);
	}
	else
	{
		local CQbH94H = CQNMtG5a2A.getRemainLoadNumber();
		if(!CQNMtG5a2A.isCooling())
		{
			if(CQbH94H < CQdxbcy7dfX)
			{
				CQNMtG5a2A.increaseLoadCount(1);
				if(CQNMtG5a2A.getRemainLoadNumber() < CQdxbcy7dfX)
					CQNMtG5a2A.setStartCool();
			}
		}
	}
	
	return;
}

function onEnd_appendage_ImpactSmash(CQFatlu4Z)
{
	if(!CQFatlu4Z)	return;
	
	local CQge9WfEjZO = CQFatlu4Z.getParent();
	CQge9WfEjZO = sq_GetCNRDObjectToSQRCharacter(CQge9WfEjZO);
	if(!CQge9WfEjZO) return;
	
	local CQocOSCm = CQge9WfEjZO.sq_GetSkillLoad(SKILL_IMPACTSMASH);
	if(CQocOSCm)
		CQge9WfEjZO.sq_RemoveSkillLoad(SKILL_IMPACTSMASH);
	
	return;
}
