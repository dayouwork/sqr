
function sq_AddFunctionName(CQ8nF5h4E4ISJ)
{
	CQ8nF5h4E4ISJ.sq_AddFunctionName("proc", "proc_appendage_TwoHandWeapon")
	CQ8nF5h4E4ISJ.sq_AddFunctionName("onStart", "onStart_appendage_TwoHandWeapon")
	CQ8nF5h4E4ISJ.sq_AddFunctionName("onEnd", "onEnd_appendage_TwoHandWeapon")
	CQ8nF5h4E4ISJ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_TwoHandWeapon")
}

function onVaildTimeEnd_appendage_TwoHandWeapon(CQWUbxNJfT)
{
	if(!CQWUbxNJfT) return;

	local CQVkNtPorEHQ = CQWUbxNJfT.getParent();
	local CQY6bFwhK2bcDv = CQWUbxNJfT.getSource();

	if(!CQY6bFwhK2bcDv || !CQVkNtPorEHQ) {
		CQWUbxNJfT.setValid(false);
		return;
	}

}

function proc_appendage_TwoHandWeapon(CQSCN3j1bnV)
{
	if(!CQSCN3j1bnV)	return;
	local CQfStTGiPoe3o = CQSCN3j1bnV.getParent();
	local CQui9rub5M = CQSCN3j1bnV.getSource();
	if(!CQui9rub5M || !CQfStTGiPoe3o) {
		CQSCN3j1bnV.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_TwoHandWeapon(CQMmPAcfivpS)
{
	if(!CQMmPAcfivpS)	return;
	local CQnTxM6DVARFtd = CQMmPAcfivpS.getParent();
	
	return;
}

function onEnd_appendage_TwoHandWeapon(CQG7XjJtlBA)
{
	if(!CQG7XjJtlBA)	return;
	
	local CQhBwQicGcxry = CQG7XjJtlBA.getParent();
	CQhBwQicGcxry = sq_GetCNRDObjectToActiveObject(CQhBwQicGcxry);
	if(!CQhBwQicGcxry) return;
	
	if(!CQhBwQicGcxry.isMovablePos(CQhBwQicGcxry.getXPos(), CQhBwQicGcxry.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQhBwQicGcxry,200);
	return;
}
