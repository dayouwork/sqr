
function checkExecutableSkill_Ragnarok(CQDEU2qj9ESQ)
{
	if (!CQDEU2qj9ESQ) return false;
	local CQ1b9ibufWb = CQDEU2qj9ESQ.sq_IsUseSkill(SKILL_RAGNAROK);
	
	if (CQ1b9ibufWb)
	{
		CQDEU2qj9ESQ.sq_IntVectClear();
		CQDEU2qj9ESQ.sq_IntVectPush(0);
		CQDEU2qj9ESQ.sq_AddSetStatePacket(STATE_RAGNAROK, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Ragnarok(CQlxrGZBou)
{
	if (!CQlxrGZBou) return false;
	return true;
}

function onEndState_Ragnarok(CQtntPlBlg, CQCD7nyACZ)
{
	if(!CQtntPlBlg) return;
	if(CQCD7nyACZ != STATE_RAGNAROK && CQtntPlBlg.isMyControlObject())
	{
		local CQcoIExWTlWbDM = CQtntPlBlg.getVar("flashobj").getObject(0);
		if(CQcoIExWTlWbDM)
		{
			local CQAqlZZ9oa7 = sq_GetCNRDObjectToFlashScreen(CQcoIExWTlWbDM);
			if(CQAqlZZ9oa7)
				CQAqlZZ9oa7.fadeOut();
		}
	}
}

function onSetState_Ragnarok(CQdlK8EX9Ka6o, CQy8qvnIwj, CQNB3odzHpDG, CQbFqJX6Y1YJyB)
{
	if(!CQdlK8EX9Ka6o) return;
	local CQFp36sKIgX = CQdlK8EX9Ka6o.sq_GetVectorData(CQNB3odzHpDG, 0);
	CQdlK8EX9Ka6o.setSkillSubState(CQFp36sKIgX);

	CQdlK8EX9Ka6o.sq_StopMove();
	switch(CQFp36sKIgX)
	{
	case 0:
		CQdlK8EX9Ka6o.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FRENZYCAST);
		CQdlK8EX9Ka6o.getVar("extraRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQdlK8EX9Ka6o, "extraRate");
		local CQgwoxkQhuQyu = CQdlK8EX9Ka6o.getVar("aniSpeedRate").getFloat(0);
		changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQdlK8EX9Ka6o, "character/swordman/effect/animation/atragnarok/start/rstartfloor_11.ani", 2, true), CQgwoxkQhuQyu);
		changQingSetFloatSizeATSwordman(sq_CreateDrawOnlyObject(CQdlK8EX9Ka6o, "character/swordman/effect/animation/atragnarok/start/rstartmainc_10.ani", 1, true), CQgwoxkQhuQyu);
		sq_AddDrawOnlyAniFromParent(CQdlK8EX9Ka6o, "passiveobject/changqing_751675335_new/atswordman/animation/atragnarok/start/rstartmaina_00.ani", 0, 0, 0);
		break;
	case 1:
		CQdlK8EX9Ka6o.setCurrentAnimation(null);
		CQdlK8EX9Ka6o.setTimeEvent(0, 300, 1, false);
		if(CQdlK8EX9Ka6o.isMyControlObject())
		{
			local CQoxgy1kyN = CQdlK8EX9Ka6o.getVar("flashobj");
			local CQ2dFGSJXYuT = sq_flashScreen(CQdlK8EX9Ka6o,150, 10500, 300, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQoxgy1kyN.setObject(0,CQ2dFGSJXYuT);
			sq_SetMyShake(CQdlK8EX9Ka6o, 8,400);
			sq_flashScreen(CQdlK8EX9Ka6o,0,120,540,204,sq_RGB(255,0,0),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM);
		}
		break;
	case 2:
		CQdlK8EX9Ka6o.sq_PlaySound("RAGNAROK_TOOTH");
		CQdlK8EX9Ka6o.sq_SetCurrentAnimation(ATSWORDMAN_ANI_RATKC_BODY);
		BodyCalldaimus(CQdlK8EX9Ka6o, "RATKC_BODY");
		changQingSetAnimationATSwordman(CQdlK8EX9Ka6o, "extraRate");
		break;
	}
	
}

function onTimeEvent_Ragnarok(CQmMb3rpmtd9rS, CQJHBlTUSCO, CQkJtW217xTJY)
{
	if(!CQmMb3rpmtd9rS) return false;
	switch(CQJHBlTUSCO)
	{
	case 0:
		local CQasBSiFpr = sq_GetSkillLevel(CQmMb3rpmtd9rS, SKILL_RAGNAROK);
		local CQ5rt1YuNZny = CQmMb3rpmtd9rS.getVar("aniSpeedRate").getFloat(0);
		
		local CQwY9k7fxTBUlP = CQmMb3rpmtd9rS.getObjectManager();
		local CQZROwLBJar = CQwY9k7fxTBUlP.getFieldXPos(CQmMb3rpmtd9rS.getDirection() == ENUM_DIRECTION_LEFT ? 800:0, ENUM_DRAWLAYER_NORMAL);
		local CQz2zPpARK59z = CQwY9k7fxTBUlP.getFieldYPos(0, 0, ENUM_DRAWLAYER_NORMAL);
		local CQOKZBbYOj = CQwY9k7fxTBUlP.getFieldZPos(200, 0, ENUM_DRAWLAYER_NORMAL);
		if(CQmMb3rpmtd9rS.isMyControlObject())
		{
			CQmMb3rpmtd9rS.sq_StartWrite();
			CQmMb3rpmtd9rS.sq_WriteDword(SKILL_RAGNAROK);
			CQmMb3rpmtd9rS.sq_WriteDword(0);
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.sq_GetBonusRateWithPassive(SKILL_RAGNAROK, STATE_RAGNAROK, 0,1.0));	
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.sq_GetBonusRateWithPassive(SKILL_RAGNAROK, STATE_RAGNAROK, 2,1.0));	
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.sq_GetBonusRateWithPassive(SKILL_RAGNAROK, STATE_RAGNAROK, 3,1.0));	
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.sq_GetLevelData(SKILL_RAGNAROK, 1, CQasBSiFpr));						
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.sq_GetIntData(SKILL_RAGNAROK, 1));									
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.getXPos());
			CQmMb3rpmtd9rS.sq_WriteDword(CQmMb3rpmtd9rS.getYPos());
			CQmMb3rpmtd9rS.sq_WriteFloat(CQ5rt1YuNZny);	
			sq_SendCreatePassiveObjectPacketPos(CQmMb3rpmtd9rS, 24381, 0, CQZROwLBJar, CQz2zPpARK59z, 0);
		}
		break;
	case 1:
		
		break;
	}
	return false;
}

