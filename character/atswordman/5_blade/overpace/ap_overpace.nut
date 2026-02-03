
function sq_AddFunctionName(CQbz9trvqqnS)
{
	CQbz9trvqqnS.sq_AddFunctionName("proc", "proc_appendage_Overpace")
	CQbz9trvqqnS.sq_AddFunctionName("onStart", "onStart_appendage_Overpace")
	CQbz9trvqqnS.sq_AddFunctionName("onEnd", "onEnd_appendage_Overpace")
	CQbz9trvqqnS.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Overpace")
}

function onVaildTimeEnd_appendage_Overpace(CQF9PDT9FHBoln)
{
	if(!CQF9PDT9FHBoln) return;

	local CQgN822Axhr = CQF9PDT9FHBoln.getParent();
	local CQoHOTiWai5cz = CQF9PDT9FHBoln.getSource();

	if(!CQoHOTiWai5cz || !CQgN822Axhr) {
		CQF9PDT9FHBoln.setValid(false);
		return;
	}

}

function proc_appendage_Overpace(CQ2azeYx1F)
{
	if(!CQ2azeYx1F)	return;
	local CQmeZA8XWfg3 = CQ2azeYx1F.getParent();
	local CQJcwNLILySX4b = CQ2azeYx1F.getSource();
	if(!CQJcwNLILySX4b || !CQmeZA8XWfg3) {
		CQ2azeYx1F.setValid(false);
		return;
	}
	if(!FORCEUSESKILLINFO_LICENSESTATE.rawin(CQJcwNLILySX4b.getState()) && CQJcwNLILySX4b.getState() != STATE_OVERPACE) 
		CQ2azeYx1F.setValid(false);
	return;
}

function onStart_appendage_Overpace(CQkf4hpwnSx)
{
	if(!CQkf4hpwnSx)	return;
	local CQa1EQb5P9LF5 = CQkf4hpwnSx.getParent();
	
	return;
}

function onEnd_appendage_Overpace(CQ5JjIBK5r)
{
	if(!CQ5JjIBK5r)	return;
	
	local CQwsEVOQiX1r = CQ5JjIBK5r.getParent();
	CQwsEVOQiX1r = sq_GetCNRDObjectToActiveObject(CQwsEVOQiX1r);
	if(!CQwsEVOQiX1r) return;
	
	if(!CQwsEVOQiX1r.isMovablePos(CQwsEVOQiX1r.getXPos(), CQwsEVOQiX1r.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQwsEVOQiX1r,200);
	return;
}
