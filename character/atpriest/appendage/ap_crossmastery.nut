
function sq_AddFunctionName(CQakqODeYCH)
{
	CQakqODeYCH.sq_AddFunctionName("drawAppend", "drawAppend_appendage_CrossMastery")
	CQakqODeYCH.sq_AddFunctionName("proc", "proc_appendage_CrossMastery")
	CQakqODeYCH.sq_AddFunctionName("onStart", "onStart_appendage_CrossMastery")
	CQakqODeYCH.sq_AddFunctionName("onEnd", "onEnd_appendage_CrossMastery")
	CQakqODeYCH.sq_AddFunctionName("isEnd", "isEnd_appendage_CrossMastery")
}

function proc_appendage_CrossMastery(CQ5T3VY7)
{
	if(!CQ5T3VY7)	return;
	local CQw7pR7Zhr = CQ5T3VY7.getParent();
	if(!CQw7pR7Zhr)
	{
		CQ5T3VY7.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_CrossMastery(CQZVhmKaAZrV)
{
	
}

function onStart_appendage_CrossMastery(CQzDFaoT6)
{
	if(!CQzDFaoT6)	return;
	local CQOogXv4maE = CQzDFaoT6.getParent();
	appendage_onStart_CrossMastery(CQzDFaoT6);
	return;
}

function onEnd_appendage_CrossMastery(CQ8qFd8a)
{
	if(!CQ8qFd8a)	return;
	
	local CQWlbbOmzj = CQ8qFd8a.getParent();
	CQWlbbOmzj = sq_GetCNRDObjectToActiveObject(CQWlbbOmzj);
	if(!CQWlbbOmzj) return;
	sq_SimpleMoveToNearMovablePos(CQWlbbOmzj, 800);
	return;
}

function isEnd_appendage_CrossMastery(CQV8NpQhEoxU)
{
	if(!CQV8NpQhEoxU) return false;
	local CQYNtKhHf = CQV8NpQhEoxU.getTimer().Get();
	return false;
}

function drawAppend_appendage_CrossMastery(CQSG97Nirgq, CQfEPYPb, CQuwxuwMvB, CQMxOH4SOY8I, CQndz5Gtj)
{
	if(!CQSG97Nirgq) return;
	local CQGMZzyduCk = CQSG97Nirgq.getParent();
	if(!CQGMZzyduCk)
	{
		CQSG97Nirgq.setValid(false);
		return;
	}
	
	return;
}
