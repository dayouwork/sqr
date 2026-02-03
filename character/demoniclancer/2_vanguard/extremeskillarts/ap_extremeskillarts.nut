
function sq_AddFunctionName(CQB6RLGap)
{
	CQB6RLGap.sq_AddFunctionName("proc", "proc_appendage_ExtremeSkillArts")
	CQB6RLGap.sq_AddFunctionName("onStart", "onStart_appendage_ExtremeSkillArts")
	CQB6RLGap.sq_AddFunctionName("onEnd", "onEnd_appendage_ExtremeSkillArts")
}

function proc_appendage_ExtremeSkillArts(CQvCD8yTdsd)
{
	if(!CQvCD8yTdsd)	return;
	local CQDSvYx4 = CQvCD8yTdsd.getParent();
	local CQRiBi6HJk = CQvCD8yTdsd.getSource();
	if(!CQDSvYx4 || !CQRiBi6HJk)
	{
		CQvCD8yTdsd.setValid(false);
		return;
	}
	
	if(CQRiBi6HJk.getState() != STATE_EXTREMESKILLARTS)
		CQvCD8yTdsd.setValid(false);
	return;
}

function onStart_appendage_ExtremeSkillArts(CQUqWHJmv)
{
	if(!CQUqWHJmv)	return;
	local CQHl85UhO2n = CQUqWHJmv.getParent();
	
	return;
}

function onEnd_appendage_ExtremeSkillArts(CQBHHvlgT9)
{
	if(!CQBHHvlgT9)	return;
	
	local CQeUd8nuq = CQBHHvlgT9.getParent();
	CQeUd8nuq = sq_GetCNRDObjectToActiveObject(CQeUd8nuq);
	if(!CQeUd8nuq) return;
	
	if(!CQeUd8nuq.isMovablePos(CQeUd8nuq.getXPos(), CQeUd8nuq.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQeUd8nuq,200);
	return;
}
