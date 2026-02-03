
function sq_AddFunctionName(CQQCgvZd4k)
{
	CQQCgvZd4k.sq_AddFunctionName("drawAppend", "drawAppend_appendage_JudgmentBlow")
	CQQCgvZd4k.sq_AddFunctionName("proc", "proc_appendage_JudgmentBlow")
	CQQCgvZd4k.sq_AddFunctionName("onStart", "onStart_appendage_JudgmentBlow")
	CQQCgvZd4k.sq_AddFunctionName("onEnd", "onEnd_appendage_JudgmentBlow")
	CQQCgvZd4k.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_JudgmentBlow")
}

function onVaildTimeEnd_appendage_JudgmentBlow(CQ1rc8JW)
{
	if(!CQ1rc8JW) return;

	local CQyZ5F7cO64 = CQ1rc8JW.getParent();
	local CQNPa3K7 = CQ1rc8JW.getSource();

	if(!CQNPa3K7 || !CQyZ5F7cO64) {
		CQ1rc8JW.setValid(false);
		return;
	}

}

function proc_appendage_JudgmentBlow(CQbykToZnK)
{
	if(!CQbykToZnK)	return;
	local CQFnHrveC4PB = CQbykToZnK.getParent();
	if(!CQFnHrveC4PB)
	{
		CQbykToZnK.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_JudgmentBlow(CQgjjS9Tk)
{
	
}

function onStart_appendage_JudgmentBlow(CQo5HMZLDG3)
{
	if(!CQo5HMZLDG3)	return;
	local CQ2XUjEa = CQo5HMZLDG3.getParent();
	appendage_onStart_JudgmentBlow(CQo5HMZLDG3);
	return;
}

function onEnd_appendage_JudgmentBlow(CQmC1QhmQn)
{
	if(!CQmC1QhmQn)	return;
	
	local CQJDuON3MDOU = CQmC1QhmQn.getParent();
	CQJDuON3MDOU = sq_GetCNRDObjectToActiveObject(CQJDuON3MDOU);
	if(!CQJDuON3MDOU) return;
	
	if(!CQJDuON3MDOU.isMovablePos(CQJDuON3MDOU.getXPos(), CQJDuON3MDOU.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQJDuON3MDOU,200);
	return;
}

function drawAppend_appendage_JudgmentBlow(CQkofBPHc, CQaqSRwosvJ, CQ5lYmjg, CQw8SsMMt8, CQZBcXyDZrWO)
{
	if(!CQkofBPHc) return;
	local CQzFCdcvU = CQkofBPHc.getParent();
	if(!CQzFCdcvU)
	{
		CQkofBPHc.setValid(false);
		return;
	}
	
	return;
}
