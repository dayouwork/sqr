
function sq_AddFunctionName(CQB8G93I)
{
	CQB8G93I.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DarkImpulse")
	CQB8G93I.sq_AddFunctionName("proc", "proc_appendage_DarkImpulse")
	CQB8G93I.sq_AddFunctionName("onStart", "onStart_appendage_DarkImpulse")
	CQB8G93I.sq_AddFunctionName("onEnd", "onEnd_appendage_DarkImpulse")
	CQB8G93I.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DarkImpulse")
}

function onVaildTimeEnd_appendage_DarkImpulse(CQ5aroC)
{
	if(!CQ5aroC) return;

	local CQpkJR35WSx = CQ5aroC.getParent();
	local CQRpbKzKf = CQ5aroC.getSource();

	if(!CQRpbKzKf || !CQpkJR35WSx) {
		CQ5aroC.setValid(false);
		return;
	}

}

function proc_appendage_DarkImpulse(CQUQN74QrJZ)
{
	if(!CQUQN74QrJZ)	return;
	local CQHzyYHjKh = CQUQN74QrJZ.getParent();
	if(!CQHzyYHjKh)
	{
		CQUQN74QrJZ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DarkImpulse(CQj9duu)
{
	if(!CQj9duu)	return;
	local CQENAHdpP = CQj9duu.getParent();
	
	return;
}

function onEnd_appendage_DarkImpulse(CQ4Hx4XnkR9)
{
	if(!CQ4Hx4XnkR9)	return;
	
	local CQqaPza1 = CQ4Hx4XnkR9.getParent();
	CQqaPza1 = sq_GetCNRDObjectToActiveObject(CQqaPza1);
	if(!CQqaPza1) return;
	
	if(!CQqaPza1.isMovablePos(CQqaPza1.getXPos(), CQqaPza1.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQqaPza1,200);
	return;
}

function drawAppend_appendage_DarkImpulse(CQKsxtUFC, CQTrXDfyq9H, CQsYw2Cf, CQ6R5TeB9X, CQe2aek)
{
	if(!CQKsxtUFC) return;
	local CQXKkA2c1 = CQKsxtUFC.getParent();
	if(!CQXKkA2c1)
	{
		CQKsxtUFC.setValid(false);
		return;
	}
	
	return;
}
