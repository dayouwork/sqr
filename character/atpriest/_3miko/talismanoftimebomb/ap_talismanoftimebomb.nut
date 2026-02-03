
function sq_AddFunctionName(CQgKL1Yaz3CQ)
{
	CQgKL1Yaz3CQ.sq_AddFunctionName("drawAppend", "drawAppend_appendage_TalismanOfTimeBomb")
	CQgKL1Yaz3CQ.sq_AddFunctionName("proc", "proc_appendage_TalismanOfTimeBomb")
	CQgKL1Yaz3CQ.sq_AddFunctionName("onStart", "onStart_appendage_TalismanOfTimeBomb")
	CQgKL1Yaz3CQ.sq_AddFunctionName("onEnd", "onEnd_appendage_TalismanOfTimeBomb")
	CQgKL1Yaz3CQ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_TalismanOfTimeBomb")
}

function onVaildTimeEnd_appendage_TalismanOfTimeBomb(CQoIQj8mG)
{
	if(!CQoIQj8mG) return;

	local CQ2O4wI3dp3 = CQoIQj8mG.getParent();
	local CQmtQOqH = CQoIQj8mG.getSource();

	if(!CQmtQOqH || !CQ2O4wI3dp3) {
		CQoIQj8mG.setValid(false);
		return;
	}

}

function proc_appendage_TalismanOfTimeBomb(CQJn3Bgi2b)
{
	if(!CQJn3Bgi2b)	return;
	local CQkjpgBgvuPA = CQJn3Bgi2b.getParent();
	local CQQ5hmOM = CQJn3Bgi2b.getSource();
	local CQLXGsQDjYKQ = CQJn3Bgi2b.getVar("chr").get_obj_vector(0);
	CQLXGsQDjYKQ = sq_GetCNRDObjectToSQRCharacter(CQLXGsQDjYKQ);
	if(!CQkjpgBgvuPA || !CQQ5hmOM || !CQLXGsQDjYKQ)
	{
		CQJn3Bgi2b.setValid(false);
		return;
	}
	local CQlAnC3vu = sq_GetSkill(CQLXGsQDjYKQ, SKILL_TALISMANOFTIMEBOMB);
	
	local CQIuNdFd7CN = CQJn3Bgi2b.getVar("info").get_vector(0)*10;
	local CQ7UyntV = CQJn3Bgi2b.getVar("info").get_vector(1)*10;
	local CQrkNExWFI = CQJn3Bgi2b.getVar("info").get_vector(2);
	local CQC6yL5xx5aC = sq_GetDistanceObject(CQkjpgBgvuPA, CQQ5hmOM, true);
	
	local CQcCd8H7E = CQJn3Bgi2b.sq_getChangeStatus("talismanoftimebomb");
	if(!CQcCd8H7E)
	{
		CQcCd8H7E = CQJn3Bgi2b.sq_AddChangeStatus("talismanoftimebomb",CQkjpgBgvuPA, CQkjpgBgvuPA, 0, 11, false, -CQIuNdFd7CN );
		CQcCd8H7E = CQJn3Bgi2b.sq_AddChangeStatus("talismanoftimebomb",CQkjpgBgvuPA, CQkjpgBgvuPA, 0, 10, false, -CQ7UyntV );
	}
	else
	{
		CQcCd8H7E.clearParameter();
		if(CQC6yL5xx5aC > CQrkNExWFI || (CQlAnC3vu && CQlAnC3vu.isSealFunction())) return;
		CQcCd8H7E.addParameter(11, false, -CQIuNdFd7CN.tofloat());
		CQcCd8H7E.addParameter(10, false, -CQ7UyntV.tofloat());
	}
	return;
}

function onStart_appendage_TalismanOfTimeBomb(CQASPYnIfaD)
{
	if(!CQASPYnIfaD)	return;
	local CQdixidw = CQASPYnIfaD.getParent();
	appendage_onStart_TalismanOfTimeBomb(CQASPYnIfaD);
	return;
}

function onEnd_appendage_TalismanOfTimeBomb(CQymXJXTKU)
{
	if(!CQymXJXTKU)	return;
	
	local CQNTe5aKboQh = CQymXJXTKU.getParent();
	CQNTe5aKboQh = sq_GetCNRDObjectToActiveObject(CQNTe5aKboQh);
	if(!CQNTe5aKboQh) return;
	
	if(!CQNTe5aKboQh.isMovablePos(CQNTe5aKboQh.getXPos(), CQNTe5aKboQh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQNTe5aKboQh,200);
	return;
}

function drawAppend_appendage_TalismanOfTimeBomb(CQb75xUEP, CQFBwyfk5bu, CQgN5FA3, CQoGa3rGVB, CQ2EkTTUQYTr)
{
	if(!CQb75xUEP) return;
	local CQmwHr2gG = CQb75xUEP.getParent();
	if(!CQmwHr2gG)
	{
		CQb75xUEP.setValid(false);
		return;
	}
	
	return;
}
