
function sq_AddFunctionName(CQpw8td2j4kA)
{
	CQpw8td2j4kA.sq_AddFunctionName("proc", "proc_appendage_SecondSoul")
	CQpw8td2j4kA.sq_AddFunctionName("onStart", "onStart_appendage_SecondSoul")
	CQpw8td2j4kA.sq_AddFunctionName("onEnd", "onEnd_appendage_SecondSoul")
	CQpw8td2j4kA.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SecondSoul")
}

function appendage_onStart_SecondSoul(CQ3xODPpSmG)
{
	local CQqdz2wU = CQ3xODPpSmG.getParent();
	if(!CQqdz2wU)
	{
		CQ3xODPpSmG.setValid(false);
		return;
	}
	local CQKMLkjRq2 = CQqdz2wU.getCurrentAnimation() ? CQqdz2wU.getObjectHeight()/2:20;
	local CQTHleMFNneY = "character/priest/effect/animation/atsecondsoul/sin02_loop.ani";
	local CQsaLAAux = sq_AddDrawOnlyAniFromParent(CQqdz2wU, CQTHleMFNneY, 0 ,0 , CQKMLkjRq2);
	sq_moveWithParent(CQqdz2wU, CQsaLAAux);
	destroyObjectByVar(CQ3xODPpSmG, "SecondSoulPool");
	CQ3xODPpSmG.getVar("SecondSoulPool").push_obj_vector(CQsaLAAux);
}

function onEnd_appendage_SecondSoul(CQ6eQNevaNo)
{
	if(!CQ6eQNevaNo)	return;
	destroyObjectByVar(CQ6eQNevaNo, "SecondSoulPool");
	local CQec3h5B = CQ6eQNevaNo.getParent();
	CQec3h5B = sq_GetCNRDObjectToActiveObject(CQec3h5B);
	if(!CQec3h5B) return;
	
	if(!CQec3h5B.isMovablePos(CQec3h5B.getXPos(), CQec3h5B.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQec3h5B,200);
	return;
}

function proc_appendage_SecondSoul(CQXfpQHAWA)
{
	if(!CQXfpQHAWA)	return;
	local CQxRhIuW4VzE = CQXfpQHAWA.getParent();
	local CQP2G8Y8b = CQXfpQHAWA.getSource();
	CQP2G8Y8b = sq_GetCNRDObjectToSQRCharacter(CQP2G8Y8b);
	if(!CQxRhIuW4VzE || !CQP2G8Y8b)
	{
		CQXfpQHAWA.setValid(false);
		return;
	}
	if(CQP2G8Y8b.getState() != STATE_SECONDSOUL || CQP2G8Y8b.getSkillSubState() == 5)
		CQXfpQHAWA.setValid(false);
	return;
}


function onVaildTimeEnd_appendage_SecondSoul(CQ9Knv7XPOU)
{
	if(!CQ9Knv7XPOU) return;

	local CQtOFiKr = CQ9Knv7XPOU.getParent();
	local CQBtbJmlil = CQ9Knv7XPOU.getSource();

	if(!CQBtbJmlil || !CQtOFiKr) {
		CQ9Knv7XPOU.setValid(false);
		return;
	}

}

function onStart_appendage_SecondSoul(CQvbN5R5Va7C)
{
	if(!CQvbN5R5Va7C)	return;
	local CQDhyxVsQ = CQvbN5R5Va7C.getParent();
	appendage_onStart_SecondSoul(CQvbN5R5Va7C);
	return;
}
