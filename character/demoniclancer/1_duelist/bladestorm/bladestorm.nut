
function checkExecutableSkill_BladeStorm(CQRQ7uQWGO)
{
	if (!CQRQ7uQWGO) return false;
	local CQizsG3xd = CQRQ7uQWGO.sq_IsUseSkill(SKILL_BLADESTORM);
	
	if (CQizsG3xd)
	{
		CQRQ7uQWGO.sq_IntVectClear();
		CQRQ7uQWGO.sq_IntVectPush(0);
		CQRQ7uQWGO.sq_AddSetStatePacket(STATE_BLADESTORM, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BladeStorm(CQ19T4FCsQN)
{
	if (!CQ19T4FCsQN) return false;
	return true;
}

function onSetState_BladeStorm(CQUNKltI, CQHGTWzwY4, CQjEKD4, CQEwm1GKh)
{
	if(!CQUNKltI) return;
	local CQ4x2kbQyRD = CQUNKltI.sq_GetVectorData(CQjEKD4, 0);
	CQUNKltI.setSkillSubState(CQ4x2kbQyRD);
	local CQQdoe9k = sq_GetSkillLevel(CQUNKltI, SKILL_BLADESTORM);
	local CQLMgPZ3mD = CQUNKltI.getVar("BladeStormCount").getInt(0);
	local CQl1FNa = CQUNKltI.getVar("BladeStormCount").getInt(1);
	
	CQUNKltI.sq_StopMove();
	switch(CQ4x2kbQyRD)
	{
	case 0:
		CQUNKltI.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BLADESTORM][0]);
		CQUNKltI.getVar("BladeStormCount").setInt(0, 0);
		CQUNKltI.getVar("BladeStormCount").setInt(1, CQUNKltI.sq_GetIntData(SKILL_BLADESTORM, 5));	
		sq_CreateDrawOnlyObject(CQUNKltI, "character/demoniclancer/effect/animation/bladestorm/dust1_1.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 1:
		CQUNKltI.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BLADESTORM][1]);
		CQUNKltI.getVar("BladeStormCount").setInt(0, CQLMgPZ3mD + 1);
		sq_CreateDrawOnlyObject(CQUNKltI, "character/demoniclancer/effect/animation/bladestorm/dust2_1.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 2:
		CQUNKltI.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BLADESTORM][2]);
		CQUNKltI.getVar("BladeStormCount").setInt(0, CQLMgPZ3mD + 1);
		sq_CreateDrawOnlyObject(CQUNKltI, "character/demoniclancer/effect/animation/bladestorm/dust3_1.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 3:
		CQUNKltI.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BLADESTORM][3]);
		CQUNKltI.getVar("BladeStormCount").setInt(0, CQLMgPZ3mD + 1);
		sq_CreateDrawOnlyObject(CQUNKltI, "character/demoniclancer/effect/animation/bladestorm/dust4_1.ani", ENUM_DRAWLAYER_NORMAL, true);
		break;
	case 4:
		CQUNKltI.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_BLADESTORM][4]);
		sq_AddDrawOnlyAniFromParent(CQUNKltI, "character/demoniclancer/effect/animation/bladestorm/finish_back.ani", 0 , -1,0);
		sq_AddDrawOnlyAniFromParent(CQUNKltI, "character/demoniclancer/effect/animation/bladestorm/finish_front.ani", 0 , 0,0);
		break;
	}
	CQUNKltI.sq_PlaySound(CQ4x2kbQyRD == 4 ? "DL_BLADESTORM_FIN":"R_DL_BLADESTORM");
	CQUNKltI.sq_SetCurrentAttackInfo(CQ4x2kbQyRD == 4 ? ATK_9_BLADESTORMFINISH:ATK_9_BLADESTORMATTACK);
	CQUNKltI.sq_SetCurrentAttackBonusRate(CQUNKltI.sq_GetBonusRateWithPassive(SKILL_BLADESTORM, STATE_BLADESTORM, CQ4x2kbQyRD == 4 ? 1:0,1.0));
	
	CQUNKltI.sq_SetStaticSpeedInfo(2, 2,1000, 1000, CQ4x2kbQyRD == 0 ? 1.0:CQl1FNa*0.01, CQ4x2kbQyRD == 0 ? 1.0:CQl1FNa*0.01);
}

function onEndCurrentAni_BladeStorm(CQIKvgUUz)
{
	if(!CQIKvgUUz) return;
	if(!CQIKvgUUz.isMyControlObject()) return;
	local CQ7IDqfgEAu = CQIKvgUUz.getSkillSubState();
	local CQrWvIAF = CQIKvgUUz.sq_GetIntData(SKILL_BLADESTORM, 3);
	local CQCvBCeure = CQIKvgUUz.getVar("BladeStormCount").getInt(0);
	
	switch(CQ7IDqfgEAu)
	{
	case 4:
		CQIKvgUUz.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQIKvgUUz.sq_IntVectClear();
		CQIKvgUUz.sq_IntVectPush((CQ7IDqfgEAu == 3 && CQCvBCeure < CQrWvIAF) ? 1:CQ7IDqfgEAu + 1);
		CQIKvgUUz.sq_AddSetStatePacket(STATE_BLADESTORM, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_BladeStorm(CQcgWfk, CQy38U1Bv6H, CQNLOESA)
{
	if(!CQcgWfk) return;
	if(CQy38U1Bv6H != SKILL_BLADESTORM) return;
	CQcgWfk.getVar("BladeStormCount").setInt(1, CQNLOESA.readDword());	
}

function onKeyFrameFlag_BladeStorm(CQbOzZrW4J, CQFtZ96)
{
	if (!CQbOzZrW4J) return false;
	local CQgblvKXC = CQbOzZrW4J.getSkillSubState();
	local CQohLoorqGp = sq_GetSkillLevel(CQbOzZrW4J, SKILL_BLADESTORM);
	switch(CQFtZ96)
	{
	case 1:
		if(CQbOzZrW4J.isMyControlObject() && CQgblvKXC == 4)
		{
			sq_flashScreen(CQbOzZrW4J,0, 100, 300, 51, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQbOzZrW4J, 3, 300);
		}
		return true;
	}
	return true;
}

function onProcCon_BladeStorm(CQ24QJvz)
{
	if(!CQ24QJvz) return;
	local CQmZ46859b = CQ24QJvz.getSkillSubState();
	ForceUse_ImpactSmash(CQ24QJvz, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
	if(CQmZ46859b == 0 || CQmZ46859b == 4) return;
	
	local CQJPEcL = CQ24QJvz.getVar("BladeStormCount").getInt(1);
	
	sq_SetKeyxEnable(CQ24QJvz, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQ24QJvz, E_JUMP_COMMAND))
	{
		CQ24QJvz.sq_IntVectClear();
		CQ24QJvz.sq_IntVectPush(4);
		CQ24QJvz.sq_AddSetStatePacket(STATE_BLADESTORM, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
	CQ24QJvz.setSkillCommandEnable(SKILL_BLADESTORM, true);
	local CQkuhyqQ1 = CQ24QJvz.sq_IsEnterSkill(SKILL_BLADESTORM);
		
	sq_SetKeyxEnable(CQ24QJvz, E_ATTACK_COMMAND, true);
	if(CQkuhyqQ1 != -1 || sq_IsEnterCommand(CQ24QJvz, E_ATTACK_COMMAND))
	{
		if(IsInterval(CQ24QJvz, 50))
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(CQJPEcL + 10);
			sq_SendChangeSkillEffectPacket(CQ24QJvz, SKILL_BLADESTORM);
		}
	}
}
