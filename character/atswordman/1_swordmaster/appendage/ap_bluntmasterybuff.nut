
function sq_AddFunctionName(CQ1NQzo8ntj)
{
	CQ1NQzo8ntj.sq_AddFunctionName("proc", "proc_appendage_BluntMasteryBuff")
	CQ1NQzo8ntj.sq_AddFunctionName("onStart", "onStart_appendage_BluntMasteryBuff")
	CQ1NQzo8ntj.sq_AddFunctionName("onEnd", "onEnd_appendage_BluntMasteryBuff")
	CQ1NQzo8ntj.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BluntMasteryBuff")
}

function onVaildTimeEnd_appendage_BluntMasteryBuff(CQnG4tvPPCFIk)
{
	if(!CQnG4tvPPCFIk) return;

	local CQGEEF8r5xYtYm = CQnG4tvPPCFIk.getParent();
	local CQhw42IliIX = CQnG4tvPPCFIk.getSource();

	if(!CQhw42IliIX || !CQGEEF8r5xYtYm) {
		CQnG4tvPPCFIk.setValid(false);
		return;
	}

}

function proc_appendage_BluntMasteryBuff(CQpxETQZVZwTR)
{
	if(!CQpxETQZVZwTR)	return;
	local CQ3dhehsQT = CQpxETQZVZwTR.getParent();
	local CQTMGANlGaiMgO = CQpxETQZVZwTR.getSource();
	if(!CQTMGANlGaiMgO || !CQ3dhehsQT) {
		CQpxETQZVZwTR.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BluntMasteryBuff(CQsHnMP4d3d)
{
	if(!CQsHnMP4d3d)	return;
	local CQ6aMhwJsjPIh = CQsHnMP4d3d.getParent();
	
	return;
}

function onEnd_appendage_BluntMasteryBuff(CQeeyQ4q2o)
{
	if(!CQeeyQ4q2o)	return;
	
	local CQXcdOGhv1JU = CQeeyQ4q2o.getParent();
	CQXcdOGhv1JU = sq_GetCNRDObjectToActiveObject(CQXcdOGhv1JU);
	if(!CQXcdOGhv1JU) return;
	
	return;
}
