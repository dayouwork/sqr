
function sq_AddFunctionName(CQNt8Xaw4SlD)
{
	CQNt8Xaw4SlD.sq_AddFunctionName("proc", "proc_appendage_GigaBlade")
	CQNt8Xaw4SlD.sq_AddFunctionName("onStart", "onStart_appendage_GigaBlade")
	CQNt8Xaw4SlD.sq_AddFunctionName("onEnd", "onEnd_appendage_GigaBlade")
	CQNt8Xaw4SlD.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_GigaBlade")
}

function onVaildTimeEnd_appendage_GigaBlade(CQMszitOSKi5s)
{
	if(!CQMszitOSKi5s) return;

	local CQhi2MzLFSn6 = CQMszitOSKi5s.getParent();
	local CQeWubGk4G3 = CQMszitOSKi5s.getSource();

	if(!CQeWubGk4G3 || !CQhi2MzLFSn6) {
		CQMszitOSKi5s.setValid(false);
		return;
	}

}

function proc_appendage_GigaBlade(CQSmmzgkXUM)
{
	if(!CQSmmzgkXUM)	return;
	local CQxGMNw3v8G = CQSmmzgkXUM.getParent();
	local CQPEuhjHZevMP = CQSmmzgkXUM.getSource();
	if(!CQPEuhjHZevMP || !CQxGMNw3v8G) {
		CQSmmzgkXUM.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_GigaBlade(CQBwfQMojLV3)
{
	if(!CQBwfQMojLV3)	return;
	local CQvxSIAgukeZyu = CQBwfQMojLV3.getParent();
	
	return;
}

function onEnd_appendage_GigaBlade(CQDdcVxM7Q4)
{
	if(!CQDdcVxM7Q4)	return;
	
	local CQR1CR5DqJoou = CQDdcVxM7Q4.getParent();
	CQR1CR5DqJoou = sq_GetCNRDObjectToActiveObject(CQR1CR5DqJoou);
	if(!CQR1CR5DqJoou) return;
	
	if(!CQR1CR5DqJoou.isMovablePos(CQR1CR5DqJoou.getXPos(), CQR1CR5DqJoou.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQR1CR5DqJoou,200);
	return;
}
