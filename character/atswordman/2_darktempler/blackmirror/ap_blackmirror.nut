
function sq_AddFunctionName(CQQFJ7a2nVt)
{
	CQQFJ7a2nVt.sq_AddFunctionName("proc", "proc_appendage_BlackMirror")
	CQQFJ7a2nVt.sq_AddFunctionName("onStart", "onStart_appendage_BlackMirror")
	CQQFJ7a2nVt.sq_AddFunctionName("onEnd", "onEnd_appendage_BlackMirror")
	CQQFJ7a2nVt.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BlackMirror")
	CQQFJ7a2nVt.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_BlackMirror")
	CQQFJ7a2nVt.sq_AddFunctionName("onDamageParent", "onDamageParent_appendage_BlackMirror")
}

function getImmuneTypeDamageRate_appendage_BlackMirror(CQLpkYUGCd7qX, CQlQJufiTW, CQIzUHCRoXjd)
{
	if (!CQLpkYUGCd7qX) return CQlQJufiTW;
	local CQ7x15sN87F2Jk = CQLpkYUGCd7qX.getVar("info").get_vector(1);
	return CQlQJufiTW - CQ7x15sN87F2Jk;
}

function onDamageParent_appendage_BlackMirror(CQrdizmSQeY,CQCMRt1YGLXPK, CQcHDFS9ck, CQAaY2rCsq3p)
{
	if(!CQrdizmSQeY) return;
	local CQdeSTTW2JiwFh = CQrdizmSQeY.getParent();
	local CQycYr3zthc = CQrdizmSQeY.getVar("info").get_vector(0);
	if(CQycYr3zthc <= 0)
		CQrdizmSQeY.setValid(false); 
	CQrdizmSQeY.getVar("info").set_vector(1, CQycYr3zthc - 1);
	return;
}

function onVaildTimeEnd_appendage_BlackMirror(CQNfVAFXZiXgG)
{
	if(!CQNfVAFXZiXgG) return;

	local CQb1WMvIUF = CQNfVAFXZiXgG.getParent();
	local CQoK7h8QSR2C = CQNfVAFXZiXgG.getSource();

	if(!CQoK7h8QSR2C || !CQb1WMvIUF) {
		CQNfVAFXZiXgG.setValid(false);
		return;
	}

}

function proc_appendage_BlackMirror(CQ1IIQL57yu)
{
	if(!CQ1IIQL57yu)	return;
	local CQUWlOpKoVdp = CQ1IIQL57yu.getParent();
	local CQHvLVbpB9Oeij = CQ1IIQL57yu.getSource();
	if(!CQHvLVbpB9Oeij || !CQUWlOpKoVdp) {
		CQ1IIQL57yu.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BlackMirror(CQjgTR9jzWT)
{
	if(!CQjgTR9jzWT)	return;
	local CQE3KmO2HXHgo = CQjgTR9jzWT.getParent();
	
	CQjgTR9jzWT.sq_AddEffectFront("character/swordman/effect/animation/atblackmirror/shelter.ani");
	return;
}

function onEnd_appendage_BlackMirror(CQ4LqaQFfl)
{
	if(!CQ4LqaQFfl)	return;
	CQ4LqaQFfl.sq_DeleteEffectFront();
	
	local CQQO3XjnIeBC = CQ4LqaQFfl.getParent();
	CQQO3XjnIeBC = sq_GetCNRDObjectToActiveObject(CQQO3XjnIeBC);
	if(!CQQO3XjnIeBC) return;
	
	if(!CQQO3XjnIeBC.isMovablePos(CQQO3XjnIeBC.getXPos(), CQQO3XjnIeBC.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQQO3XjnIeBC,200);
	return;
}
