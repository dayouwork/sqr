
function sq_AddFunctionName(CQVt8Jx2HLtfH)
{
	CQVt8Jx2HLtfH.sq_AddFunctionName("proc", "proc_appendage_MagicSwordUp")
	CQVt8Jx2HLtfH.sq_AddFunctionName("onStart", "onStart_appendage_MagicSwordUp")
	CQVt8Jx2HLtfH.sq_AddFunctionName("onEnd", "onEnd_appendage_MagicSwordUp")
	CQVt8Jx2HLtfH.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MagicSwordUp")
}

function onVaildTimeEnd_appendage_MagicSwordUp(CQexmimUH2Xp)
{
	if(!CQexmimUH2Xp) return;

	local CQ4IfTIgQO = CQexmimUH2Xp.getParent();
	local CQQWurqNG6zL = CQexmimUH2Xp.getSource();

	if(!CQQWurqNG6zL || !CQ4IfTIgQO) {
		CQexmimUH2Xp.setValid(false);
		return;
	}

}

function proc_appendage_MagicSwordUp(CQLvfShuczKATH)
{
	if(!CQLvfShuczKATH)	return;
	local CQ7gAMNvssm = CQLvfShuczKATH.getParent();
	local CQr3cjtd24 = CQLvfShuczKATH.getSource();
	if(!CQr3cjtd24 || !CQ7gAMNvssm) {
		CQLvfShuczKATH.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_MagicSwordUp(CQCLCQzAtmte)
{
	if(!CQCLCQzAtmte)	return;
	local CQcOrO4WZE7Y87 = CQCLCQzAtmte.getParent();
	
	return;
}

function onEnd_appendage_MagicSwordUp(CQAt7BGxj2a)
{
	if(!CQAt7BGxj2a)	return;
	
	local CQdneRyXSnj59 = CQAt7BGxj2a.getParent();
	CQdneRyXSnj59 = sq_GetCNRDObjectToActiveObject(CQdneRyXSnj59);
	if(!CQdneRyXSnj59) return;
	
	if(!CQdneRyXSnj59.isMovablePos(CQdneRyXSnj59.getXPos(), CQdneRyXSnj59.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQdneRyXSnj59,200);
	return;
}
