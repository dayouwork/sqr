
function checkExecutableSkill_Excalibur(CQU7u7YU3upI)
{
	if (!CQU7u7YU3upI) return false;
	local CQHBdc7gbDRAHP = CQU7u7YU3upI.sq_IsUseSkill(SKILL_EXCALIBUR);
	
	if (CQHBdc7gbDRAHP)
	{
		CQU7u7YU3upI.sq_IntVectClear();
		CQU7u7YU3upI.sq_IntVectPush((sq_GetSkillLevel(CQU7u7YU3upI, SKILL_BLUNTMASTERY) > 0 && CQU7u7YU3upI.getWeaponSubType() == 2) ? 2:0);
		CQU7u7YU3upI.sq_AddSetStatePacket(STATE_EXCALIBUR, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Excalibur(CQjFAuKGXfA)
{
	if (!CQjFAuKGXfA) return false;
	return true;
}

function onSetState_Excalibur(CQEpcHouktzqJ, CQ4QC4RviC, CQQzezVN78mf, CQL9XtIAqrM2DI)
{
	if(!CQEpcHouktzqJ) return;
	local CQlNeDqWFZt = CQEpcHouktzqJ.sq_GetVectorData(CQQzezVN78mf, 0);
	CQEpcHouktzqJ.setSkillSubState(CQlNeDqWFZt);
	local CQIG62g9xT8Ao = sq_GetSkillLevel(CQEpcHouktzqJ, SKILL_EXCALIBUR);
	
	local CQ7EsTBXaQ = getIndexChangQingSword(CQEpcHouktzqJ);	
	CQEpcHouktzqJ.sq_StopMove();
	switch(CQlNeDqWFZt)
	{
	case 0:
		CQEpcHouktzqJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EXCALIBUR1);
		ChangQingMagicSword(CQEpcHouktzqJ, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_EXCALIBUR1]);
		slashExcaliburBody(CQEpcHouktzqJ, CQ7EsTBXaQ, "Excalibur1");
		CQEpcHouktzqJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_EXCALIBUR1);
		CQEpcHouktzqJ.sq_SetCurrentAttackBonusRate(CQEpcHouktzqJ.sq_GetBonusRateWithPassive(SKILL_EXCALIBUR, STATE_EXCALIBUR, 0,1.0));
		
		break;
	case 1:
		CQEpcHouktzqJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EXCALIBUR2);
		ChangQingMagicSword(CQEpcHouktzqJ, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_EXCALIBUR2]);
		slashExcaliburBody(CQEpcHouktzqJ, CQ7EsTBXaQ, "Excalibur2");
		CQEpcHouktzqJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_EXCALIBUR2);
		CQEpcHouktzqJ.sq_SetCurrentAttackBonusRate(CQEpcHouktzqJ.sq_GetBonusRateWithPassive(SKILL_EXCALIBUR, STATE_EXCALIBUR, 0,1.0));
		
		break;
	case 2:
		CQEpcHouktzqJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_EXCALIBUR3);
		ChangQingMagicSword(CQEpcHouktzqJ, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_EXCALIBUR3]);
		slashExcaliburBody(CQEpcHouktzqJ, CQ7EsTBXaQ, "Excalibur3");
		CQEpcHouktzqJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_EXCALIBUR3);
		CQEpcHouktzqJ.sq_SetCurrentAttackBonusRate(CQEpcHouktzqJ.sq_GetBonusRateWithPassive(SKILL_EXCALIBUR, STATE_EXCALIBUR, 0,1.0));
		CQEpcHouktzqJ.sq_AddStateLayerAnimation(4,CQEpcHouktzqJ.sq_CreateCNRDAnimation("effect/animation/atexcalibur/excalibur3_saber_disappear.ani"), 0, 0);
		break;
	}
	
	CQEpcHouktzqJ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	CQEpcHouktzqJ.sq_SetStaticMoveInfo(0, 70, 70, false, -100, true);
	CQEpcHouktzqJ.sq_SetMoveDirection(CQEpcHouktzqJ.getDirection(), ENUM_DIRECTION_NEUTRAL);
}

