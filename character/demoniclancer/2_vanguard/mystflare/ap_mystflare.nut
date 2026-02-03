
function sq_AddFunctionName(CQbSsq8LQ6o)
{
	CQbSsq8LQ6o.sq_AddFunctionName("proc", "proc_appendage_MystFlare")
	CQbSsq8LQ6o.sq_AddFunctionName("onStart", "onStart_appendage_MystFlare")
	CQbSsq8LQ6o.sq_AddFunctionName("onEnd", "onEnd_appendage_MystFlare")
	CQbSsq8LQ6o.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MystFlare")
}

function onVaildTimeEnd_appendage_MystFlare(CQFiTsLQ)
{
	if(!CQFiTsLQ) return;

	local CQgmKCqk9K = CQFiTsLQ.getParent();
	local CQoTqfg = CQFiTsLQ.getSource();

	if(!CQoTqfg || !CQgmKCqk9K) {
		CQFiTsLQ.setValid(false);
		return;
	}

}

function proc_appendage_MystFlare(CQ272nBp1)
{
	if(!CQ272nBp1)	return;
	local CQmVoEOUYGU = CQ272nBp1.getParent();
	local CQJD2ZQ2 = CQ272nBp1.getSource();
	
	if(!CQmVoEOUYGU || !CQJD2ZQ2)
	{
		CQ272nBp1.setValid(false);
		return;
	}
	
	if(CQJD2ZQ2.isObjectType(273))
	{
		CQJD2ZQ2 = sq_GetCNRDObjectToSQRCharacter(CQJD2ZQ2);
		if(!CQJD2ZQ2 || CQJD2ZQ2.getState() != STATE_MYSTFLARE)
			CQ272nBp1.setValid(false);
	}
	else if(CQJD2ZQ2.isObjectType(33))
	{
		if(CQJD2ZQ2.getState() != 11)
			CQ272nBp1.setValid(false);
	}
	
	return;
}

function onStart_appendage_MystFlare(CQkoo8hGhu)
{
	if(!CQkoo8hGhu)	return;
	local CQwqgvGuy = CQkoo8hGhu.getParent();
	
	return;
}

function onEnd_appendage_MystFlare(CQZzDDyR6da)
{
	if(!CQZzDDyR6da)	return;
	
	local CQzxv2xN = CQZzDDyR6da.getParent();
	CQzxv2xN = sq_GetCNRDObjectToActiveObject(CQzxv2xN);
	if(!CQzxv2xN) return;
	
	if(!CQzxv2xN.isMovablePos(CQzxv2xN.getXPos(), CQzxv2xN.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQzxv2xN,200);
	return;
}
