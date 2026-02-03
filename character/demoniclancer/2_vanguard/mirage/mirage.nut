
function checkExecutableSkill_Mirage(CQm2jJ93j6)
{
	if (!CQm2jJ93j6) return false;
	return false;
	local CQJKH6Z = CQm2jJ93j6.sq_IsUseSkill(SKILL_MIRAGE);
	
	if (CQJKH6Z)
	{
		CQm2jJ93j6.sq_AddSetStatePacket(STATE_MIRAGE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Mirage(CQkIUcEm7)
{
	if (!CQkIUcEm7) return false;
	return true;
}

function onSetState_Mirage(CQwW1yUg, CQZviGfMDm, CQzgf3A, CQO3ulevE)
{
	if(!CQwW1yUg) return;
	local CQ84fWkNfn8 = sq_GetSkillLevel(CQwW1yUg, SKILL_MIRAGE);
	CQwW1yUg.getVar("MirageSub").setBool(0, false);

	CQwW1yUg.sq_StopMove();
	
	CQwW1yUg.sq_PlaySound("R_DL_MIRAGESTANCE");
	CQwW1yUg.sq_SetCurrentAnimation(ANI_9_BACKSWAYMIRAGE);
	
	CQwW1yUg.sq_SetStaticMoveInfo(0, -600, -600, true, 200, true);
	CQwW1yUg.sq_SetMoveDirection(CQwW1yUg.getDirection(), ENUM_DIRECTION_NEUTRAL);
	
	if(sq_GetSkillLevel(CQwW1yUg, SKILL_FORMLESSSPEARMAN) > 0)	
	{
		local CQWZSS1S = CQwW1yUg.sq_GetIntData(SKILL_FORMLESSSPEARMAN, 0);
		sq_SendMessage(CQwW1yUg, OBJECT_MESSAGE_END, 1, 0);
		sq_PostDelayedMessage(CQwW1yUg, OBJECT_MESSAGE_UNBREAKABLE, 0, 0, CQWZSS1S);
	}
	CQwW1yUg.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Mirage(CQVPc1SWKf)
{
	if(!CQVPc1SWKf) return;
	if(!CQVPc1SWKf.isMyControlObject()) return;
	
	CQVPc1SWKf.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_Mirage(CQYuCkr)
{
	if(!CQYuCkr) return;
	
	if(CQYuCkr.sq_GetStateTimer() > 300)
		CQYuCkr.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
}
