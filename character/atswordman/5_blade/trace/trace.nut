
function checkExecutableSkill_Trace(CQnKRlnEbj)
{
	if (!CQnKRlnEbj) return false;
	local CQGOSWdmPoxD = CQnKRlnEbj.sq_IsUseSkill(SKILL_TRACE);
	
	if (CQGOSWdmPoxD)
	{
		CreateBuffCutin(CQnKRlnEbj,"etc/ultimateskillani/atsword_blade_neo_buff.ani");
		CQnKRlnEbj.sq_AddSetStatePacket(STATE_TRACE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Trace(CQhtYDX35HLp9H)
{
	if (!CQhtYDX35HLp9H) return false;
	return true;
}

function onSetState_Trace(CQpbV1wGigm, CQ3hWkjiVu1YN, CQq48eMglD, CQKZrPSNGfzj)
{
	if(!CQpbV1wGigm) return;
	local CQ6P7drSdtK = sq_GetSkillLevel(CQpbV1wGigm, SKILL_TRACE);

	CQpbV1wGigm.sq_StopMove();
	CQpbV1wGigm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_TRACE_BODY);
	Body5Blade(CQpbV1wGigm, "TRACE_BODY");
	sq_CreateDrawOnlyObject(CQpbV1wGigm, "character/swordman/effect/animation/attrace/tracebottom_02.ani", 2, true);
	sq_CreateDrawOnlyObject(CQpbV1wGigm, "character/swordman/effect/animation/attrace/tracefront_00.ani", ENUM_DRAWLAYER_NORMAL, true);
	
	CQpbV1wGigm.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	if(CQpbV1wGigm.isMyControlObject())
		sq_flashScreen(CQpbV1wGigm,200, 400, 100, 51, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
}

function onEndCurrentAni_Trace(CQeyIbTvsCmB1)
{
	if(!CQeyIbTvsCmB1) return;
	if(!CQeyIbTvsCmB1.isMyControlObject()) return;
	CQeyIbTvsCmB1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_Trace(CQXnlpJ918, CQxjLLiAYrts)
{
	if (!CQXnlpJ918) return false;
	local CQP5q7YWLZ7WD5 = sq_GetSkillLevel(CQXnlpJ918, SKILL_TRACE);
	switch(CQxjLLiAYrts)
	{
	case 401:
		local CQ9X3Y7zhTs = CNSquirrelAppendage.sq_AppendAppendage(CQXnlpJ918, CQXnlpJ918, SKILL_TRACE,false, "character/atswordman/5_blade/trace/ap_trace.nut", false);
		CQ9X3Y7zhTs.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQXnlpJ918), SKILL_TRACE, CQP5q7YWLZ7WD5);
		CQ9X3Y7zhTs.sq_SetValidTime(CQXnlpJ918.sq_GetIntData(SKILL_TRACE, 0));
		CQ9X3Y7zhTs.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQ9X3Y7zhTs, CQXnlpJ918, CQXnlpJ918, true);
		CQ9X3Y7zhTs.setBuffIconImage(151);
		CQ9X3Y7zhTs.getVar("info").clear_vector();
		CQ9X3Y7zhTs.getVar("info").push_vector(CQXnlpJ918.sq_GetLevelData(SKILL_TRACE, 0, CQP5q7YWLZ7WD5)/10);	
		CQ9X3Y7zhTs.getVar("info").push_vector(CQXnlpJ918.sq_GetLevelData(SKILL_TRACE, 2, CQP5q7YWLZ7WD5)/10);	
		
		local CQtApiKXyQjjF = CQXnlpJ918.sq_GetLevelData(SKILL_TRACE, 1, CQP5q7YWLZ7WD5);
		local CQBu3HoI6K = CQ9X3Y7zhTs.sq_getChangeStatus("Trace");
		if(!CQBu3HoI6K)
			CQBu3HoI6K = CQ9X3Y7zhTs.sq_AddChangeStatus("Trace",CQXnlpJ918, CQXnlpJ918, 0, 11, false, CQtApiKXyQjjF);
		if(CQBu3HoI6K)
		{
			CQBu3HoI6K.clearParameter();
			CQBu3HoI6K.addParameter(11, false, CQtApiKXyQjjF.tofloat());
		}		
		break;
	}
	return true;
}

