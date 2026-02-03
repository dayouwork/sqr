
function sq_AddFunctionName(CQxaaGvYQBl)
{
	CQxaaGvYQBl.sq_AddFunctionName("drawAppend", "drawAppend_appendage_RosaryWildShot")
	CQxaaGvYQBl.sq_AddFunctionName("proc", "proc_appendage_RosaryWildShot")
	CQxaaGvYQBl.sq_AddFunctionName("onStart", "onStart_appendage_RosaryWildShot")
	CQxaaGvYQBl.sq_AddFunctionName("onEnd", "onEnd_appendage_RosaryWildShot")
	CQxaaGvYQBl.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_RosaryWildShot")
}

function appendage_onStart_RosaryWildShot(CQPek4V9)
{
	
}

function onVaildTimeEnd_appendage_RosaryWildShot(CQ9cJzIPcP)
{
	if(!CQ9cJzIPcP) return;

	local CQtfmWqrs7Nw = CQ9cJzIPcP.getParent();
	local CQB11Dgzg = CQ9cJzIPcP.getSource();

	if(!CQB11Dgzg || !CQtfmWqrs7Nw) {
		CQ9cJzIPcP.setValid(false);
		return;
	}

}

function proc_appendage_RosaryWildShot(CQRJi2BZtI6)
{
	if(!CQRJi2BZtI6)	return;
	local CQis1kOsZ5 = CQRJi2BZtI6.getParent();
	if(!CQis1kOsZ5)
	{
		CQRJi2BZtI6.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_RosaryWildShot(CQ1rielQnqgX)
{
	if(!CQ1rielQnqgX)	return;
	local CQUYRA44A = CQ1rielQnqgX.getParent();
	appendage_onStart_RosaryWildShot(CQ1rielQnqgX);
	return;
}

function onEnd_appendage_RosaryWildShot(CQHgSNGJT3c)
{
	if(!CQHgSNGJT3c)	return;
	
	local CQj3Yhyp = CQHgSNGJT3c.getParent();
	CQj3Yhyp = sq_GetCNRDObjectToActiveObject(CQj3Yhyp);
	if(!CQj3Yhyp) return;
	
	if(!CQj3Yhyp.isMovablePos(CQj3Yhyp.getXPos(), CQj3Yhyp.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQj3Yhyp,200);
	return;
}

function drawAppend_appendage_RosaryWildShot(CQELVqxhBF, CQ4OWI51w12b, CQQt8VEoH, CQLyrfnnfS9, CQln7Udf)
{
	if(!CQELVqxhBF) return;
	local CQIjIaXD3Y = CQELVqxhBF.getParent();
	if(!CQIjIaXD3Y)
	{
		CQELVqxhBF.setValid(false);
		return;
	}
	
	return;
}
