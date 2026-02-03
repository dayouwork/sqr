
function sq_AddFunctionName(CQMnxIUzGsFso3)
{
	CQMnxIUzGsFso3.sq_AddFunctionName("proc", "proc_appendage_BladeMasteryBuff")
	CQMnxIUzGsFso3.sq_AddFunctionName("onStart", "onStart_appendage_BladeMasteryBuff")
	CQMnxIUzGsFso3.sq_AddFunctionName("onEnd", "onEnd_appendage_BladeMasteryBuff")
	CQMnxIUzGsFso3.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BladeMasteryBuff")
}

function onVaildTimeEnd_appendage_BladeMasteryBuff(CQnjXVM6d4Y)
{
	if(!CQnjXVM6d4Y) return;

	local CQG5wfALsqCnQ = CQnjXVM6d4Y.getParent();
	local CQhX5UrQ2E = CQnjXVM6d4Y.getSource();

	if(!CQhX5UrQ2E || !CQG5wfALsqCnQ) {
		CQnjXVM6d4Y.setValid(false);
		return;
	}

}

function proc_appendage_BladeMasteryBuff(CQpAaETkt23l)
{
	if(!CQpAaETkt23l)	return;
	local CQ3u5Z23Lnidn1 = CQpAaETkt23l.getParent();
	local CQqUa9DphFf = CQpAaETkt23l.getSource();
	if(!CQqUa9DphFf || !CQ3u5Z23Lnidn1) {
		CQpAaETkt23l.setValid(false);
		return;
	}
	local CQKkjvWUAMPKU = CQ3u5Z23Lnidn1.getState();
	local CQT6Ho7g6v = CQ3u5Z23Lnidn1.getCurrentSkillIndex();
	if(CQT6Ho7g6v != CQpAaETkt23l.getVar("info").get_vector(2))
		CQpAaETkt23l.setValid(false);
	return;
}

function onStart_appendage_BladeMasteryBuff(CQsCUKKFmAJu)
{
	if(!CQsCUKKFmAJu)	return;
	local CQ6V16ouB9nmYF = CQsCUKKFmAJu.getParent();
	
	return;
}

function onEnd_appendage_BladeMasteryBuff(CQeDucvvzcN)
{
	if(!CQeDucvvzcN)	return;
	
	local CQXpfu8NEOWdR = CQeDucvvzcN.getParent();
	CQXpfu8NEOWdR = sq_GetCNRDObjectToActiveObject(CQXpfu8NEOWdR);
	if(!CQXpfu8NEOWdR) return;
	
	if(!CQXpfu8NEOWdR.isMovablePos(CQXpfu8NEOWdR.getXPos(), CQXpfu8NEOWdR.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQXpfu8NEOWdR,200);
	return;
}
