function sq_AddFunctionName(CQYbyQA3UF)
{
	CQYbyQA3UF.sq_AddFunctionName("onEnd", "onEnd_appendage_Hookandthrow")
}

function onEnd_appendage_Hookandthrow(CQXS8d2H)
{
	if(!CQXS8d2H)  return;
	local CQxiObDonL = CQXS8d2H.getParent();
	if(!CQxiObDonL) return;
	if(!CQxiObDonL.isMovablePos(CQxiObDonL.getXPos(), CQxiObDonL.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQxiObDonL,200);
	return;
}

