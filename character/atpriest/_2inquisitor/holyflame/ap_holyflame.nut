
function sq_AddFunctionName(CQMKr63p)
{
	CQMKr63p.sq_AddFunctionName("drawAppend", "drawAppend_appendage_HolyFlame")
	CQMKr63p.sq_AddFunctionName("proc", "proc_appendage_HolyFlame")
	CQMKr63p.sq_AddFunctionName("onStart", "onStart_appendage_HolyFlame")
	CQMKr63p.sq_AddFunctionName("onEnd", "onEnd_appendage_HolyFlame")
	CQMKr63p.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_HolyFlame")
}

function onVaildTimeEnd_appendage_HolyFlame(CQnI7cFUGk)
{
	if(!CQnI7cFUGk) return;

	local CQGWIuvgdpVH = CQnI7cFUGk.getParent();
	local CQhvTG8Fe = CQnI7cFUGk.getSource();

	if(!CQhvTG8Fe || !CQGWIuvgdpVH) {
		CQnI7cFUGk.setValid(false);
		return;
	}

}

function proc_appendage_HolyFlame(CQpgK4Lu2g5)
{
	if(!CQpgK4Lu2g5)	return;
	local CQ33Tzpv = CQpgK4Lu2g5.getParent();
	CQ33Tzpv = sq_GetCNRDObjectToSQRCharacter(CQ33Tzpv);
	if(!CQ33Tzpv)
	{
		CQpgK4Lu2g5.setValid(false);
		return;
	}
	
	if(!CQ33Tzpv.sq_GetSkillLoad(SKILL_HOLYFLAME))
		CQ33Tzpv.sq_AddSkillLoad(SKILL_HOLYFLAME, 110, CQ33Tzpv.getVar("HolyFlameCount").getInt(0), 1000);
	
	if(IsInterval(CQpgK4Lu2g5, 400) && CQ33Tzpv.getMyPassiveObjectCount(26464) < 1 && CQ33Tzpv.isMyControlObject())
		CQ33Tzpv.sq_SendCreatePassiveObjectPacket(26464, 0, 0, 0, 0);
	
	return;
}

function appendage_onStart_HolyFlame(CQqLKWnBON)
{
	
}

function onStart_appendage_HolyFlame(CQKOqDdAhYA7)
{
	if(!CQKOqDdAhYA7)	return;
	local CQTt21PYy = CQKOqDdAhYA7.getParent();
	appendage_onStart_HolyFlame(CQKOqDdAhYA7);
	return;
}

function onEnd_appendage_HolyFlame(CQsbokw8XVL)
{
	if(!CQsbokw8XVL)	return;
	
	local CQXhgejX = CQsbokw8XVL.getParent();
	CQXhgejX = sq_GetCNRDObjectToActiveObject(CQXhgejX);
	if(!CQXhgejX) return;
	
	if(!CQXhgejX.isMovablePos(CQXhgejX.getXPos(), CQXhgejX.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQXhgejX,200);
	return;
}

function drawAppend_appendage_HolyFlame(CQx4FPMrDIMP, CQPZvNAlz, CQ9ADhe5El8, CQWuvq5sMasz, CQVUBIHQr)
{
	if(!CQx4FPMrDIMP) return;
	local CQYktVijKkF = CQx4FPMrDIMP.getParent();
	if(!CQYktVijKkF)
	{
		CQx4FPMrDIMP.setValid(false);
		return;
	}
	
	return;
}
