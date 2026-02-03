
function sq_AddFunctionName(CQ2RZbBovU)
{
	CQ2RZbBovU.sq_AddFunctionName("proc", "proc_appendage_MoonLightSlash")
	CQ2RZbBovU.sq_AddFunctionName("onStart", "onStart_appendage_MoonLightSlash")
	CQ2RZbBovU.sq_AddFunctionName("onEnd", "onEnd_appendage_MoonLightSlash")
	CQ2RZbBovU.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_MoonLightSlash")
}

function onVaildTimeEnd_appendage_MoonLightSlash(CQm2woOhOpNq)
{
	if(!CQm2woOhOpNq) return;

	local CQJK5KQMj1WzLK = CQm2woOhOpNq.getParent();
	local CQkIa7hDub6 = CQm2woOhOpNq.getSource();

	if(!CQkIa7hDub6 || !CQJK5KQMj1WzLK) {
		CQm2woOhOpNq.setValid(false);
		return;
	}

}

function proc_appendage_MoonLightSlash(CQaWjcNbCDagP)
{
	if(!CQaWjcNbCDagP)	return;
	local CQ5vHuAdqN = CQaWjcNbCDagP.getParent();
	local CQwgUGxVFYDX = CQaWjcNbCDagP.getSource();
	CQwgUGxVFYDX = sq_GetCNRDObjectToSQRCharacter(CQwgUGxVFYDX);
	if(!CQwgUGxVFYDX || !CQ5vHuAdqN) {
		CQaWjcNbCDagP.setValid(false);
		return;
	}
	if(CQwgUGxVFYDX.getState() != STATE_MOONLIGHTSLASH || CQwgUGxVFYDX.getSkillSubState() == 7)
		CQaWjcNbCDagP.setValid(false);
	return;
}

function onStart_appendage_MoonLightSlash(CQZ3H45tzPcDaE)
{
	if(!CQZ3H45tzPcDaE)	return;
	local CQzLUzHxE8X = CQZ3H45tzPcDaE.getParent();
	
	return;
}

function onEnd_appendage_MoonLightSlash(CQOOMWuCMxQws)
{
	if(!CQOOMWuCMxQws)	return;
	
	local CQ8PuDcOrI = CQOOMWuCMxQws.getParent();
	CQ8PuDcOrI = sq_GetCNRDObjectToActiveObject(CQ8PuDcOrI);
	if(!CQ8PuDcOrI) return;
	
	if(!CQ8PuDcOrI.isMovablePos(CQ8PuDcOrI.getXPos(), CQ8PuDcOrI.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ8PuDcOrI,200);
	return;
}
