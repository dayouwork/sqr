
function sq_AddFunctionName(CQmmUQCr231)
{
	CQmmUQCr231.sq_AddFunctionName("drawAppend", "drawAppend_appendage_TalismanOfLightning")
	CQmmUQCr231.sq_AddFunctionName("proc", "proc_appendage_TalismanOfLightning")
	CQmmUQCr231.sq_AddFunctionName("onStart", "onStart_appendage_TalismanOfLightning")
	CQmmUQCr231.sq_AddFunctionName("onEnd", "onEnd_appendage_TalismanOfLightning")
	CQmmUQCr231.sq_AddFunctionName("isEnd", "isEnd_appendage_TalismanOfLightning")
}

function proc_appendage_TalismanOfLightning(CQJT1Is8)
{
	if(!CQJT1Is8)	return;
	local CQk7iVqZLF = CQJT1Is8.getParent();
	if(!CQk7iVqZLF)
	{
		CQJT1Is8.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_TalismanOfLightning(CQaVRRgsh1sK)
{
	
}

function onStart_appendage_TalismanOfLightning(CQ5FuUBlA)
{
	if(!CQ5FuUBlA)	return;
	local CQwpfaO46SM = CQ5FuUBlA.getParent();
	appendage_onStart_TalismanOfLightning(CQ5FuUBlA);
	return;
}

function onEnd_appendage_TalismanOfLightning(CQZQSZlJ)
{
	if(!CQZQSZlJ)	return;
	
	local CQzzY93qBY = CQZQSZlJ.getParent();
	CQzzY93qBY = sq_GetCNRDObjectToActiveObject(CQzzY93qBY);
	if(!CQzzY93qBY) return;
	sq_SimpleMoveToNearMovablePos(CQzzY93qBY, 800);
	return;
}

function isEnd_appendage_TalismanOfLightning(CQW9VbFjz)
{
	if(!CQW9VbFjz) return false;
	local CQVNrot1H7j = CQW9VbFjz.getTimer().Get();
	return false;
}

function drawAppend_appendage_TalismanOfLightning(CQYG7Kzo, CQSEI74nrI, CQfw7cEM35XS, CQueIunDv, CQMcTGdyOa3)
{
	if(!CQYG7Kzo) return;
	local CQnfK4Xd = CQYG7Kzo.getParent();
	if(!CQnfK4Xd)
	{
		CQYG7Kzo.setValid(false);
		return;
	}
	
	return;
}
