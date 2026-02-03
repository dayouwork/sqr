
function sq_AddFunctionName(CQyiWWj3yTD)
{
	CQyiWWj3yTD.sq_AddFunctionName("proc", "proc_appendage_SpearMastery")
	CQyiWWj3yTD.sq_AddFunctionName("onStart", "onStart_appendage_SpearMastery")
	CQyiWWj3yTD.sq_AddFunctionName("onEnd", "onEnd_appendage_SpearMastery")
	CQyiWWj3yTD.sq_AddFunctionName("onStartMap", "onStartMap_appendage_SpearMastery")
}

function onStartMap_appendage_SpearMastery(CQNm8DMG)
{
	if(!CQNm8DMG) return;

	local CQbTW2AUkJ = CQNm8DMG.getParent();
	if(!CQbTW2AUkJ)
	{
		CQNm8DMG.setValid(false);
		return;
	}
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQbTW2AUkJ, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut"))
		CNSquirrelAppendage.sq_RemoveAppendage(CQbTW2AUkJ, "character/demoniclancer/2_vanguard/mesocyclone/ap_mesocyclone.nut");
}

function proc_appendage_SpearMastery(CQF78ke)
{
	if(!CQF78ke)	return;
	local CQgVIekN7 = CQF78ke.getParent();
	if(!CQgVIekN7)
	{
		CQF78ke.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SpearMastery(CQoDlA1uqMu)
{
	if(!CQoDlA1uqMu)	return;
	local CQ2oLNuv = CQoDlA1uqMu.getParent();
	
	return;
}

function onEnd_appendage_SpearMastery(CQmqQhc9xy)
{
	if(!CQmqQhc9xy)	return;
	
	local CQJQ4Q7 = CQmqQhc9xy.getParent();
	CQJQ4Q7 = sq_GetCNRDObjectToActiveObject(CQJQ4Q7);
	if(!CQJQ4Q7) return;
	
	if(!CQJQ4Q7.isMovablePos(CQJQ4Q7.getXPos(), CQJQ4Q7.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQJQ4Q7,200);
	return;
}
