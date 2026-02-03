
function sq_AddFunctionName(CQ2OiV4Tb9kMQb)
{
	CQ2OiV4Tb9kMQb.sq_AddFunctionName("proc", "proc_appendage_DevilSwordTech")
	CQ2OiV4Tb9kMQb.sq_AddFunctionName("onStart", "onStart_appendage_DevilSwordTech")
	CQ2OiV4Tb9kMQb.sq_AddFunctionName("onEnd", "onEnd_appendage_DevilSwordTech")
	CQ2OiV4Tb9kMQb.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DevilSwordTech")
}

function onVaildTimeEnd_appendage_DevilSwordTech(CQmtRfp4PcG)
{
	if(!CQmtRfp4PcG) return;

	local CQJbiUbE5ObOw = CQmtRfp4PcG.getParent();
	local CQkhRa9mi7 = CQmtRfp4PcG.getSource();

	if(!CQkhRa9mi7 || !CQJbiUbE5ObOw) {
		CQmtRfp4PcG.setValid(false);
		return;
	}

}

function proc_appendage_DevilSwordTech(CQa5SZZhVweU)
{
	if(!CQa5SZZhVweU)	return;
	local CQ5XY9EGqs4lUf = CQa5SZZhVweU.getParent();
	local CQwAVbniF5p = CQa5SZZhVweU.getSource();
	if(!CQwAVbniF5p || !CQ5XY9EGqs4lUf) {
		CQa5SZZhVweU.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DevilSwordTech(CQZuWoNg9qRMk)
{
	if(!CQZuWoNg9qRMk)	return;
	local CQzU8KPNaH = CQZuWoNg9qRMk.getParent();
	
	return;
}

function onEnd_appendage_DevilSwordTech(CQOkr7eS12zO)
{
	if(!CQOkr7eS12zO)	return;
	
	local CQ867ckvYULyRd = CQOkr7eS12zO.getParent();
	CQ867ckvYULyRd = sq_GetCNRDObjectToActiveObject(CQ867ckvYULyRd);
	if(!CQ867ckvYULyRd) return;
	
	if(!CQ867ckvYULyRd.isMovablePos(CQ867ckvYULyRd.getXPos(), CQ867ckvYULyRd.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ867ckvYULyRd,200);
	return;
}
