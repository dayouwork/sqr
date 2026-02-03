
function sq_AddFunctionName(CQHLklgy)
{
	CQHLklgy.sq_AddFunctionName("drawAppend", "drawAppend_appendage_CrossOfPunishment")
	CQHLklgy.sq_AddFunctionName("proc", "proc_appendage_CrossOfPunishment")
	CQHLklgy.sq_AddFunctionName("onStart", "onStart_appendage_CrossOfPunishment")
	CQHLklgy.sq_AddFunctionName("onEnd", "onEnd_appendage_CrossOfPunishment")
	CQHLklgy.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_CrossOfPunishment")
}

function onVaildTimeEnd_appendage_CrossOfPunishment(CQjOJrBfrF)
{
	if(!CQjOJrBfrF) return;

	local CQEtmSOVKfum = CQjOJrBfrF.getParent();
	local CQ4bJ1lPb = CQjOJrBfrF.getSource();

	if(!CQ4bJ1lPb || !CQEtmSOVKfum) {
		CQjOJrBfrF.setValid(false);
		return;
	}

}

function proc_appendage_CrossOfPunishment(CQQhUj3cPSO)
{
	if(!CQQhUj3cPSO)	return;
	local CQL41wG7 = CQQhUj3cPSO.getParent();
	if(!CQL41wG7)
	{
		CQQhUj3cPSO.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_CrossOfPunishment(CQlZiOyZir)
{
	
}

function onStart_appendage_CrossOfPunishment(CQIPRBxeCZbP)
{
	if(!CQIPRBxeCZbP)	return;
	local CQ7yDg5TT = CQIPRBxeCZbP.getParent();
	appendage_onStart_CrossOfPunishment(CQIPRBxeCZbP);
	return;
}

function onEnd_appendage_CrossOfPunishment(CQrnYmE4Fwr)
{
	if(!CQrnYmE4Fwr)	return;
	
	local CQCjVsna = CQrnYmE4Fwr.getParent();
	CQCjVsna = sq_GetCNRDObjectToActiveObject(CQCjVsna);
	if(!CQCjVsna) return;
	
	if(!CQCjVsna.isMovablePos(CQCjVsna.getXPos(), CQCjVsna.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQCjVsna,200);
	return;
}

function drawAppend_appendage_CrossOfPunishment(CQc5YCdmwj, CQyXVdXh1, CQNArnaHYHS, CQbi7EUo, CQFmIL1ghu)
{
	if(!CQc5YCdmwj) return;
	local CQgTl8SMyFmp = CQc5YCdmwj.getParent();
	if(!CQgTl8SMyFmp)
	{
		CQc5YCdmwj.setValid(false);
		return;
	}
	
	return;
}
