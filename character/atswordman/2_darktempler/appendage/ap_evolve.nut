
function sq_AddFunctionName(CQJBrHRUaK91aS)
{
	CQJBrHRUaK91aS.sq_AddFunctionName("proc", "proc_appendage_Evolve")
	CQJBrHRUaK91aS.sq_AddFunctionName("onStart", "onStart_appendage_Evolve")
	CQJBrHRUaK91aS.sq_AddFunctionName("onEnd", "onEnd_appendage_Evolve")
	CQJBrHRUaK91aS.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_Evolve")
}

function onAttackParent_appendage_Evolve(CQkF64Vg1kI, CQwpszrMYp, CQZQTtTiL1Gu, CQzwKD2vhhbmr2, CQOxm2DdyiV)
{
	if(!CQkF64Vg1kI) return;
	local CQ8dJTWS6NedW = CQkF64Vg1kI.getParent();
	local CQ8dJTWS6NedW = sq_GetCNRDObjectToSQRCharacter(CQ8dJTWS6NedW);
	if(!CQ8dJTWS6NedW || !CQ8dJTWS6NedW.isMyControlObject()) return;
	
	local CQVH2ALxSyo3 = sq_GetCNRDObjectToCollisionObject(CQwpszrMYp);
	if(!CQVH2ALxSyo3) return;
	local CQYaoNpClVRXQ1 = CQVH2ALxSyo3.getCollisionObjectIndex();
	local CQSrRhbIpxA = CQVH2ALxSyo3.getVar("skill").get_vector(0);
	if(CQYaoNpClVRXQ1 == 24381 && (CQSrRhbIpxA == SKILL_BUCKSHOT || CQSrRhbIpxA == SKILL_DEUSEXRAY || CQSrRhbIpxA == SKILL_MADNESS))	
		return;
	
	local  CQfYDQ9wdrzow = CQ8dJTWS6NedW.sq_GetSkillLoad(SKILL_EVOLVE);
	if(!CQfYDQ9wdrzow) return;
	
	local CQyRvIZ6eXKwUA = sq_GetSkillLevel(CQ8dJTWS6NedW, SKILL_EVOLVE);
	local CQN2DVELJlm = CQ8dJTWS6NedW.sq_GetLevelData(SKILL_EVOLVE, 0, CQyRvIZ6eXKwUA);
	local CQbKvRhEvaMRk = CQ8dJTWS6NedW.sq_GetLevelData(SKILL_EVOLVE, 2, CQyRvIZ6eXKwUA);
	local CQFIVUNkOK = sq_getRandom(0, 99);
	if(CQFIVUNkOK > CQbKvRhEvaMRk) return;
	
	local CQgWWaP34k7X = CQfYDQ9wdrzow.getRemainLoadNumber();
	if(CQgWWaP34k7X + 1 <= CQN2DVELJlm)
	{
		CQfYDQ9wdrzow.increaseLoadCount(1);
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQ8dJTWS6NedW, SKILL_SHADOWHIDING);
	}
	
}

function proc_appendage_Evolve(CQov8XepupsSRP)
{
	if(!CQov8XepupsSRP)	return;
	local CQ2gO9kUC1j = CQov8XepupsSRP.getParent();
	local CQm3zb1gkgFwg = CQov8XepupsSRP.getSource();
	if(!CQm3zb1gkgFwg || !CQ2gO9kUC1j) {
		CQov8XepupsSRP.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Evolve(CQJLLouFDi)
{
	if(!CQJLLouFDi)	return;
	local CQ5OlKcu8NXR = CQJLLouFDi.getParent();
	CQ5OlKcu8NXR = sq_GetCNRDObjectToSQRCharacter(CQ5OlKcu8NXR);
	if(!CQ5OlKcu8NXR || !CQ5OlKcu8NXR.isMyControlObject()) return;
	
	CQ5OlKcu8NXR.sq_AddSkillLoad(SKILL_EVOLVE, 60, 0, 0);
	return;
}

function onEnd_appendage_Evolve(CQwPL76vEYw)
{
	if(!CQwPL76vEYw)	return;
	
	local CQZyQcJBMt364 = CQwPL76vEYw.getParent();
	CQZyQcJBMt364 = sq_GetCNRDObjectToSQRCharacter(CQZyQcJBMt364);
	if(!CQZyQcJBMt364 || !CQZyQcJBMt364.isMyControlObject()) return;
	
	CQZyQcJBMt364.sq_RemoveSkillLoad(SKILL_EVOLVE);
	return;
}
