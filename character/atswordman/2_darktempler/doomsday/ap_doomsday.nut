
function sq_AddFunctionName(CQ7aJdK9wQo72y)
{
	CQ7aJdK9wQo72y.sq_AddFunctionName("proc", "proc_appendage_Doomsday")
	CQ7aJdK9wQo72y.sq_AddFunctionName("onStart", "onStart_appendage_Doomsday")
	CQ7aJdK9wQo72y.sq_AddFunctionName("onEnd", "onEnd_appendage_Doomsday")
	CQ7aJdK9wQo72y.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Doomsday")
}

function onVaildTimeEnd_appendage_Doomsday(CQrembmCHJf)
{
	if(!CQrembmCHJf) return;

	local CQCc2pRWY3PG3 = CQrembmCHJf.getParent();
	local CQcfoLVzIm = CQrembmCHJf.getSource();

	if(!CQcfoLVzIm || !CQCc2pRWY3PG3) {
		CQrembmCHJf.setValid(false);
		return;
	}

}

function proc_appendage_Doomsday(CQA2R7I63GKO)
{
	if(!CQA2R7I63GKO)	return;
	local CQdKDYqIyRUyNv = CQA2R7I63GKO.getParent();
	local CQyIRigQZbN = CQA2R7I63GKO.getSource();
	if(!CQyIRigQZbN || !CQdKDYqIyRUyNv) {
		CQA2R7I63GKO.setValid(false);
		return;
	}
	if(CQA2R7I63GKO.getTimer().Get() >= CQA2R7I63GKO.getVar("info").get_vector(0))
		CQA2R7I63GKO.getVar().setBool(0, true);
	return;
}


function onStart_appendage_Doomsday(CQNWDHDkjDWlM)
{
	if(!CQNWDHDkjDWlM)	return;
	local CQbvYkWKSd = CQNWDHDkjDWlM.getParent();
	
	return;
}

function onEnd_appendage_Doomsday(CQFgVelp7Ya1)
{
	if(!CQFgVelp7Ya1)	return;
	
	local CQghWP4jpPhKSc = CQFgVelp7Ya1.getParent();
	CQghWP4jpPhKSc = sq_GetCNRDObjectToActiveObject(CQghWP4jpPhKSc);
	if(!CQghWP4jpPhKSc) return;
	
	if(!CQghWP4jpPhKSc.isMovablePos(CQghWP4jpPhKSc.getXPos(), CQghWP4jpPhKSc.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQghWP4jpPhKSc,200);
	return;
}
