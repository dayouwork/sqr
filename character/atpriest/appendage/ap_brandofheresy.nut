
function sq_AddFunctionName(CQBtBkrERflr)
{
	CQBtBkrERflr.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BrandOfHeresy")
	CQBtBkrERflr.sq_AddFunctionName("proc", "proc_appendage_BrandOfHeresy")
	CQBtBkrERflr.sq_AddFunctionName("onStart", "onStart_appendage_BrandOfHeresy")
	CQBtBkrERflr.sq_AddFunctionName("onEnd", "onEnd_appendage_BrandOfHeresy")
	CQBtBkrERflr.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BrandOfHeresy")
}

function onVaildTimeEnd_appendage_BrandOfHeresy(CQvbteTUI)
{
	if(!CQvbteTUI) return;

	local CQDh9P2g3Vn = CQvbteTUI.getParent();
	local CQR4ONDG = CQvbteTUI.getSource();

	if(!CQR4ONDG || !CQDh9P2g3Vn) {
		CQvbteTUI.setValid(false);
		return;
	}

}

function proc_appendage_BrandOfHeresy(CQUZzhWuXr)
{
	if(!CQUZzhWuXr)	return;
	local CQHPOq8vk = CQUZzhWuXr.getParent();
	if(!CQHPOq8vk)
	{
		CQUZzhWuXr.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_BrandOfHeresy(CQjyzILNilE)
{
	
}

function onStart_appendage_BrandOfHeresy(CQEnZCpS)
{
	if(!CQEnZCpS)	return;
	local CQ4jQYbYQK = CQEnZCpS.getParent();
	appendage_onStart_BrandOfHeresy(CQEnZCpS);
	return;
}

function onEnd_appendage_BrandOfHeresy(CQQ54i99GjcU)
{
	if(!CQQ54i99GjcU)	return;
	
	local CQLXEHZCc = CQQ54i99GjcU.getParent();
	CQLXEHZCc = sq_GetCNRDObjectToActiveObject(CQLXEHZCc);
	if(!CQLXEHZCc) return;
	
	if(!CQLXEHZCc.isMovablePos(CQLXEHZCc.getXPos(), CQLXEHZCc.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQLXEHZCc,200);
	return;
}

function drawAppend_appendage_BrandOfHeresy(CQlAj5QrsHq, CQIuHxhz, CQ7ohtN6Wu, CQrqGFAsLN9O, CQCln3eQn)
{
	if(!CQlAj5QrsHq) return;
	local CQc8MTkkAtk = CQlAj5QrsHq.getParent();
	if(!CQc8MTkkAtk)
	{
		CQlAj5QrsHq.setValid(false);
		return;
	}
	
	return;
}
