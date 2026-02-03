
function sq_AddFunctionName(CQ6iiAeLFNNP)
{
	CQ6iiAeLFNNP.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RosaryOf108Beads")
	CQ6iiAeLFNNP.sq_AddFunctionName("proc", "proc_appendage_RosaryOf108Beads")
	CQ6iiAeLFNNP.sq_AddFunctionName("onStart", "onStart_appendage_RosaryOf108Beads")
	CQ6iiAeLFNNP.sq_AddFunctionName("onEnd", "onEnd_appendage_RosaryOf108Beads")
	CQ6iiAeLFNNP.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RosaryOf108Beads")
}

function onVaildTimeEnd_appendage_RosaryOf108Beads(CQemfM5Qx)
{
	if(!CQemfM5Qx) return;

	local CQXTujHkaA7 = CQemfM5Qx.getParent();
	local CQx7fQu3 = CQemfM5Qx.getSource();

	if(!CQx7fQu3 || !CQXTujHkaA7) {
		CQemfM5Qx.setValid(false);
		return;
	}

}

function proc_appendage_RosaryOf108Beads(CQPVSOYprx)
{
	if(!CQPVSOYprx)	return;
	local CQ9DYB7UKOD1 = CQPVSOYprx.getParent();
	if(!CQ9DYB7UKOD1)
	{
		CQPVSOYprx.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RosaryOf108Beads(CQtpCRK2g)
{
	if(!CQtpCRK2g)	return;
	local CQBQrmmFPlX = CQtpCRK2g.getParent();
	
	return;
}

function onEnd_appendage_RosaryOf108Beads(CQvz7aRu)
{
	if(!CQvz7aRu)	return;
	
	local CQD9rXVRi4 = CQvz7aRu.getParent();
	CQD9rXVRi4 = sq_GetCNRDObjectToActiveObject(CQD9rXVRi4);
	if(!CQD9rXVRi4) return;
	
	if(!CQD9rXVRi4.isMovablePos(CQD9rXVRi4.getXPos(), CQD9rXVRi4.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQD9rXVRi4,200);
	return;
}

function drawAppend_appendage_RosaryOf108Beads(CQRd7dINVkuw, CQiMsbqAl, CQHHTpgYG1O, CQjaKLD9dn, CQEeq7tXeiHX)
{
	if(!CQRd7dINVkuw) return;
	local CQ4c3Yzr1 = CQRd7dINVkuw.getParent();
	if(!CQ4c3Yzr1)
	{
		CQRd7dINVkuw.setValid(false);
		return;
	}
	
	return;
}
