
function sq_AddFunctionName(CQSmTafP)
{
	CQSmTafP.sq_AddFunctionName("proc", "proc_appendage_WillOfInquisitorEx")
	CQSmTafP.sq_AddFunctionName("onStart", "onStart_appendage_WillOfInquisitorEx")
	CQSmTafP.sq_AddFunctionName("onEnd", "onEnd_appendage_WillOfInquisitorEx")
	CQSmTafP.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_WillOfInquisitorEx")
}

function onVaildTimeEnd_appendage_WillOfInquisitorEx(CQfTJZCxg4)
{
	if(!CQfTJZCxg4) return;
	
	local CQn7m9e7tkFV = CQfTJZCxg4.getParent();
	local CQGV2bkZ5EY = CQfTJZCxg4.getSource();

	if(!CQGV2bkZ5EY || !CQn7m9e7tkFV) {
		CQfTJZCxg4.setValid(false);
		return;
	}

}

function proc_appendage_WillOfInquisitorEx(CQhDoo2w)
{
	if(!CQhDoo2w)	return;
	local CQpogKDTCn = CQhDoo2w.getParent();
	if(!CQpogKDTCn)
	{
		CQhDoo2w.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_WillOfInquisitorEx(CQ3qD6W4To3y)
{
	local CQqlRclEo = CQ3qD6W4To3y.getParent();
	CQqlRclEo = sq_GetCNRDObjectToSQRCharacter(CQqlRclEo);
	if(!CQqlRclEo)
	{
		CQ3qD6W4To3y.setValid(false);
		return;
	}
	
	
}

function onStart_appendage_WillOfInquisitorEx(CQK8DuKm9vd)
{
	if(!CQK8DuKm9vd)	return;
	local CQTBvGoh = CQK8DuKm9vd.getParent();
	appendage_onStart_WillOfInquisitorEx(CQK8DuKm9vd);
	return;
}

function onEnd_appendage_WillOfInquisitorEx(CQsFV4vGHB)
{
	if(!CQsFV4vGHB)	return;
	
	local CQ6EWz8iYcJJ = CQsFV4vGHB.getParent();
	CQ6EWz8iYcJJ = sq_GetCNRDObjectToActiveObject(CQ6EWz8iYcJJ);
	if(!CQ6EWz8iYcJJ) return;
	
	if(!CQ6EWz8iYcJJ.isMovablePos(CQ6EWz8iYcJJ.getXPos(), CQ6EWz8iYcJJ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ6EWz8iYcJJ,200);
	return;
}

