
function sq_AddFunctionName(CQ3C1hCAXdTd)
{
	CQ3C1hCAXdTd.sq_AddFunctionName("drawAppend", "drawAppend_appendage_GrandCrossCrash")
	CQ3C1hCAXdTd.sq_AddFunctionName("proc", "proc_appendage_GrandCrossCrash")
	CQ3C1hCAXdTd.sq_AddFunctionName("onStart", "onStart_appendage_GrandCrossCrash")
	CQ3C1hCAXdTd.sq_AddFunctionName("onEnd", "onEnd_appendage_GrandCrossCrash")
	CQ3C1hCAXdTd.sq_AddFunctionName("isEnd", "isEnd_appendage_GrandCrossCrash")
}

function proc_appendage_GrandCrossCrash(CQqSiQeYm)
{
	if(!CQqSiQeYm)	return;
	local CQKiRIk9DAb = CQqSiQeYm.getParent();
	if(!CQKiRIk9DAb || !CQqSiQeYm.getSource())
	{
		CQqSiQeYm.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_GrandCrossCrash(CQTmSV1A)
{
	
}

function onStart_appendage_GrandCrossCrash(CQslYRDrEe)
{
	if(!CQslYRDrEe)	return;
	local CQ58VUWzMZ5q = CQslYRDrEe.getParent();
	appendage_onStart_GrandCrossCrash(CQslYRDrEe);
	return;
}

function onEnd_appendage_GrandCrossCrash(CQwBWalX)
{
	if(!CQwBWalX)	return;
	
	local CQZF8ZKsKQ = CQwBWalX.getParent();
	CQZF8ZKsKQ = sq_GetCNRDObjectToActiveObject(CQZF8ZKsKQ);
	if(!CQZF8ZKsKQ) return;
	sq_SimpleMoveToNearMovablePos(CQZF8ZKsKQ, 800);
	return;
}

function isEnd_appendage_GrandCrossCrash(CQzpr9oQRJA2)
{
	if(!CQzpr9oQRJA2) return false;
	local CQOQ7bv5O = CQzpr9oQRJA2.getTimer().Get();
	return false;
}

function drawAppend_appendage_GrandCrossCrash(CQ8wIo8J4mL, CQWxlKLp, CQVdL7pjCR, CQYMqcb1Tntz, CQSH3uNFo)
{
	if(!CQ8wIo8J4mL) return;
	local CQfapGPn9ds = CQ8wIo8J4mL.getParent();
	if(!CQfapGPn9ds)
	{
		CQ8wIo8J4mL.setValid(false);
		return;
	}
	
	return;
}
