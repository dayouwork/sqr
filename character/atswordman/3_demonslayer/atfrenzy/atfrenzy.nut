
function checkExecutableSkill_AtFrenzy(CQFDMHNAu31bkG)
{
	if (!CQFDMHNAu31bkG) return false;
	local CQgou5PW7ky = CQFDMHNAu31bkG.sq_IsUseSkill(SKILL_ATFRENZY);
	
	if (CQgou5PW7ky)
	{
		CreateBuffCutin(CQFDMHNAu31bkG,"etc/ultimateskillani/atsword_demonslayer_neo_buff.ani");
		CQFDMHNAu31bkG.sq_IntVectClear();
		CQFDMHNAu31bkG.sq_IntVectPush(0);
		CQFDMHNAu31bkG.sq_AddSetStatePacket(STATE_ATFRENZY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtFrenzy(CQoqfxe8qp97T)
{
	if (!CQoqfxe8qp97T) return false;
	return true;
}

function onSetState_AtFrenzy(CQ2lutkXF1, CQm8fF1IzbkH, CQJBA2ulEiGsgi, CQkFcTc5fNv)
{
	if(!CQ2lutkXF1) return;
	local CQapCr6KrYVnh = CQ2lutkXF1.sq_GetVectorData(CQJBA2ulEiGsgi, 0);
	CQ2lutkXF1.setSkillSubState(CQapCr6KrYVnh);
	local CQZQrAJqKt = sq_GetSkillLevel(CQ2lutkXF1, SKILL_ATFRENZY);

	CQ2lutkXF1.sq_StopMove();
	switch(CQapCr6KrYVnh)
	{
	case 0:
		CQ2lutkXF1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FRENZYCAST);
		BodyCalldaimus(CQ2lutkXF1, "frenzycast");
		local CQzz6MijbV4744 = sq_GetCastTime(CQ2lutkXF1, SKILL_ATFRENZY, CQZQrAJqKt);
		local CQOdejY2Pxo = sq_GetDelaySum(sq_GetCurrentAnimation(CQ2lutkXF1));
		local CQ8M6QCp5IRH5 = CQOdejY2Pxo.tofloat() / CQzz6MijbV4744.tofloat();
		CQ2lutkXF1.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQ8M6QCp5IRH5, CQ8M6QCp5IRH5);
		sq_StartDrawCastGauge(CQ2lutkXF1, CQzz6MijbV4744, true);
		
		break;
	case 1:
		CQ2lutkXF1.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FRENZY);
		BodyCalldaimus(CQ2lutkXF1, "FRENZY");
		
		local CQWHsOIniZ = sq_GetLevelData(CQ2lutkXF1, SKILL_ATFRENZY, 2, CQZQrAJqKt);
		local CQVaTVqRVlzP = sq_GetLevelData(CQ2lutkXF1, SKILL_ATFRENZY, 0, CQZQrAJqKt);
		local CQYeJRgFlaKu1J = sq_GetLevelData(CQ2lutkXF1, SKILL_ATFRENZY, 1, CQZQrAJqKt);
		local CQScmmByF3U = "character/atswordman/3_demonslayer/atfrenzy/ap_atfrenzy.nut";
		local CQff2aOf9jMzJ = CNSquirrelAppendage.sq_AppendAppendage(CQ2lutkXF1, CQ2lutkXF1, SKILL_ATFRENZY, false, CQScmmByF3U, false);
		if(CQff2aOf9jMzJ)
		{
			CQff2aOf9jMzJ.getVar("info").clear_vector();
			CQff2aOf9jMzJ.getVar("info").push_vector(sq_GetLevelData(CQ2lutkXF1, SKILL_ATFRENZY, 9, CQZQrAJqKt)/10);
			CQff2aOf9jMzJ.sq_SetValidTime(CQWHsOIniZ);
			CQff2aOf9jMzJ.setEnableIsBuff(true);
			CQff2aOf9jMzJ.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQ2lutkXF1), SKILL_ATFRENZY, CQZQrAJqKt);
			CNSquirrelAppendage.sq_Append(CQff2aOf9jMzJ, CQ2lutkXF1, CQ2lutkXF1, true);
			CQff2aOf9jMzJ.setBuffIconImage(146);
			
			local CQuRoXlBap = CQff2aOf9jMzJ.sq_getChangeStatus("atfrenzy");
			if(!CQuRoXlBap)
			{
				CQuRoXlBap = CQff2aOf9jMzJ.sq_AddChangeStatus("atfrenzy",CQ2lutkXF1, CQ2lutkXF1, 0, 11, false, CQVaTVqRVlzP );
				CQuRoXlBap = CQff2aOf9jMzJ.sq_AddChangeStatus("atfrenzy",CQ2lutkXF1, CQ2lutkXF1, 0, 10, false, CQYeJRgFlaKu1J );
			}
			else
			{
				CQuRoXlBap.clearParameter();
				CQuRoXlBap.addParameter(11, false, CQVaTVqRVlzP.tofloat());
				CQuRoXlBap.addParameter(10, false, CQYeJRgFlaKu1J.tofloat());
			}
		}
		CQ2lutkXF1.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	}
}

function onEndState_AtFrenzy(CQM22d3P1171, CQnKibFcYbJLDH)
{
	if(!CQM22d3P1171) return;
	sq_EndDrawCastGauge(CQM22d3P1171);
}

function onEndCurrentAni_AtFrenzy(CQGIRpt8LiU)
{
	if(!CQGIRpt8LiU) return;
	if(!CQGIRpt8LiU.isMyControlObject()) return;
	local CQhWDLzXhNNuF = CQGIRpt8LiU.getSkillSubState();
	switch(CQhWDLzXhNNuF)
	{
	case 1:
		CQGIRpt8LiU.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQGIRpt8LiU.sq_IntVectClear();
		CQGIRpt8LiU.sq_IntVectPush(CQhWDLzXhNNuF + 1);
		CQGIRpt8LiU.sq_AddSetStatePacket(STATE_ATFRENZY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}
