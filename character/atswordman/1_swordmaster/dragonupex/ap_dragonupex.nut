
function sq_AddFunctionName(CQuohIuncMNn)
{
	CQuohIuncMNn.sq_AddFunctionName("proc", "proc_appendage_DragonUpEx")
	CQuohIuncMNn.sq_AddFunctionName("onStart", "onStart_appendage_DragonUpEx")
	CQuohIuncMNn.sq_AddFunctionName("onEnd", "onEnd_appendage_DragonUpEx")
	CQuohIuncMNn.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DragonUpEx")
}

function onVaildTimeEnd_appendage_DragonUpEx(CQMqGCcRsvWkE1)
{
	if(!CQMqGCcRsvWkE1) return;

	local CQnlnf6Fgy6 = CQMqGCcRsvWkE1.getParent();
	local CQG8MUJytBENw = CQMqGCcRsvWkE1.getSource();

	if(!CQG8MUJytBENw || !CQnlnf6Fgy6) {
		CQMqGCcRsvWkE1.setValid(false);
		return;
	}

}

function proc_appendage_DragonUpEx(CQhNbEiYZc)
{
	if(!CQhNbEiYZc)	return;
	local CQpGNZfBUWDs = CQhNbEiYZc.getParent();
	local CQ3Ey9CPAXctUM = CQhNbEiYZc.getSource();
	if(!CQ3Ey9CPAXctUM || !CQpGNZfBUWDs) {
		CQhNbEiYZc.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DragonUpEx(CQqwdvsr6zZ)
{
	if(!CQqwdvsr6zZ)	return;
	local CQsxPom8os = CQqwdvsr6zZ.getParent();
	
	return;
}

function onEnd_appendage_DragonUpEx(CQ6dxKRZBL28)
{
	if(!CQ6dxKRZBL28)	return;
	
	local CQeMX6BewkudQk = CQ6dxKRZBL28.getParent();
	CQeMX6BewkudQk = sq_GetCNRDObjectToActiveObject(CQeMX6BewkudQk);
	if(!CQeMX6BewkudQk) return;
	
	if(!CQeMX6BewkudQk.isMovablePos(CQeMX6BewkudQk.getXPos(), CQeMX6BewkudQk.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQeMX6BewkudQk,200);
	return;
}
