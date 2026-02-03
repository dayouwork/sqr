
function checkExecutableSkill_AuraLance(CQbchdr)
{
	if (!CQbchdr) return false;
	local CQFfpnTsy = CQbchdr.sq_IsUseSkill(SKILL_AURALANCE);
	
	if (CQFfpnTsy)
	{
		CreateBuffCutinD(CQbchdr,"etc/ultimateskillani/demoniclancer_vanguard_buff_neo.ani");
		CQbchdr.sq_AddSetStatePacket(STATE_AURALANCE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_AuraLance(CQg1hEJQXhx)
{
	if (!CQg1hEJQXhx) return false;
	return true;
}

function onSetState_AuraLance(CQoJFLi4, CQ2sb8vJDM, CQmrNY8, CQaYyiLjEyy)
{
	if(!CQoJFLi4) return;
	local CQ5RdJp1 = sq_GetSkillLevel(CQoJFLi4, SKILL_AURALANCE);

	CQoJFLi4.sq_StopMove();
	CQoJFLi4.sq_PlaySound("DL_AURALANCE");
	CQoJFLi4.sq_SetCurrentAnimation(ANI_9_AURALANCE_BODY);
	
	local CQw3P5gFrc = sq_GetCastTime(CQoJFLi4, SKILL_AURALANCE, CQ5RdJp1);
	local CQZL9xB = sq_GetCurrentAnimation(CQoJFLi4);
	local CQzOPyOfR = sq_GetDelaySum(CQZL9xB);
	local CQOtxNQBOzv = CQzOPyOfR.tofloat() / CQw3P5gFrc.tofloat();
	CQoJFLi4.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQOtxNQBOzv, CQOtxNQBOzv);
	sq_StartDrawCastGauge(CQoJFLi4, CQzOPyOfR, true);
}

function onEndState_AuraLance(CQ8bZhhy, CQWhwQNcnL)
{
	if(!CQ8bZhhy) return;
	sq_EndDrawCastGauge(CQ8bZhhy);
}

function onEndCurrentAni_AuraLance(CQV45Iy)
{
	if(!CQV45Iy) return;
	if(!CQV45Iy.isMyControlObject()) return;
	sq_BinaryStartWrite();
	sq_SendChangeSkillEffectPacket(CQV45Iy, SKILL_AURALANCE);	
	
	CQV45Iy.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_AuraLance(CQYZaVxPT, CQSXkf5rF2f, CQfAEUH7)
{
	if(!CQYZaVxPT) return;
	if(CQSXkf5rF2f != SKILL_AURALANCE) return;
	
	local CQuujauZwi = CQYZaVxPT.sq_GetSkillLevel(SKILL_AURALANCE);
	local CQMUHZc = sq_GetLevelData(CQYZaVxPT, SKILL_AURALANCE, 0, CQuujauZwi);
	local CQnkU9XTY = CNSquirrelAppendage.sq_AppendAppendage(CQYZaVxPT, CQYZaVxPT, SKILL_AURALANCE,false, "character/demoniclancer/2_vanguard/auralance/ap_auralance.nut", false);
	CQnkU9XTY.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQYZaVxPT), SKILL_AURALANCE, CQuujauZwi);
	CQnkU9XTY.sq_SetValidTime(CQMUHZc);
	CQnkU9XTY.setEnableIsBuff(true); 
	CNSquirrelAppendage.sq_Append(CQnkU9XTY, CQYZaVxPT, CQYZaVxPT, true);
	CQnkU9XTY.setBuffIconImage(104);
	
	CQnkU9XTY.getVar("info").clear_vector();
	CQnkU9XTY.getVar("info").push_vector(CQYZaVxPT.sq_GetLevelData(SKILL_AURALANCE, 1, CQuujauZwi)/10);
	
}


