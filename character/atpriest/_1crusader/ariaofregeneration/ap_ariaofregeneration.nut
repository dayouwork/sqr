
function sq_AddFunctionName(CQRrnIZOA)
{
	CQRrnIZOA.sq_AddFunctionName("drawAppend", "drawAppend_appendage_AriaOfRegeneration")
	CQRrnIZOA.sq_AddFunctionName("proc", "proc_appendage_AriaOfRegeneration")
	CQRrnIZOA.sq_AddFunctionName("onStart", "onStart_appendage_AriaOfRegeneration")
	CQRrnIZOA.sq_AddFunctionName("onEnd", "onEnd_appendage_AriaOfRegeneration")
	CQRrnIZOA.sq_AddFunctionName("isEnd", "isEnd_appendage_AriaOfRegeneration")
}

function proc_appendage_AriaOfRegeneration(CQiYMVEx5wJ)
{
	if(!CQiYMVEx5wJ)	return;
	local CQ1gyfn7 = CQiYMVEx5wJ.getParent();
	if(!CQ1gyfn7)
	{
		CQiYMVEx5wJ.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_AriaOfRegeneration(CQU3dUfLV5)
{
	
}

function onStart_appendage_AriaOfRegeneration(CQHLyaCwlqru)
{
	if(!CQHLyaCwlqru)	return;
	local CQjOdZeTG = CQHLyaCwlqru.getParent();
	appendage_onStart_AriaOfRegeneration(CQHLyaCwlqru);
	return;
}

function onEnd_appendage_AriaOfRegeneration(CQEtA9k3d2E)
{
	if(!CQEtA9k3d2E)	return;
	
	local CQ4bxv1E = CQEtA9k3d2E.getParent();
	CQ4bxv1E = sq_GetCNRDObjectToActiveObject(CQ4bxv1E);
	if(!CQ4bxv1E) return;
	sq_SimpleMoveToNearMovablePos(CQ4bxv1E, 800);
	return;
}

function isEnd_appendage_AriaOfRegeneration(CQlhXoSm2FS1)
{
	if(!CQlhXoSm2FS1) return false;
	local CQI4eKrhv = CQlhXoSm2FS1.getTimer().Get();
	return false;
}

function drawAppend_appendage_AriaOfRegeneration(CQ7Z66TGZbZ, CQrXacJi, CQCA5uigu9, CQcuaGvN6cyw, CQAUk48Sm)
{
	if(!CQ7Z66TGZbZ) return;
	local CQdkJlLvB7I = CQ7Z66TGZbZ.getParent();
	if(!CQdkJlLvB7I)
	{
		CQ7Z66TGZbZ.setValid(false);
		return;
	}
	
	return;
}
