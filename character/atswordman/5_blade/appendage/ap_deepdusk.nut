
function sq_AddFunctionName(CQbvgu2gdUTE)
{
	CQbvgu2gdUTE.sq_AddFunctionName("proc", "proc_appendage_DeepDusk")
	CQbvgu2gdUTE.sq_AddFunctionName("onStart", "onStart_appendage_DeepDusk")
	CQbvgu2gdUTE.sq_AddFunctionName("onEnd", "onEnd_appendage_DeepDusk")
	CQbvgu2gdUTE.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_DeepDusk")
}

function onAttackParent_appendage_DeepDusk(CQFgFGoNsoHeDW, CQg3b4vS21b, CQoLNl8vtbBhF, CQ2ZtWL9ZS, CQmP9DpChB5V)
{
	if(!CQFgFGoNsoHeDW) return;
	local CQJyP1bWAYpFPr = CQFgFGoNsoHeDW.getParent();
	if(!CQJyP1bWAYpFPr || !CQoLNl8vtbBhF) return;
	local CQknxkBz6PR = sq_GetCNRDObjectToCollisionObject(CQg3b4vS21b);
	if(!CQknxkBz6PR || !CQJyP1bWAYpFPr.isMyControlObject()) return;
	if(CQknxkBz6PR.isObjectType(273))
	{
		CQknxkBz6PR = sq_GetCNRDObjectToSQRCharacter(CQknxkBz6PR);
		if(!CQknxkBz6PR) return;
		if(CQknxkBz6PR.getCurrentSkillIndex() > 0 && !CQJyP1bWAYpFPr.getVar("deepDuskUse").getBool(0))
			CQJyP1bWAYpFPr.getVar("deepDuskUse").setBool(0, true);
	}
	else if(CQknxkBz6PR.isObjectType(33))
	{
		if(CQknxkBz6PR.getVar("skill").get_vector(0) > 0 && !CQJyP1bWAYpFPr.getVar("deepDuskUse").getBool(0))
			CQJyP1bWAYpFPr.getVar("deepDuskUse").setBool(0, true);
	}
}

function proc_appendage_DeepDusk(CQwjPeO6m7)
{
	if(!CQwjPeO6m7)	return;
	local CQZ5zPQIBzxv = CQwjPeO6m7.getParent();
	CQZ5zPQIBzxv = sq_GetCNRDObjectToSQRCharacter(CQZ5zPQIBzxv);
	local CQzXZNhwzILhuD = CQwjPeO6m7.getSource();
	if(!CQzXZNhwzILhuD || !CQZ5zPQIBzxv) {
		CQwjPeO6m7.setValid(false);
		return;
	}
	if(!CQZ5zPQIBzxv.isMyControlObject()) return;
	if(CQZ5zPQIBzxv.getZPos() > 0) return;
	
	if(sq_GetSkillLevel(CQZ5zPQIBzxv, SKILL_DEEPDUSK) > 0 && CQZ5zPQIBzxv.getCurrentSkillIndex() != SKILL_DEEPDUSK && CQZ5zPQIBzxv.getVar("deepDuskUse").getBool(0))
	{
		local CQOAwhM5H5m = sq_GetSkill(CQZ5zPQIBzxv, SKILL_DEEPDUSK);
		if(CQOAwhM5H5m && !CQOAwhM5H5m.isInCoolTime())
		{
			CQZ5zPQIBzxv.setSkillCommandEnable(SKILL_DEEPDUSK, true);
			if(CQZ5zPQIBzxv.sq_IsEnterSkill(SKILL_DEEPDUSK) != -1)
				checkExecutableSkill_DeepDusk(CQZ5zPQIBzxv);
		}
	}
	if(CQZ5zPQIBzxv.getCurrentSkillIndex() != SKILL_OVERPACE && sq_GetIntData(CQZ5zPQIBzxv, SKILL_OVERPACE, 0) != 0)
	{
		local CQOAwhM5H5m = sq_GetSkill(CQZ5zPQIBzxv, SKILL_OVERPACE);
		if(CQOAwhM5H5m && !CQOAwhM5H5m.isInCoolTime())
		{
			CQZ5zPQIBzxv.setSkillCommandEnable(SKILL_OVERPACE, true);
			if(CQZ5zPQIBzxv.sq_IsEnterSkill(SKILL_OVERPACE) != -1)
				checkExecutableSkill_Overpace(CQZ5zPQIBzxv);
		}
	}
	
	return;
}


function onStart_appendage_DeepDusk(CQWUaIxErE)
{
	if(!CQWUaIxErE)	return;
	local CQVTjC5j338J = CQWUaIxErE.getParent();
	
	return;
}

function onEnd_appendage_DeepDusk(CQc7HfH2bUsIvA)
{
	if(!CQc7HfH2bUsIvA)	return;
	
	local CQAVjUuGOo = CQc7HfH2bUsIvA.getParent();
	CQAVjUuGOo = sq_GetCNRDObjectToActiveObject(CQAVjUuGOo);
	if(!CQAVjUuGOo) return;
	
	if(!CQAVjUuGOo.isMovablePos(CQAVjUuGOo.getXPos(), CQAVjUuGOo.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQAVjUuGOo,200);
	return;
}
