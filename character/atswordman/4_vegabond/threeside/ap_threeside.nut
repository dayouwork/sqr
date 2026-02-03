
function sq_AddFunctionName(CQs5AsuLbFlE)
{
	CQs5AsuLbFlE.sq_AddFunctionName("proc", "proc_appendage_ThreeSide")
	CQs5AsuLbFlE.sq_AddFunctionName("onStart", "onStart_appendage_ThreeSide")
	CQs5AsuLbFlE.sq_AddFunctionName("onEnd", "onEnd_appendage_ThreeSide")
	CQs5AsuLbFlE.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ThreeSide")
}

function onVaildTimeEnd_appendage_ThreeSide(CQ6CxCcEXfJefT)
{
	if(!CQ6CxCcEXfJefT) return;

	local CQeSPf6kkvn = CQ6CxCcEXfJefT.getParent();
	local CQZixnJ3DSBn = CQ6CxCcEXfJefT.getSource();

	if(!CQZixnJ3DSBn || !CQeSPf6kkvn) {
		CQ6CxCcEXfJefT.setValid(false);
		return;
	}

}

function proc_appendage_ThreeSide(CQzmXEiE89Wk81)
{
	if(!CQzmXEiE89Wk81)	return;
	local CQOTeZfUQr6 = CQzmXEiE89Wk81.getParent();
	local CQV758CgMO = CQzmXEiE89Wk81.getSource();
	if(!CQV758CgMO || !CQOTeZfUQr6) {
		CQzmXEiE89Wk81.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ThreeSide(CQYVavsGc7gH)
{
	if(!CQYVavsGc7gH)	return;
	local CQSDkoquswDsNl = CQYVavsGc7gH.getParent();
	
	return;
}

function onEnd_appendage_ThreeSide(CQfoJJgvgsc)
{
	if(!CQfoJJgvgsc)	return;
	
	local CQuqk6BNW4ZnM = CQfoJJgvgsc.getParent();
	CQuqk6BNW4ZnM = sq_GetCNRDObjectToActiveObject(CQuqk6BNW4ZnM);
	if(!CQuqk6BNW4ZnM) return;
	
	if(!CQuqk6BNW4ZnM.isMovablePos(CQuqk6BNW4ZnM.getXPos(), CQuqk6BNW4ZnM.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQuqk6BNW4ZnM,200);
	return;
}
