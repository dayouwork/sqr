
function sq_AddFunctionName(CQnhHuf554qjrR)
{
	CQnhHuf554qjrR.sq_AddFunctionName("proc", "proc_appendage_GreedBuff")
	CQnhHuf554qjrR.sq_AddFunctionName("onStart", "onStart_appendage_GreedBuff")
	CQnhHuf554qjrR.sq_AddFunctionName("onEnd", "onEnd_appendage_GreedBuff")
}

function proc_appendage_GreedBuff(CQG4nGAKUq2)
{
	if(!CQG4nGAKUq2)	return;
	local CQhZMjrqVHuVt = CQG4nGAKUq2.getParent();
	local CQpPuQTjl2 = CQG4nGAKUq2.getSource();
	if(!CQpPuQTjl2 || !CQhZMjrqVHuVt) {
		CQG4nGAKUq2.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_GreedBuff(CQ3yfO22onIa)
{
	if(!CQ3yfO22onIa)	return;
	local CQqnuBDo9FTrwd = CQ3yfO22onIa.getParent();
	
	return;
}

function onEnd_appendage_GreedBuff(CQKjdRWnwfH)
{
	if(!CQKjdRWnwfH)	return;
	
	local CQT5Am7R1vbjx = CQKjdRWnwfH.getParent();
	CQT5Am7R1vbjx = sq_GetCNRDObjectToActiveObject(CQT5Am7R1vbjx);
	if(!CQT5Am7R1vbjx) return;
	
	if(!CQT5Am7R1vbjx.isMovablePos(CQT5Am7R1vbjx.getXPos(), CQT5Am7R1vbjx.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQT5Am7R1vbjx,200);
	return;
}
