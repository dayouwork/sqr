
function checkExecutableSkill_ATOverdrive(CQkTfz9QBe)
{
	if (!CQkTfz9QBe) return false;
	local CQa7AtZkzL5V = CQkTfz9QBe.sq_IsUseSkill(SKILL_ATOVERDRIVE);
	
	if (CQa7AtZkzL5V)
	{
		CQkTfz9QBe.sq_IntVectClear();
		CQkTfz9QBe.sq_IntVectPush(0);
		CQkTfz9QBe.sq_IntVectPush(0);
		CQkTfz9QBe.sq_IntVectPush(SKILL_ATOVERDRIVE);
		CQkTfz9QBe.sq_IntVectPush(sq_GetCastTime(CQkTfz9QBe, SKILL_ATOVERDRIVE, sq_GetSkillLevel(CQkTfz9QBe, SKILL_ATOVERDRIVE)));
		CQkTfz9QBe.sq_IntVectPush(500);
		CQkTfz9QBe.sq_IntVectPush(1);
		CQkTfz9QBe.sq_IntVectPush(SPEED_TYPE_CAST_SPEED);
		CQkTfz9QBe.sq_IntVectPush(SPEED_TYPE_CAST_SPEED);
		CQkTfz9QBe.sq_IntVectPush(SPEED_VALUE_DEFAULT);
		CQkTfz9QBe.sq_IntVectPush(SPEED_VALUE_DEFAULT);
		CQkTfz9QBe.sq_IntVectPush(-1);
		CQkTfz9QBe.sq_AddSetStatePacket(STATE_THROW, STATE_PRIORITY_USER, true);
		CreateBuffCutin(CQkTfz9QBe,"etc/ultimateskillani/atsword_swordmaster_neo_buff.ani");
		return true;
	}
	return false;
}

function checkCommandEnable_ATOverdrive(CQ5VcFE2EkpGdX)
{
	if (!CQ5VcFE2EkpGdX) return false;
	
	return true;
}


function onSetState_ATOverdrive(CQwDC2npfEg, CQOocTdUrJ, CQ8qCrXRKhxb, CQWzeAwFviLj1v)
{
	if(!CQwDC2npfEg) return;
	local CQV96MjuOMm = sq_GetSkillLevel(CQwDC2npfEg, SKILL_ATOVERDRIVE);
	local CQYNsj1fjR1B2 = sq_GetLevelData(CQwDC2npfEg,SKILL_ATOVERDRIVE, 0, CQV96MjuOMm);
	local CQSGTQSBuy = CNSquirrelAppendage.sq_AppendAppendage(CQwDC2npfEg, CQwDC2npfEg, SKILL_ATOVERDRIVE, false, "character/atswordman/1_swordmaster/overdrive/ap_overdrive.nut", false);
	if(CQSGTQSBuy)
	{
		CQSGTQSBuy.sq_SetValidTime(CQYNsj1fjR1B2);
		CQSGTQSBuy.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQwDC2npfEg), SKILL_ATOVERDRIVE, CQV96MjuOMm);
		CQSGTQSBuy.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQSGTQSBuy, CQwDC2npfEg, CQwDC2npfEg, true);
		
		local CQfHKOrACV8J = CQwDC2npfEg.sq_GetLevelData(SKILL_ATOVERDRIVE, 2, CQV96MjuOMm);
		local CQuamVTcqcsOBd = CQwDC2npfEg.sq_GetLevelData(SKILL_ATOVERDRIVE, 1, CQV96MjuOMm)/10;
		local CQMeJRJ8FWk = CQSGTQSBuy.sq_getChangeStatus("Overdrive");
		if(!CQMeJRJ8FWk)
		{
			CQMeJRJ8FWk = CQSGTQSBuy.sq_AddChangeStatus("Overdrive",CQwDC2npfEg, CQwDC2npfEg, 0, 15, false, CQfHKOrACV8J);
			CQMeJRJ8FWk = CQSGTQSBuy.sq_AddChangeStatus("Overdrive",CQwDC2npfEg, CQwDC2npfEg, 0, 50, false, CQuamVTcqcsOBd);
		}
		if(CQMeJRJ8FWk)
		{
			CQMeJRJ8FWk.clearParameter();
			CQMeJRJ8FWk.addParameter(15, false, CQfHKOrACV8J.tofloat());
			CQMeJRJ8FWk.addParameter(50, false, CQuamVTcqcsOBd.tofloat());
		}
	}
	
}

function onEndCurrentAni_ATOverdrive(CQncmmiX9XGUF)
{
	if(!CQncmmiX9XGUF) return;
	CQncmmiX9XGUF.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
