
function sq_AddFunctionName(CQoGZNoYEJ8o)
{
	CQoGZNoYEJ8o.sq_AddFunctionName("proc", "proc_appendage_Laevateinn")
	CQoGZNoYEJ8o.sq_AddFunctionName("onStart", "onStart_appendage_Laevateinn")
	CQoGZNoYEJ8o.sq_AddFunctionName("onEnd", "onEnd_appendage_Laevateinn")
	CQoGZNoYEJ8o.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Laevateinn")
}

function onVaildTimeEnd_appendage_Laevateinn(CQ2Ewgv9MhIQcY)
{
	if(!CQ2Ewgv9MhIQcY) return;

	local CQma5q8Xeik = CQ2Ewgv9MhIQcY.getParent();
	local CQJeaIIrJMGRv = CQ2Ewgv9MhIQcY.getSource();

	if(!CQJeaIIrJMGRv || !CQma5q8Xeik) {
		CQ2Ewgv9MhIQcY.setValid(false);
		return;
	}

}

function proc_appendage_Laevateinn(CQkcjCqzvR)
{
	if(!CQkcjCqzvR)	return;
	local CQafHfg5OyVZ = CQkcjCqzvR.getParent();
	local CQ51UUBs4VeAzx = CQkcjCqzvR.getSource();
	if(!CQ51UUBs4VeAzx || !CQafHfg5OyVZ) {
		CQkcjCqzvR.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Laevateinn(CQwJ1EOQuc4)
{
	if(!CQwJ1EOQuc4)	return;
	local CQZsnZQkCWoE9 = CQwJ1EOQuc4.getParent();
	
	return;
}

function onEnd_appendage_Laevateinn(CQzWM94JTX)
{
	if(!CQzWM94JTX)	return;
	
	local CQIvuvGpFzAv = CQzWM94JTX.getParent();
	CQIvuvGpFzAv = sq_GetCNRDObjectToActiveObject(CQIvuvGpFzAv);
	if(!CQIvuvGpFzAv) return;
	
	if(!CQIvuvGpFzAv.isMovablePos(CQIvuvGpFzAv.getXPos(), CQIvuvGpFzAv.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQIvuvGpFzAv,200);
	return;
}
