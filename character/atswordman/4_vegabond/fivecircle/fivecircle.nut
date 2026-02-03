
function checkExecutableSkill_FiveCircle(CQwnZ6X6Xg)
{
	if (!CQwnZ6X6Xg) return false;
	local CQZjwxaLkuc9 = CQwnZ6X6Xg.sq_IsUseSkill(SKILL_FIVECIRCLE);
	
	if (CQZjwxaLkuc9)
	{
		CreateBuffCutin(CQwnZ6X6Xg,"etc/ultimateskillani/atsword_vagabond_buff.ani");
		CQwnZ6X6Xg.sq_IntVectClear();
		CQwnZ6X6Xg.sq_IntVectPush(0);
		CQwnZ6X6Xg.sq_AddSetStatePacket(STATE_FIVECIRCLE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_FiveCircle(CQ855ymQSDZfCI)
{
	if (!CQ855ymQSDZfCI) return false;
	return true;
}

function onSetState_FiveCircle(CQWXaGRk7fq2K, CQVSj3S3qt, CQYiHlrpNCuA, CQSmUrTUx89iFB)
{
	if(!CQWXaGRk7fq2K) return;
	local CQfTHS2gJrI = CQWXaGRk7fq2K.sq_GetVectorData(CQYiHlrpNCuA, 0);
	CQWXaGRk7fq2K.setSkillSubState(CQfTHS2gJrI);
	local CQu7U1DGRZkxG = sq_GetSkillLevel(CQWXaGRk7fq2K, SKILL_FIVECIRCLE);

	CQWXaGRk7fq2K.sq_StopMove();
	switch(CQfTHS2gJrI)
	{
	case 0:
		CQWXaGRk7fq2K.sq_PlaySound("SW_FIVE_CIRCLE");
		CQWXaGRk7fq2K.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FIVECIRCLE_START_BODY);
		local CQMVMjWuWT = sq_GetCastTime(CQWXaGRk7fq2K, SKILL_FIVECIRCLE, CQu7U1DGRZkxG);
		local CQnDuw7v4Qb2 = sq_GetDelaySum(sq_GetCurrentAnimation(CQWXaGRk7fq2K));
		local CQGofPKNnKVZAV = CQnDuw7v4Qb2.tofloat() / CQMVMjWuWT.tofloat();
		CQWXaGRk7fq2K.sq_SetStaticSpeedInfo(4, 4,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, CQGofPKNnKVZAV, CQGofPKNnKVZAV);
		sq_StartDrawCastGauge(CQWXaGRk7fq2K, CQnDuw7v4Qb2, true);
		break;
	case 1:
		CQWXaGRk7fq2K.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FIVECIRCLE_LOOP_BODY);
		break;
	case 2:
		CQWXaGRk7fq2K.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FIVECIRCLE_END_BODY);
		
		local CQhqSBpAAje = CNSquirrelAppendage.sq_AppendAppendage(CQWXaGRk7fq2K, CQWXaGRk7fq2K, SKILL_FIVECIRCLE, false, "character/atswordman/4_vegabond/fivecircle/ap_fivecircle.nut", false);
		CQhqSBpAAje.sq_SetValidTime(sq_GetLevelData(CQWXaGRk7fq2K, SKILL_FIVECIRCLE, 0, CQu7U1DGRZkxG));
		CQhqSBpAAje.setEnableIsBuff(true);
		CQhqSBpAAje.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQWXaGRk7fq2K), SKILL_FIVECIRCLE, CQu7U1DGRZkxG);
		CNSquirrelAppendage.sq_Append(CQhqSBpAAje, CQWXaGRk7fq2K, CQWXaGRk7fq2K, true);
		
		local CQplYgbWko4iS = CQWXaGRk7fq2K.sq_GetLevelData(SKILL_FIVECIRCLE, 2, CQu7U1DGRZkxG)*5/2;
		local CQ38Cm99iH = CQWXaGRk7fq2K.sq_GetLevelData(SKILL_FIVECIRCLE, 4, CQu7U1DGRZkxG)*5/10;
		local CQqBcsZXVgRx = CQhqSBpAAje.sq_getChangeStatus("Fivecircle");
		if(!CQqBcsZXVgRx)
		{
			CQqBcsZXVgRx = CQhqSBpAAje.sq_AddChangeStatus("Fivecircle",CQWXaGRk7fq2K, CQWXaGRk7fq2K, 0, 10, false, CQplYgbWko4iS);
			CQqBcsZXVgRx = CQhqSBpAAje.sq_AddChangeStatus("Fivecircle",CQWXaGRk7fq2K, CQWXaGRk7fq2K, 0, 11, false, CQplYgbWko4iS);
			CQqBcsZXVgRx = CQhqSBpAAje.sq_AddChangeStatus("Fivecircle",CQWXaGRk7fq2K, CQWXaGRk7fq2K, 0, 50, false, CQ38Cm99iH);
		}
		if(CQqBcsZXVgRx)
		{
			CQqBcsZXVgRx.clearParameter();
			CQqBcsZXVgRx.addParameter(10, false, CQplYgbWko4iS.tofloat());
			CQqBcsZXVgRx.addParameter(11, false, CQplYgbWko4iS.tofloat());
			CQqBcsZXVgRx.addParameter(50, false, CQ38Cm99iH.tofloat());
		}
		CQWXaGRk7fq2K.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	}
	
}

function onEndState_FiveCircle(CQKFCCQrQuAfIP, CQTprdhzGBz)
{
	if(!CQKFCCQrQuAfIP) return;
	sq_EndDrawCastGauge(CQKFCCQrQuAfIP);
}

function onEndCurrentAni_FiveCircle(CQsE6nN5cfL5W)
{
	if(!CQsE6nN5cfL5W) return;
	if(!CQsE6nN5cfL5W.isMyControlObject()) return;
	local CQ6esEPsst = CQsE6nN5cfL5W.getSkillSubState();
	switch(CQ6esEPsst)
	{
	case 2:
		CQsE6nN5cfL5W.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQsE6nN5cfL5W.sq_IntVectClear();
		CQsE6nN5cfL5W.sq_IntVectPush(CQ6esEPsst + 1);
		CQsE6nN5cfL5W.sq_AddSetStatePacket(STATE_FIVECIRCLE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_FiveCircle(CQwcTLwQ2CM)
{
	if(!CQwcTLwQ2CM) return;
	local CQZfK8jkt8tEQ = CQwcTLwQ2CM.getSkillSubState();
	
	if(CQZfK8jkt8tEQ == 1 && sq_GetCurrentFrameIndex(CQwcTLwQ2CM) > 2)
	{
		CQwcTLwQ2CM.sq_IntVectClear();
		CQwcTLwQ2CM.sq_IntVectPush(2);
		CQwcTLwQ2CM.sq_AddSetStatePacket(STATE_FIVECIRCLE, STATE_PRIORITY_IGNORE_FORCE, true);
	}
}

