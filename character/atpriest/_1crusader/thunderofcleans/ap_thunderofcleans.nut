
function sq_AddFunctionName(CQDmYhJNRkpG)
{
	CQDmYhJNRkpG.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ThunderOfCleans")
	CQDmYhJNRkpG.sq_AddFunctionName("proc", "proc_appendage_ThunderOfCleans")
	CQDmYhJNRkpG.sq_AddFunctionName("onStart", "onStart_appendage_ThunderOfCleans")
	CQDmYhJNRkpG.sq_AddFunctionName("onEnd", "onEnd_appendage_ThunderOfCleans")
	CQDmYhJNRkpG.sq_AddFunctionName("isEnd", "isEnd_appendage_ThunderOfCleans")
}

function proc_appendage_ThunderOfCleans(CQ1d5GixjNq)
{
	if(!CQ1d5GixjNq)	return;
	local CQT7qg8rag = CQ1d5GixjNq.getParent();
	if(!CQT7qg8rag)
	{
		CQ1d5GixjNq.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ThunderOfCleans(CQtRwVrIYG)
{
	if(!CQtRwVrIYG)	return;
	local CQ7y3oDwMr = CQtRwVrIYG.getParent();
	
	return;
}

function onEnd_appendage_ThunderOfCleans(CQrnpKW6cZiX)
{
	if(!CQrnpKW6cZiX)	return;
	
	local CQCjh7lLs = CQrnpKW6cZiX.getParent();
	CQCjh7lLs = sq_GetCNRDObjectToActiveObject(CQCjh7lLs);
	if(!CQCjh7lLs) return;
	sq_SimpleMoveToNearMovablePos(CQCjh7lLs, 800);
	return;
}

function isEnd_appendage_ThunderOfCleans(CQc5Fc4QgwO)
{
	if(!CQc5Fc4QgwO) return false;
	local CQAXbupk = CQc5Fc4QgwO.getTimer().Get();
	return false;
}

function drawAppend_appendage_ThunderOfCleans(CQdANGb35j, CQyub49pnmnR, CQNUNzZUA, CQbktWEgTgr, CQF69DnF)
{
	if(!CQdANGb35j) return;
	local CQgCP2NuBD = CQdANGb35j.getParent();
	if(!CQgCP2NuBD)
	{
		CQdANGb35j.setValid(false);
		return;
	}
	
	return;
}
