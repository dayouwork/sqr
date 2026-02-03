
function checkExecutableSkill_DemonicAnkleCut(CQSJlmuG)
{
	if (!CQSJlmuG) return false;
	local CQfsLscipR = CQSJlmuG.sq_IsUseSkill(SKILL_DEMONICANKLECUT);
	
	if (CQfsLscipR)
	{
		CQSJlmuG.sq_AddSetStatePacket(STATE_DEMONICANKLECUT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DemonicAnkleCut(CQurQC6)
{
	if (!CQurQC6) return false;
	return true;

}

function onSetState_DemonicAnkleCut(CQMv3dsNw, CQnbqnmSHd3, CQoh3pRvY, CQ24pLV9IXd)
{
	if(!CQMv3dsNw) return;
	CQMv3dsNw.sq_StopMove();
	CQMv3dsNw.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICANKLECUT][0]);
	CQMv3dsNw.sq_SetCurrentAttackInfo(ATK_9_ANKLECUT);
	local CQmZh8IC = CQMv3dsNw.sq_GetBonusRateWithPassive(SKILL_DEMONICANKLECUT, STATE_DEMONICANKLECUT, 0, 1.0);
	CQMv3dsNw.sq_SetCurrentAttackBonusRate(CQmZh8IC);
	CQMv3dsNw.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onKeyFrameFlag_DemonicAnkleCut(CQJPFYqWye, CQkybi2)
{
	if (!CQJPFYqWye) return false;
	switch(CQkybi2)
	{
	case 100:
		sq_CreateDrawOnlyObject(CQJPFYqWye, "character/demoniclancer/effect/animation/anklecut/anklecutfloor_floor_a.ani", 2, true);
		sq_CreateDrawOnlyObject(CQJPFYqWye, "character/demoniclancer/effect/animation/anklecut/anklecutstone_stone_05.ani", 1, true);
		if(CQJPFYqWye.isMyControlObject()) sq_SetMyShake(CQJPFYqWye,2,10);
		return true;
	}
	return true;
}

function onEndCurrentAni_DemonicAnkleCut(CQanNJD6m)
{
	if(!CQanNJD6m || !CQanNJD6m.isMyControlObject()) return;
	CQanNJD6m.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_DemonicAnkleCut(CQ5jy5WIDEB)
{
	if(!CQ5jy5WIDEB) return;
	local CQw5Bxlw = CQ5jy5WIDEB.getSkillSubState();
	
	ForceUse_ImpactSmash(CQ5jy5WIDEB, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}
