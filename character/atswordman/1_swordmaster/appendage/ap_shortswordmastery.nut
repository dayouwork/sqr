
function sq_AddFunctionName(CQdxLMBlL8qniK)
{
	CQdxLMBlL8qniK.sq_AddFunctionName("proc", "proc_appendage_ShortSwordMastery")
	CQdxLMBlL8qniK.sq_AddFunctionName("onStart", "onStart_appendage_ShortSwordMastery")
	CQdxLMBlL8qniK.sq_AddFunctionName("onEnd", "onEnd_appendage_ShortSwordMastery")
	CQdxLMBlL8qniK.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ShortSwordMastery")
}

function onVaildTimeEnd_appendage_ShortSwordMastery(CQydQjO5nc1)
{
	if(!CQydQjO5nc1) return;

	local CQNM4QQsAOu8o = CQydQjO5nc1.getParent();
	local CQbHEOjq66 = CQydQjO5nc1.getSource();

	if(!CQbHEOjq66 || !CQNM4QQsAOu8o) {
		CQydQjO5nc1.setValid(false);
		return;
	}

}

function proc_appendage_ShortSwordMastery(CQFa3VMjiQIH)
{
	if(!CQFa3VMjiQIH)	return;
	local CQgepRAJVskItJ = CQFa3VMjiQIH.getParent();
	local CQochmxol4H = CQFa3VMjiQIH.getSource();
	if(!CQochmxol4H || !CQgepRAJVskItJ) {
		CQFa3VMjiQIH.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ShortSwordMastery(CQ2YGa5nGmbub)
{
	if(!CQ2YGa5nGmbub)	return;
	local CQmgbXH1dG = CQ2YGa5nGmbub.getParent();
	
	return;
}

function onEnd_appendage_ShortSwordMastery(CQJ3NduFs2ez)
{
	if(!CQJ3NduFs2ez)	return;
	
	local CQkLybcy2n4dxp = CQJ3NduFs2ez.getParent();
	CQkLybcy2n4dxp = sq_GetCNRDObjectToActiveObject(CQkLybcy2n4dxp);
	if(!CQkLybcy2n4dxp) return;
	
	if(!CQkLybcy2n4dxp.isMovablePos(CQkLybcy2n4dxp.getXPos(), CQkLybcy2n4dxp.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQkLybcy2n4dxp,200);
	return;
}
