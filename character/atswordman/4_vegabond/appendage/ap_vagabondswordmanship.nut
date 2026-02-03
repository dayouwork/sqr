
function sq_AddFunctionName(CQT9jsRLL48GY)
{
	CQT9jsRLL48GY.sq_AddFunctionName("proc", "proc_appendage_VagabondSwordmanShip")
	CQT9jsRLL48GY.sq_AddFunctionName("onStart", "onStart_appendage_VagabondSwordmanShip")
	CQT9jsRLL48GY.sq_AddFunctionName("onEnd", "onEnd_appendage_VagabondSwordmanShip")
	CQT9jsRLL48GY.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_VagabondSwordmanShip")
}

function onVaildTimeEnd_appendage_VagabondSwordmanShip(CQsNHXBahk)
{
	if(!CQsNHXBahk) return;

	local CQXGUdOTyEjr = CQsNHXBahk.getParent();
	local CQxE1bl462F = CQsNHXBahk.getSource();

	if(!CQxE1bl462F || !CQXGUdOTyEjr) {
		CQsNHXBahk.setValid(false);
		return;
	}

}

function proc_appendage_VagabondSwordmanShip(CQPanp3Emnvjb)
{
	if(!CQPanp3Emnvjb)	return;
	local CQ9eMLFmBi = CQPanp3Emnvjb.getParent();
	local CQtcu7thzMwV = CQPanp3Emnvjb.getSource();
	if(!CQtcu7thzMwV || !CQ9eMLFmBi) {
		CQPanp3Emnvjb.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_VagabondSwordmanShip(CQBffYzGEv3Gxg)
{
	if(!CQBffYzGEv3Gxg)	return;
	local CQv1Si4idAo = CQBffYzGEv3Gxg.getParent();
	
	return;
}

function onEnd_appendage_VagabondSwordmanShip(CQDKcHpbeVfId)
{
	if(!CQDKcHpbeVfId)	return;
	
	local CQRIC5nNJc = CQDKcHpbeVfId.getParent();
	CQRIC5nNJc = sq_GetCNRDObjectToActiveObject(CQRIC5nNJc);
	if(!CQRIC5nNJc) return;
	
	if(!CQRIC5nNJc.isMovablePos(CQRIC5nNJc.getXPos(), CQRIC5nNJc.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQRIC5nNJc,200);
	return;
}
