
function sq_AddFunctionName(CQ8zgDfP)
{
	CQ8zgDfP.sq_AddFunctionName("proc", "proc_appendage_LungeStrike")
	CQ8zgDfP.sq_AddFunctionName("onStart", "onStart_appendage_LungeStrike")
	CQ8zgDfP.sq_AddFunctionName("onEnd", "onEnd_appendage_LungeStrike")
	CQ8zgDfP.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_LungeStrike")
}

function onVaildTimeEnd_appendage_LungeStrike(CQc2Cv75XgM)
{
	if(!CQc2Cv75XgM) return;

	local CQoNzSqQdk = CQc2Cv75XgM.getParent();
	local CQL4deJq2K = CQc2Cv75XgM.getSource();

	if(!CQL4deJq2K || !CQoNzSqQdk) {
		CQc2Cv75XgM.setValid(false);
		return;
	}

}

function proc_appendage_LungeStrike(CQmmZfljaA)
{
	if(!CQmmZfljaA)	return;
	local CQJTwUL = CQmmZfljaA.getParent();
	local CQk74EppY = CQmmZfljaA.getSource();
	CQk74EppY = sq_GetCNRDObjectToSQRCharacter(CQk74EppY);
	if(!CQJTwUL || !CQk74EppY)
	{
		CQmmZfljaA.setValid(false);
		return;
	}
	
	if(CQk74EppY.getState() != STATE_LUNGESTRIKE || CQk74EppY.getVar("LungeStrikePiecre").getBool(1)) CQmmZfljaA.setValid(false);
	return;
}

function onStart_appendage_LungeStrike(CQaVEZbULO5)
{
	if(!CQaVEZbULO5)	return;
	local CQ5Dj991 = CQaVEZbULO5.getParent();
	
	return;
}

function onEnd_appendage_LungeStrike(CQwoEvZFyl)
{
	if(!CQwoEvZFyl)	return;
	
	local CQZqhoE = CQwoEvZFyl.getParent();
	CQZqhoE = sq_GetCNRDObjectToActiveObject(CQZqhoE);
	if(!CQZqhoE) return;
	
	if(!CQZqhoE.isMovablePos(CQZqhoE.getXPos(), CQZqhoE.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQZqhoE,200);
	return;
}
