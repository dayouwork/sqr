
function sq_AddFunctionName(CQvdkEyl38)
{
	CQvdkEyl38.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PatrolBomb")
	CQvdkEyl38.sq_AddFunctionName("proc", "proc_appendage_PatrolBomb")
	CQvdkEyl38.sq_AddFunctionName("onStart", "onStart_appendage_PatrolBomb")
	CQvdkEyl38.sq_AddFunctionName("onEnd", "onEnd_appendage_PatrolBomb")
	CQvdkEyl38.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PatrolBomb")
}

function onVaildTimeEnd_appendage_PatrolBomb(CQDMJZx5beDJ)
{
	if(!CQDMJZx5beDJ) return;

	local CQRHk85sP = CQDMJZx5beDJ.getParent();
	local CQiJHvHqk6Z = CQDMJZx5beDJ.getSource();

	if(!CQiJHvHqk6Z || !CQRHk85sP) {
		CQDMJZx5beDJ.setValid(false);
		return;
	}

}

function proc_appendage_PatrolBomb(CQ1sUonj)
{
	if(!CQ1sUonj)	return;
	local CQUr1JdJ8J = CQ1sUonj.getParent();
	if(!CQUr1JdJ8J)
	{
		CQ1sUonj.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_PatrolBomb(CQHYi6Coqhu9)
{
	
}

function onStart_appendage_PatrolBomb(CQjRRcshF)
{
	if(!CQjRRcshF)	return;
	local CQE3Sym1xGI = CQjRRcshF.getParent();
	appendage_onStart_PatrolBomb(CQjRRcshF);
	return;
}

function onEnd_appendage_PatrolBomb(CQ4LfGRD)
{
	if(!CQ4LfGRD)	return;
	
	local CQQOS3Sb1y = CQ4LfGRD.getParent();
	CQQOS3Sb1y = sq_GetCNRDObjectToActiveObject(CQQOS3Sb1y);
	if(!CQQOS3Sb1y) return;
	
	if(!CQQOS3Sb1y.isMovablePos(CQQOS3Sb1y.getXPos(), CQQOS3Sb1y.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQQOS3Sb1y,200);
	return;
}

function drawAppend_appendage_PatrolBomb(CQLtYlrfWDbU, CQlbVWTBL, CQIhrS2thWr, CQ7471Dc, CQrZIkW868)
{
	if(!CQLtYlrfWDbU) return;
	local CQCPlw8OoeRZ = CQLtYlrfWDbU.getParent();
	if(!CQCPlw8OoeRZ)
	{
		CQLtYlrfWDbU.setValid(false);
		return;
	}
	
	return;
}
