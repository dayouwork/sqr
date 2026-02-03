
function sq_AddFunctionName(CQLPB21pXM)
{
	CQLPB21pXM.sq_AddFunctionName("proc", "proc_appendage_CallDaimus")
	CQLPB21pXM.sq_AddFunctionName("onStart", "onStart_appendage_CallDaimus")
	CQLPB21pXM.sq_AddFunctionName("onEnd", "onEnd_appendage_CallDaimus")
	CQLPB21pXM.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_CallDaimus")
}

function onAttackParent_appendage_CallDaimus(CQlytTSjkbzR, CQIn9eW1iSK3Rv, CQ7jtAlF79U, CQr58NKnqYMSg, CQCXOhofFP)
{
	if(!CQlytTSjkbzR) return;
	local CQcAzQvBx77Q = CQlytTSjkbzR.getParent();
	if(!CQcAzQvBx77Q || !CQ7jtAlF79U || CQCXOhofFP) return;
	sq_sendSetActiveStatusPacket(CQ7jtAlF79U, CQcAzQvBx77Q, ACTIVESTATUS_BLEEDING, CQlytTSjkbzR.getVar("info").get_vector(0).tofloat(), CQlytTSjkbzR.getVar("info").get_vector(1), false, CQlytTSjkbzR.getVar("info").get_vector(2), CQlytTSjkbzR.getVar("info").get_vector(3));
}


function proc_appendage_CallDaimus(CQAuZI8yazac9Y)
{
	if(!CQAuZI8yazac9Y)	return;
	local CQdUQVLcRIj = CQAuZI8yazac9Y.getParent();
	local CQbq4RpVW5 = CQAuZI8yazac9Y.getSource();
	if(!CQbq4RpVW5 || !CQdUQVLcRIj) {
		CQAuZI8yazac9Y.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_CallDaimus(CQDlEUgPLqY)
{
	if(!CQDlEUgPLqY)	return;
	local CQR84aBrnEXSM = CQDlEUgPLqY.getParent();
	
	return;
}

function onEnd_appendage_CallDaimus(CQiBEXP7A3)
{
	if(!CQiBEXP7A3)	return;
	
	local CQ1Fh9wZ6U3w = CQiBEXP7A3.getParent();
	CQ1Fh9wZ6U3w = sq_GetCNRDObjectToActiveObject(CQ1Fh9wZ6U3w);
	if(!CQ1Fh9wZ6U3w) return;
	
	if(!CQ1Fh9wZ6U3w.isMovablePos(CQ1Fh9wZ6U3w.getXPos(), CQ1Fh9wZ6U3w.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ1Fh9wZ6U3w,200);
	return;
}
