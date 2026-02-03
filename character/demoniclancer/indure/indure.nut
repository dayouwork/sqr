

function onAfterSetState_Indure(CQHBiv2vx6, CQjFfiD, CQEpSJWSf, CQ4QY67Wr4h)
{
	if(!CQHBiv2vx6) return;
	local CQQzVxKx = CQHBiv2vx6.sq_GetVectorData(CQEpSJWSf, 0);
	CQHBiv2vx6.setSkillSubState(CQQzVxKx);
	sq_CreateDrawOnlyObject(CQHBiv2vx6, "character/demoniclancer/effect/animation/indure/cast_effect.ani", ENUM_DRAWLAYER_NORMAL, true);
	
}

function onDamage_Indure(CQLdryoCbG, CQlMCGv, CQIHr38wk)
{
	if(!CQLdryoCbG) return;
	sq_AddDrawOnlyAniFromParent(CQLdryoCbG, "character/demoniclancer/effect/animation/indure/hit_effect.ani", 0 ,0 ,0);
	sq_AddDrawOnlyAniFromParent(CQLdryoCbG, "character/demoniclancer/effect/animation/indure/dust_b.ani", 0 ,0 ,0);
	sq_AddDrawOnlyAniFromParent(CQLdryoCbG, "character/demoniclancer/effect/animation/indure/dust_c.ani", 0 ,0 ,0);
}

function onProcCon_Indure(CQOBLPHPSs)
{
	if(!CQOBLPHPSs) return;
	local CQVLixA4G = CQOBLPHPSs.getSkillSubState();
	switch(CQVLixA4G)
	{
	case 0:
		sq_SetKeyxEnable(CQOBLPHPSs, E_SKILL_COMMAND, true);
		if(sq_IsEnterCommand(CQOBLPHPSs, E_SKILL_COMMAND))
			CQOBLPHPSs.sq_AddSetStatePacket(STATE_INDUREATTACK, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onSetState_Indure_Ex(CQgGNW6T, CQzO1qwq, CQK6y8VjyV, CQTCdvr)
{
	if(!CQgGNW6T) return;
	CQgGNW6T.sq_StopMove();
	CQgGNW6T.sq_SetCurrentAnimation(ANI_9_INDURE_ATTACK_BODY);
	CQgGNW6T.sq_SetCurrentAttackInfo(ATK_9_INDURE);
	CQgGNW6T.sq_SetCurrentAttackBonusRate(CQgGNW6T.sq_GetBonusRateWithPassive(SKILL_INDURE, STATE_INDUREATTACK, 0, 1.0));
	sq_CreateDrawOnlyObject(CQgGNW6T, "character/demoniclancer/effect/animation/indure/dust_a.ani", ENUM_DRAWLAYER_NORMAL, true);
	CQgGNW6T.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Indure_Ex(CQsSAiTom)
{
	if(!CQsSAiTom || !CQsSAiTom.isMyControlObject()) return;
	CQsSAiTom.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
