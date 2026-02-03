
function sq_AddFunctionName(CQubIpDtV7)
{
	CQubIpDtV7.sq_AddFunctionName("drawAppend", "drawAppend_appendage_Inferno")
	CQubIpDtV7.sq_AddFunctionName("proc", "proc_appendage_Inferno")
	CQubIpDtV7.sq_AddFunctionName("onStart", "onStart_appendage_Inferno")
	CQubIpDtV7.sq_AddFunctionName("onEnd", "onEnd_appendage_Inferno")
	CQubIpDtV7.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Inferno")
}

function proc_appendage_Inferno(CQMhlKWdlzW1)
{
	if(!CQMhlKWdlzW1)	return;
	local CQn4L7lVG = CQMhlKWdlzW1.getParent();
	if(!CQn4L7lVG)
	{
		CQMhlKWdlzW1.setValid(false);
		return;
	}
	
	if(CQMhlKWdlzW1.getVar("info").size_vector() != 2) return;
	
	local CQGZqcKOd5E = CQMhlKWdlzW1.getVar("info").get_vector(0);
	local CQhP3uox = CQMhlKWdlzW1.getVar("info").get_vector(1);
	if(CQMhlKWdlzW1.getVar("ani").get_obj_vector_size() == 0)
	{
		local CQpypHv72E = "character/priest/effect/animation/atinferno/hold/holda_loop_stake.ani";
		local CQ3nh48Zv2cw = sq_AddDrawOnlyAniFromParent(CQn4L7lVG, CQpypHv72E, 0, 1, 0);
		local CQqjFzLwZ = CQ3nh48Zv2cw.getCurrentAnimation();
		sq_moveWithParent(CQn4L7lVG, CQ3nh48Zv2cw);
		CQMhlKWdlzW1.getVar("ani").push_obj_vector(CQ3nh48Zv2cw);
	}
	return;
}

function onEnd_appendage_Inferno(CQQtNMuPnr)
{
	if(!CQQtNMuPnr)	return;
	destroyObjectByVar(CQQtNMuPnr, "ani");
	
	local CQIlOue4q = CQQtNMuPnr.getParent();
	CQIlOue4q = sq_GetCNRDObjectToActiveObject(CQIlOue4q);
	if(!CQIlOue4q) return;
		
	if(!CQIlOue4q.isMovablePos(CQIlOue4q.getXPos(), CQIlOue4q.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQIlOue4q,200);
	return;
}

function onVaildTimeEnd_appendage_Inferno(CQBhkNJq)
{
	if(!CQBhkNJq) return;

	local CQjz8Ijq = CQBhkNJq.getParent();
	CQjz8Ijq = sq_GetCNRDObjectToActiveObject(CQjz8Ijq);
	if(!CQjz8Ijq) return;
	
	local CQFsKbrj = "character/priest/effect/animation/atinferno/hold/holda_end_stake.ani";
	sq_AddDrawOnlyAniFromParent(CQjz8Ijq, CQFsKbrj, 0, 1, 0);
}

function appendage_onStart_Inferno(CQgWkoT2td)
{
	
}

function onStart_appendage_Inferno(CQmvJK2F5Wtn)
{
	if(!CQmvJK2F5Wtn)	return;
	local CQJgm7DnUX7 = CQmvJK2F5Wtn.getParent();
	appendage_onStart_Inferno(CQmvJK2F5Wtn);
	return;
}

function drawAppend_appendage_Inferno(CQk32cWR, CQaLiulDTe, CQ5ORHKyoLFJ, CQwtD4oYB, CQZbvzvVwpX)
{
	if(!CQk32cWR) return;
	local CQzhDt9P = CQk32cWR.getParent();
	if(!CQzhDt9P)
	{
		CQk32cWR.setValid(false);
		return;
	}
	
	return;
}
