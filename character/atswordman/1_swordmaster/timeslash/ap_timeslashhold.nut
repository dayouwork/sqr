
function sq_AddFunctionName(CQu7HCfsc3fT)
{
	CQu7HCfsc3fT.sq_AddFunctionName("proc", "proc_appendage_TimeSlashHold")
	CQu7HCfsc3fT.sq_AddFunctionName("onStart", "onStart_appendage_TimeSlashHold")
	CQu7HCfsc3fT.sq_AddFunctionName("onEnd", "onEnd_appendage_TimeSlashHold")
	CQu7HCfsc3fT.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_TimeSlashHold")
}

function onVaildTimeEnd_appendage_TimeSlashHold(CQMVUdVTsjP8yA)
{
	if(!CQMVUdVTsjP8yA) return;

	local CQnD1nI42pl = CQMVUdVTsjP8yA.getParent();
	local CQGoipTJt1KJn = CQMVUdVTsjP8yA.getSource();

	if(!CQGoipTJt1KJn || !CQnD1nI42pl) {
		CQMVUdVTsjP8yA.setValid(false);
		return;
	}

}

function proc_appendage_TimeSlashHold(CQhqfL2mZb)
{
	if(!CQhqfL2mZb)	return;
	local CQplS8DhhuNy = CQhqfL2mZb.getParent();
	local CQ38YYW1ANWUcP = CQhqfL2mZb.getSource();
	CQ38YYW1ANWUcP = sq_GetCNRDObjectToSQRCharacter(CQ38YYW1ANWUcP);
	if(!CQ38YYW1ANWUcP || !CQplS8DhhuNy) {
		CQhqfL2mZb.setValid(false);
		return;
	}
	if(CQ38YYW1ANWUcP.getState() != STATE_TIMESLASH || CQ38YYW1ANWUcP.getSkillSubState() == 3)
		CQhqfL2mZb.setValid(false);
	return;
}

function onStart_appendage_TimeSlashHold(CQqBVili6Y6)
{
	if(!CQqBVili6Y6)	return;
	local CQKFYJ3boPa9Y = CQqBVili6Y6.getParent();
	
	return;
}

function onEnd_appendage_TimeSlashHold(CQTpC5oMBC)
{
	if(!CQTpC5oMBC)	return;
	
	local CQsQrxvDzxDJ = CQTpC5oMBC.getParent();
	CQsQrxvDzxDJ = sq_GetCNRDObjectToActiveObject(CQsQrxvDzxDJ);
	if(!CQsQrxvDzxDJ) return;
	
	if(!CQsQrxvDzxDJ.isMovablePos(CQsQrxvDzxDJ.getXPos(), CQsQrxvDzxDJ.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQsQrxvDzxDJ,200);
	return;
}
