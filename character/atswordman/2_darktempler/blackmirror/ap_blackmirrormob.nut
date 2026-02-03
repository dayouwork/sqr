
function sq_AddFunctionName(CQ3sJO8xhMd3)
{
	CQ3sJO8xhMd3.sq_AddFunctionName("proc", "proc_appendage_BlackMirrorMob")
	CQ3sJO8xhMd3.sq_AddFunctionName("onStart", "onStart_appendage_BlackMirrorMob")
	CQ3sJO8xhMd3.sq_AddFunctionName("onEnd", "onEnd_appendage_BlackMirrorMob")
	CQ3sJO8xhMd3.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BlackMirrorMob")
}

function onVaildTimeEnd_appendage_BlackMirrorMob(CQqrkVL7yvPZFX)
{
	if(!CQqrkVL7yvPZFX) return;

	local CQKYJREI6Al = CQqrkVL7yvPZFX.getParent();
	local CQTRmUnwm9JoG = CQqrkVL7yvPZFX.getSource();

	if(!CQTRmUnwm9JoG || !CQKYJREI6Al) {
		CQqrkVL7yvPZFX.setValid(false);
		return;
	}

}

function proc_appendage_BlackMirrorMob(CQs21adTDc)
{
	if(!CQs21adTDc)	return;
	local CQXKiXXKlOBx = CQs21adTDc.getParent();
	local CQxIR9wEp6W = CQs21adTDc.getSource();
	if(!CQxIR9wEp6W || !CQXKiXXKlOBx) {
		CQs21adTDc.setValid(false);
		return;
	}
	local CQPWDyjmNw63a = sq_GetDistanceObject(CQXKiXXKlOBx, CQxIR9wEp6W, true);
	local CQ9vvGM2es = CQs21adTDc.getVar("info").get_vector(0);
	if(CQPWDyjmNw63a < CQ9vvGM2es)
	{
		CQs21adTDc.getVar("pos").setInt(0, CQXKiXXKlOBx.getXPos());
		CQs21adTDc.getVar("pos").setInt(1, CQXKiXXKlOBx.getYPos());
	}
	else
	{
		sq_setCurrentAxisPos(CQXKiXXKlOBx, 0, CQs21adTDc.getVar("pos").getInt(0));
		sq_setCurrentAxisPos(CQXKiXXKlOBx, 1, CQs21adTDc.getVar("pos").getInt(1));
	}
	return;
}


function onStart_appendage_BlackMirrorMob(CQtgS3AGJ4gS)
{
	if(!CQtgS3AGJ4gS)	return;
	local CQB3YleiRqDoid = CQtgS3AGJ4gS.getParent();
	
	return;
}

function onEnd_appendage_BlackMirrorMob(CQvLVWkgOEc)
{
	if(!CQvLVWkgOEc)	return;
	
	local CQDZWSJN42Zrq = CQvLVWkgOEc.getParent();
	CQDZWSJN42Zrq = sq_GetCNRDObjectToActiveObject(CQDZWSJN42Zrq);
	if(!CQDZWSJN42Zrq) return;
	
	if(!CQDZWSJN42Zrq.isMovablePos(CQDZWSJN42Zrq.getXPos(), CQDZWSJN42Zrq.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQDZWSJN42Zrq,200);
	return;
}
