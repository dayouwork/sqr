
function checkExecutableSkill_AtGuard(CQtVfMNL3jdD)
{
	if (!CQtVfMNL3jdD) return false;
	local CQBDSjPavmOE75 = CQtVfMNL3jdD.sq_IsUseSkill(SKILL_ATGUARD);
	
	if (CQBDSjPavmOE75)
	{
		CQtVfMNL3jdD.sq_IsEnterSkillLastKeyUnits(SKILL_ATGUARD);	
		CQtVfMNL3jdD.sq_IntVectClear();
		CQtVfMNL3jdD.sq_IntVectPush(0);
		CQtVfMNL3jdD.sq_AddSetStatePacket(STATE_ATGUARD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtGuard(CQvoYQwTZHT)
{
	if (!CQvoYQwTZHT) return false;
	return true;
}

function onSetState_AtGuard(CQDqVOj3jgHW8, CQRlWBMEuu, CQi87Rym7DBk, CQ1Brmxhqfr74K)
{
	if(!CQDqVOj3jgHW8) return;
	CQDqVOj3jgHW8.sq_StopMove();
	local CQjF7s6GNt5NN = CQDqVOj3jgHW8.sq_GetVectorData(CQi87Rym7DBk, 0);
	CQDqVOj3jgHW8.setSkillSubState(CQjF7s6GNt5NN);
	
	CQDqVOj3jgHW8.sq_SetCurrentAnimation(CQjF7s6GNt5NN == 0 ? ATSWORDMAN_ANI_GUARD:ATSWORDMAN_ANI_GUARDEX);
	ChangQingMagicSword(CQDqVOj3jgHW8, CQjF7s6GNt5NN == 0 ? "GUARD":"GUARDEX");
	BodyCalldaimus(CQDqVOj3jgHW8, CQjF7s6GNt5NN == 0 ? "GUARD":"GUARDEX");
	if(CQjF7s6GNt5NN == 1)
	{
		CQDqVOj3jgHW8.sq_SetStaticMoveInfo(0, 100, 100, false, -1000, true);
		CQDqVOj3jgHW8.sq_SetMoveDirection(sq_GetOppositeDirection(CQDqVOj3jgHW8.getDirection()), ENUM_DIRECTION_NEUTRAL);
		sq_AddDrawOnlyAniFromParent(CQDqVOj3jgHW8, "character/swordman/effect/animation/guard/dust.ani", 0 ,0 ,0);
		sq_AddDrawOnlyAniFromParent(CQDqVOj3jgHW8, "character/swordman/effect/animation/guard/spark.ani", 0 ,0 ,60);
	}
	else
		CQDqVOj3jgHW8.getVar("AtGuardAttacker").clear_obj_vector();
	CQDqVOj3jgHW8.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_AtGuard(CQEpIXJixC, CQ4Qldiba8gs)
{
	if(!CQEpIXJixC) return;
}

function onBeforeDamage_AtGuard(CQQxKbYNRrStX9, CQKdqpCSWZx, CQTM3LstKTZk, CQsHp7m9bQq8KL)
{
	if(!CQQxKbYNRrStX9) return;
	if(!isInFrontObject(CQQxKbYNRrStX9,CQKdqpCSWZx)) return;
	
	local CQ6a2YRCPK1 = sq_GetCurrentAttackInfo(CQKdqpCSWZx);
	if(CQ6a2YRCPK1)
	{
		local CQeeoiVOkjyHL = sq_GetAttackInfoHitDelayRateDamager(CQ6a2YRCPK1);
		local CQXrgHIzim = CQeeoiVOkjyHL * 100.0;
		
		CQQxKbYNRrStX9.getVar("AtGuard").set_vector(0, CQXrgHIzim.tointeger());
		sq_SetAttackInfoHitDelayRateDamager(CQ6a2YRCPK1, 0.0);
		CQQxKbYNRrStX9.getVar("AtGuard").set_vector(1, sq_GetCurrentAttackeDamageAct(CQ6a2YRCPK1));
		sq_SetCurrentAttackeDamageAct(CQ6a2YRCPK1, DAMAGEACT_NONE);
	}

}

function onAfterDamage_AtGuard(CQxYFkl6VHIt, CQPRbw3IQgkuGK, CQ92BPFwGuG)
{
	if(!CQxYFkl6VHIt || !CQxYFkl6VHIt.isMyControlObject()) return;
	if(!isInFrontObject(CQxYFkl6VHIt,CQPRbw3IQgkuGK)) return;
	
	local CQtKtNtkdDvzE = sq_GetCurrentAttackInfo(CQPRbw3IQgkuGK);
	if(CQtKtNtkdDvzE)
	{
		local CQBI9gzKsf = CQxYFkl6VHIt.getVar("AtGuard").get_vector(0).tofloat() / 100.0;
		sq_SetAttackInfoHitDelayRateDamager(CQtKtNtkdDvzE, CQBI9gzKsf);
		sq_SetCurrentAttackeDamageAct(CQtKtNtkdDvzE, CQxYFkl6VHIt.getVar("AtGuard").get_vector(1));
		CQxYFkl6VHIt.sq_IntVectClear();
		CQxYFkl6VHIt.sq_IntVectPush(1);
		CQxYFkl6VHIt.sq_AddSetStatePacket(STATE_ATGUARD, STATE_PRIORITY_IGNORE_FORCE, true);
		CQxYFkl6VHIt.getVar("AtGuardAttacker").clear_obj_vector();
		CQxYFkl6VHIt.getVar("AtGuardAttacker").push_obj_vector(CQPRbw3IQgkuGK);
	}
}

function onProcCon_AtGuard(CQvWtq4E2te1)
{
	if(!CQvWtq4E2te1) return;
	useDrawSwordSkillCount(CQvWtq4E2te1, CQvWtq4E2te1.getCurrentSkillIndex());	
	if(!CQvWtq4E2te1.isDownSkillLastKey())
		CQvWtq4E2te1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
	if(CQvWtq4E2te1.getSkillSubState() == 1 && sq_GetSkillLevel(CQvWtq4E2te1, SKILL_COUNTERSLASH) > 0 && CQvWtq4E2te1.sq_GetStateTimer() < sq_GetIntData(CQvWtq4E2te1, SKILL_COUNTERSLASH, 1))
		ForceUseATSwordman(CQvWtq4E2te1, SKILL_COUNTERSLASH, [], STATE_COUNTERSLASH);
}


