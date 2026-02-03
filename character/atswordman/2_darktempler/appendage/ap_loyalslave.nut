
function sq_AddFunctionName(CQMVdA3j91EaD)
{
	CQMVdA3j91EaD.sq_AddFunctionName("proc", "proc_appendage_LoyalSlave")
	CQMVdA3j91EaD.sq_AddFunctionName("onStart", "onStart_appendage_LoyalSlave")
	CQMVdA3j91EaD.sq_AddFunctionName("onEnd", "onEnd_appendage_LoyalSlave")
	CQMVdA3j91EaD.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_LoyalSlave")
}

function onAttackParent_appendage_LoyalSlave(CQnDPNFJwg, CQGoxhtpHiDb, CQhqXQzUYNcjOy,CQplxI51IYZ, CQ38XVEF3tqBA)
{
	if(!CQnDPNFJwg) return;
	local CQqNwfnuyV = CQnDPNFJwg.getParent();
	if(!CQqNwfnuyV) return;
	local CQKM5UdfXxuJ = CQnDPNFJwg.getVar("info").get_vector(0);	
	if(sq_getRandom(0, 99) >= CQKM5UdfXxuJ) return;
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQhqXQzUYNcjOy, "character/atswordman/2_darktempler/appendage/ap_loyalslavecool.nut")) return;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQhqXQzUYNcjOy, "character/atswordman/2_darktempler/appendage/ap_loyalslavedamager.nut")) return;
	
	local CQ6HaaXBmI9 = CNSquirrelAppendage.sq_AppendAppendage(CQhqXQzUYNcjOy, CQqNwfnuyV, SKILL_LOYALSLAVE, false, "character/atswordman/2_darktempler/appendage/ap_loyalslavedamager.nut", true);
	if(CQ6HaaXBmI9)
	{
		CQ6HaaXBmI9.getAppendageInfo().setValidTime(CQnDPNFJwg.getVar("info").get_vector(1));	
		CQ6HaaXBmI9.getVar("info").clear_vector();
		CQ6HaaXBmI9.getVar("info").push_vector(CQnDPNFJwg.getVar("info").get_vector(2));	
		CQ6HaaXBmI9.getVar("info").push_vector(CQnDPNFJwg.getVar("info").get_vector(3));	
	}
	return;
}

function proc_appendage_LoyalSlave(CQeakZaASZIyi)
{
	if(!CQeakZaASZIyi)	return;
	local CQXeH9Uc7l = CQeakZaASZIyi.getParent();
	local CQxcUbM8paHl = CQeakZaASZIyi.getSource();
	if(!CQxcUbM8paHl || !CQXeH9Uc7l) {
		CQeakZaASZIyi.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_LoyalSlave(CQPfHoAPN3b9WG)
{
	if(!CQPfHoAPN3b9WG)	return;
	local CQ91UKeexjV = CQPfHoAPN3b9WG.getParent();
	
	return;
}

function onEnd_appendage_LoyalSlave(CQtJ17TlJpeKt)
{
	if(!CQtJ17TlJpeKt)	return;
	
	local CQBsuc2ZR1 = CQtJ17TlJpeKt.getParent();
	CQBsuc2ZR1 = sq_GetCNRDObjectToActiveObject(CQBsuc2ZR1);
	if(!CQBsuc2ZR1) return;
	
	if(!CQBsuc2ZR1.isMovablePos(CQBsuc2ZR1.getXPos(), CQBsuc2ZR1.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQBsuc2ZR1,200);
	return;
}
