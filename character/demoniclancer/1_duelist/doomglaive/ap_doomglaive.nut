
function sq_AddFunctionName(CQGiPZEE)
{
	CQGiPZEE.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DoomGlaive")
	CQGiPZEE.sq_AddFunctionName("proc", "proc_appendage_DoomGlaive")
	CQGiPZEE.sq_AddFunctionName("onStart", "onStart_appendage_DoomGlaive")
	CQGiPZEE.sq_AddFunctionName("onEnd", "onEnd_appendage_DoomGlaive")
	CQGiPZEE.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DoomGlaive")
}

function onVaildTimeEnd_appendage_DoomGlaive(CQhmx8nj63)
{
	if(!CQhmx8nj63) return;

	local CQqTPvN = CQhmx8nj63.getParent();
	local CQK7xoPGBGa = CQhmx8nj63.getSource();

	if(!CQK7xoPGBGa || !CQqTPvN) {
		CQhmx8nj63.setValid(false);
		return;
	}

}

function proc_appendage_DoomGlaive(CQTVZJwn)
{
	if(!CQTVZJwn)	return;
	local CQsDw6jRHb = CQTVZJwn.getParent();
	if(!CQsDw6jRHb)
	{
		CQTVZJwn.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DoomGlaive(CQ6o5cM)
{
	if(!CQ6o5cM)	return;
	local CQeqayAur = CQ6o5cM.getParent();
	appendage_onStart_DoomGlaive(CQ6o5cM);
	return;
}

function onEnd_appendage_DoomGlaive(CQXlkGcY3YQ)
{
	if(!CQXlkGcY3YQ)	return;
	
	local CQx9H369 = CQXlkGcY3YQ.getParent();
	CQx9H369 = sq_GetCNRDObjectToActiveObject(CQx9H369);
	if(!CQx9H369) return;
	
	if(!CQx9H369.isMovablePos(CQx9H369.getXPos(), CQx9H369.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQx9H369,200);
	return;
}

function drawAppend_appendage_DoomGlaive(CQPNjlJAX8, CQ9GHWi, CQtEUSYzi, CQBwM17X75T, CQvxukKs)
{
	if(!CQPNjlJAX8) return;
	local CQDdfwmQFJ = CQPNjlJAX8.getParent();
	if(!CQDdfwmQFJ)
	{
		CQPNjlJAX8.setValid(false);
		return;
	}
	
	return;
}
