
function sq_AddFunctionName(CQmpswiNUJ)
{
	CQmpswiNUJ.sq_AddFunctionName("proc", "proc_appendage_BullsEye")
	CQmpswiNUJ.sq_AddFunctionName("onStart", "onStart_appendage_BullsEye")
	CQmpswiNUJ.sq_AddFunctionName("onEnd", "onEnd_appendage_BullsEye")
	CQmpswiNUJ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BullsEye")
}

function onVaildTimeEnd_appendage_BullsEye(CQJQkPYSShKD)
{
	if(!CQJQkPYSShKD) return;

	local CQkzJNVYTimpCh = CQJQkPYSShKD.getParent();
	local CQa9mgI9oFM = CQJQkPYSShKD.getSource();

	if(!CQa9mgI9oFM || !CQkzJNVYTimpCh) {
		CQJQkPYSShKD.setValid(false);
		return;
	}

}

function proc_appendage_BullsEye(CQ5N2qqABRtYS)
{
	if(!CQ5N2qqABRtYS)	return;
	local CQwGosgrwy = CQ5N2qqABRtYS.getParent();
	local CQZaRCBzHVa4 = CQ5N2qqABRtYS.getSource();
	if(!CQZaRCBzHVa4 || !CQwGosgrwy) {
		CQ5N2qqABRtYS.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BullsEye(CQzeDfOXY9jCI2)
{
	if(!CQzeDfOXY9jCI2)	return;
	local CQWcRnlIIWFDo = CQzeDfOXY9jCI2.getParent();
	
	return;
}

function onEnd_appendage_BullsEye(CQVfDE3Q3X)
{
	if(!CQVfDE3Q3X)	return;
	
	local CQY1vZF5ylXe = CQVfDE3Q3X.getParent();
	CQY1vZF5ylXe = sq_GetCNRDObjectToActiveObject(CQY1vZF5ylXe);
	if(!CQY1vZF5ylXe) return;
	
	if(!CQY1vZF5ylXe.isMovablePos(CQY1vZF5ylXe.getXPos(), CQY1vZF5ylXe.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQY1vZF5ylXe,200);
	return;
}
