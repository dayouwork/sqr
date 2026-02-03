
function sq_AddFunctionName(CQe7sNVRqHZW)
{
	CQe7sNVRqHZW.sq_AddFunctionName("proc", "proc_appendage_UltimateBlade")
	CQe7sNVRqHZW.sq_AddFunctionName("onStart", "onStart_appendage_UltimateBlade")
	CQe7sNVRqHZW.sq_AddFunctionName("onEnd", "onEnd_appendage_UltimateBlade")
	CQe7sNVRqHZW.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_UltimateBlade")
}

function onVaildTimeEnd_appendage_UltimateBlade(CQXVThINNhqbf)
{
	if(!CQXVThINNhqbf) return;

	local CQxDKqqyxi = CQXVThINNhqbf.getParent();
	local CQPoqIhYaFu7 = CQXVThINNhqbf.getSource();

	if(!CQPoqIhYaFu7 || !CQxDKqqyxi) {
		CQXVThINNhqbf.setValid(false);
		return;
	}

}

function proc_appendage_UltimateBlade(CQ9q2CF9Rf9B7g)
{
	if(!CQ9q2CF9Rf9B7g)	return;
	local CQtlmftAWyI = CQ9q2CF9Rf9B7g.getParent();
	local CQB82UzrLVksV = CQ9q2CF9Rf9B7g.getSource();
	if(!CQB82UzrLVksV || !CQtlmftAWyI) {
		CQ9q2CF9Rf9B7g.setValid(false);
		return;
	}
	if(CQB82UzrLVksV.getState() != STATE_ULTIMATEBLADE)
		CQ9q2CF9Rf9B7g.setValid(false);
	return;
}

function onStart_appendage_UltimateBlade(CQvBoE4zn9)
{
	if(!CQvBoE4zn9)	return;
	local CQDFRZGXArbn = CQvBoE4zn9.getParent();
	
	return;
}

function onEnd_appendage_UltimateBlade(CQRpD9ys6XVmZM)
{
	if(!CQRpD9ys6XVmZM)	return;
	
	local CQiQvv9lole = CQRpD9ys6XVmZM.getParent();
	CQiQvv9lole = sq_GetCNRDObjectToActiveObject(CQiQvv9lole);
	if(!CQiQvv9lole) return;
	
	if(!CQiQvv9lole.isMovablePos(CQiQvv9lole.getXPos(), CQiQvv9lole.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQiQvv9lole,200);
	return;
}
