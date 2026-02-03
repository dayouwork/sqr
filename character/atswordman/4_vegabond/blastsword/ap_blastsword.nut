
function sq_AddFunctionName(CQ5eox3hcGxAU)
{
	CQ5eox3hcGxAU.sq_AddFunctionName("proc", "proc_appendage_BlastSword")
	CQ5eox3hcGxAU.sq_AddFunctionName("onStart", "onStart_appendage_BlastSword")
	CQ5eox3hcGxAU.sq_AddFunctionName("onEnd", "onEnd_appendage_BlastSword")
	CQ5eox3hcGxAU.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BlastSword")
}

function onVaildTimeEnd_appendage_BlastSword(CQwcgyFHa1)
{
	if(!CQwcgyFHa1) return;

	local CQZfFGyiRnqQ = CQwcgyFHa1.getParent();
	local CQz2v3xgWD1xYe = CQwcgyFHa1.getSource();

	if(!CQz2v3xgWD1xYe || !CQZfFGyiRnqQ) {
		CQwcgyFHa1.setValid(false);
		return;
	}

}

function proc_appendage_BlastSword(CQWKBlZMLdyfq)
{
	if(!CQWKBlZMLdyfq)	return;
	local CQVIvrESnY = CQWKBlZMLdyfq.getParent();
	local CQYWBSnvAAIZ = CQWKBlZMLdyfq.getSource();
	if(!CQYWBSnvAAIZ || !CQVIvrESnY) {
		CQWKBlZMLdyfq.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BlastSword(CQSvt1ddT8kAgB)
{
	if(!CQSvt1ddT8kAgB)	return;
	local CQfg8jXVoeG = CQSvt1ddT8kAgB.getParent();
	
	return;
}

function onEnd_appendage_BlastSword(CQu3OwaWBIvQh)
{
	if(!CQu3OwaWBIvQh)	return;
	
	local CQMLzPjxw6 = CQu3OwaWBIvQh.getParent();
	CQMLzPjxw6 = sq_GetCNRDObjectToActiveObject(CQMLzPjxw6);
	if(!CQMLzPjxw6) return;
	
	if(!CQMLzPjxw6.isMovablePos(CQMLzPjxw6.getXPos(), CQMLzPjxw6.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQMLzPjxw6,200);
	return;
}
