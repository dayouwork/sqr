
function checkExecutableSkill_Congest(CQ1bpheGcxu)
{
	if (!CQ1bpheGcxu) return false;
	local CQUhhQkiardn8 = CQ1bpheGcxu.sq_IsUseSkill(SKILL_CONGEST);
	
	if (CQUhhQkiardn8)
	{
		CreateBuffCutin(CQ1bpheGcxu,"etc/ultimateskillani/atsword_darktempler_neo_buff.ani");
		CQ1bpheGcxu.sq_AddSetStatePacket(STATE_CONGEST, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Congest(CQH5FI1b1Z)
{
	if (!CQH5FI1b1Z) return false;
	return true;
}

function onSetState_Congest(CQjXgVDNWlT8, CQEAFRWSLaHN4L, CQ4ubU7vhKb, CQQUNaK9AjBI5)
{
	if(!CQjXgVDNWlT8) return;
	local CQLktZoC6p = sq_GetSkillLevel(CQjXgVDNWlT8, SKILL_CONGEST);

	CQjXgVDNWlT8.sq_StopMove();
	CQjXgVDNWlT8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CONGEST_ON_BODY);
	
	local CQl699vWoH5u = sq_GetCastTime(CQjXgVDNWlT8, SKILL_CONGEST, CQLktZoC6p);
	local CQICPb8xBgpqHJ = sq_GetDelaySum(sq_GetCurrentAnimation(CQjXgVDNWlT8));
	local CQ7SxoL6zig = CQICPb8xBgpqHJ.tofloat() / CQl699vWoH5u.tofloat();
	CQjXgVDNWlT8.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQ7SxoL6zig, CQ7SxoL6zig);
	sq_StartDrawCastGauge(CQjXgVDNWlT8, CQl699vWoH5u, true);
}

function onEndState_Congest(CQriOKqIHNSdJ, CQCmz7gwff)
{
	if(!CQriOKqIHNSdJ) return;
	sq_EndDrawCastGauge(CQriOKqIHNSdJ);
}

function onEndCurrentAni_Congest(CQcTZcNketLL)
{
	if(!CQcTZcNketLL) return;
	if(!CQcTZcNketLL.isMyControlObject()) return;
	sq_BinaryStartWrite();
	sq_SendChangeSkillEffectPacket(CQcTZcNketLL, SKILL_CONGEST);
	CQcTZcNketLL.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_Congest(CQA7wuPK2VmPDE, CQdV5GwEvx1, CQbFE4jUOr)
{
	if(!CQA7wuPK2VmPDE) return;
	if(CQdV5GwEvx1 != CQA7wuPK2VmPDE.getCurrentSkillIndex()) return;
	local CQFpjzG2jZ8z = sq_GetSkillLevel(CQA7wuPK2VmPDE, SKILL_CONGEST);
	local CQREHWyGulsfE = CQA7wuPK2VmPDE.sq_GetLevelData(SKILL_CONGEST, 1, CQFpjzG2jZ8z);
	local CQiwjDxU7a = CQA7wuPK2VmPDE.sq_GetLevelData(SKILL_CONGEST, 0, CQFpjzG2jZ8z)/10;
	
	local CQ1xH25RqKGL = CNSquirrelAppendage.sq_AppendAppendage(CQA7wuPK2VmPDE, CQA7wuPK2VmPDE, SKILL_CONGEST, false, "character/atswordman/2_darktempler/congest/ap_congest.nut", false);
	if (CQ1xH25RqKGL)
	{
		CQ1xH25RqKGL.getVar("info").clear_vector();
		CQ1xH25RqKGL.getVar("info").push_vector(CQiwjDxU7a);
		CQ1xH25RqKGL.sq_SetValidTime(CQREHWyGulsfE);	
		CQ1xH25RqKGL.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQA7wuPK2VmPDE), SKILL_CONGEST, CQFpjzG2jZ8z);
		CQ1xH25RqKGL.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQ1xH25RqKGL, CQA7wuPK2VmPDE, CQA7wuPK2VmPDE, true);
	}
}