function onEndCurrentAni_Excalibur(CQrwketIRKjQ)
{
	if(!CQrwketIRKjQ) return;
	if(!CQrwketIRKjQ.isMyControlObject()) return;
	local CQCeJAzzWjFxte = CQrwketIRKjQ.getSkillSubState();
	switch(CQCeJAzzWjFxte)
	{
	case 2:
		CQrwketIRKjQ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQrwketIRKjQ.sq_IntVectClear();
		CQrwketIRKjQ.sq_IntVectPush(CQCeJAzzWjFxte + 1);
		CQrwketIRKjQ.sq_AddSetStatePacket(STATE_EXCALIBUR, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_Excalibur(CQccmN46LoY)
{
	if(!CQccmN46LoY) return;
	local CQAf2hGsnGC3y = CQccmN46LoY.getSkillSubState();
	if(CQccmN46LoY.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQccmN46LoY.getDirection()))
		CQccmN46LoY.sq_StopMove();
	
}

function onKeyFrameFlag_Excalibur(CQd1mQyQAg, CQyK1Ixk6u3A)
{
	if (!CQd1mQyQAg) return false;
	local CQNIiVZJiDiFeQ = sq_GetSkillLevel(CQd1mQyQAg, SKILL_EXCALIBUR);
	local CQgWRREpVff = CQd1mQyQAg.getSkillSubState();
	switch(CQyK1Ixk6u3A)
	{
	case 402:
		if(CQgWRREpVff != 2) break;
		if(sq_GetSkillLevel(CQd1mQyQAg, SKILL_BLUNTMASTERY) > 0 && CQd1mQyQAg.getWeaponSubType() == 2)
		{
			local CQovDUnUQt = sq_CreateDrawOnlyObject(CQd1mQyQAg, "passiveobject/changqing_751675335_new/atswordman/animation/atexcalibur/ex_blunt_shockwave1.ani", 2, true);
			local CQ2gvad1GClv = CQovDUnUQt.getCurrentAnimation();
			local CQm3VXCFd8JhYA = CQd1mQyQAg.sq_GetIntData(SKILL_EXCALIBUR, 6);
			CQm3VXCFd8JhYA += CQd1mQyQAg.sq_GetLevelData(SKILL_BLUNTMASTERY, 3, sq_GetSkillLevel(CQd1mQyQAg, SKILL_BLUNTMASTERY))
			local CQJLW9susrU = CQm3VXCFd8JhYA / 100.0;
			CQ2gvad1GClv.setImageRateFromOriginal(CQJLW9susrU, CQJLW9susrU);
			CQ2gvad1GClv.setAutoLayerWorkAnimationAddSizeRate(CQJLW9susrU);
		}
		
		if(CQd1mQyQAg.isMyControlObject())
		{
			local CQkOVykR2ZNVb = getIndexChangQingSword(CQd1mQyQAg);	
			CQd1mQyQAg.sq_StartWrite();
			CQd1mQyQAg.sq_WriteDword(SKILL_EXCALIBUR);
			CQd1mQyQAg.sq_WriteDword(CQkOVykR2ZNVb);
			CQd1mQyQAg.sq_WriteDword(CQd1mQyQAg.sq_GetBonusRateWithPassive(SKILL_EXCALIBUR, STATE_EXCALIBUR, 0,1.0));	
			CQd1mQyQAg.sq_WriteDword(CQd1mQyQAg.sq_GetBonusRateWithPassive(SKILL_EXCALIBUR, STATE_EXCALIBUR, 1,1.0));	
			CQd1mQyQAg.sq_WriteDword(CQd1mQyQAg.sq_GetBonusRateWithPassive(SKILL_EXCALIBUR, STATE_EXCALIBUR, 2,1.0));	
			CQd1mQyQAg.sq_WriteDword(CQd1mQyQAg.sq_GetIntData(SKILL_EXCALIBUR, 6));							
			CQd1mQyQAg.sq_WriteDword(CQd1mQyQAg.sq_GetIntData(SKILL_EXCALIBUR, 4));							
			CQd1mQyQAg.sq_WriteDword(CQd1mQyQAg.sq_GetIntData(SKILL_EXCALIBUR, 0));							
			CQd1mQyQAg.sq_WriteDword((sq_GetSkillLevel(CQd1mQyQAg, SKILL_BLUNTMASTERY) > 0 && CQd1mQyQAg.getWeaponSubType() == 2) ? 1:0);
			CQd1mQyQAg.sq_SendCreatePassiveObjectPacket(24381, 0, 300, 0, 0);
		}
		break;
	}
	return true;
}

function onProcCon_Excalibur(CQatWF1BvT)
{
	if(!CQatWF1BvT) return;
	useDrawSwordSkillCount(CQatWF1BvT, CQatWF1BvT.getCurrentSkillIndex());	
}


function ChangQingATSwordmanFun1Excalibur(CQ5b73SAZQ6E, CQwhIlrYjKEexO)
{
	CQ5b73SAZQ6E.getVar().push_vector(CQwhIlrYjKEexO.readDword());	
	CQ5b73SAZQ6E.getVar().push_vector(CQwhIlrYjKEexO.readDword());	
	CQ5b73SAZQ6E.getVar().push_vector(CQwhIlrYjKEexO.readDword());	
	CQ5b73SAZQ6E.getVar().push_vector(CQwhIlrYjKEexO.readDword());	
	CQ5b73SAZQ6E.getVar().push_vector(CQwhIlrYjKEexO.readDword());	
	local CQZ4lrT8ujh = CQwhIlrYjKEexO.readDword();			
	local CQzZLS2X7oDhd = CQwhIlrYjKEexO.readDword();		
	CQ5b73SAZQ6E.getVar().push_vector(CQZ4lrT8ujh);	
	CQ5b73SAZQ6E.getVar().push_vector(CQwhIlrYjKEexO.readDword());	
	CQ5b73SAZQ6E.getVar().push_vector(CQzZLS2X7oDhd*CQZ4lrT8ujh + 2000);	
	if(CQ5b73SAZQ6E.getVar().get_vector(6) == 1)
		CQzZLS2X7oDhd = 10;
	CQ5b73SAZQ6E.setTimeEvent(0, CQzZLS2X7oDhd, CQZ4lrT8ujh, true);
	
}


function ChangQingATSwordmanFun7Excalibur(CQOPQ1irmG)
{
	if(!CQOPQ1irmG.isMyControlObject()) return;
	if(sq_GetObjectTime(CQOPQ1irmG) > CQOPQ1irmG.getVar().get_vector(7))
		sq_SendDestroyPacketPassiveObject(CQOPQ1irmG);
}



