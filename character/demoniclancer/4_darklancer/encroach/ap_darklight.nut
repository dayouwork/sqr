
function sq_AddFunctionName(CQI9Zk2)
{
	CQI9Zk2.sq_AddFunctionName("proc", "proc_appendage_DarkLightTarget")
	CQI9Zk2.sq_AddFunctionName("onStart", "onStart_appendage_DarkLightTarget")
	CQI9Zk2.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkLightTarget")
	CQI9Zk2.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DarkLightTarget")
}

function onVaildTimeEnd_appendage_DarkLightTarget(CQ7NweiTy)
{
	if(!CQ7NweiTy) return;

	local CQrM5PY4Xfp = CQ7NweiTy.getParent();
	local CQCHaN7H = CQ7NweiTy.getSource();

	if(!CQCHaN7H || !CQrM5PY4Xfp) {
		CQ7NweiTy.setValid(false);
		return;
	}

}

function proc_appendage_DarkLightTarget(CQcakhKmSV)
{
	if(!CQcakhKmSV)	return;
	local CQAeEqo = CQcakhKmSV.getParent();
	if(!CQAeEqo)
	{
		CQcakhKmSV.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarkLightTarget(CQdcjIvMq)
{
	if(!CQdcjIvMq)	return;
	local CQyfHVViNZm = CQdcjIvMq.getParent();
	
	return;
}

function onEnd_appendage_DarkLightTarget(CQN1UfIb)
{
	if(!CQN1UfIb)	return;
	destroyObjectByVar(CQN1UfIb, "Pool");
	local CQbJMUqfJw = CQN1UfIb.getParent();
	CQbJMUqfJw = sq_GetCNRDObjectToActiveObject(CQbJMUqfJw);
	if(!CQbJMUqfJw) return;
	
	if(!CQbJMUqfJw.isMovablePos(CQbJMUqfJw.getXPos(), CQbJMUqfJw.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQbJMUqfJw,200);
	return;
}
