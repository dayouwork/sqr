
function sq_AddFunctionName(CQJkBc4n45)
{
	CQJkBc4n45.sq_AddFunctionName("drawAppend", "drawAppend_appendage_HolyCirclet")
	CQJkBc4n45.sq_AddFunctionName("proc", "proc_appendage_HolyCirclet")
	CQJkBc4n45.sq_AddFunctionName("onStart", "onStart_appendage_HolyCirclet")
	CQJkBc4n45.sq_AddFunctionName("onEnd", "onEnd_appendage_HolyCirclet")
	CQJkBc4n45.sq_AddFunctionName("isEnd", "isEnd_appendage_HolyCirclet")
}

function proc_appendage_HolyCirclet(CQk6tuGRuTdv)
{
	if(!CQk6tuGRuTdv)	return;
	local CQaC9GbDC = CQk6tuGRuTdv.getParent();
	local CQ5SP4dyq3l = CQk6tuGRuTdv.getSource();
	if(!CQaC9GbDC || !CQ5SP4dyq3l)
	{
		CQk6tuGRuTdv.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_HolyCirclet(CQzixlXY)
{
	
}

function onStart_appendage_HolyCirclet(CQOmZWaB9onF)
{
	if(!CQOmZWaB9onF)	return;
	local CQ8TwDUPa = CQOmZWaB9onF.getParent();
	appendage_onStart_HolyCirclet(CQOmZWaB9onF);
	return;
}

function onEnd_appendage_HolyCirclet(CQW751fr1bW)
{
	if(!CQW751fr1bW)	return;
	
	local CQVVwkA8 = CQW751fr1bW.getParent();
	CQVVwkA8 = sq_GetCNRDObjectToActiveObject(CQVVwkA8);
	if(!CQVVwkA8) return;
	sq_SimpleMoveToNearMovablePos(CQVVwkA8, 800);
	return;
}

function isEnd_appendage_HolyCirclet(CQYD5eeZLB)
{
	if(!CQYD5eeZLB) return false;
	local CQSpEPksgcg6 = CQYD5eeZLB.getTimer().Get();
	return false;
}

function drawAppend_appendage_HolyCirclet(CQfQjN1lt, CQuzHhD457c, CQMxUqWa, CQnd1I7qVs, CQGMuCKhl51y)
{
	if(!CQfQjN1lt) return;
	local CQhHMfoHp = CQfQjN1lt.getParent();
	if(!CQhHMfoHp)
	{
		CQfQjN1lt.setValid(false);
		return;
	}
	
	return;
}
