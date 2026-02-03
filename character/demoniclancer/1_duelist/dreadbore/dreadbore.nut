
function checkExecutableSkill_DreadBore(CQJvelRS)
{
	if (!CQJvelRS) return false;
	local CQ5g5rV = CQJvelRS.sq_IsUseSkill(SKILL_DREADBORE);
	
	if (CQ5g5rV)
	{
		CQJvelRS.sq_IntVectClear();
		CQJvelRS.sq_IntVectPush(0);
		CQJvelRS.sq_AddSetStatePacket(STATE_DREADBORE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DreadBore(CQw3aSIdd)
{
	if (!CQw3aSIdd) return false;
	return true;
}

function onSetState_DreadBore(CQZLk1TAeFx, CQzOaj2W, CQOtjaDxvy, CQ8nHXW)
{
	if(!CQZLk1TAeFx) return;
	local CQWjU9zI4 = CQZLk1TAeFx.sq_GetVectorData(CQOtjaDxvy, 0);
	CQZLk1TAeFx.setSkillSubState(CQWjU9zI4);
	local CQV51b4wuW8 = sq_GetSkillLevel(CQZLk1TAeFx, SKILL_DREADBORE);

	CQZLk1TAeFx.sq_StopMove();
	switch(CQWjU9zI4)
	{
	case 0:
		CQZLk1TAeFx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DREADBORE][0]);
		break;
	case 1:
		CQZLk1TAeFx.sq_PlaySound("DL_DREADBORE");
		CQZLk1TAeFx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DREADBORE][1]);
		CQZLk1TAeFx.sq_SetCurrentAttackInfo(ATK_9_DREADBOREATTACK);
		CQZLk1TAeFx.sq_SetCurrentAttackBonusRate(CQZLk1TAeFx.sq_GetBonusRateWithPassive(SKILL_DREADBORE, STATE_DREADBORE, 1,1.0));
		CQZLk1TAeFx.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		if(CQZLk1TAeFx.isMyControlObject()) 
		{
			local CQY6iop6 = CQZLk1TAeFx.sq_GetBonusRateWithPassive(SKILL_DREADBORE, STATE_DREADBORE, 0,1.0);
			local CQSCfKbKq7 = CQZLk1TAeFx.sq_GetIntData(SKILL_DREADBORE, 1);		
			
			CQZLk1TAeFx.sq_StartWrite();
			CQZLk1TAeFx.sq_WriteDword(SKILL_DREADBORE);
			CQZLk1TAeFx.sq_WriteDword(CQY6iop6);
			CQZLk1TAeFx.sq_WriteDword(CQSCfKbKq7);
			CQZLk1TAeFx.sq_WriteDword(CQZLk1TAeFx.sq_GetCurrentAni().getDelaySum(false)/CQSCfKbKq7);
			CQZLk1TAeFx.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 70);
		}
		break;
	case 2:
		CQZLk1TAeFx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DREADBORE][2]);
		break;
	case 3:
		CQZLk1TAeFx.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DREADBORE][3]);
		break;
	}
	if(CQWjU9zI4 != 1)
		CQZLk1TAeFx.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DreadBore(CQfSS79)
{
	if(!CQfSS79) return;
	if(!CQfSS79.isMyControlObject()) return;
	local CQuifcZk8 = CQfSS79.getSkillSubState();
	switch(CQuifcZk8)
	{
	case 3:
		CQfSS79.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQfSS79.sq_IntVectClear();
		CQfSS79.sq_IntVectPush(CQuifcZk8 + 1);
		CQfSS79.sq_AddSetStatePacket(STATE_DREADBORE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_DreadBore(CQMmSuE2E5C, CQnTYHnG)
{
	if (!CQMmSuE2E5C) return false;
	local CQG7C4NUcH = sq_GetSkillLevel(CQMmSuE2E5C, SKILL_DREADBORE);
	switch(CQnTYHnG)
	{
	case 100:
		if(CQMmSuE2E5C.isMyControlObject()) 
			sq_flashScreen(CQMmSuE2E5C,0, 80, 0, 178, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, 6);
		return true;
	}
	return true;
}

function onProcCon_DreadBore(CQhVrzP)
{
	if(!CQhVrzP) return;
	
	ForceUse_ImpactSmash(CQhVrzP, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}



function po_setCustomData_DreadBore(CQpD7teFg, CQ3oIDkuPFA)
{
    local CQqql21v = sq_GetCustomAttackInfo(CQpD7teFg, 2);
    sq_SetCurrentAttackBonusRate(CQqql21v, CQ3oIDkuPFA.readDword());
    sq_SetCurrentAttackInfo(CQpD7teFg, CQqql21v);
	
    CQpD7teFg.getVar().push_vector(CQ3oIDkuPFA.readDword());	
    CQpD7teFg.getVar().push_vector(CQ3oIDkuPFA.readDword());	

    if(CQpD7teFg.isMyControlObject())
        CQpD7teFg.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DREADBORE, po_setCustomData_DreadBore);


function po_setState_DreadBore(CQszskSBUy, CQ59TecAV, CQwNKA6WT9)
{
    switch(CQ59TecAV)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQszskSBUy, 2);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQszskSBUy, 4);
        CQszskSBUy.setTimeEvent(0, CQszskSBUy.getVar().get_vector(1), CQszskSBUy.getVar().get_vector(0), false);
		if(CQszskSBUy.isMyControlObject()) sq_SetMyShake(CQszskSBUy, 5, 240);
        break;
    case 12:
		CQszskSBUy.stopTimeEvent(0);
        setCurrentAnimationFromCutomIndex(CQszskSBUy, 3);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DREADBORE, po_setState_DreadBore);


function po_onTimeEvent_DreadBore(CQZGqNJ, CQzE2hiX9, CQOwoQYIw7a)
{
    switch(CQzE2hiX9)
    {
    case 0:
		CQZGqNJ.resetHitObjectList();
		if(CQOwoQYIw7a >= CQZGqNJ.getVar().get_vector(0) && CQZGqNJ.isMyControlObject())
			CQZGqNJ.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DREADBORE, po_onTimeEvent_DreadBore);


function po_onEndCurrentAni_DreadBore(CQ8xgI7l)
{
    local CQWcFVI5YL = CQ8xgI7l.getState();
    switch(CQWcFVI5YL)
    {
    case 12:
        if(CQ8xgI7l.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQ8xgI7l);
        break;
    default:
        if(CQ8xgI7l.isMyControlObject())
            CQ8xgI7l.addSetStatePacket(CQWcFVI5YL + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DREADBORE, po_onEndCurrentAni_DreadBore);


function po_procAppend_DreadBore(CQVfgfq)
{
    local CQY1DUgQh = CQVfgfq.getParent();
	if(!CQY1DUgQh || CQY1DUgQh.getState() != STATE_DREADBORE) 
        if(CQVfgfq.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQVfgfq);
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DREADBORE, po_procAppend_DreadBore);
