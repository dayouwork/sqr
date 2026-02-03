
function sq_AddFunctionName(CQPUGycc)
{
	CQPUGycc.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BattleAxeMastery")
	CQPUGycc.sq_AddFunctionName("proc", "proc_appendage_BattleAxeMastery")
	CQPUGycc.sq_AddFunctionName("onStart", "onStart_appendage_BattleAxeMastery")
	CQPUGycc.sq_AddFunctionName("onEnd", "onEnd_appendage_BattleAxeMastery")
	CQPUGycc.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BattleAxeMastery")
}

function onVaildTimeEnd_appendage_BattleAxeMastery(CQ9knG67mL)
{
	if(!CQ9knG67mL) return;

	local CQt6F3JOB5U6 = CQ9knG67mL.getParent();
	local CQBCbliez = CQ9knG67mL.getSource();

	if(!CQBCbliez || !CQt6F3JOB5U6) {
		CQ9knG67mL.setValid(false);
		return;
	}

}

function proc_appendage_BattleAxeMastery(CQRVNWvTHJt)
{
	if(!CQRVNWvTHJt)	return;
	local CQiDyS8Lfh = CQRVNWvTHJt.getParent();
	if(!CQiDyS8Lfh)
	{
		CQRVNWvTHJt.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_BattleAxeMastery(CQ1od1IaeUaW)
{
	
}

function onStart_appendage_BattleAxeMastery(CQUqPjqm2)
{
	if(!CQUqPjqm2)	return;
	local CQHlxwg3vRD = CQUqPjqm2.getParent();
	appendage_onStart_BattleAxeMastery(CQUqPjqm2);
	return;
}

function onEnd_appendage_BattleAxeMastery(CQj8PPBH)
{
	if(!CQj8PPBH)	return;
	
	local CQEBxBOijS = CQj8PPBH.getParent();
	CQEBxBOijS = sq_GetCNRDObjectToActiveObject(CQEBxBOijS);
	if(!CQEBxBOijS) return;
	
	if(!CQEBxBOijS.isMovablePos(CQEBxBOijS.getXPos(), CQEBxBOijS.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQEBxBOijS,200);
	return;
}

function drawAppend_appendage_BattleAxeMastery(CQ4FZgQgudQM, CQQEwqhM7, CQLw5KFiqXi, CQlxa7yv, CQIdkcxdxe)
{
	if(!CQ4FZgQgudQM) return;
	local CQ7MHu5SaLTl = CQ4FZgQgudQM.getParent();
	if(!CQ7MHu5SaLTl)
	{
		CQ4FZgQgudQM.setValid(false);
		return;
	}
	
	return;
}
