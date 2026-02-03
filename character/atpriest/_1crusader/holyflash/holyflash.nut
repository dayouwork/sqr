
function checkExecutableSkill_HolyFlash(CQuXnRsgB)
{
	if (!CQuXnRsgB) return false;
	local CQMAMUmMz2v = CQuXnRsgB.sq_IsUseSkill(SKILL_HOLYFLASH);
	
	if (CQMAMUmMz2v)
	{
		CQuXnRsgB.sq_AddSetStatePacket(STATE_HOLYFLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_HolyFlash(CQnuyaRi)
{
	if (!CQnuyaRi) return false;
	
	
	return true;
}

function onSetState_HolyFlash(CQGmNXVbfD, CQhTy9Wdrd4N, CQp7dblS3, CQ3VAo3tbAR)
{
	if(!CQGmNXVbfD) return;
	local CQqDxKFx = sq_GetSkillLevel(CQGmNXVbfD, SKILL_HOLYFLASH);
	CQGmNXVbfD.getVar("BlessOfAngelSkill").setBool(SKILL_HOLYFLASH , false);	
	CQGmNXVbfD.getVar("ZealOfFaithSkills").setBool(SKILL_HOLYFLASH , false);	
	CQGmNXVbfD.sq_StopMove();
	CQGmNXVbfD.sq_SetCurrentAnimation(ANI_6_HOLYFLASH_BODY);
	CQGmNXVbfD.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_HolyFlash(CQKoX7tCje)
{
	if(!CQKoX7tCje) return;
	if(!CQKoX7tCje.isMyControlObject()) return;
	CQKoX7tCje.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_HolyFlash(CQTqeczOuOKT, CQsl6uLwC)
{
	if (!CQTqeczOuOKT) return false;
	local CQ68eHp6qQM = sq_GetSkillLevel(CQTqeczOuOKT, SKILL_HOLYFLASH);
	switch(CQsl6uLwC)
	{
	case 405:	
		if(CQTqeczOuOKT.isMyControlObject())
		{
			local CQe95jbL = CQTqeczOuOKT.sq_GetPowerWithPassive(SKILL_HOLYFLASH, STATE_HOLYFLASH, 0,-1, 1.0);
			local CQXNaw9wx4 = CQTqeczOuOKT.sq_GetIntData(SKILL_HOLYFLASH, 0);
			CQTqeczOuOKT.sq_StartWrite();
			CQTqeczOuOKT.sq_WriteDword(SKILL_HOLYFLASH);
			CQTqeczOuOKT.sq_WriteDword(CQe95jbL);
			CQTqeczOuOKT.sq_WriteDword(CQXNaw9wx4);
			CQTqeczOuOKT.sq_SendCreatePassiveObjectPacket(24382, 0, 47, 1, 94);
		}
		return true;
	}
	return true;
}



function po_setCustomData_HolyFlash(CQxGkPXkamay, CQtEJBa31)
{
	CQxGkPXkamay.getVar().push_vector(CQtEJBa31.readDword());	
	CQxGkPXkamay.getVar().push_vector(CQtEJBa31.readDword());	
	
	if(CQxGkPXkamay.isMyControlObject())
		CQxGkPXkamay.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLASH, po_setCustomData_HolyFlash);


function po_setState_HolyFlash(CQBwmgjE, CQvc1mMULn, CQSfisAghDXf)
{
    local CQf11CeG = sq_GetVectorData(CQSfisAghDXf, 0);
    switch(CQvc1mMULn)
    {
    case 10:
		setCurrentAnimationFromCutomIndex(CQBwmgjE, 4);
		sq_SetCurrentAttackInfoFromCustomIndex(CQBwmgjE, 3);
		sq_SetVelocity(CQBwmgjE, 0, CQBwmgjE.getDirection() == 0 ? -800.0:800.0);
        break;
    case 11:
		sq_SetVelocity(CQBwmgjE, 0, 0.0);
		local CQuJidku5Y = CQBwmgjE.getCustomAnimation(3);
        local CQMsfn1viAiA = CQBwmgjE.getVar().get_vector(1) / 100.0;
        CQuJidku5Y.setImageRateFromOriginal(CQMsfn1viAiA, CQMsfn1viAiA);
        CQuJidku5Y.setAutoLayerWorkAnimationAddSizeRate(CQMsfn1viAiA);
        sq_SetAttackBoundingBoxSizeRate(CQuJidku5Y, CQMsfn1viAiA, CQMsfn1viAiA, CQMsfn1viAiA);
        CQBwmgjE.setCurrentAnimation(CQuJidku5Y);
		
        local CQnrSEuNV = sq_GetCustomAttackInfo(CQBwmgjE, 4);
        sq_SetCurrentAttackPower(CQnrSEuNV, CQBwmgjE.getVar().get_vector(0));
        sq_SetCurrentAttackInfo(CQBwmgjE, CQnrSEuNV);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLASH, po_setState_HolyFlash);


function po_onEndCurrentAni_HolyFlash(CQUE8cQgQh)
{
	if(CQUE8cQgQh.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQUE8cQgQh);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLASH,po_onEndCurrentAni_HolyFlash);


function po_procAppend_HolyFlash(CQEyaXhte)
{
	local CQCeh8PC = CQEyaXhte.getState();
	switch(CQCeh8PC)
	{
	case 10:
		if(CQEyaXhte.isMyControlObject() && sq_GetObjectTime(CQEyaXhte) > 500)
			CQEyaXhte.addSetStatePacket(CQCeh8PC + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLASH,po_procAppend_HolyFlash);


function po_onAttack_HolyFlash(CQRn538C, CQADGOnO, CQdonBdei3, CQyqMgX78jGs)
{
	local CQNlumaLQ = CQRn538C.getState();
	switch(CQNlumaLQ)
	{
	case 10:
		local CQbzNsUaM1C = CQRn538C.getTopCharacter();
		if(CQbzNsUaM1C)
		{
			
		}
		if(CQRn538C.isMyControlObject())
			CQRn538C.addSetStatePacket(CQNlumaLQ + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYFLASH,po_onAttack_HolyFlash);
















