
function sq_AddFunctionName(CQWExdRBz)
{
	CQWExdRBz.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PourEssence")
	CQWExdRBz.sq_AddFunctionName("proc", "proc_appendage_PourEssence")
	CQWExdRBz.sq_AddFunctionName("onStart", "onStart_appendage_PourEssence")
	CQWExdRBz.sq_AddFunctionName("onEnd", "onEnd_appendage_PourEssence")
	CQWExdRBz.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PourEssence")
}

function onVaildTimeEnd_appendage_PourEssence(CQVePnVAH4J)
{
	if(!CQVePnVAH4J) return;

	local CQYcxpIW = CQVePnVAH4J.getParent();
	local CQSfXLQ8rp = CQVePnVAH4J.getSource();

	if(!CQSfXLQ8rp || !CQYcxpIW) {
		CQVePnVAH4J.setValid(false);
		return;
	}

}

function proc_appendage_PourEssence(CQfRe7hX32WZ)
{
	if(!CQfRe7hX32WZ)	return;
	local CQu25YNrb = CQfRe7hX32WZ.getParent();
	if(!CQu25YNrb)
	{
		CQfRe7hX32WZ.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_PourEssence(CQMKaitlZDE)
{
	
}

function onStart_appendage_PourEssence(CQnIkHz5)
{
	if(!CQnIkHz5)	return;
	local CQGWJ54suv = CQnIkHz5.getParent();
	appendage_onStart_PourEssence(CQnIkHz5);
	return;
}

function onEnd_appendage_PourEssence(CQhvkxGq7Acf)
{
	if(!CQhvkxGq7Acf)	return;
	
	local CQpgHtyjq = CQhvkxGq7Acf.getParent();
	CQpgHtyjq = sq_GetCNRDObjectToActiveObject(CQpgHtyjq);
	if(!CQpgHtyjq) return;
	
	if(!CQpgHtyjq.isMovablePos(CQpgHtyjq.getXPos(), CQpgHtyjq.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQpgHtyjq,200);
	return;
}

function drawAppend_appendage_PourEssence(CQK3UFxJFcQ, CQTL13ZpxO, CQsOiTana6uF, CQ6tRrU11, CQenSAfFWsO)
{
	if(!CQK3UFxJFcQ) return;
	local CQXjYMCy = CQK3UFxJFcQ.getParent();
	if(!CQXjYMCy)
	{
		CQK3UFxJFcQ.setValid(false);
		return;
	}
	
	return;
}
