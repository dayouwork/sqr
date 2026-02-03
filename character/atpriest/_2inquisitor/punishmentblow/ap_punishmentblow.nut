
function sq_AddFunctionName(CQn3gJsFIH7)
{
	CQn3gJsFIH7.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PunishmentBlow")
	CQn3gJsFIH7.sq_AddFunctionName("proc", "proc_appendage_PunishmentBlow")
	CQn3gJsFIH7.sq_AddFunctionName("onStart", "onStart_appendage_PunishmentBlow")
	CQn3gJsFIH7.sq_AddFunctionName("onEnd", "onEnd_appendage_PunishmentBlow")
	CQn3gJsFIH7.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PunishmentBlow")
}

function onVaildTimeEnd_appendage_PunishmentBlow(CQGLF5mn)
{
	if(!CQGLF5mn) return;

	local CQhObxRfyi = CQGLF5mn.getParent();
	local CQptNASDXFD6 = CQGLF5mn.getSource();

	if(!CQptNASDXFD6 || !CQhObxRfyi) {
		CQGLF5mn.setValid(false);
		return;
	}

}

function proc_appendage_PunishmentBlow(CQ3btNrym)
{
	if(!CQ3btNrym)	return;
	local CQqh9hlcDyX = CQ3btNrym.getParent();
	if(!CQqh9hlcDyX)
	{
		CQ3btNrym.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_PunishmentBlow(CQK4Pq3V)
{
	
}

function onStart_appendage_PunishmentBlow(CQTZxIFPp9)
{
	if(!CQTZxIFPp9)	return;
	local CQsPPVteNWiv = CQTZxIFPp9.getParent();
	appendage_onStart_PunishmentBlow(CQTZxIFPp9);
	return;
}

function onEnd_appendage_PunishmentBlow(CQ6yzf87x)
{
	if(!CQ6yzf87x)	return;
	
	local CQenZULZJlO = CQ6yzf87x.getParent();
	CQenZULZJlO = sq_GetCNRDObjectToActiveObject(CQenZULZJlO);
	if(!CQenZULZJlO) return;
	
	if(!CQenZULZJlO.isMovablePos(CQenZULZJlO.getXPos(), CQenZULZJlO.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQenZULZJlO,200);
	return;
}

function drawAppend_appendage_PunishmentBlow(CQXjwapa, CQxk5ZbTOL, CQP6E9944knJ, CQ9VjbZJn, CQtDHowmCHr)
{
	if(!CQXjwapa) return;
	local CQBojKjh = CQXjwapa.getParent();
	if(!CQBojKjh)
	{
		CQXjwapa.setValid(false);
		return;
	}
	
	return;
}
