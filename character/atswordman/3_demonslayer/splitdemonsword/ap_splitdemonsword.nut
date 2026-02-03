
function sq_AddFunctionName(CQZXIoPhyS)
{
	CQZXIoPhyS.sq_AddFunctionName("proc", "proc_appendage_SplitDemonSword")
	CQZXIoPhyS.sq_AddFunctionName("onStart", "onStart_appendage_SplitDemonSword")
	CQZXIoPhyS.sq_AddFunctionName("onEnd", "onEnd_appendage_SplitDemonSword")
	CQZXIoPhyS.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SplitDemonSword")
}

function onVaildTimeEnd_appendage_SplitDemonSword(CQzClKz1Xdbu)
{
	if(!CQzClKz1Xdbu) return;

	local CQOSL75imWBm7m = CQzClKz1Xdbu.getParent();
	local CQ8iQcHbDXr = CQzClKz1Xdbu.getSource();

	if(!CQ8iQcHbDXr || !CQOSL75imWBm7m) {
		CQzClKz1Xdbu.setValid(false);
		return;
	}

}

function proc_appendage_SplitDemonSword(CQWm4uuM77kd8)
{
	if(!CQWm4uuM77kd8)	return;
	local CQVTqGcSpe = CQWm4uuM77kd8.getParent();
	local CQY7346tNLvK = CQWm4uuM77kd8.getSource();
	if(!CQY7346tNLvK || !CQVTqGcSpe) {
		CQWm4uuM77kd8.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SplitDemonSword(CQSVpzadx5VP4h)
{
	if(!CQSVpzadx5VP4h)	return;
	local CQfDhWUCJqe = CQSVpzadx5VP4h.getParent();
	
	return;
}

function onEnd_appendage_SplitDemonSword(CQuoFDfORJ4mZ)
{
	if(!CQuoFDfORJ4mZ)	return;
	
	local CQMQb2CxWh = CQuoFDfORJ4mZ.getParent();
	CQMQb2CxWh = sq_GetCNRDObjectToActiveObject(CQMQb2CxWh);
	if(!CQMQb2CxWh) return;
	
	if(!CQMQb2CxWh.isMovablePos(CQMQb2CxWh.getXPos(), CQMQb2CxWh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQMQb2CxWh,200);
	return;
}
