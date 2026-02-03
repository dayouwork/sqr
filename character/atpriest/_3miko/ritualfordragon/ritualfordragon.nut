
function checkExecutableSkill_RitualForDragon(CQBidPBVXLc2)
{
	if (!CQBidPBVXLc2) return false;
	local CQrvlz5cXJI = CQBidPBVXLc2.sq_IsUseSkill(SKILL_RITUALFORDRAGON);
	
	if (CQrvlz5cXJI)
	{
		CQBidPBVXLc2.sq_IntVectClear();
		CQBidPBVXLc2.sq_IntVectPush(0);
		CQBidPBVXLc2.sq_AddSetStatePacket(STATE_RITUALFORDRAGON, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RitualForDragon(CQ5A2NY8v)
{
	if (!CQ5A2NY8v) return false;
	return true;
}

function onEndState_RitualForDragon(CQwuoh7OZX6, CQZU2qKe)
{
	if(!CQwuoh7OZX6) return;
	if(CQZU2qKe != STATE_RITUALFORDRAGON)
	{
		if(sq_GetSkillLevel(CQwuoh7OZX6, SKILL_RITUALFORDRAGON) > 5)
			sq_SendMessage(CQwuoh7OZX6, OBJECT_MESSAGE_INVINCIBLE, 0, 0);
		destroyObjectByVar(CQwuoh7OZX6, "ritualfordragonPool2");
		destroyObjectByVar(CQwuoh7OZX6, "ritualfordragonPool");
		if(!CQwuoh7OZX6.isMyControlObject()) return;
		local CQzkiIolSs = CQwuoh7OZX6.getVar("flashobj").getObject(0);
		if(CQzkiIolSs)
		{
			local CQO7RVvZ7LDw = sq_GetCNRDObjectToFlashScreen(CQzkiIolSs);
			if(CQO7RVvZ7LDw)
				CQO7RVvZ7LDw.fadeOut();
		}
	}
}

function onProc_RitualForDragon(CQ8VDfBaq)
{
	if(!CQ8VDfBaq) return;
	local CQWDvUOqNEZ = CQ8VDfBaq.getSkillSubState();
	local CQVoBEQ4 = sq_GetCurrentAnimation(CQ8VDfBaq);
	local CQYqWZhHah = CQVoBEQ4.getDelaySum(0,9);
	local CQSl89NofiuD = CQ8VDfBaq.sq_GetStateTimer();
	switch(CQWDvUOqNEZ)
	{
	case 0:
		local CQf8WvPhr = CQ8VDfBaq.getVar("ritualfordragonPool2").get_obj_vector(0);
		if(CQf8WvPhr)
		{
			local CQuB8ozM3vI = CQf8WvPhr.getCurrentAnimation();
			if(CQuB8ozM3vI && sq_IsEnd(CQuB8ozM3vI))
			{
				local CQMFOK4D = sq_AddDrawOnlyAniFromParent(CQ8VDfBaq, "passiveobject/changqing_751675335_new/atpriest/animation/atritualfordragon/loop/atritualfordragon_loop_dragon.ani", 0 , -1, -CQ8VDfBaq.getZPos());
				CQMFOK4D.getCurrentAnimation().setSpeedRate(CQ8VDfBaq.getVar("speedrate").getFloat(0));
				destroyObjectByVar(CQ8VDfBaq, "ritualfordragonPool2");
				CQ8VDfBaq.getVar("ritualfordragonPool2").push_obj_vector(CQMFOK4D);
				print("End")
			}
		}
		local CQhpl6GbPVHg = sq_GetUniformVelocity(0 , 100, CQSl89NofiuD, CQYqWZhHah);
		sq_setCurrentAxisPos(CQ8VDfBaq, 2, CQhpl6GbPVHg);
		break;
	case 1:
		local CQf8WvPhr = CQ8VDfBaq.getVar("ritualfordragonPool").get_obj_vector(3);
		local CQuB8ozM3vI = CQf8WvPhr.getCurrentAnimation();
		if(CQuB8ozM3vI && sq_IsEnd(CQuB8ozM3vI))
		{
			local CQMFOK4D = sq_AddDrawOnlyAniFromParent(CQ8VDfBaq, "character/priest/effect/animation/atritualfordragon/loop/front02/lightinig01.ani", 0 , 0, -CQ8VDfBaq.getZPos());
			CQMFOK4D.getCurrentAnimation().setSpeedRate(CQ8VDfBaq.getVar("speedrate").getFloat(0));
			CQ8VDfBaq.getVar("ritualfordragonPool").set_obj_vector(3, CQMFOK4D);
		}
		break;
	}
}

function onTimeEvent_RitualForDragon(CQKdE4acQl, CQT13lUCGspe, CQaJpWfOd)
{
	if(!CQKdE4acQl) return false;
	local CQ5shDCeak = CQKdE4acQl.getSkillSubState();
	switch(CQT13lUCGspe)
	{
	case 0:
		if(!CQKdE4acQl.isMyControlObject()) return false;
		CQKdE4acQl.sq_IntVectClear();
		CQKdE4acQl.sq_IntVectPush(CQ5shDCeak + 1);
		CQKdE4acQl.sq_AddSetStatePacket(STATE_RITUALFORDRAGON, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 1:
		CQKdE4acQl.resetHitObjectList();
		break;
	}
	return false;
}

function onEndCurrentAni_RitualForDragon(CQwrG1s61pxk)
{
	if(!CQwrG1s61pxk) return;
	if(!CQwrG1s61pxk.isMyControlObject()) return;
	local CQZYbkmLW = CQwrG1s61pxk.getSkillSubState();
	switch(CQZYbkmLW)
	{
	case 3:
		CQwrG1s61pxk.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQwrG1s61pxk.sq_IntVectClear();
		CQwrG1s61pxk.sq_IntVectPush(CQZYbkmLW + 1);
		CQwrG1s61pxk.sq_AddSetStatePacket(STATE_RITUALFORDRAGON, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_RitualForDragon(CQzRNe1aLhm, CQO2yPSk, CQ8KdNW3AM)
{
	if(!CQzRNe1aLhm) return;
	if(CQO2yPSk != SKILL_RITUALFORDRAGON) return;
	local CQWIyglH6v8W = CQ8KdNW3AM.readDword();
	
}

function onKeyFrameFlag_RitualForDragon(CQVW9q3mm, CQYvPIFgBVj)
{
	if (!CQVW9q3mm) return false;
	local CQSgxCvG = CQVW9q3mm.getSkillSubState();
	local CQf3XY8iHO = sq_GetSkillLevel(CQVW9q3mm, SKILL_RITUALFORDRAGON);
	switch(CQYvPIFgBVj)
	{
	case 400:
		if(CQSgxCvG == 1)	
		{
			
		}
		else if(CQSgxCvG == 3 && CQVW9q3mm.isMyControlObject())
		{
			sq_flashScreen(CQVW9q3mm,0, 0, 125, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQVW9q3mm, 4, 400);
		}
		return true;
	case 401:
		if(CQSgxCvG == 0)	
		{
			
			return true;
		}
		if(!CQVW9q3mm.isMyControlObject()) return true;
		sq_flashScreen(CQVW9q3mm,0, 0, 25, 30, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQVW9q3mm, 2, 50);
		return true;
	case 403:
		if(!CQVW9q3mm.isMyControlObject()) return true;
		sq_flashScreen(CQVW9q3mm,0, 0, 25, 30, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQVW9q3mm, 2, 50);
		return true;
	case 406:
		if(!CQVW9q3mm.isMyControlObject()) return true;
		sq_flashScreen(CQVW9q3mm,0, 0, 25, 30, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQVW9q3mm, 2, 50);
		return true;
	case 409:
		if(!CQVW9q3mm.isMyControlObject()) return true;
		sq_flashScreen(CQVW9q3mm,0, 0, 25, 30, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQVW9q3mm, 2, 50);
		return true;
	case 412:
		if(!CQVW9q3mm.isMyControlObject()) return true;
		sq_flashScreen(CQVW9q3mm,0, 0, 25, 30, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQVW9q3mm, 2, 50);
		return true;
	}
	return true;
}

function onAttack_RitualForDragon(CQuLeiLvfXCH, CQMX5HpNe, CQhAa5bS, CQpu5xdWv4)
{
	if(!CQuLeiLvfXCH || CQpu5xdWv4)	return false;
	onAttack_TalismanChange(CQuLeiLvfXCH, CQMX5HpNe, CQhAa5bS, CQpu5xdWv4);
	return true;
}
