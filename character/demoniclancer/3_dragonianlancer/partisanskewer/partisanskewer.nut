
function checkExecutableSkill_PartisanSkewer(CQrNqkAotVo)
{
	if (!CQrNqkAotVo) return false;
	local CQCG3wen = CQrNqkAotVo.sq_IsUseSkill(SKILL_PARTISANSKEWER);
	
	if (CQCG3wen)
	{
		CQrNqkAotVo.sq_IntVectClear();
		CQrNqkAotVo.sq_IntVectPush(0);
		CQrNqkAotVo.sq_AddSetStatePacket(STATE_PARTISANSKEWER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PartisanSkewer(CQcEoP5RUW)
{
	if (!CQcEoP5RUW) return false;
	return true;
}

function onSetState_PartisanSkewer(CQAegNJ, CQ9cFgiy7, CQvfbqY, CQD1Fs7VN)
{
	if(!CQAegNJ) return;
	local CQR2vCKPzkW = CQAegNJ.sq_GetVectorData(CQvfbqY, 0);
	CQAegNJ.setSkillSubState(CQR2vCKPzkW);
	local CQiKBfmr = sq_GetSkillLevel(CQAegNJ, SKILL_PARTISANSKEWER);

	CQAegNJ.sq_StopMove();
	switch(CQR2vCKPzkW)
	{
	case 0:
		CQAegNJ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARTISANSKEWER][0]);
		CQAegNJ.sq_SetCurrentAttackInfo(ATK_9_PARTISANSKEWERMULTIHIT);
		CQAegNJ.sq_SetCurrentAttackBonusRate(CQAegNJ.sq_GetBonusRateWithPassive(SKILL_PARTISANSKEWER, STATE_PARTISANSKEWER, 0,1.0));
		break;
	case 1:
		CQAegNJ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARTISANSKEWER][1]);
		CQAegNJ.sq_SetCurrentAttackInfo(ATK_9_PARTISANSKEWERMULTIHIT);
		CQAegNJ.sq_SetCurrentAttackBonusRate(CQAegNJ.sq_GetBonusRateWithPassive(SKILL_PARTISANSKEWER, STATE_PARTISANSKEWER, 0,1.0));
		break;
	case 10:	
		CQAegNJ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARTISANSKEWER][2]);
		break;
	case 11:	
		CQAegNJ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARTISANSKEWER][3]);
		break;
	}
	CQAegNJ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_PartisanSkewer(CQ1ItnR7f2)
{
	if(!CQ1ItnR7f2) return;
	if(!CQ1ItnR7f2.isMyControlObject()) return;
	local CQUW9EV = CQ1ItnR7f2.getSkillSubState();
	switch(CQUW9EV)
	{
	case 1:
	case 11:
		CQ1ItnR7f2.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ1ItnR7f2.sq_IntVectClear();
		CQ1ItnR7f2.sq_IntVectPush(CQUW9EV + 1);
		CQ1ItnR7f2.sq_AddSetStatePacket(STATE_PARTISANSKEWER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_PartisanSkewer(CQHvPZIe3, CQjgz8qTbMc)
{
	if (!CQHvPZIe3) return false;
	local CQE3Zvh4 = CQHvPZIe3.getSkillSubState();
	local CQ4LziFaky = sq_GetSkillLevel(CQHvPZIe3, SKILL_PARTISANSKEWER);
	switch(CQjgz8qTbMc)
	{
	case 1:	
		
		break;
	case 401:
		if(CQHvPZIe3.isMyControlObject())	sq_flashScreen(CQHvPZIe3,120, 80, 80, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 402:
		if(CQE3Zvh4 == 1)	
		{
			if(CQHvPZIe3.isMyControlObject())	sq_SetMyShake(CQHvPZIe3, 3, 100);
		}
		break;
	case 405:
		if(CQHvPZIe3.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQHvPZIe3.getDirection())) break;
		CQHvPZIe3.sq_SetStaticMoveInfo(0, 1500, 1500, false);
		CQHvPZIe3.sq_SetMoveDirection(CQHvPZIe3.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 407:
		if(CQE3Zvh4 == 1)	
		{
			CQHvPZIe3.sq_StopMove();
		}
		else if(CQE3Zvh4 == 0)
		{
			if(CQHvPZIe3.isMyControlObject())	sq_flashScreen(CQHvPZIe3,0, 80, 20, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}
		break;
	case 410:
	case 415:
		CQHvPZIe3.resetHitObjectList();
		break;
	case 411:
		if(CQE3Zvh4 == 1)
		{
			CQHvPZIe3.sq_PlaySound("PARTISAN_SKEWER_EXP");
			if(CQHvPZIe3.isMyControlObject())	
			{
				sq_flashScreen(CQHvPZIe3,0, 80, 40, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
				sq_SetMyShake(CQHvPZIe3, 9, 300);
				
				CQHvPZIe3.sq_StartWrite();
				CQHvPZIe3.sq_WriteDword(SKILL_PARTISANSKEWER);
				CQHvPZIe3.sq_WriteDword(0);
				CQHvPZIe3.sq_WriteDword(CQHvPZIe3.sq_GetBonusRateWithPassive(SKILL_PARTISANSKEWER, STATE_PARTISANSKEWER, 1,1.0));
				CQHvPZIe3.sq_WriteDword(CQHvPZIe3.sq_GetIntData(SKILL_PARTISANSKEWER, 4));
				CQHvPZIe3.sq_SendCreatePassiveObjectPacket(24384, 0, 71, 0, 0);
			}
		}
		else if(CQE3Zvh4 == 0)
		{
			if(CQHvPZIe3.isMyControlObject())	sq_flashScreen(CQHvPZIe3,60, 20, 0, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		}
		break;
	case 414:
		if(CQHvPZIe3.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQHvPZIe3.getDirection())) break;
		CQHvPZIe3.sq_SetStaticMoveInfo(0, 100, 100, false);
		CQHvPZIe3.sq_SetMoveDirection(CQHvPZIe3.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	}
	return true;
}


function po_setCustomData_PartisanSkewer(CQQOZJt, CQLtw6zh8)
{
	local CQln4x4HQWd = CQLtw6zh8.readDword();
	if(CQln4x4HQWd == 0)
	{
		local CQIjEyGo = sq_GetCustomAttackInfo(CQQOZJt, 87);
		sq_SetCurrentAttackBonusRate(CQIjEyGo, CQLtw6zh8.readDword());
		sq_SetCurrentAttackInfo(CQQOZJt, CQIjEyGo);
		
		local CQ75jGybxl = CQQOZJt.getCustomAnimation(124);
		local CQrXH39 = CQLtw6zh8.readDword() / 100.0;
		CQ75jGybxl.setImageRateFromOriginal(CQrXH39, CQrXH39);
		CQ75jGybxl.setAutoLayerWorkAnimationAddSizeRate(CQrXH39);
		sq_SetAttackBoundingBoxSizeRate(CQ75jGybxl, CQrXH39, CQrXH39, CQrXH39);
		CQQOZJt.setCurrentAnimation(CQ75jGybxl);
	}
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARTISANSKEWER, po_setCustomData_PartisanSkewer);


function po_onEndCurrentAni_PartisanSkewer(CQCAnlZDR)
{
	if(CQCAnlZDR.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQCAnlZDR);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARTISANSKEWER, po_onEndCurrentAni_PartisanSkewer);
