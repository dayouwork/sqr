
function sq_AddFunctionName(CQ5ZhDKQbe)
{
	CQ5ZhDKQbe.sq_AddFunctionName("proc", "proc_appendage_MiracleChine_Talisman")
	CQ5ZhDKQbe.sq_AddFunctionName("onStart", "onStart_appendage_MiracleChine_Talisman")
	CQ5ZhDKQbe.sq_AddFunctionName("onEnd", "onEnd_appendage_MiracleChine_Talisman")
}

function onEnd_appendage_MiracleChine_Talisman(CQzAG2pjPIxT)
{
	if(!CQzAG2pjPIxT)	return;
	destroyObjectByVar(CQzAG2pjPIxT, "pool");
	CQzAG2pjPIxT.sq_DeleteAppendages();
	return;
}

function onStart_appendage_MiracleChine_Talisman(CQIunkgJ56Z)
{
	if(!CQIunkgJ56Z)	return;
	local CQ7UMeBpiQqM = CQIunkgJ56Z.getParent();

	return;
}
