
function sq_AddFunctionName(CQLSiR7kMwv)
{
	CQLSiR7kMwv.sq_AddFunctionName("proc", "proc_appendage_BlackMirrorMob")
	CQLSiR7kMwv.sq_AddFunctionName("onStart", "onStart_appendage_BlackMirrorMob")
	CQLSiR7kMwv.sq_AddFunctionName("onEnd", "onEnd_appendage_BlackMirrorMob")
}

function proc_appendage_DevilSlash(CQli1ms3cLCTd)
{
	if(!CQli1ms3cLCTd)	return;
	local CQImismHK5 = CQli1ms3cLCTd.getParent();
	local CQ7lfXRUgq4M = CQli1ms3cLCTd.getSource();
	if(!CQ7lfXRUgq4M || !CQImismHK5) {
		CQli1ms3cLCTd.setValid(false);
		return;
	}
	
	return;
}


function onStart_appendage_DevilSlash(CQe8SdVgOHoJ6x)
{
	if(!CQe8SdVgOHoJ6x)	return;
	local CQXBYnIM4h = CQe8SdVgOHoJ6x.getParent();
	
	return;
}

function onEnd_appendage_DevilSlash(CQxFVpqunUPA)
{
	if(!CQxFVpqunUPA)	return;
	destroyObjectByVar(CQxFVpqunUPA, "Pool");
	local CQPpWL3vCFzi24 = CQxFVpqunUPA.getParent();
	CQPpWL3vCFzi24 = sq_GetCNRDObjectToActiveObject(CQPpWL3vCFzi24);
	if(!CQPpWL3vCFzi24) return;
	
	if(!CQPpWL3vCFzi24.isMovablePos(CQPpWL3vCFzi24.getXPos(), CQPpWL3vCFzi24.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQPpWL3vCFzi24,200);
	return;
}
