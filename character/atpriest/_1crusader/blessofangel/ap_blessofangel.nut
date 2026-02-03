
function sq_AddFunctionName(CQrzEShjG)
{
	CQrzEShjG.sq_AddFunctionName("proc", "proc_appendage_BlessOfAngel")
	CQrzEShjG.sq_AddFunctionName("onStart", "onStart_appendage_BlessOfAngel")
	CQrzEShjG.sq_AddFunctionName("onEnd", "onEnd_appendage_BlessOfAngel")
	CQrzEShjG.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BlessOfAngel")
}

function onStart_appendage_BlessOfAngel(CQC9j1F2d1q)
{
	if(!CQC9j1F2d1q)	return;
	local CQcNHkto = CQC9j1F2d1q.getParent();
	local CQAMnwxn2i = CQC9j1F2d1q.getSource();
	CQcNHkto = sq_GetCNRDObjectToSQRCharacter(CQcNHkto);
	if(!CQcNHkto || !CQAMnwxn2i) return;
	
}

function proc_appendage_BlessOfAngel(CQdHMP5RvN8f)
{
	if(!CQdHMP5RvN8f)	return;
	local CQyauBHFZ = CQdHMP5RvN8f.getParent();
	local CQNefguyjtk = CQdHMP5RvN8f.getSource();
	if(!CQyauBHFZ || !CQNefguyjtk)
	{
		CQdHMP5RvN8f.setValid(false);
		return;
	}
	
	if(CQNefguyjtk.getState() == 12)
		CQdHMP5RvN8f.setValid(false);
	
	local CQgcuqdfuV = CQdHMP5RvN8f.getVar("info").get_vector(0);
	local CQoRdsXB7xvi = CQdHMP5RvN8f.getVar("info").get_vector(1);
	local CQ22ACaPm = CQdHMP5RvN8f.getVar("info").get_vector(2);
	
	local CQmKcfUcDXe = CQdHMP5RvN8f.sq_getChangeStatus("BlessOfAngelbuff");
	if(!CQmKcfUcDXe)
	{
		CQmKcfUcDXe = CQdHMP5RvN8f.sq_AddChangeStatus("BlessOfAngelbuff",CQyauBHFZ, CQyauBHFZ, 0, 10, false, CQgcuqdfuV);
		CQmKcfUcDXe = CQdHMP5RvN8f.sq_AddChangeStatus("BlessOfAngelbuff",CQyauBHFZ, CQyauBHFZ, 0, 11, false, CQoRdsXB7xvi);
		CQmKcfUcDXe = CQdHMP5RvN8f.sq_AddChangeStatus("BlessOfAngelbuff",CQyauBHFZ, CQyauBHFZ, 0, 12, false, CQ22ACaPm);
	}
	else
	{
		CQmKcfUcDXe.clearParameter();
		CQmKcfUcDXe.addParameter(10, false, CQgcuqdfuV.tofloat());
		CQmKcfUcDXe.addParameter(11, false, CQoRdsXB7xvi.tofloat());
		CQmKcfUcDXe.addParameter(12, false, CQ22ACaPm.tofloat());
	}
	return;
}

function onVaildTimeEnd_appendage_BlessOfAngel(CQJICnf8)
{
	if(!CQJICnf8) return;

	local CQkWrECZEa = CQJICnf8.getParent();
	local CQav65Ief3f5 = CQJICnf8.getSource();
	CQkWrECZEa = sq_GetCNRDObjectToSQRCharacter(CQkWrECZEa);
	CQav65Ief3f5 = sq_GetCNRDObjectToSQRCharacter(CQav65Ief3f5);
	if(!CQav65Ief3f5 || !CQkWrECZEa) {
		CQJICnf8.setValid(false);
		return;
	}
	if(!isSameObject(CQkWrECZEa, CQav65Ief3f5)) return;
	if(CQav65Ief3f5.sq_GetSkillLoad(SKILL_BLESSOFANGEL))
		CQav65Ief3f5.sq_RemoveSkillLoad(SKILL_BLESSOFANGEL);
}

function onEnd_appendage_BlessOfAngel(CQ5gszTlr)
{
	if(!CQ5gszTlr)	return;
	
	return;
}
