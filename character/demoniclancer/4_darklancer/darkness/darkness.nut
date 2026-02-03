
function checkExecutableSkill_Darkness(CQqCT6biSU)
{
	if (!CQqCT6biSU) return false;
	local CQKSsx9 = CQqCT6biSU.sq_IsUseSkill(SKILL_DARKNESS);
	
	if (CQKSsx9)
	{
		CreateBuffCutinD(CQqCT6biSU,"etc/ultimateskillani/demoniclancer_darklancer_buff_neo.ani");
		CQqCT6biSU.sq_AddSetStatePacket(STATE_DARKNESS, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Darkness(CQTikyOMp)
{
	if (!CQTikyOMp) return false;
	return true;
}

function onSetState_Darkness(CQsmJGQSBy5, CQ6Tm3ht, CQe72lNdHd, CQXVoWP)
{
	if(!CQsmJGQSBy5) return;
	local CQxDRSwOI = sq_GetSkillLevel(CQsmJGQSBy5, SKILL_DARKNESS);

	CQsmJGQSBy5.sq_StopMove();
	CQsmJGQSBy5.sq_PlaySound("R_DL_DARKNESS");
		
	CQsmJGQSBy5.sq_SetCurrentAnimation(ANI_9_DARKNESSSTARTBODY);
	CQsmJGQSBy5.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Darkness(CQtoD14x38Z)
{
	if(!CQtoD14x38Z) return;
	if(!CQtoD14x38Z.isMyControlObject()) return;
	CQtoD14x38Z.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_Darkness(CQBqRkG7be, CQvlDwu)
{
	if (!CQBqRkG7be) return false;
	local CQD8vPcwk = sq_GetSkillLevel(CQBqRkG7be, SKILL_DARKNESS);
	switch(CQvlDwu)
	{
	case 403:
		local CQRNVB6TDQ9 = CQBqRkG7be.sq_GetIntData(SKILL_DARKNESS, 2);
		local CQiGWgJK = CNSquirrelAppendage.sq_AppendAppendage(CQBqRkG7be, CQBqRkG7be, SKILL_DARKNESS,false, "character/demoniclancer/4_darklancer/darkness/ap_darkness.nut", false);
		CQiGWgJK.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQBqRkG7be), SKILL_DARKNESS, CQD8vPcwk);
		CQiGWgJK.sq_SetValidTime(CQRNVB6TDQ9);
		CQiGWgJK.setEnableIsBuff(true); 
		CNSquirrelAppendage.sq_Append(CQiGWgJK, CQBqRkG7be, CQBqRkG7be, true);
		CQiGWgJK.setBuffIconImage(140);
		
		local CQ1E8qUEQh = CQBqRkG7be.sq_GetLevelData(SKILL_DARKNESS, 1, CQD8vPcwk)/10;
		local CQUwOsf = CQBqRkG7be.sq_GetLevelData(SKILL_DARKNESS, 0, CQD8vPcwk)/10;
		
		local CQHxlCC2x = CQiGWgJK.sq_getChangeStatus("darkness");
		if(!CQHxlCC2x)
		{
			CQHxlCC2x = CQiGWgJK.sq_AddChangeStatus("darkness",CQBqRkG7be, CQBqRkG7be, 0, 51, false, CQUwOsf );
			CQHxlCC2x = CQiGWgJK.sq_AddChangeStatus("darkness",CQBqRkG7be, CQBqRkG7be, 0, 16, false, CQ1E8qUEQh);
		}
		else
		{
			CQHxlCC2x.clearParameter();
			CQHxlCC2x.addParameter(51, false, CQUwOsf.tofloat());
			CQHxlCC2x.addParameter(16, false, CQ1E8qUEQh.tofloat());
		}
		break;
	}
	return true;
}
