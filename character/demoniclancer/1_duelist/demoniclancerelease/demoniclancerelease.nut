
function checkExecutableSkill_DemonicLanceRelease(CQfOod9f242)
{
	if (!CQfOod9f242) return false;
	local CQutgnZB = CQfOod9f242.sq_IsUseSkill(SKILL_DEMONICLANCERELEASE);
	
	if (CQutgnZB)
	{
		CreateBuffCutinD(CQfOod9f242,"etc/ultimateskillani/demoniclancer_duelist_buff_neo.ani");
		CQfOod9f242.sq_AddSetStatePacket(STATE_DEMONICLANCERELEASE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DemonicLanceRelease(CQMbFEEtZE)
{
	if (!CQMbFEEtZE) return false;
	return true;
}

function onSetState_DemonicLanceRelease(CQhhgLn, CQp4D8d8AnT, CQ3ZvvXO, CQqPBiwemM)
{
	if(!CQhhgLn) return;
	sq_CreateDrawOnlyObject(CQhhgLn, "character/demoniclancer/effect/animation/demoniclancerelease/demoniclancerelease_ready_back.ani", 2, true);
	sq_AddDrawOnlyAniFromParent(CQhhgLn, "character/demoniclancer/effect/animation/demoniclancerelease/demoniclancerelease_ready_front.ani", 0 ,0 ,0);
	CQhhgLn.sq_StopMove();
	CQhhgLn.sq_PlaySound("DL_BUFF_RELEASE");
	CQhhgLn.sq_SetCurrentAnimation(ANI_9_DEMONICLANCERELEASE_READY_BODY);
	CQhhgLn.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DemonicLanceRelease(CQKytJj)
{
	if(!CQKytJj) return;
	if(!CQKytJj.isMyControlObject()) return;
	CQKytJj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_DemonicLanceRelease(CQTn96MLz, CQsjOxSaEB5)
{
	if (!CQTn96MLz) return false;
	local CQ6kzyrq = sq_GetSkillLevel(CQTn96MLz, SKILL_DEMONICLANCERELEASE);
	switch(CQsjOxSaEB5)
	{
	case 403:
		local CQe6OFT4rO = sq_GetLevelData(CQTn96MLz, SKILL_DEMONICLANCERELEASE, 0, CQ6kzyrq);
		local CQXCz3J = sq_GetLevelData(CQTn96MLz, SKILL_DEMONICLANCERELEASE, 1, CQ6kzyrq)/10;
		local CQxSZlimb = sq_GetLevelData(CQTn96MLz, SKILL_DEMONICLANCERELEASE, 2, CQ6kzyrq)/10;
		local CQPoQrYhPsL = CNSquirrelAppendage.sq_AppendAppendage(CQTn96MLz, CQTn96MLz, SKILL_DEMONICLANCERELEASE,false, "character/demoniclancer/1_duelist/demoniclancerelease/ap_demoniclancerelease.nut", false);
		CQPoQrYhPsL.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQTn96MLz), SKILL_DEMONICLANCERELEASE, CQ6kzyrq);
		CQPoQrYhPsL.sq_SetValidTime(CQe6OFT4rO);
		CQPoQrYhPsL.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQPoQrYhPsL, CQTn96MLz, CQTn96MLz, true);
		CQPoQrYhPsL.setBuffIconImage(105);
		
		local CQ9q4S7M = CQPoQrYhPsL.sq_getChangeStatus("DemonicLanceRelease");
		if(!CQ9q4S7M)
		{
			CQ9q4S7M = CQPoQrYhPsL.sq_AddChangeStatus("DemonicLanceRelease",CQTn96MLz, CQTn96MLz, 0, 15, false, CQXCz3J );
			CQ9q4S7M = CQPoQrYhPsL.sq_AddChangeStatus("DemonicLanceRelease",CQTn96MLz, CQTn96MLz, 0, 50, false, CQxSZlimb );
		}
		else
		{
			CQ9q4S7M.clearParameter();
			CQ9q4S7M.addParameter(15, false, CQXCz3J.tofloat());
			CQ9q4S7M.addParameter(50, false, CQxSZlimb.tofloat());
		}
		
		if(CQTn96MLz.isMyControlObject()) sq_SetMyShake(CQTn96MLz, 3, 60);
		return true;
	}
	return true;
}










