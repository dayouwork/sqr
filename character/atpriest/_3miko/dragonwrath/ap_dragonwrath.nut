
function sq_AddFunctionName(CQ5Ffetiij)
{
	CQ5Ffetiij.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DragonWrath")
	CQ5Ffetiij.sq_AddFunctionName("proc", "proc_appendage_DragonWrath")
	CQ5Ffetiij.sq_AddFunctionName("onStart", "onStart_appendage_DragonWrath")
	CQ5Ffetiij.sq_AddFunctionName("onEnd", "onEnd_appendage_DragonWrath")
	CQ5Ffetiij.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DragonWrath")
}

function onVaildTimeEnd_appendage_DragonWrath(CQwpSA8vVoZG)
{
	if(!CQwpSA8vVoZG) return;

	local CQOQcMZNQMq = CQwpSA8vVoZG.getParent();
	local CQ8zChES = CQwpSA8vVoZG.getSource();

	if(!CQ8zChES || !CQOQcMZNQMq) {
		CQwpSA8vVoZG.setValid(false);
		return;
	}

}

function proc_appendage_DragonWrath(CQW9rQntdu)
{
	if(!CQW9rQntdu)	return;
	local CQVN7Id9sB9j = CQW9rQntdu.getParent();
	if(!CQVN7Id9sB9j)
	{
		CQW9rQntdu.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DragonWrath(CQYGsVXC2)
{
	if(!CQYGsVXC2)	return;
	local CQSH6RwWttm = CQYGsVXC2.getParent();
	appendage_onStart_DragonWrath(CQYGsVXC2);
	return;
}

function onEnd_appendage_DragonWrath(CQfasUjz)
{
	if(!CQfasUjz)	return;
	
	local CQueTaM6jz = CQfasUjz.getParent();
	CQueTaM6jz = sq_GetCNRDObjectToActiveObject(CQueTaM6jz);
	if(!CQueTaM6jz) return;
	
	if(!CQueTaM6jz.isMovablePos(CQueTaM6jz.getXPos(), CQueTaM6jz.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQueTaM6jz,200);
	return;
}

function drawAppend_appendage_DragonWrath(CQMcKXAIAs8r, CQnRm9rQ6, CQG22bTkmTk, CQgKooJKBEG6, CQoIgKipz)
{
	if(!CQMcKXAIAs8r) return;
	local CQ2Wo7YUEjC = CQMcKXAIAs8r.getParent();
	if(!CQ2Wo7YUEjC)
	{
		CQMcKXAIAs8r.setValid(false);
		return;
	}
	
	return;
}
