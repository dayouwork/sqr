
function sq_AddFunctionName(CQSzezZhf6w)
{
	CQSzezZhf6w.sq_AddFunctionName("drawAppend", "drawAppend_appendage_WrathOfGodDragon")
	CQSzezZhf6w.sq_AddFunctionName("proc", "proc_appendage_WrathOfGodDragon")
	CQSzezZhf6w.sq_AddFunctionName("onStart", "onStart_appendage_WrathOfGodDragon")
	CQSzezZhf6w.sq_AddFunctionName("onEnd", "onEnd_appendage_WrathOfGodDragon")
	CQSzezZhf6w.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_WrathOfGodDragon")
}

function onVaildTimeEnd_appendage_WrathOfGodDragon(CQf96tE1)
{
	if(!CQf96tE1) return;

	local CQuNsDnF3s = CQf96tE1.getParent();
	local CQMHk2dbb4f8 = CQf96tE1.getSource();

	if(!CQMHk2dbb4f8 || !CQuNsDnF3s) {
		CQf96tE1.setValid(false);
		return;
	}

}

function proc_appendage_WrathOfGodDragon(CQnaJTXfP)
{
	if(!CQnaJTXfP)	return;
	local CQFemeaBkH = CQnaJTXfP.getParent();
	local CQgc2Ajyi2KI = CQnaJTXfP.getSource();
	CQgc2Ajyi2KI = sq_GetCNRDObjectToSQRCharacter(CQgc2Ajyi2KI);
	if(!CQFemeaBkH || !CQgc2Ajyi2KI)
	{
		CQnaJTXfP.setValid(false);
		return;
	}
	if(CQgc2Ajyi2KI.getVar("WrathOfGodDragon").getBool(0))
		CQnaJTXfP.setValid(false);
	return;
}

function appendage_onStart_WrathOfGodDragon(CQofmMMcV)
{
	
}

function onStart_appendage_WrathOfGodDragon(CQ211hA8QDN)
{
	if(!CQ211hA8QDN)	return;
	local CQmJiQeP = CQ211hA8QDN.getParent();
	appendage_onStart_WrathOfGodDragon(CQ211hA8QDN);
	return;
}

function onEnd_appendage_WrathOfGodDragon(CQJsROTecv)
{
	if(!CQJsROTecv)	return;
	
	local CQkrDV27sAad = CQJsROTecv.getParent();
	CQkrDV27sAad = sq_GetCNRDObjectToActiveObject(CQkrDV27sAad);
	if(!CQkrDV27sAad) return;
	
	if(!CQkrDV27sAad.isMovablePos(CQkrDV27sAad.getXPos(), CQkrDV27sAad.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQkrDV27sAad,200);
	return;
}

function drawAppend_appendage_WrathOfGodDragon(CQaYvRiZ1, CQ5RVUYaWrD, CQz2Wa7T, CQOKVXK4h6Xi, CQ8LW9oHA)
{
	if(!CQaYvRiZ1) return;
	local CQWO7bvm6K2 = CQaYvRiZ1.getParent();
	if(!CQWO7bvm6K2)
	{
		CQaYvRiZ1.setValid(false);
		return;
	}
	
	return;
}
