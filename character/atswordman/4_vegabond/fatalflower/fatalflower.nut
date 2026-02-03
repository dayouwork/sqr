
function checkExecutableSkill_FatalFlower(CQmlF3NUlDX2)
{
	if (!CQmlF3NUlDX2) return false;
	local CQM4Co7GlX6 = CQmlF3NUlDX2.sq_IsUseSkill(SKILL_FATALFLOWER);
	
	if (CQM4Co7GlX6)
	{
		CQmlF3NUlDX2.sq_AddSetStatePacket(STATE_FATALFLOWER, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_FatalFlower(CQtmazviCo7Lyq)
{
	if (!CQtmazviCo7Lyq) return false;
	return true;
}

function onSetState_FatalFlower(CQBTkW8gTMa, CQv7JDLNFRhun, CQzEtkSNYeOxXz, CQKjKMIYvQZSj)
{
	if(!CQBTkW8gTMa) return;
	local CQUoUsNd1cX = sq_GetSkillLevel(CQBTkW8gTMa, SKILL_FATALFLOWER);
	CQBTkW8gTMa.getVar("extraRate").setFloat(0, 0.0);
	
	CQBTkW8gTMa.sq_StopMove();
	CQBTkW8gTMa.sq_PlaySound("R_SW_FATAL_FLOWER_01");
	CQBTkW8gTMa.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FATALFLOWER_BODY);
	CQBTkW8gTMa.sq_SetCurrentAttackInfo(0);
	CQBTkW8gTMa.sq_SetCurrentAttackBonusRate(CQBTkW8gTMa.sq_GetBonusRateWithPassive(SKILL_FATALFLOWER, STATE_FATALFLOWER, 0,1.0));
	changQingSetAnimationATSwordman(CQBTkW8gTMa, "extraRate");
	
	if(CQBTkW8gTMa.isMyControlObject())
	{
		local CQHq1XPCYWQ2m = CQBTkW8gTMa.getVar("flashobj");
		local CQjlidwWIC = sq_flashScreen(CQBTkW8gTMa,500, 12500, 500, 200, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQHq1XPCYWQ2m.setObject(0,CQjlidwWIC);
	}
		
}

function onEndState_FatalFlower(CQE8RnjxhzuP, CQ4NSpM6ysdiRI)
{
	if(!CQE8RnjxhzuP) return;
	for(local CQqGYLyI5LO = 1; CQqGYLyI5LO < 11; CQqGYLyI5LO++)
		CQE8RnjxhzuP.setShowEquipmentLayer(CQqGYLyI5LO, true);
	if(CQE8RnjxhzuP.isMyControlObject())
	{
		local CQKEV8xwUTTw = CQE8RnjxhzuP.getVar("flashobj").getObject(0);
		if(CQKEV8xwUTTw)
		{
			local CQTaYY55SEHY8m = sq_GetCNRDObjectToFlashScreen(CQKEV8xwUTTw);
			if(CQTaYY55SEHY8m)
				CQTaYY55SEHY8m.fadeOut();
		}
	}
	
	local CQseViJKl2n = sq_GetSkillLevel(CQE8RnjxhzuP, SKILL_FATALFLOWER);
	if(CQseViJKl2n < 2) return;
	local CQ6crHiEphB49 = CNSquirrelAppendage.sq_AppendAppendage(CQE8RnjxhzuP, CQE8RnjxhzuP, SKILL_FATALFLOWER, false, "character/atswordman/4_vegabond/fatalflower/ap_fatalflower.nut", false);
	if (CQ6crHiEphB49 != null)
	{
		CQ6crHiEphB49.sq_SetValidTime(30000);
		CQ6crHiEphB49.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQE8RnjxhzuP), SKILL_FATALFLOWER, CQseViJKl2n);
		CQ6crHiEphB49.setEnableIsBuff(true);
		CNSquirrelAppendage.sq_Append(CQ6crHiEphB49, CQE8RnjxhzuP, CQE8RnjxhzuP, true);
		local CQef75YkNo = 15;
		local CQX1IxC2eM5D = CQ6crHiEphB49.sq_getChangeStatus("Fatalflower");
		if(!CQX1IxC2eM5D)
			CQX1IxC2eM5D = CQ6crHiEphB49.sq_AddChangeStatus("Fatalflower",CQE8RnjxhzuP, CQE8RnjxhzuP, 0, 15, false, CQef75YkNo);
		else
		{
			CQX1IxC2eM5D.clearParameter();
			CQX1IxC2eM5D.addParameter(15, false, CQef75YkNo.tofloat());
		}
	}
	
}

function getScrollBasisPos_FatalFlower(CQxJltsGJREp5j)
{
	if (!CQxJltsGJREp5j) return false;
	local CQPsKFmURyg = CQxJltsGJREp5j.getSkillSubState();
	local CQ9rq3RROBSY7 = sq_GetDistancePos(CQxJltsGJREp5j.getXPos(), CQxJltsGJREp5j.getDirection(), 350);
		
	if (CQxJltsGJREp5j.isMyControlObject())
	{
		local CQtYKTVN4c = sq_GetCurrentFrameIndex(CQxJltsGJREp5j);
		local CQBRqrIuyWL4 = CQxJltsGJREp5j.sq_GetStateTimer();
		if(CQtYKTVN4c < 2)
			CQ9rq3RROBSY7 = sq_GetUniformVelocity(CQxJltsGJREp5j.getXPos(), CQ9rq3RROBSY7, CQBRqrIuyWL4, sq_GetCurrentAnimation(CQxJltsGJREp5j).getDelaySum(0, 1));
		CQxJltsGJREp5j.sq_SetCameraScrollPosition(CQ9rq3RROBSY7, CQxJltsGJREp5j.getYPos(), 0);
		return true;
	}
	return false;
}

function onEndCurrentAni_FatalFlower(CQv23SlYXCqC3g)
{
	if(!CQv23SlYXCqC3g) return;
	if(!CQv23SlYXCqC3g.isMyControlObject()) return;
	CQv23SlYXCqC3g.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_FatalFlower(CQiLoM39kz1DB, CQ1OgjFADs)
{
	if (!CQiLoM39kz1DB) return false;
	local CQUtFQtr8L8e = sq_GetSkillLevel(CQiLoM39kz1DB, SKILL_FATALFLOWER);
	local CQHbbOz8QTIWZw = CQiLoM39kz1DB.getSkillSubState();
	switch(CQ1OgjFADs)
	{
	case 400:
		break;
	case 404:	
		CQiLoM39kz1DB.sq_PlaySound("FATAL_FLOWER_START");
		if(!CQiLoM39kz1DB.isMyControlObject()) break;
		sq_SetMyShake(CQiLoM39kz1DB, 3, 120);
		CQiLoM39kz1DB.sq_StartWrite();
		CQiLoM39kz1DB.sq_WriteDword(SKILL_FATALFLOWER);
		CQiLoM39kz1DB.sq_WriteDword(0);
		CQiLoM39kz1DB.sq_WriteDword(CQiLoM39kz1DB.sq_GetBonusRateWithPassive(SKILL_FATALFLOWER, STATE_FATALFLOWER, 1,1.0 + (CQUtFQtr8L8e > 8 ? 0.1:0.0)));
		CQiLoM39kz1DB.sq_WriteDword(CQiLoM39kz1DB.sq_GetBonusRateWithPassive(SKILL_FATALFLOWER, STATE_FATALFLOWER, 4,1.0 + (CQUtFQtr8L8e > 8 ? 0.1:0.0)));
		CQiLoM39kz1DB.sq_WriteDword(CQiLoM39kz1DB.sq_GetLevelData(SKILL_FATALFLOWER, 3, CQUtFQtr8L8e) + (CQUtFQtr8L8e > 5 ? 3:0));						
		CQiLoM39kz1DB.sq_WriteFloat(CQiLoM39kz1DB.getVar("aniSpeedRate").getFloat(0));
		CQiLoM39kz1DB.sq_SendCreatePassiveObjectPacket(24381, 0, 0, -1, 0);
		break;
	case 421:
		if(!CQiLoM39kz1DB.isMyControlObject()) break;	
		sq_SetMyShake(CQiLoM39kz1DB, 5, 300);	
		break;
	case 430:	
		for(local CQjhNB4XMEk = 1; CQjhNB4XMEk < 11; CQjhNB4XMEk++)
			CQiLoM39kz1DB.setShowEquipmentLayer(CQjhNB4XMEk, false);
		if(!CQiLoM39kz1DB.isMyControlObject()) break;
		break;
	case 441:	
		for(local CQjhNB4XMEk = 1; CQjhNB4XMEk < 11; CQjhNB4XMEk++)
			CQiLoM39kz1DB.setShowEquipmentLayer(CQjhNB4XMEk, true);
		if(!CQiLoM39kz1DB.isMyControlObject()) break;
		break;
	case 443:
		if(!CQiLoM39kz1DB.isMyControlObject()) break;
		sq_SetMyShake(CQiLoM39kz1DB, 4, 180);
		break;
	case 446:
		CQiLoM39kz1DB.sq_PlaySound("SW_SNAKEDANCE_03");	
		if(!CQiLoM39kz1DB.isMyControlObject()) break;
		sq_SetMyShake(CQiLoM39kz1DB, 5, 300);
		break;
	case 450:	
		if(!CQiLoM39kz1DB.isMyControlObject()) break;
		break;
	}
	return true;
}


function ChangQingATSwordmanFun4FatalFlower(CQ4ZBmblKh, CQQXts95goCB, CQLA9XZKtMeHaq)
{
	CQ4ZBmblKh.resetHitObjectList();
	return false;	
}


function ChangQingATSwordmanFun3FatalFlower(CQluPdaq5v4)
{
	if(CQluPdaq5v4.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQluPdaq5v4);
}


function ChangQingATSwordmanFun5FatalFlower(CQIUzbUjnyoWs, CQ7kZpf2AB)
{
	switch(CQ7kZpf2AB)
	{
	case 404:
		local CQr6wLAoTcAk = CQIUzbUjnyoWs.getVar().get_vector(0);
		CQIUzbUjnyoWs.setTimeEvent(0, CQIUzbUjnyoWs.getCurrentAnimation().getDelaySum(4, 48)/CQr6wLAoTcAk, CQr6wLAoTcAk, true);
		break;
	case 411:
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_flashScreen(CQIUzbUjnyoWs,60, 60, 240, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 418:	
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_flashScreen(CQIUzbUjnyoWs,0, 0, 180, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_FATALFLOWER);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(1);
		sq_SendCreatePassiveObjectPacket(CQIUzbUjnyoWs, 24381, 0, 0, 0, 0, CQIUzbUjnyoWs.getDirection());
		break;
	case 422:	
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_FATALFLOWER);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(2);
		sq_SendCreatePassiveObjectPacket(CQIUzbUjnyoWs, 24381, 0, 0, 0, 0, CQIUzbUjnyoWs.getDirection());
		break;
	case 424:	
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_flashScreen(CQIUzbUjnyoWs,0, 0, 120, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_FATALFLOWER);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(3);
		sq_SendCreatePassiveObjectPacket(CQIUzbUjnyoWs, 24381, 0, 0, 0, 0, CQIUzbUjnyoWs.getDirection());
		break;
	case 430:	
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_FATALFLOWER);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(4);
		sq_SendCreatePassiveObjectPacket(CQIUzbUjnyoWs, 24381, 0, 0, 0, 0, CQIUzbUjnyoWs.getDirection());
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_FATALFLOWER);
		sq_BinaryWriteDword(1);
		sq_BinaryWriteDword(5);
		sq_SendCreatePassiveObjectPacket(CQIUzbUjnyoWs, 24381, 0, 0, 0, 0, CQIUzbUjnyoWs.getDirection());
		break;
	case 431:
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_flashScreen(CQIUzbUjnyoWs,0, 0, 120, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 439:
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_flashScreen(CQIUzbUjnyoWs,0, 60, 180, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 451:
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_flashScreen(CQIUzbUjnyoWs,60, 60, 300, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 452:	
		CQIUzbUjnyoWs.sq_PlaySound("FATAL_FLOWER_EXP");
		sq_SetCurrentAttackInfoFromCustomIndex(CQIUzbUjnyoWs, 176);
		if(!CQIUzbUjnyoWs.isMyControlObject()) break;
		sq_SetMyShake(CQIUzbUjnyoWs, 7, 600);	
		break;
	}
	return true;
}

