
function sq_AddFunctionName(CQ3h3WEzftGFaQ)
{
	CQ3h3WEzftGFaQ.sq_AddFunctionName("proc", "proc_appendage_BluntMastery")
	CQ3h3WEzftGFaQ.sq_AddFunctionName("onStart", "onStart_appendage_BluntMastery")
	CQ3h3WEzftGFaQ.sq_AddFunctionName("onEnd", "onEnd_appendage_BluntMastery")
	CQ3h3WEzftGFaQ.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BluntMastery")
}

function onVaildTimeEnd_appendage_BluntMastery(CQT5oSn6IVbES)
{
	if(!CQT5oSn6IVbES) return;

	local CQsX21ds3x = CQT5oSn6IVbES.getParent();
	local CQ6AokXQbrev = CQT5oSn6IVbES.getSource();

	if(!CQ6AokXQbrev || !CQsX21ds3x) {
		CQT5oSn6IVbES.setValid(false);
		return;
	}

}

function proc_appendage_BluntMastery(CQeugwakZZ4hIC)
{
	if(!CQeugwakZZ4hIC)	return;
	local CQXUDPjJjlo = CQeugwakZZ4hIC.getParent();
	local CQxkvNMpuaRVW = CQeugwakZZ4hIC.getSource();
	if(!CQxkvNMpuaRVW || !CQXUDPjJjlo) {
		CQeugwakZZ4hIC.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BluntMastery(CQP6BgAj7K)
{
	if(!CQP6BgAj7K)	return;
	local CQ9Ctqe1qjzE = CQP6BgAj7K.getParent();
	
	return;
}

function onEnd_appendage_BluntMastery(CQtS9ITFNpKrQO)
{
	if(!CQtS9ITFNpKrQO)	return;
	
	local CQBDWC2nx1m = CQtS9ITFNpKrQO.getParent();
	CQBDWC2nx1m = sq_GetCNRDObjectToActiveObject(CQBDWC2nx1m);
	if(!CQBDWC2nx1m) return;
	
	if(!CQBDWC2nx1m.isMovablePos(CQBDWC2nx1m.getXPos(), CQBDWC2nx1m.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQBDWC2nx1m,200);
	return;
}
