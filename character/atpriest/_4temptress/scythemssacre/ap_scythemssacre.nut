
function sq_AddFunctionName(CQKg67Vx3qJy)
{
	CQKg67Vx3qJy.sq_AddFunctionName("drawAppend", "drawAppend_appendage_ScytheMssacre")
	CQKg67Vx3qJy.sq_AddFunctionName("proc", "proc_appendage_ScytheMssacre")
	CQKg67Vx3qJy.sq_AddFunctionName("onStart", "onStart_appendage_ScytheMssacre")
	CQKg67Vx3qJy.sq_AddFunctionName("onEnd", "onEnd_appendage_ScytheMssacre")
	CQKg67Vx3qJy.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ScytheMssacre")
}

function onVaildTimeEnd_appendage_ScytheMssacre(CQT3sYIXv)
{
	if(!CQT3sYIXv) return;

	local CQsLTuqIZhB = CQT3sYIXv.getParent();
	local CQ6OJHgw = CQT3sYIXv.getSource();

	if(!CQ6OJHgw || !CQsLTuqIZhB) {
		CQT3sYIXv.setValid(false);
		return;
	}

}

function proc_appendage_ScytheMssacre(CQetk5B5uF)
{
	if(!CQetk5B5uF)	return;
	local CQPbJztK7 = CQetk5B5uF.getParent();
	if(!CQPbJztK7)
	{
		CQetk5B5uF.setValid(false);
		return;
	}
	if(CQPbJztK7.getState() != STATE_SCYTHEMSSACRE)
		CQetk5B5uF.setValid(false);
	return;
}

function onStart_appendage_ScytheMssacre(CQ9hmtzEqyg)
{
	if(!CQ9hmtzEqyg)	return;
	local CQt42D4k = CQ9hmtzEqyg.getParent();
	
	return;
}

function onEnd_appendage_ScytheMssacre(CQBZi2G2x9)
{
	if(!CQBZi2G2x9)	return;
	
	local CQvPRTyparZl = CQBZi2G2x9.getParent();
	CQvPRTyparZl = sq_GetCNRDObjectToActiveObject(CQvPRTyparZl);
	if(!CQvPRTyparZl) return;
	
	if(!CQvPRTyparZl.isMovablePos(CQvPRTyparZl.getXPos(), CQvPRTyparZl.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQvPRTyparZl,200);
	return;
}

function drawAppend_appendage_ScytheMssacre(CQDyDexU1, CQRnvAZRW71, CQijDMEF, CQ16YhnubK, CQUCVQfYP5Iu)
{
	if(!CQDyDexU1) return;
	local CQHSWOCB5 = CQDyDexU1.getParent();
	if(!CQHSWOCB5)
	{
		CQDyDexU1.setValid(false);
		return;
	}
	
	return;
}
