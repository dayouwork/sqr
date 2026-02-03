
function sq_AddFunctionName(CQRKLanKWBM)
{
	CQRKLanKWBM.sq_AddFunctionName("proc", "proc_appendage_ShakerBlast")
	CQRKLanKWBM.sq_AddFunctionName("onStart", "onStart_appendage_ShakerBlast")
	CQRKLanKWBM.sq_AddFunctionName("onEnd", "onEnd_appendage_ShakerBlast")
	CQRKLanKWBM.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ShakerBlast")
}

function onVaildTimeEnd_appendage_ShakerBlast(CQUIQXNELc)
{
	if(!CQUIQXNELc) return;

	local CQHW49PUhO7v = CQUIQXNELc.getParent();
	local CQjvEbw2ACahkD = CQUIQXNELc.getSource();

	if(!CQjvEbw2ACahkD || !CQHW49PUhO7v) {
		CQUIQXNELc.setValid(false);
		return;
	}

}

function proc_appendage_ShakerBlast(CQEg4pjG6zh)
{
	if(!CQEg4pjG6zh)	return;
	local CQ44pKMumsFVT = CQEg4pjG6zh.getParent();
	local CQqZh7ARVL = CQEg4pjG6zh.getSource();
	if(!CQqZh7ARVL || !CQ44pKMumsFVT) {
		CQEg4pjG6zh.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ShakerBlast(CQKPGYxNlTX)
{
	if(!CQKPGYxNlTX)	return;
	local CQTynu5yGEQrg = CQKPGYxNlTX.getParent();
	
	return;
}

function onEnd_appendage_ShakerBlast(CQsnMHJYd2)
{
	if(!CQsnMHJYd2)	return;
	
	local CQ6jy4i9ehin = CQsnMHJYd2.getParent();
	CQ6jy4i9ehin = sq_GetCNRDObjectToActiveObject(CQ6jy4i9ehin);
	if(!CQ6jy4i9ehin) return;
	
	if(!CQ6jy4i9ehin.isMovablePos(CQ6jy4i9ehin.getXPos(), CQ6jy4i9ehin.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ6jy4i9ehin,200);
	return;
}
