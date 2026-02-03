
function sq_AddFunctionName(CQ9dP2Rbhve)
{
	CQ9dP2Rbhve.sq_AddFunctionName("drawAppend", "drawAppend_appendage_LastGenesis")
	CQ9dP2Rbhve.sq_AddFunctionName("proc", "proc_appendage_LastGenesis")
	CQ9dP2Rbhve.sq_AddFunctionName("onStart", "onStart_appendage_LastGenesis")
	CQ9dP2Rbhve.sq_AddFunctionName("onEnd", "onEnd_appendage_LastGenesis")
	CQ9dP2Rbhve.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_LastGenesis")
}

function onVaildTimeEnd_appendage_LastGenesis(CQtMxTVN)
{
	if(!CQtMxTVN) return;

	local CQBHXeIS6B = CQtMxTVN.getParent();
	local CQvaxAqtocRo = CQtMxTVN.getSource();

	if(!CQvaxAqtocRo || !CQBHXeIS6B) {
		CQtMxTVN.setValid(false);
		return;
	}

}

function proc_appendage_LastGenesis(CQDeXMg9B)
{
	if(!CQDeXMg9B)	return;
	local CQRYwhDCl6z = CQDeXMg9B.getParent();
	local CQiR5QWW = CQDeXMg9B.getSource();
	CQiR5QWW = sq_GetCNRDObjectToSQRCharacter(CQiR5QWW);
	if(!CQRYwhDCl6z || !CQiR5QWW)
	{
		CQDeXMg9B.setValid(false);
		return;
	}
	if(CQiR5QWW.getState() != STATE_LASTGENESIS || CQiR5QWW.getVar("LastGenesisBoom").getBool(0))
		CQDeXMg9B.setValid(false);
	
	return;
}


function onStart_appendage_LastGenesis(CQ12aOzzds)
{
	if(!CQ12aOzzds)	return;
	local CQU3kV46e4MX = CQ12aOzzds.getParent();
	return;
}

function onEnd_appendage_LastGenesis(CQHLJRGI2)
{
	if(!CQHLJRGI2)	return;
	
	local CQjOUUyQvE7 = CQHLJRGI2.getParent();
	CQjOUUyQvE7 = sq_GetCNRDObjectToActiveObject(CQjOUUyQvE7);
	if(!CQjOUUyQvE7) return;
	
	if(!CQjOUUyQvE7.isMovablePos(CQjOUUyQvE7.getXPos(), CQjOUUyQvE7.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQjOUUyQvE7,200);
	return;
}

function drawAppend_appendage_LastGenesis(CQEtHa9k, CQ4bUXZKjn, CQQh19EEuDFg, CQL4ubnU7, CQlZfpd2qvC)
{
	if(!CQEtHa9k) return;
	local CQIPSKXG = CQEtHa9k.getParent();
	if(!CQIPSKXG)
	{
		CQEtHa9k.setValid(false);
		return;
	}
	
	return;
}
