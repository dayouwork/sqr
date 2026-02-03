
function sq_AddFunctionName(CQgtQY4bIr1)
{
	CQgtQY4bIr1.sq_AddFunctionName("proc", "proc_appendage_MagicSwordShoot")
	CQgtQY4bIr1.sq_AddFunctionName("onStart", "onStart_appendage_MagicSwordShoot")
	CQgtQY4bIr1.sq_AddFunctionName("onEnd", "onEnd_appendage_MagicSwordShoot")
	CQgtQY4bIr1.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MagicSwordShoot")
}

function onVaildTimeEnd_appendage_MagicSwordShoot(CQob4uGfhZyu9)
{
	if(!CQob4uGfhZyu9) return;

	local CQ2hEHyDy6 = CQob4uGfhZyu9.getParent();
	local CQm4h4xt6wsw = CQob4uGfhZyu9.getSource();

	if(!CQm4h4xt6wsw || !CQ2hEHyDy6) {
		CQob4uGfhZyu9.setValid(false);
		return;
	}

}

function proc_appendage_MagicSwordShoot(CQJZGz5cmKkc5A)
{
	if(!CQJZGz5cmKkc5A)	return;
	local CQkPntEVD4G = CQJZGz5cmKkc5A.getParent();
	local CQwAMDnPzmv46 = CQJZGz5cmKkc5A.getSource();
	if(!CQwAMDnPzmv46 || !CQkPntEVD4G) {
		CQJZGz5cmKkc5A.setValid(false);
		return;
	}
	if(CQwAMDnPzmv46.getState() == 11)
	{
		CQJZGz5cmKkc5A.setValid(false);
		return;
	}
	
	local CQZub2dxEHCX = sq_GetDistancePos(CQwAMDnPzmv46.getXPos(), CQwAMDnPzmv46.getDirection(), 225);
	sq_SetCurrentPos(CQkPntEVD4G, CQZub2dxEHCX, CQwAMDnPzmv46.getYPos() - 1, CQkPntEVD4G.getZPos());
	
	return;
}


function onStart_appendage_MagicSwordShoot(CQzUNTX7MgeSC2)
{
	if(!CQzUNTX7MgeSC2)	return;
	local CQOkyeaZrn4 = CQzUNTX7MgeSC2.getParent();
	
	return;
}

function onEnd_appendage_MagicSwordShoot(CQ86dAmwJDowV)
{
	if(!CQ86dAmwJDowV)	return;
	
	local CQWCAM1Tvf = CQ86dAmwJDowV.getParent();
	CQWCAM1Tvf = sq_GetCNRDObjectToActiveObject(CQWCAM1Tvf);
	if(!CQWCAM1Tvf) return;
	
	if(!CQWCAM1Tvf.isMovablePos(CQWCAM1Tvf.getXPos(), CQWCAM1Tvf.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQWCAM1Tvf,200);
	return;
}
