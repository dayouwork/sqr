function sq_AddFunctionName(CQNHWneRXqQ)
{
	CQNHWneRXqQ.sq_AddFunctionName("onStart", "onStart_appendage_thesevensins_envytar")
	CQNHWneRXqQ.sq_AddFunctionName("proc", "proc_appendage_thesevensins_envytar")
	CQNHWneRXqQ.sq_AddFunctionName("onEnd", "onEnd_appendage_thesevensins_envytar")
	CQNHWneRXqQ.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_thesevensins_envytar")
}

function proc_appendage_thesevensins_envytar(CQba8EkN)
{
	if(!CQba8EkN) return;
	local CQFeIL1uuh = CQba8EkN.getSource();
	CQFeIL1uuh = sq_GetCNRDObjectToCharacter(CQFeIL1uuh);
	if(!CQba8EkN.getParent() || !CQFeIL1uuh)
	{
		CQba8EkN.setValid(false);
		return;
	}
	
	if(CQFeIL1uuh.getVar("SevenDeadlySinsBool").getBool(0))
		CQba8EkN.setValid(false);
	
}

function onStart_appendage_thesevensins_envytar(CQgrl8SY7Ud4)
{
	if(!CQgrl8SY7Ud4) return;
	local CQoYLvr9q = CQgrl8SY7Ud4.getParent();
	CQoYLvr9q = sq_GetCNRDObjectToActiveObject(CQoYLvr9q);
	local CQ2Rli6ANfT = CQgrl8SY7Ud4.getSource();
	CQ2Rli6ANfT = sq_GetCNRDObjectToCharacter(CQ2Rli6ANfT);
	if(!CQoYLvr9q || !CQ2Rli6ANfT)
	{
		CQgrl8SY7Ud4.setValid(false);
		return;
	}
	local CQm2KJJr = CQ2Rli6ANfT.getVar("TheSevenDeadlySinsInfo").get_vector(0);	
	
	local CQJLq6izaS = CQoYLvr9q.getCurrentAnimation() ? sq_GetHeightObject(CQoYLvr9q)/2:20;
	local CQjO3xYXR9B = [
		"character/priest/effect/animation/atthedeadlysins/debuffred_02.ani",
		"character/priest/effect/animation/atthedeadlysins/debuffviolet_02.ani",
		"character/priest/effect/animation/atthedeadlysins/debuffwhite_02.ani",
		"character/priest/effect/animation/atthedeadlysins/debuffyellow_01.ani"
	];
	
	destroyObjectByVar(CQgrl8SY7Ud4, "signPool");
	local CQQtpy7I = sq_AddDrawOnlyAniFromParent(CQoYLvr9q, CQjO3xYXR9B[CQm2KJJr], 0 , 1, CQJLq6izaS);
	sq_moveWithParent(CQoYLvr9q, CQQtpy7I);
	CQgrl8SY7Ud4.getVar("signPool").push_obj_vector(CQQtpy7I);
}

function getImmuneTypeDamageRate_appendage_thesevensins_envytar(CQLbhGLQLP54, CQlhF3q5n, CQI4blgKAwg)
{
	if(!CQLbhGLQLP54) return CQlhF3q5n;
	local CQ7ZFrBp = CQLbhGLQLP54.getParent();
	CQ7ZFrBp = sq_GetCNRDObjectToActiveObject(CQ7ZFrBp);
	local CQrPbSOji5 = CQLbhGLQLP54.getSource();
	CQrPbSOji5 = sq_GetCNRDObjectToCharacter(CQrPbSOji5);
	if(!CQ7ZFrBp || !CQrPbSOji5)
	{
		CQLbhGLQLP54.setValid(false);
		return CQlhF3q5n;
	}
	
	local CQCyN1Q2VqZW = CQrPbSOji5.getVar("TheSevenDeadlySinsInfo").get_vector(0);	
	if(CQCyN1Q2VqZW == 0 || CQCyN1Q2VqZW == 1)
	{
		local CQcntjhoQ = CQrPbSOji5.getVar("TheSevenDeadlySinsInfo").get_vector(1);	
		CQI4blgKAwg = sq_GetCNRDObjectToCollisionObject(CQI4blgKAwg);
		if(!CQI4blgKAwg) return CQlhF3q5n;
		local CQAj9wFnGg1 = sq_GetCurrentAttackInfo(CQI4blgKAwg);
		if(CQAj9wFnGg1.isValidElement(ENUM_ELEMENT_NONE))  return CQlhF3q5n;
		CQlhF3q5n += CQcntjhoQ;
	}
	
	return CQlhF3q5n;
}

function onEnd_appendage_thesevensins_envytar(CQd5PPtR)
{
	if(!CQd5PPtR) return;
	destroyObjectByVar(CQd5PPtR, "signPool");
	if(!CQd5PPtR.getParent())
	{
		CQd5PPtR.setValid(false);
		return;
	}
}
