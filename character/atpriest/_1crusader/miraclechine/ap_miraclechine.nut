
function sq_AddFunctionName(CQSZA754J)
{
	CQSZA754J.sq_AddFunctionName("proc", "proc_appendage_MiracleChine")
	CQSZA754J.sq_AddFunctionName("onEnd", "onEnd_appendage_MiracleChine")
}

function onEnd_appendage_MiracleChine(CQMPxcJaRYb)
{
	if(!CQMPxcJaRYb)	return;
	
	local CQnyXuiqOt = CQMPxcJaRYb.getParent();
	if(!CQnyXuiqOt) return;
	
	destroyObjectByVar(CQnyXuiqOt, "miracleChineBack");
	CQnyXuiqOt.getVar("miracleChineTarget").clear_obj_vector();	
	destroyObjectByVar(CQnyXuiqOt, "line");					
	
	return;
}

function proc_appendage_MiracleChine(CQGneGY44Ceu)
{
	if(!CQGneGY44Ceu)	return;
	local CQhj647Hu = CQGneGY44Ceu.getParent();
	local CQp5ezKoCIp = CQGneGY44Ceu.getSource();
	if(!CQhj647Hu || !CQp5ezKoCIp)
	{
		CQGneGY44Ceu.setValid(false);
		return;
	}
	if(CQp5ezKoCIp.getState() != STATE_MIRACLECHINE)
		CQGneGY44Ceu.setValid(false);
	return;
}
