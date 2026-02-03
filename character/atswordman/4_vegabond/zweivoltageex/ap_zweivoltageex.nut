
function sq_AddFunctionName(CQLk9Gh4Vwi)
{
	CQLk9Gh4Vwi.sq_AddFunctionName("proc", "proc_appendage_ZweiVoltageEx")
	CQLk9Gh4Vwi.sq_AddFunctionName("onStart", "onStart_appendage_ZweiVoltageEx")
	CQLk9Gh4Vwi.sq_AddFunctionName("onEnd", "onEnd_appendage_ZweiVoltageEx")
	CQLk9Gh4Vwi.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ZweiVoltageEx")
}

function onVaildTimeEnd_appendage_ZweiVoltageEx(CQl6O3NJQKfpk)
{
	if(!CQl6O3NJQKfpk) return;

	local CQICzlPpG4 = CQl6O3NJQKfpk.getParent();
	local CQ7SOrzhcmlY = CQl6O3NJQKfpk.getSource();

	if(!CQ7SOrzhcmlY || !CQICzlPpG4) {
		CQl6O3NJQKfpk.setValid(false);
		return;
	}

}

function proc_appendage_ZweiVoltageEx(CQrizS41sHJgR3)
{
	if(!CQrizS41sHJgR3)	return;
	local CQCmZ1GF2gn = CQrizS41sHJgR3.getParent();
	local CQclQjybtnNCg = CQrizS41sHJgR3.getSource();
	if(!CQclQjybtnNCg || !CQCmZ1GF2gn) {
		CQrizS41sHJgR3.setValid(false);
		return;
	}
	if(CQclQjybtnNCg.getState() == 13 || CQclQjybtnNCg.getState() == 23)
		CQrizS41sHJgR3.setValid(false);
	return;
}

function onStart_appendage_ZweiVoltageEx(CQt84wxfLDWD)
{
	if(!CQt84wxfLDWD)	return;
	local CQBBEP5Bhf6p3 = CQt84wxfLDWD.getParent();
	
	return;
}

function onEnd_appendage_ZweiVoltageEx(CQvFjBEtAt)
{
	if(!CQvFjBEtAt)	return;
	
	local CQDGHgUc6AhY = CQvFjBEtAt.getParent();
	CQDGHgUc6AhY = sq_GetCNRDObjectToActiveObject(CQDGHgUc6AhY);
	if(!CQDGHgUc6AhY) return;
	
	if(!CQDGHgUc6AhY.isMovablePos(CQDGHgUc6AhY.getXPos(), CQDGHgUc6AhY.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQDGHgUc6AhY,200);
	return;
}
