
function sq_AddFunctionName(CQszQAN7)
{
	CQszQAN7.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BurnAtTheStake")
	CQszQAN7.sq_AddFunctionName("proc", "proc_appendage_BurnAtTheStake")
	CQszQAN7.sq_AddFunctionName("onStart", "onStart_appendage_BurnAtTheStake")
	CQszQAN7.sq_AddFunctionName("onEnd", "onEnd_appendage_BurnAtTheStake")
	CQszQAN7.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BurnAtTheStake")
}

function onVaildTimeEnd_appendage_BurnAtTheStake(CQ6d3MPLqB)
{
	if(!CQ6d3MPLqB) return;

	local CQeMpjwaFdqo = CQ6d3MPLqB.getParent();
	CQeMpjwaFdqo = sq_GetCNRDObjectToActiveObject(CQeMpjwaFdqo);
	if(!CQeMpjwaFdqo) {
		CQ6d3MPLqB.setValid(false);
		return;
	}

	local CQZHhQjT = "character/priest/effect/animation/atburnatthestake/monster/fire_end.ani";
	local CQzaGOM4aC = "character/priest/effect/animation/atburnatthestake/monster/fire_end1.ani";
	
	local CQOenByH1z9v = CQ6d3MPLqB.getVar("info").get_vector(0);
	local CQ8cNRxmW = CQ6d3MPLqB.getVar("info").get_vector(1);
	
	local CQWfbm5hLZk = 1.0 + (CQOenByH1z9v - 50)/50.0;
	local CQV1NsJG = 1.0 + (CQ8cNRxmW - 60)/60.0;
	local CQYJyXiiAE = sq_AddDrawOnlyAniFromParent(CQeMpjwaFdqo, CQZHhQjT, 0, 1, 0);
	local CQSsddYb5JVa = CQYJyXiiAE.getCurrentAnimation();
	CQSsddYb5JVa.setImageRate(CQWfbm5hLZk, CQV1NsJG);
	
	local CQYJyXiiAE = sq_AddDrawOnlyAniFromParent(CQeMpjwaFdqo, CQzaGOM4aC, 0, 1, 0);
	local CQSsddYb5JVa = CQYJyXiiAE.getCurrentAnimation();
	CQSsddYb5JVa.setImageRate(CQWfbm5hLZk, CQV1NsJG);
	
}

function onEnd_appendage_BurnAtTheStake(CQMvXLmt)
{
	if(!CQMvXLmt)	return;
	destroyObjectByVar(CQMvXLmt, "ani");
	
	local CQnge7R9GR = CQMvXLmt.getParent();
	if(!CQnge7R9GR) return;
	if(!CQnge7R9GR.isMovablePos(CQnge7R9GR.getXPos(), CQnge7R9GR.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQnge7R9GR,200);
	return;
}

function proc_appendage_BurnAtTheStake(CQp3ZYVCduAV)
{
	if(!CQp3ZYVCduAV)	return;
	local CQ3ZwiIOeBz = CQp3ZYVCduAV.getParent();
	if(!CQ3ZwiIOeBz)
	{
		CQp3ZYVCduAV.setValid(false);
		return;
	}
	
	if(CQp3ZYVCduAV.getVar("info").size_vector() != 2) return;
	
	local CQqP5HTx = CQp3ZYVCduAV.getVar("info").get_vector(0);
	local CQKya536vW = CQp3ZYVCduAV.getVar("info").get_vector(1);
	
	local CQTnkzFLZCMy = 1.0 + (CQqP5HTx - 50)/50.0;
	local CQsjHttwj = 1.0 + (CQKya536vW - 60)/60.0;
	local CQ65UFzkye7 = CQp3ZYVCduAV.getAppendageInfo().getValidTime();	
	local CQeXH243 = CQp3ZYVCduAV.getTimer().Get();
	
	if(CQp3ZYVCduAV.getVar("ani").get_obj_vector_size() == 0)
	{
		local CQXAUTpEmT = "character/priest/effect/animation/atburnatthestake/monster/fire_loop.ani";
		local CQxu1rbUDEFJ = sq_AddDrawOnlyAniFromParent(CQ3ZwiIOeBz, CQXAUTpEmT, 0, 1, 0);
		local CQPUuA92z = CQxu1rbUDEFJ.getCurrentAnimation();
		CQPUuA92z.setImageRate(CQTnkzFLZCMy, CQsjHttwj);
		CQPUuA92z.setAutoLayerWorkAnimationAddSizeRate(CQTnkzFLZCMy);
		sq_moveWithParent(CQ3ZwiIOeBz, CQxu1rbUDEFJ);
		CQp3ZYVCduAV.getVar("ani").push_obj_vector(CQxu1rbUDEFJ);
		sq_SetBodyEffect(CQ3ZwiIOeBz, CQ3ZwiIOeBz, true, sq_RGB(0,0,0), 100, CQ65UFzkye7 - CQeXH243, 100, 200);
	}
	
	return;
}

function appendage_onStart_BurnAtTheStake(CQ9kfMZGEjC)
{
	
}

function onStart_appendage_BurnAtTheStake(CQt6SjEi)
{
	if(!CQt6SjEi)	return;
	local CQBCYQURrM = CQt6SjEi.getParent();
	appendage_onStart_BurnAtTheStake(CQt6SjEi);
	return;
}

function drawAppend_appendage_BurnAtTheStake(CQvSVOMNKRi9, CQDFcVASb, CQRpCReYPBP, CQiQrmk9, CQ1z7a1CuW)
{
	if(!CQvSVOMNKRi9) return;
	local CQU9sXSrCCni = CQvSVOMNKRi9.getParent();
	if(!CQU9sXSrCCni)
	{
		CQvSVOMNKRi9.setValid(false);
		return;
	}
	
	return;
}
