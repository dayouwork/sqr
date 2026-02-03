
function checkExecutableSkill_PartisanShoot(CQboGrpFxmo)
{
	if (!CQboGrpFxmo) return false;
	local CQFpnSbu = CQboGrpFxmo.sq_IsUseSkill(SKILL_PARTISANSHOOT);

	if (CQFpnSbu)
	{
		CQboGrpFxmo.sq_AddSetStatePacket(STATE_PARTISANSHOOT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_PartisanShoot(CQgQM19ffR)
{
	if (!CQgQM19ffR) return false;
	return true;
}


function onSetState_PartisanShoot(CQozujZ, CQ29NwEAK, CQmNyPhcbdU, CQJGdBM8)
{
	if(!CQozujZ) return;
	CQozujZ.sq_StopMove();
	CQozujZ.sq_SetCurrentAnimation(ANI_9_PARTISANSHOOT_BODY);
	CQozujZ.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_PartisanShoot(CQkEAgAX5C)
{
	if(!CQkEAgAX5C || !CQkEAgAX5C.isMyControlObject()) return;
	CQkEAgAX5C.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_PartisanShoot(CQawcme, CQ5xXsklV)
{
	if (!CQawcme || !CQawcme.isMyControlObject()) return false;
	CQawcme.sq_StartWrite();
	CQawcme.sq_WriteDword(SKILL_PARTISANSHOOT);
	CQawcme.sq_WriteDword(CQawcme.sq_GetBonusRateWithPassive(SKILL_PARTISANSHOOT, STATE_PARTISANSHOOT, 0, 1.0));
	CQawcme.sq_WriteDword(sq_GetIntData(CQawcme,SKILL_PARTISANSHOOT, 3));	
	CQawcme.sq_WriteDword(sq_GetIntData(CQawcme,SKILL_PARTISANSHOOT, 5));	
	CQawcme.sq_SendCreatePassiveObjectPacket(24384, 0, 67, 0, 59);
	return true;
}



function po_setCustomData_PartisanShoot(CQwdeC1ZQLh, CQZMXdus)
{
	setCurrentAnimationFromCutomIndex(CQwdeC1ZQLh, 1);
	local CQzHencqdQ = sq_GetCustomAttackInfo(CQwdeC1ZQLh, 1);
    sq_SetCurrentAttackBonusRate(CQzHencqdQ, CQZMXdus.readDword());
	sq_SetCurrentAttackInfo(CQwdeC1ZQLh, CQzHencqdQ);
	local CQOa6E6 = CQZMXdus.readDword();
	local CQ8raLJJ1 = CQZMXdus.readDword();
	CQwdeC1ZQLh.setTimeEvent(0, CQ8raLJJ1/CQOa6E6, CQOa6E6, false);
	CQwdeC1ZQLh.setTimeEvent(1, CQ8raLJJ1, 1, false);
	CQwdeC1ZQLh.sq_SetMoveParticle("particle/stright.ptl", 0.0, 0.0);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARTISANSHOOT, po_setCustomData_PartisanShoot);


function po_onEndCurrentAni_PartisanShoot(CQWYk8ooYm2)
{
	if(CQWYk8ooYm2.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQWYk8ooYm2);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARTISANSHOOT,po_onEndCurrentAni_PartisanShoot);


function po_onTimeEvent_PartisanShoot(CQSRJvvh, CQf2miV, CQuK2JIDA)
{
	switch(CQf2miV)
	{
	case 0:
		CQSRJvvh.resetHitObjectList();
		break;
	case 1:
		if(CQSRJvvh.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQSRJvvh);
		break;
	}
	return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARTISANSHOOT,po_onTimeEvent_PartisanShoot);