function onEndCurrentAni_Ragnarok(CQVIwg984ogKx1)
{
	if(!CQVIwg984ogKx1) return;
	if(!CQVIwg984ogKx1.isMyControlObject()) return;
	local CQYW5qOXn1S = CQVIwg984ogKx1.getSkillSubState();
	switch(CQYW5qOXn1S)
	{
	case 2:
		CQVIwg984ogKx1.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQVIwg984ogKx1.sq_IntVectClear();
		CQVIwg984ogKx1.sq_IntVectPush(CQYW5qOXn1S + 1);
		CQVIwg984ogKx1.sq_AddSetStatePacket(STATE_RAGNAROK, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Ragnarok(CQSbQsQrCgxAd, CQfh4Chlku)
{
	if (!CQSbQsQrCgxAd) return false;
	local CQu4EfN5iNqQ = sq_GetSkillLevel(CQSbQsQrCgxAd, SKILL_RAGNAROK);
	local CQMZjnPs8Y1x6F = CQSbQsQrCgxAd.getSkillSubState();
	switch(CQfh4Chlku)
	{
	case 400:
		if(!CQSbQsQrCgxAd.isMyControlObject()) break;
		sq_flashScreen(CQSbQsQrCgxAd,0, 60, 0, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		break;
	case 401:
		local CQnPHEwqQty = getObjectATSwordmanChangQing(CQSbQsQrCgxAd, 24381, "skill", SKILL_RAGNAROK, 13);
		if(CQnPHEwqQty)
			CQnPHEwqQty.resetHitObjectList();
		CQSbQsQrCgxAd.sq_PlaySound("SW_RAGNAROK_04");
		if(!CQSbQsQrCgxAd.isMyControlObject()) break;
		sq_flashScreen(CQSbQsQrCgxAd,0, 120, 540, 204, sq_RGB(255, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQSbQsQrCgxAd, 12, 400);
		break;
	case 5000:
		if(!CQSbQsQrCgxAd.isMyControlObject()) break;
		break;
	case 417:	
		break;
	case 428:	
		break;
	}
	return true;
}

function onProcCon_Ragnarok(CQGynZ54MC837)
{
	if(!CQGynZ54MC837) return;
	
}



function ChangQingATSwordmanFun1Ragnarok(CQhnM8HJcx, CQpjuvupsIkS)
{
	local CQ35MichgZGo4S = CQpjuvupsIkS.readDword()
	if(CQ35MichgZGo4S == 0)
	{
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar().push_vector(CQpjuvupsIkS.readDword());	
		CQhnM8HJcx.getVar("speed").setFloat(0, CQpjuvupsIkS.readFloat());
		
		if(CQhnM8HJcx.isMyControlObject())
			CQhnM8HJcx.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
}


function ChangQingATSwordmanFun2Ragnarok(CQq6yJ61tTv, CQKCd6JFZaCxZ, CQTSAxUbU3)
{
	switch(CQKCd6JFZaCxZ)
	{
	case 10:
		local CQsicyffSj43 = CQq6yJ61tTv.getVar().GetAnimationMap("10", "character/swordman/effect/animation/atragnarok/transformation/rtransformation_body.ani");
		CQq6yJ61tTv.setCurrentAnimation(CQsicyffSj43);
		break;
	case 11:
		CQq6yJ61tTv.sq_PlaySound("SW_RAGNAROK_02");
		sq_SetCurrentPos(CQq6yJ61tTv, CQq6yJ61tTv.getVar().get_vector(5), CQq6yJ61tTv.getVar().get_vector(6), 0);
		setCurrentAnimationFromCutomIndex(CQq6yJ61tTv, 288);
		local CQ6mCGCB6ooZHA = sq_GetCustomAttackInfo(CQq6yJ61tTv, 151);
		sq_SetCurrentAttackBonusRate(CQ6mCGCB6ooZHA, CQq6yJ61tTv.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQq6yJ61tTv, CQ6mCGCB6ooZHA);
		CQq6yJ61tTv.setTimeEvent(0, CQq6yJ61tTv.getCurrentAnimation().getDelaySum(false)/CQq6yJ61tTv.getVar().get_vector(3), 0, true);
		if(CQq6yJ61tTv.isMyControlObject())
			sq_SetMyShake(CQq6yJ61tTv, 1, 1080);
		break;
	case 12:
		CQq6yJ61tTv.sq_PlaySound("SW_RAGNAROK_03");
		CQq6yJ61tTv.stopTimeEvent(0);
		setCurrentAnimationFromCutomIndex(CQq6yJ61tTv, 289);
		local CQ6mCGCB6ooZHA = sq_GetCustomAttackInfo(CQq6yJ61tTv, 151);
		sq_SetCurrentAttackBonusRate(CQ6mCGCB6ooZHA, CQq6yJ61tTv.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQq6yJ61tTv, CQ6mCGCB6ooZHA);
		CQq6yJ61tTv.setTimeEvent(0, CQq6yJ61tTv.getCurrentAnimation().getDelaySum(false)/CQq6yJ61tTv.getVar().get_vector(4), 0, true);
		break;
	case 13:
		CQq6yJ61tTv.stopTimeEvent(0);
		setCurrentAnimationFromCutomIndex(CQq6yJ61tTv, 290);
		local CQ6mCGCB6ooZHA = sq_GetCustomAttackInfo(CQq6yJ61tTv, 153);
		sq_SetCurrentAttackBonusRate(CQ6mCGCB6ooZHA, CQq6yJ61tTv.getVar().get_vector(2));
		sq_SetCurrentAttackInfo(CQq6yJ61tTv, CQ6mCGCB6ooZHA);
		break;
	}
	local CQzBerg8wuzESw = CQq6yJ61tTv.getVar("speed").getFloat(0);
	changQingSetFloatSizeATSwordman(CQq6yJ61tTv, CQzBerg8wuzESw);
}


function ChangQingATSwordmanFun4Ragnarok(CQOF6SDOHBK, CQVps1WefY, CQYQkjl7ItNh)
{
	switch(CQVps1WefY)
	{
	case 0:
		CQOF6SDOHBK.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3Ragnarok(CQSzJw3Z3Ct6FS)
{
	local CQf9mPFabz7 = CQSzJw3Z3Ct6FS.getState();
	switch(CQf9mPFabz7)
	{
	case 10:
	case 11:
	case 12:
		if(CQSzJw3Z3Ct6FS.isMyControlObject())
			CQSzJw3Z3Ct6FS.addSetStatePacket(CQf9mPFabz7 + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQSzJw3Z3Ct6FS.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQSzJw3Z3Ct6FS);
		break;
	}
}


function ChangQingATSwordmanFun5Ragnarok(CQuN2BtTXIaFp, CQMGUg84kZ)
{
	local CQnE1qZHuTFr = CQuN2BtTXIaFp.getState();
	switch(CQnE1qZHuTFr)
	{
	case 13:
		if(!CQuN2BtTXIaFp.isMyControlObject()) break;
		local CQGwisEm7EYvyt = CQuN2BtTXIaFp.getParent();
		if(CQGwisEm7EYvyt && CQGwisEm7EYvyt.getState() == STATE_RAGNAROK && CQuN2BtTXIaFp.sq_GetParentSkillSubState() == 1)
		{
			local CQheRCnhq3X = sq_GetGlobalIntVector();
			sq_IntVectorClear(CQheRCnhq3X);
			sq_IntVectorPush(CQheRCnhq3X, 2);
			CQGwisEm7EYvyt.addSetStatePacket(STATE_RAGNAROK, CQheRCnhq3X, STATE_PRIORITY_AUTO, false, "");
		}
		break;
	case 12:
		if(!CQuN2BtTXIaFp.isMyControlObject()) break;
		switch(CQMGUg84kZ)
		{
		case 403:
			sq_flashScreen(CQuN2BtTXIaFp,0, 60, 0, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQuN2BtTXIaFp, 7, 180);	
			break;
		case 405:
			sq_flashScreen(CQuN2BtTXIaFp,0, 60, 0, 204, sq_RGB(139, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 406:
			sq_SetMyShake(CQuN2BtTXIaFp, 2, 480);	
			break;
		case 407:
			sq_flashScreen(CQuN2BtTXIaFp,0, 60, 0, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 409:
			sq_flashScreen(CQuN2BtTXIaFp,0, 60, 0, 204, sq_RGB(139, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			break;
		case 411:
			sq_flashScreen(CQuN2BtTXIaFp,0, 60, 0, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			break;
		case 6000:
			sq_flashScreen(CQuN2BtTXIaFp,0, 120, 120, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQuN2BtTXIaFp, 5, 180);
			break;
		}
		break;
	}
	return true;
}
