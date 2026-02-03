
function sq_AddFunctionName(CQqrvpgqgpoOA)
{
	CQqrvpgqgpoOA.sq_AddFunctionName("proc", "proc_appendage_ThunderSlash")
	CQqrvpgqgpoOA.sq_AddFunctionName("onStart", "onStart_appendage_ThunderSlash")
	CQqrvpgqgpoOA.sq_AddFunctionName("onEnd", "onEnd_appendage_ThunderSlash")
	CQqrvpgqgpoOA.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ThunderSlash")
}

function onVaildTimeEnd_appendage_ThunderSlash(CQKYBLBjPJ)
{
	if(!CQKYBLBjPJ) return;

	local CQTgY7OJ5hPm = CQKYBLBjPJ.getParent();
	local CQs3VYQoUizlIC = CQKYBLBjPJ.getSource();

	if(!CQs3VYQoUizlIC || !CQTgY7OJ5hPm) {
		CQKYBLBjPJ.setValid(false);
		return;
	}

}

function proc_appendage_ThunderSlash(CQ6LWuhnVNK)
{
	if(!CQ6LWuhnVNK)	return;
	local CQeO8HN1lRUMW = CQ6LWuhnVNK.getParent();
	local CQPtOktFpyN3 = CQ6LWuhnVNK.getSource();
	CQPtOktFpyN3 = sq_GetCNRDObjectToCharacter(CQPtOktFpyN3);
	if(!CQPtOktFpyN3 || !CQeO8HN1lRUMW) {
		CQ6LWuhnVNK.setValid(false);
		return;
	}
	if(CQPtOktFpyN3.getState() != STATE_THUNDERSLASH)
		CQ6LWuhnVNK.setValid(false);
	return;
}

function onStart_appendage_ThunderSlash(CQ9blwzbdVtZtg)
{
	if(!CQ9blwzbdVtZtg)	return;
	local CQthLP4fex7 = CQ9blwzbdVtZtg.getParent();
	
	return;
}

function onEnd_appendage_ThunderSlash(CQB4QNGB2Waoy)
{
	if(!CQB4QNGB2Waoy)	return;
	
	local CQv5LgutvX = CQB4QNGB2Waoy.getParent();
	CQv5LgutvX = sq_GetCNRDObjectToActiveObject(CQv5LgutvX);
	if(!CQv5LgutvX) return;
	
	if(!CQv5LgutvX.isMovablePos(CQv5LgutvX.getXPos(), CQv5LgutvX.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQv5LgutvX,200);
	return;
}
