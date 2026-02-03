
function checkExecutableSkill_AtAutoGuard(CQy1jSEg52)
{
	if (!CQy1jSEg52) return false;
	local CQFCBYyW8C8LvR = CQy1jSEg52.sq_IsUseSkill(SKILL_ATAUTOGUARD);
	
	if (CQFCBYyW8C8LvR)
	{
		CQy1jSEg52.sq_IntVectClear();
		CQy1jSEg52.sq_IntVectPush(0);
		CQy1jSEg52.sq_IntVectPush(0);
		CQy1jSEg52.sq_IntVectPush(SKILL_ATAUTOGUARD);
		CQy1jSEg52.sq_IntVectPush(sq_GetCastTime(CQy1jSEg52, SKILL_ATAUTOGUARD, sq_GetSkillLevel(CQy1jSEg52, SKILL_ATAUTOGUARD)));
		CQy1jSEg52.sq_IntVectPush(500);
		CQy1jSEg52.sq_IntVectPush(1);
		CQy1jSEg52.sq_IntVectPush(SPEED_TYPE_CAST_SPEED);
		CQy1jSEg52.sq_IntVectPush(SPEED_TYPE_CAST_SPEED);
		CQy1jSEg52.sq_IntVectPush(SPEED_VALUE_DEFAULT);
		CQy1jSEg52.sq_IntVectPush(SPEED_VALUE_DEFAULT);
		CQy1jSEg52.sq_IntVectPush(-1);
		CQy1jSEg52.sq_AddSetStatePacket(STATE_THROW, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtAutoGuard(CQ5srP6CtNVTJ)
{
	if (!CQ5srP6CtNVTJ) return false;
	return true;
}

function onSetState_AtAutoGuard(CQcSvQwCjiIWW, CQO979SOLQ, CQ8NrbrehJ6D, CQWG7p66y4EEEa)
{
	if(!CQcSvQwCjiIWW) return;
	local CQVas3JL6mn = CQcSvQwCjiIWW.sq_GetVectorData(CQ8NrbrehJ6D, 0);
	CQcSvQwCjiIWW.setSkillSubState(CQVas3JL6mn);
	local CQYeTliamGBWa = sq_GetSkillLevel(CQcSvQwCjiIWW, SKILL_ATAUTOGUARD);
	
	CQcSvQwCjiIWW.sq_StopMove();
	switch(CQVas3JL6mn)
	{
	case 1:
		local CQScKWYkV1 = CNSquirrelAppendage.sq_AppendAppendage(CQcSvQwCjiIWW, CQcSvQwCjiIWW, SKILL_ATAUTOGUARD, false, "character/atswordman/1_swordmaster/atautoguard/ap_atautoguard.nut", false);
		if(CQScKWYkV1)
		{
			CQScKWYkV1.getVar("info").setInt(0, sq_GetLevelData(CQcSvQwCjiIWW, SKILL_ATAUTOGUARD, 0, CQYeTliamGBWa));
			
			CQScKWYkV1.sq_SetValidTime(sq_GetLevelData(CQcSvQwCjiIWW, SKILL_ATAUTOGUARD, 1, CQYeTliamGBWa));
			CQScKWYkV1.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQcSvQwCjiIWW), SKILL_ATAUTOGUARD, CQYeTliamGBWa);
			CQScKWYkV1.setEnableIsBuff(true);
			CNSquirrelAppendage.sq_Append(CQScKWYkV1, CQcSvQwCjiIWW, CQcSvQwCjiIWW, true);
			CQScKWYkV1.setBuffIconImage(57);
		}
		break;
	case 10:
		CQcSvQwCjiIWW.sq_SetCurrentAnimation(ATSWORDMAN_ANI_AUTOGUARD);
		ChangQingMagicSword(CQcSvQwCjiIWW, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_AUTOGUARD]);
		CQcSvQwCjiIWW.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		CQcSvQwCjiIWW.getVar("AtAutoGuardAttacker").clear_obj_vector();
		break;
	}
}

function onEndCurrentAni_AtAutoGuard(CQffqS73ln5k)
{
	if(!CQffqS73ln5k) return;
	if(!CQffqS73ln5k.isMyControlObject()) return;
	CQffqS73ln5k.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onBeforeDamage_AtAutoGuard(CQu121KHpDE7op, CQMJokmUddg, CQnK2wggeYSHq, CQGIoPBGJA)
{
	if(!CQu121KHpDE7op) return;
	if(!isInFrontObject(CQu121KHpDE7op,CQMJokmUddg)) return;
	
	local CQhWgBOiv8LW = sq_GetCurrentAttackInfo(CQMJokmUddg);
	if(CQhWgBOiv8LW)
	{
		local CQpvDgQvOeqnbm = sq_GetAttackInfoHitDelayRateDamager(CQhWgBOiv8LW);
		local CQ3gvqhN4I1 = CQpvDgQvOeqnbm * 100.0;
		
		CQu121KHpDE7op.getVar("AtAutoGuard").set_vector(0, CQ3gvqhN4I1.tointeger());
		sq_SetAttackInfoHitDelayRateDamager(CQhWgBOiv8LW, 0.0);
		CQu121KHpDE7op.getVar("AtAutoGuard").set_vector(1, sq_GetCurrentAttackeDamageAct(CQhWgBOiv8LW));
		sq_SetCurrentAttackeDamageAct(CQhWgBOiv8LW, DAMAGEACT_NONE);
	}
}

function onAfterDamage_AtAutoGuard(CQq3BsFSu6y7n, CQKLtCtWCQ, CQTO9fz9mJIH)
{
	if(!CQq3BsFSu6y7n || !CQq3BsFSu6y7n.isMyControlObject()) return;
	if(!isInFrontObject(CQq3BsFSu6y7n,CQKLtCtWCQ)) return;
	
	local CQsyWn4CD3kscn = sq_GetCurrentAttackInfo(CQKLtCtWCQ);
	if(CQsyWn4CD3kscn)
	{
		local CQ6n8EHI8mG = CQq3BsFSu6y7n.getVar("AtAutoGuard").get_vector(0).tofloat() / 100.0;
		sq_SetAttackInfoHitDelayRateDamager(CQsyWn4CD3kscn, CQ6n8EHI8mG);
		sq_SetCurrentAttackeDamageAct(CQsyWn4CD3kscn, CQq3BsFSu6y7n.getVar("AtAutoGuard").get_vector(1));
		CQq3BsFSu6y7n.sq_IntVectClear();
		CQq3BsFSu6y7n.sq_IntVectPush(1);
		CQq3BsFSu6y7n.sq_AddSetStatePacket(STATE_ATGUARD, STATE_PRIORITY_IGNORE_FORCE, true);
		CQq3BsFSu6y7n.getVar("AtAutoGuardAttacker").clear_obj_vector();
		CQq3BsFSu6y7n.getVar("AtAutoGuardAttacker").push_obj_vector(CQKLtCtWCQ);
	}
}

function onProcCon_AtAutoGuard(CQejOZuzEGvnY)
{
	if(!CQejOZuzEGvnY || CQejOZuzEGvnY.getSkillSubState() != 10) return;
	useDrawSwordSkillCount(CQejOZuzEGvnY, CQejOZuzEGvnY.getCurrentSkillIndex());	
}
