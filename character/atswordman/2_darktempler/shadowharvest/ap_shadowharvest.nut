
function sq_AddFunctionName(CQcV1RT4Bxff9)
{
	CQcV1RT4Bxff9.sq_AddFunctionName("proc", "proc_appendage_ShadowHarvest")
	CQcV1RT4Bxff9.sq_AddFunctionName("onStart", "onStart_appendage_ShadowHarvest")
	CQcV1RT4Bxff9.sq_AddFunctionName("onEnd", "onEnd_appendage_ShadowHarvest")
	CQcV1RT4Bxff9.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ShadowHarvest")
	CQcV1RT4Bxff9.sq_AddFunctionName("onStartMap", "onStartMap_appendage_ShadowHarvest")
}

function onStartMap_appendage_ShadowHarvest(CQyKPD2nHgMR)
{
	if(!CQyKPD2nHgMR) return;

	CQyKPD2nHgMR.setValid(false);
	return;
}

function onVaildTimeEnd_appendage_ShadowHarvest(CQHF7ftFkk)
{
	if(!CQHF7ftFkk) return;

	local CQ7I9XVD8Ly = CQHF7ftFkk.getParent();
	local CQa5Iugyuyu = CQHF7ftFkk.getSource();

	if(!CQa5Iugyuyu || !CQ7I9XVD8Ly) {
		CQHF7ftFkk.setValid(false);
		return;
	}

}

function proc_appendage_ShadowHarvest(CQ5XlHBf7V96g)
{
	if(!CQ5XlHBf7V96g)	return;
	local CQwAL4OBqc = CQ5XlHBf7V96g.getParent();
	local CQZuqzQAFWkG = CQ5XlHBf7V96g.getSource();
	if(!CQZuqzQAFWkG || !CQwAL4OBqc) {
		CQ5XlHBf7V96g.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ShadowHarvest(CQzm3t4cxXGa9g)
{
	if(!CQzm3t4cxXGa9g)	return;
	local CQITpDG8azb = CQzm3t4cxXGa9g.getParent();
	
	return;
}

function onEnd_appendage_ShadowHarvest(CQ77h2yX1sVy)
{
	if(!CQ77h2yX1sVy)	return;
	
	local CQr8pkxeWLeU5V = CQ77h2yX1sVy.getParent();
	CQr8pkxeWLeU5V = sq_GetCNRDObjectToActiveObject(CQr8pkxeWLeU5V);
	if(!CQr8pkxeWLeU5V) return;
	
	if(!CQr8pkxeWLeU5V.isMovablePos(CQr8pkxeWLeU5V.getXPos(), CQr8pkxeWLeU5V.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQr8pkxeWLeU5V,200);
	return;
}
