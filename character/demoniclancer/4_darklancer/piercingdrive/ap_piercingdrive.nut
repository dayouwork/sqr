
function sq_AddFunctionName(CQeupruUHg)
{
	CQeupruUHg.sq_AddFunctionName("proc", "proc_appendage_PiercingDrive")
	CQeupruUHg.sq_AddFunctionName("onStart", "onStart_appendage_PiercingDrive")
	CQeupruUHg.sq_AddFunctionName("onEnd", "onEnd_appendage_PiercingDrive")
}

function onStart_appendage_PiercingDrive(CQXUhAc)
{
	if(!CQXUhAc)	return;
	local CQxkFMXFI = CQXUhAc.getParent();
	
	return;
}

function proc_appendage_PiercingDrive(CQP7bjau3f6)
{
	if(!CQP7bjau3f6)	return;
	local CQ8VNQU = CQP7bjau3f6.getParent();
	local CQWDyOfNX = CQP7bjau3f6.getSource();
	if(!CQ8VNQU || !CQWDyOfNX)
	{
		CQP7bjau3f6.setValid(false);
		return;
	}
	
	if(CQWDyOfNX.getState() == 20) return;
	local CQVodBVAkxS = sq_GetDistancePos(CQWDyOfNX.getXPos(), CQWDyOfNX.getDirection(), -55);
	sq_SetCurrentPos(CQ8VNQU, CQVodBVAkxS, CQWDyOfNX.getYPos()-1, CQ8VNQU.getZPos());
	
	return;
}

function onEnd_appendage_PiercingDrive(CQYqtRIY)
{
	if(!CQYqtRIY)	return;
	
	destroyObjectByVar(CQYqtRIY, "effect");
	local CQSl9mT98Z = CQYqtRIY.getParent();
	CQSl9mT98Z = sq_GetCNRDObjectToActiveObject(CQSl9mT98Z);
	if(!CQSl9mT98Z) return;
	
	if(!CQSl9mT98Z.isMovablePos(CQSl9mT98Z.getXPos(), CQSl9mT98Z.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQSl9mT98Z,200);
	return;
}
