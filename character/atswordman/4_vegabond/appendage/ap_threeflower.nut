
function sq_AddFunctionName(CQfJvwUUo4lO)
{
	CQfJvwUUo4lO.sq_AddFunctionName("proc", "proc_appendage_ThreeFlower")
	CQfJvwUUo4lO.sq_AddFunctionName("onStart", "onStart_appendage_ThreeFlower")
	CQfJvwUUo4lO.sq_AddFunctionName("onEnd", "onEnd_appendage_ThreeFlower")
	CQfJvwUUo4lO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ThreeFlower")
}

function onVaildTimeEnd_appendage_ThreeFlower(CQusVOR1BTJy5n)
{
	if(!CQusVOR1BTJy5n) return;

	local CQMrWBSFzEn = CQusVOR1BTJy5n.getParent();
	local CQnYVRrnH2Nl6 = CQusVOR1BTJy5n.getSource();

	if(!CQnYVRrnH2Nl6 || !CQMrWBSFzEn) {
		CQusVOR1BTJy5n.setValid(false);
		return;
	}

}

function proc_appendage_ThreeFlower(CQGRWmTfdn)
{
	if(!CQGRWmTfdn)	return;
	local CQh28s2Beo61 = CQGRWmTfdn.getParent();
	local CQpKIXDy2MEK3v = CQGRWmTfdn.getSource();
	if(!CQpKIXDy2MEK3v || !CQh28s2Beo61) {
		CQGRWmTfdn.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ThreeFlower(CQ3IldWcvvh)
{
	if(!CQ3IldWcvvh)	return;
	local CQqWLn78ZyDAL = CQ3IldWcvvh.getParent();
	
	return;
}

function onEnd_appendage_ThreeFlower(CQKvQpKPjB)
{
	if(!CQKvQpKPjB)	return;
	
	local CQTgKLorucZQ = CQKvQpKPjB.getParent();
	CQTgKLorucZQ = sq_GetCNRDObjectToActiveObject(CQTgKLorucZQ);
	if(!CQTgKLorucZQ) return;
	
	if(!CQTgKLorucZQ.isMovablePos(CQTgKLorucZQ.getXPos(), CQTgKLorucZQ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQTgKLorucZQ,200);
	return;
}
