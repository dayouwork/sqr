
function sq_AddFunctionName(CQEEyMp3hkb3)
{
	CQEEyMp3hkb3.sq_AddFunctionName("proc", "proc_appendage_Ragnarok")
	CQEEyMp3hkb3.sq_AddFunctionName("onStart", "onStart_appendage_Ragnarok")
	CQEEyMp3hkb3.sq_AddFunctionName("onEnd", "onEnd_appendage_Ragnarok")
	CQEEyMp3hkb3.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Ragnarok")
}

function onVaildTimeEnd_appendage_Ragnarok(CQ4wNjbHypBZqB)
{
	if(!CQ4wNjbHypBZqB) return;

	local CQQxyE9o6Hr = CQ4wNjbHypBZqB.getParent();
	local CQLcdZXgUg5ol = CQ4wNjbHypBZqB.getSource();

	if(!CQLcdZXgUg5ol || !CQQxyE9o6Hr) {
		CQ4wNjbHypBZqB.setValid(false);
		return;
	}

}

function proc_appendage_Ragnarok(CQlfA9wMSi)
{
	if(!CQlfA9wMSi)	return;
	local CQI2xvjilNRc = CQlfA9wMSi.getParent();
	local CQ7KXoMvpfSRjA = CQlfA9wMSi.getSource();
	if(!CQ7KXoMvpfSRjA || !CQI2xvjilNRc) {
		CQlfA9wMSi.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Ragnarok(CQcIeJAddtx3c)
{
	if(!CQcIeJAddtx3c)	return;
	local CQAW66eSeV = CQcIeJAddtx3c.getParent();
	
	return;
}

function onEnd_appendage_Ragnarok(CQdvecktJxmS)
{
	if(!CQdvecktJxmS)	return;
	
	local CQyg5yHxvr1o6g = CQdvecktJxmS.getParent();
	CQyg5yHxvr1o6g = sq_GetCNRDObjectToActiveObject(CQyg5yHxvr1o6g);
	if(!CQyg5yHxvr1o6g) return;
	
	if(!CQyg5yHxvr1o6g.isMovablePos(CQyg5yHxvr1o6g.getXPos(), CQyg5yHxvr1o6g.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQyg5yHxvr1o6g,200);
	return;
}
