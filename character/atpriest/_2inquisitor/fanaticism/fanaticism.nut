
function checkExecutableSkill_Fanaticism(CQk4si9cL9a)
{
	if (!CQk4si9cL9a) return false;
	local CQaZTJO7 = CQk4si9cL9a.sq_IsUseSkill(SKILL_FANATICISM);
	
	if (CQaZTJO7)
	{
		CreateBuffCutin_ATPriest(CQk4si9cL9a,"etc/ultimateskillani/atpriest_inquisitor_buff_neo.ani");
		CQk4si9cL9a.sq_AddSetStatePacket(STATE_FANATICISM, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_Fanaticism(CQ5PK6QZPP)
{
	if (!CQ5PK6QZPP) return false;
	return true;
}

function onSetState_Fanaticism(CQwykxhe57cj, CQZnJyNTi, CQzjmGP4VsQ, CQO523wa)
{
	if(!CQwykxhe57cj) return;
	local CQ8Xil4qGq = CQwykxhe57cj.sq_GetVectorData(CQzjmGP4VsQ, 0);
	CQwykxhe57cj.sq_StopMove();
	CQwykxhe57cj.sq_SetCurrentAnimation(ANI_6_FANATICISM_BODY);
		
	if(IsOnHolyFlame(CQwykxhe57cj))
		CQwykxhe57cj.sq_AddStateLayerAnimation(4,CQwykxhe57cj.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/fanaticism_body.ani"), 0, 0);
		
	CQwykxhe57cj.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Fanaticism(CQWSRWHhdE9r)
{
	if(!CQWSRWHhdE9r) return;
	if(!CQWSRWHhdE9r.isMyControlObject()) return;
	CQWSRWHhdE9r.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_Fanaticism(CQCDDSuHe, CQcov1co2U, CQAqDj6bvFHT)
{
	if(!CQCDDSuHe) return;
	if(CQcov1co2U != SKILL_FANATICISM) return;
	local CQNlYwJMI = CQAqDj6bvFHT.readDword();
	
}

function onKeyFrameFlag_Fanaticism(CQb8VPUD, CQFBWBfvyS)
{
	if (!CQb8VPUD) return false;
	local CQgF8gCd695O = sq_GetSkillLevel(CQb8VPUD, SKILL_FANATICISM);
	switch(CQFBWBfvyS)
	{
	case 418:
		local CQopOqsVm = "character/atpriest/_2inquisitor/fanaticism/ap_fanaticism.nut";
		local CQ2QlsmWDPR = CNSquirrelAppendage.sq_AppendAppendage(CQb8VPUD, CQb8VPUD, SKILL_FANATICISM, false, CQopOqsVm , false);
		if (CQ2QlsmWDPR != null)
		{
			CQ2QlsmWDPR.sq_SetValidTime(sq_GetLevelData(CQb8VPUD, SKILL_FANATICISM, 2, CQgF8gCd695O));
			CQ2QlsmWDPR.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_FANATICISM, CQgF8gCd695O);
			CQ2QlsmWDPR.setEnableIsBuff(true);
			CNSquirrelAppendage.sq_Append(CQ2QlsmWDPR, CQb8VPUD, CQb8VPUD, true);
			CQ2QlsmWDPR.setBuffIconImage(130);
		}
		
		local CQmzLCgx = CNSquirrelAppendage.sq_GetAppendage(CQb8VPUD,CQopOqsVm);
		if(CQmzLCgx)
		{
			local CQJ9ldD7Ew = sq_GetLevelData(CQb8VPUD,SKILL_FANATICISM, 1, CQgF8gCd695O)/10;
			local CQkNLnWOMsLM = sq_GetLevelData(CQb8VPUD, SKILL_FANATICISM, 0, CQgF8gCd695O)/10;
			
			local CQaGQElwr = CQmzLCgx.sq_getChangeStatus("FanaticismBuff");
			if(!CQaGQElwr)
			{
				CQaGQElwr = CQ2QlsmWDPR.sq_AddChangeStatus("FanaticismBuff",CQb8VPUD, CQb8VPUD, 0, 15, false, CQJ9ldD7Ew );
				CQaGQElwr = CQ2QlsmWDPR.sq_AddChangeStatus("FanaticismBuff",CQb8VPUD, CQb8VPUD, 0, 50, false, CQkNLnWOMsLM );
			}
			else
			{
				CQaGQElwr.clearParameter();
				CQaGQElwr.addParameter(15, false, CQJ9ldD7Ew.tofloat());
				CQaGQElwr.addParameter(50, false, CQkNLnWOMsLM.tofloat());
			}
		}
		return true;
	}
	return true;
}
