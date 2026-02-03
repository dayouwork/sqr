
function sq_AddFunctionName(CQJ5o3N1BMH)
{
	CQJ5o3N1BMH.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ViolentAssault")
	CQJ5o3N1BMH.sq_AddFunctionName("proc", "proc_appendage_ViolentAssault")
	CQJ5o3N1BMH.sq_AddFunctionName("onStart", "onStart_appendage_ViolentAssault")
	CQJ5o3N1BMH.sq_AddFunctionName("onEnd", "onEnd_appendage_ViolentAssault")
	CQJ5o3N1BMH.sq_AddFunctionName("isEnd", "isEnd_appendage_ViolentAssault")
}

function proc_appendage_ViolentAssault(CQk6gTPD)
{
	if(!CQk6gTPD)	return;
	local CQaCFrwyHy = CQk6gTPD.getParent();
	if(!CQaCFrwyHy)
	{
		CQk6gTPD.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_ViolentAssault(CQ5SbSjffVrE)
{
	
}

function onStart_appendage_ViolentAssault(CQwiBMHVI)
{
	if(!CQwiBMHVI)	return;
	local CQZmtjuP3Wp = CQwiBMHVI.getParent();
	appendage_onStart_ViolentAssault(CQwiBMHVI);
	return;
}

function onEnd_appendage_ViolentAssault(CQzT9Qcc)
{
	if(!CQzT9Qcc)	return;
	
	local CQO7PO67Zl = CQzT9Qcc.getParent();
	CQO7PO67Zl = sq_GetCNRDObjectToActiveObject(CQO7PO67Zl);
	if(!CQO7PO67Zl) return;
	sq_SimpleMoveToNearMovablePos(CQO7PO67Zl, 800);
	return;
}

function isEnd_appendage_ViolentAssault(CQ8V9BJZjsx8)
{
	if(!CQ8V9BJZjsx8) return false;
	local CQWDORieu = CQ8V9BJZjsx8.getTimer().Get();
	return false;
}

function drawAppend_appendage_ViolentAssault(CQVozmfT7kq, CQYqZsCL, CQSlwXsaN2, CQf84dmqxh8n, CQuNEng3a)
{
	if(!CQVozmfT7kq) return;
	local CQNGjpBHRMk = CQVozmfT7kq.getParent();
	if(!CQNGjpBHRMk)
	{
		CQVozmfT7kq.setValid(false);
		return;
	}
	
	return;
}
