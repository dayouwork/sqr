
function checkExecutableSkill_CardinalExecution(CQw19GndwTo)
{
	if (!CQw19GndwTo) return false;
	local CQZJP4dV = CQw19GndwTo.sq_IsUseSkill(SKILL_CARDINALEXECUTION);
	
	if (CQZJP4dV)
	{
		CQw19GndwTo.sq_IntVectClear();
		CQw19GndwTo.sq_IntVectPush(0);
		CQw19GndwTo.sq_AddSetStatePacket(STATE_CARDINALEXECUTION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_CardinalExecution(CQzsxzXOf3)
{
	if (!CQzsxzXOf3) return false;
	
	return true;
}

function onEndCurrentAni_CardinalExecution(CQOrXWwxIjzj)
{
	if(!CQOrXWwxIjzj) return;
	local CQ8YwDj72 = CQOrXWwxIjzj.getSkillSubState();
	switch(CQ8YwDj72)
	{
	case 7:
		if(IsOnDepravitySevenSins(CQOrXWwxIjzj))
			CQOrXWwxIjzj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQOrXWwxIjzj.sq_IntVectClear();
			CQOrXWwxIjzj.sq_IntVectPush(CQ8YwDj72 + 1);
			CQOrXWwxIjzj.sq_AddSetStatePacket(STATE_CARDINALEXECUTION, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 8:
		CQOrXWwxIjzj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQOrXWwxIjzj.sq_IntVectClear();
		CQOrXWwxIjzj.sq_IntVectPush(CQ8YwDj72 + 1);
		CQOrXWwxIjzj.sq_AddSetStatePacket(STATE_CARDINALEXECUTION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_CardinalExecution(CQWRZ2MLt1U, CQV2wkAw)
{
	if (!CQWRZ2MLt1U) return false;
	local CQYK5eeTju = CQWRZ2MLt1U.getSkillSubState();
	switch(CQYK5eeTju)
	{
	case 1:
		if(CQV2wkAw == 401)
			if(!IsOnDepravitySevenSins(CQWRZ2MLt1U))
				CQWRZ2MLt1U.sq_PlaySound("PW_CARDINALEXECUTION_02");
			else
				CQWRZ2MLt1U.sq_PlaySound("PW_CARDINALEXECUTION_DM_02");
		else if(CQWRZ2MLt1U.isMyControlObject())
		{
			sq_SetMyShake(CQWRZ2MLt1U,1,60);
			sq_flashScreen(CQWRZ2MLt1U,5,35,5,40,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,2);
		}
		return true;
	case 2:
		if(CQWRZ2MLt1U.isMyControlObject())
		{
			sq_SetMyShake(CQWRZ2MLt1U,3,60);
			sq_flashScreen(CQWRZ2MLt1U,5,35,5,50,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 3:
		if(CQWRZ2MLt1U.isMyControlObject())
		{
			sq_SetMyShake(CQWRZ2MLt1U,1,60);
			sq_flashScreen(CQWRZ2MLt1U,5,35,5,45,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 4:
		if(CQWRZ2MLt1U.isMyControlObject())
		{
			sq_SetMyShake(CQWRZ2MLt1U,3,60);
			sq_flashScreen(CQWRZ2MLt1U,5,35,5,55,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 5:
		if(CQWRZ2MLt1U.isMyControlObject())
		{
			sq_SetMyShake(CQWRZ2MLt1U,1,60);
			sq_flashScreen(CQWRZ2MLt1U,5,35,5,50,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 6:
		if(CQWRZ2MLt1U.isMyControlObject())
		{
			sq_SetMyShake(CQWRZ2MLt1U,3,60);
			sq_flashScreen(CQWRZ2MLt1U,5,35,5,60,sq_RGB(0,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 7:
		if(CQWRZ2MLt1U.isMyControlObject())
		{
			if(CQV2wkAw == 502)
				sq_SetMyShake(CQWRZ2MLt1U,15,260);
			else
				sq_flashScreen(CQWRZ2MLt1U,30,180,30,140,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 8:
		if(CQWRZ2MLt1U.isMyControlObject())
			sq_flashScreen(CQWRZ2MLt1U,10,70,300,90,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		return true;
	}
	return true;
}

function onProcCon_CardinalExecution(CQSIaAk3SB7r)
{
	if(!CQSIaAk3SB7r) return;
	local CQfOjNJE7 = CQSIaAk3SB7r.getSkillSubState();
	if(CQfOjNJE7 < 1)
		return;
	
	sq_SetKeyxEnable(CQSIaAk3SB7r, E_ATTACK_COMMAND, true);
	if(sq_IsEnterCommand(CQSIaAk3SB7r, E_ATTACK_COMMAND) && IsIntervalEx(CQSIaAk3SB7r,"ScythemsSacres",20))
	{
		local CQutHhimqPh = CQSIaAk3SB7r.getVar("Spee").get_vector(0);
		CQSIaAk3SB7r.getVar("Spee").set_vector(0,CQutHhimqPh+10);
		CQSIaAk3SB7r.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, CQutHhimqPh/100.0);
	}
}

