
function sq_AddFunctionName(CQgMZkqua)
{
	CQgMZkqua.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DrillingNeck")
	CQgMZkqua.sq_AddFunctionName("proc", "proc_appendage_DrillingNeck")
	CQgMZkqua.sq_AddFunctionName("onStart", "onStart_appendage_DrillingNeck")
	CQgMZkqua.sq_AddFunctionName("onEnd", "onEnd_appendage_DrillingNeck")
	CQgMZkqua.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DrillingNeck")
}

function onVaildTimeEnd_appendage_DrillingNeck(CQxWDPdy)
{
	if(!CQxWDPdy) return;

	local CQL8XlT = CQxWDPdy.getParent();
	local CQmeENtALE = CQxWDPdy.getSource();

	if(!CQmeENtALE || !CQL8XlT) {
		CQxWDPdy.setValid(false);
		return;
	}

}

function proc_appendage_DrillingNeck(CQJcjgz)
{
	if(!CQJcjgz)	return;
	local CQkfHq48P = CQJcjgz.getParent();
	if(!CQkfHq48P)
	{
		CQJcjgz.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DrillingNeck(CQw1UIGX)
{
	if(!CQw1UIGX)	return;
	local CQZJMCyriM = CQw1UIGX.getParent();
	
	return;
}

function onEnd_appendage_DrillingNeck(CQzKnf9)
{
	if(!CQzKnf9)	return;
	
	local CQOIMUZ5Q = CQzKnf9.getParent();
	CQOIMUZ5Q = sq_GetCNRDObjectToActiveObject(CQOIMUZ5Q);
	if(!CQOIMUZ5Q) return;
	
	if(!CQOIMUZ5Q.isMovablePos(CQOIMUZ5Q.getXPos(), CQOIMUZ5Q.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQOIMUZ5Q,200);
	return;
}

function drawAppend_appendage_DrillingNeck(CQ8WuEEsGBY, CQWvdZnQ, CQVhA9fjsO, CQc4cvC, CQAZCoep)
{
	if(!CQ8WuEEsGBY) return;
	local CQdPrJknZs = CQ8WuEEsGBY.getParent();
	if(!CQdPrJknZs)
	{
		CQ8WuEEsGBY.setValid(false);
		return;
	}
	
	return;
}
