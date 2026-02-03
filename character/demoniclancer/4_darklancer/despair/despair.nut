
function checkExecutableSkill_Despair(CQKlDZSV)
{
	if (!CQKlDZSV) return false;
	local CQk8R9rPsV = CQKlDZSV.sq_IsUseSkill(SKILL_DESPAIR);
	
	if (CQk8R9rPsV)
	{
		CQKlDZSV.sq_IntVectClear();
		CQKlDZSV.sq_IntVectPush(0);
		CQKlDZSV.sq_AddSetStatePacket(STATE_DESPAIR, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Despair(CQaBDb6rR96)
{
	if (!CQaBDb6rR96) return false;
	return true;
}

function onSetState_Despair(CQ5FvoJ7, CQzpVKiZLX, CQOQW7Ysn, CQ8z8c7TAwx)
{
	if(!CQ5FvoJ7) return;
	local CQW9OuL4 = CQ5FvoJ7.sq_GetVectorData(CQOQW7Ysn, 0);
	CQ5FvoJ7.setSkillSubState(CQW9OuL4);
	local CQVNzGqJok = sq_GetSkillLevel(CQ5FvoJ7, SKILL_DESPAIR);

	CQ5FvoJ7.sq_StopMove();
	switch(CQW9OuL4)
	{
	case 0:
		CQ5FvoJ7.sq_SetCurrentAnimation(ANI_9_DESPAIRREADY_BODY);
		break;
	case 1:
		CQ5FvoJ7.sq_SetCurrentAnimation(ANI_9_DESPAIRSHOT_BODY);
		break;
	}
	CQ5FvoJ7.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_Despair(CQYMI4g)
{
	if(!CQYMI4g) return;
	if(!CQYMI4g.isMyControlObject()) return;
	local CQSHlzBhz = CQYMI4g.getSkillSubState();
	switch(CQSHlzBhz)
	{
	case 1:
		CQYMI4g.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQYMI4g.sq_IntVectClear();
		CQYMI4g.sq_IntVectPush(CQSHlzBhz + 1);
		CQYMI4g.sq_AddSetStatePacket(STATE_DESPAIR, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Despair(CQfaLWO1Hh9, CQueQDQo)
{
	if (!CQfaLWO1Hh9) return false;
	local CQMc42hbIN = sq_GetSkillLevel(CQfaLWO1Hh9, SKILL_DESPAIR);
	switch(CQueQDQo)
	{
	case 402:	
		if(CQfaLWO1Hh9.isMyControlObject())
		{
			CQfaLWO1Hh9.sq_StartWrite();
			CQfaLWO1Hh9.sq_WriteDword(SKILL_DESPAIR);
			CQfaLWO1Hh9.sq_WriteDword(0);
			CQfaLWO1Hh9.sq_WriteDword(CQfaLWO1Hh9.sq_GetBonusRateWithPassive(SKILL_DESPAIR, STATE_DESPAIR, 0,1.0));
			CQfaLWO1Hh9.sq_WriteDword(CQfaLWO1Hh9.sq_GetIntData(SKILL_DESPAIR, 4));
			CQfaLWO1Hh9.sq_SendCreatePassiveObjectPacket(24384, 0, 150, 0, 40);
		}
		break;
	}
	return true;
}


function po_setCustomData_Despair(CQnRpkF, CQG2hstDv)
{
	local CQhKpCxtZV8 = CQG2hstDv.readDword();
	if(CQhKpCxtZV8 == 0)
	{
		local CQpIhd5d = CQG2hstDv.readDword();
		local CQ3WGnHVur = CQG2hstDv.readDword();
		CQnRpkF.getVar().push_vector(CQpIhd5d);	
		CQnRpkF.getVar().push_vector(CQ3WGnHVur);	
		CQnRpkF.sq_SetMaxHitCounterPerObject(CQ3WGnHVur);
		CQnRpkF.setTimeEvent(0, 100, 0, true);
		local CQqvbpu = sq_GetCustomAttackInfo(CQnRpkF, 106);
		sq_SetCurrentAttackBonusRate(CQqvbpu, CQpIhd5d);
		sq_SetCurrentAttackInfo(CQnRpkF, CQqvbpu);
		if(CQnRpkF.isMyControlObject())
			CQnRpkF.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQhKpCxtZV8 == 1)
	{
		local CQqvbpu = sq_GetCustomAttackInfo(CQnRpkF, 106);
		sq_SetCurrentAttackBonusRate(CQqvbpu, CQG2hstDv.readDword());
		sq_SetCurrentAttackInfo(CQnRpkF, CQqvbpu);
		local CQT3y8X7NwC = -360.0 + CQG2hstDv.readDword()*60.0;
        CQnRpkF.sq_SetMoveParticle("particle/despairspear.ptl", CQT3y8X7NwC, 0.0);
		
		if(CQnRpkF.isMyControlObject())
			CQnRpkF.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESPAIR, po_setCustomData_Despair);


function po_setState_Despair(CQsLdYaZ, CQ6OPiUwak, CQxt9JfTR)
{
    switch(CQ6OPiUwak)
    {
    case 10:
        local CQPbP5C4WHf = CQsLdYaZ.getVar().GetAnimationMap("10", "passiveobject/changqing_751675335_new/demoniclancer/animation/despair/mainprojectile_00.ani");
		CQsLdYaZ.setCurrentAnimation(CQPbP5C4WHf);
        CQsLdYaZ.sq_SetMoveParticle( "particle/stright.ptl", 0.0, 0.0);
        break;
    case 20:
        setCurrentAnimationFromCutomIndex(CQsLdYaZ, 151);
		
        break;
    case 21:
		local CQPbP5C4WHf = CQsLdYaZ.getVar().GetAnimationMap("21", "passiveobject/changqing_751675335_new/demoniclancer/animation/despair/subprojectileend_00.ani");
		CQsLdYaZ.setCurrentAnimation(CQPbP5C4WHf);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESPAIR, po_setState_Despair);


function po_onEndCurrentAni_Despair(CQtjXyTmbi)
{
    local CQB6wF2 = CQtjXyTmbi.getState();
    switch(CQB6wF2)
    {
    case 21:
        if(CQtjXyTmbi.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQtjXyTmbi);
        break;
    default:
        if(CQtjXyTmbi.isMyControlObject())
            CQtjXyTmbi.addSetStatePacket(CQB6wF2 + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESPAIR, po_onEndCurrentAni_Despair);


function po_procAppend_Despair(CQvC53DG5)
{
    local CQDSaTWiitN = CQvC53DG5.getState();
    switch(CQDSaTWiitN)
    {
    case 10:
        if(sq_GetObjectTime(CQvC53DG5) > 400 && CQvC53DG5.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQvC53DG5);
        break;
    case 20:
        if(sq_GetObjectTime(CQvC53DG5) > 400 && CQvC53DG5.isMyControlObject())
			CQvC53DG5.addSetStatePacket(CQDSaTWiitN + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESPAIR, po_procAppend_Despair);


function po_onChangeSkillEffect_Despair(CQRikrlg, CQimaSKMQx, CQ1TjMo)
{
	if(CQimaSKMQx != SKILL_DESPAIR) return;
	ChangeSkillEffect_DespairObj(CQRikrlg, CQimaSKMQx, CQ1TjMo);
	
}
onChangeSkillEffect_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESPAIR,po_onChangeSkillEffect_Despair);


function po_onAttack_Despair(CQU7Hjvvd, CQHVUw8dslD, CQjD1OZC, CQEoiBEWYK)
{
	local CQ4qfRh = CQU7Hjvvd.getState();
    switch(CQ4qfRh)
    {
    case 10:
		if(!CQHVUw8dslD.isObjectType(17)) return 0;
		onAttack_AddEncroach_1(CQU7Hjvvd, CQHVUw8dslD, CQjD1OZC, CQEoiBEWYK, 100);	
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESPAIR, po_onAttack_Despair);
