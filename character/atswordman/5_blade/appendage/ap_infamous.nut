
function sq_AddFunctionName(CQFzfoRYFY)
{
	CQFzfoRYFY.sq_AddFunctionName("proc", "proc_appendage_Infamous")
	CQFzfoRYFY.sq_AddFunctionName("onStart", "onStart_appendage_Infamous")
	CQFzfoRYFY.sq_AddFunctionName("onEnd", "onEnd_appendage_Infamous")
	CQFzfoRYFY.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Infamous")
}

function onVaildTimeEnd_appendage_Infamous(CQg9SJV9xPoI)
{
	if(!CQg9SJV9xPoI) return;

	local CQoNc6IAa7ftkz = CQg9SJV9xPoI.getParent();
	local CQ2GAcqr1zP = CQg9SJV9xPoI.getSource();

	if(!CQ2GAcqr1zP || !CQoNc6IAa7ftkz) {
		CQg9SJV9xPoI.setValid(false);
		return;
	}

}

function proc_appendage_Infamous(CQmEcy28WIzTT)
{
	if(!CQmEcy28WIzTT)	return;
	local CQJwCGDXL5 = CQmEcy28WIzTT.getParent();
	local CQ5xr4WshqUM = CQmEcy28WIzTT.getSource();
	if(!CQ5xr4WshqUM || !CQJwCGDXL5) {
		CQmEcy28WIzTT.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Infamous(CQwf6lllPEN)
{
	if(!CQwf6lllPEN)	return;
	local CQZ1sW3553WI8 = CQwf6lllPEN.getParent();
	
	return;
}

function onEnd_appendage_Infamous(CQzJTBGJiU)
{
	if(!CQzJTBGJiU)	return;
	
	local CQOsKRbqVFai = CQzJTBGJiU.getParent();
	CQOsKRbqVFai = sq_GetCNRDObjectToActiveObject(CQOsKRbqVFai);
	if(!CQOsKRbqVFai) return;
	
	if(!CQOsKRbqVFai.isMovablePos(CQOsKRbqVFai.getXPos(), CQOsKRbqVFai.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQOsKRbqVFai,200);
	return;
}
