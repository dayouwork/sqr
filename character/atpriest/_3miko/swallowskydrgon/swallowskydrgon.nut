
function appendage_onStart_SwallowSkyDrgon(CQ7m3ad6ydW)
{
	
}

function checkExecutableSkill_SwallowSkyDrgon(CQjNV9358Q2)
{
	if (!CQjNV9358Q2) return false;
	local CQDy5INq8 = CQjNV9358Q2.sq_IsUseSkill(SKILL_SWALLOWSKYDRGON);
	
	if (CQDy5INq8)
	{
		CQjNV9358Q2.sq_IntVectClear();
		CQjNV9358Q2.sq_IntVectPush(0);
		CQjNV9358Q2.sq_AddSetStatePacket(STATE_SWALLOWSKYDRGON, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SwallowSkyDrgon(CQcVGbjkS8g9)
{
	if (!CQcVGbjkS8g9) return false;
	return true;
}

function onSetState_SwallowSkyDrgon(CQADnp127, CQdpNKSppZc, CQyEy7rU, CQNwNcTRxQ)
{
	if(!CQADnp127) return;
	CQADnp127.sq_StopMove();
	CQADnp127.sq_SetCurrentAnimation(ANI_6_ATSWALLOWSKYDRAGON_BODY);
}

function onEndCurrentAni_SwallowSkyDrgon(CQbxyuJFJK2o)
{
	if(!CQbxyuJFJK2o) return;
	if(!CQbxyuJFJK2o.isMyControlObject()) return;
	CQbxyuJFJK2o.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function getScrollBasisPos_SwallowSkyDrgon(CQFddHiuR)
{
	if (!CQFddHiuR) return false;
	if (!CQFddHiuR.isMyControlObject()) return false;
	local CQ2MP4YvOm9 = CQFddHiuR.sq_GetCurrentAni();
	local CQmHxz7B4G = sq_GetCurrentTime(CQ2MP4YvOm9);
	local CQJaXtKAngk3 = CQ2MP4YvOm9.getDelaySum(false);
	local CQkeeDoWC = CQFddHiuR.getXPos();
	local CQac62g8TDb = sq_GetDistancePos(CQkeeDoWC, CQFddHiuR.getDirection(), 300);
	local CQ5fwkBX = CQFddHiuR.getYPos();
	
	local CQw15eOI8t = sq_GetCurrentFrameIndex(CQFddHiuR);	
	if(CQw15eOI8t < 6) return false;
	
	if(CQw15eOI8t >= 6 && CQw15eOI8t < 10)
	{
		CQJaXtKAngk3 = CQ2MP4YvOm9.getDelaySum(0, 9) - CQ2MP4YvOm9.getDelaySum(0, 5);
		CQmHxz7B4G = sq_GetCurrentTime(CQ2MP4YvOm9) - CQ2MP4YvOm9.getDelaySum(0, 5);
		local CQZJaAQlQC5c = sq_GetUniformVelocity(CQkeeDoWC, CQac62g8TDb, CQmHxz7B4G, CQJaXtKAngk3 > 300 ? 300:CQJaXtKAngk3);
		CQFddHiuR.sq_SetCameraScrollPosition(CQZJaAQlQC5c, CQ5fwkBX, 0);
	}
	else if(CQw15eOI8t >= 10 && CQw15eOI8t < 57)
		CQFddHiuR.sq_SetCameraScrollPosition(CQac62g8TDb, CQ5fwkBX, 0);
	else if(CQw15eOI8t >= 57)
	{
		CQJaXtKAngk3 = CQ2MP4YvOm9.getDelaySum(false) - CQ2MP4YvOm9.getDelaySum(0, 56);
		local CQZJaAQlQC5c = sq_GetUniformVelocity(CQac62g8TDb, CQkeeDoWC, CQmHxz7B4G - CQ2MP4YvOm9.getDelaySum(0, 57), CQJaXtKAngk3);
		CQFddHiuR.sq_SetCameraScrollPosition(CQZJaAQlQC5c, CQ5fwkBX, 0);
	}
	return true;
}

function onKeyFrameFlag_SwallowSkyDrgon(CQOWHhNsceR, CQ8vUQtQ)
{
	if (!CQOWHhNsceR) return false;
	local CQWg1IzjgT = sq_GetSkillLevel(CQOWHhNsceR, SKILL_SWALLOWSKYDRGON);
	switch(CQ8vUQtQ)
	{
	case 402:
		CQOWHhNsceR.sq_PlaySound("PW_SWALLOWSKY_DRAGON_01_1");
		return true;
	case 431:
		CQOWHhNsceR.sq_PlaySound("PW_SWALLOWSKY_DRAGON_02_1");
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 60, 0, 76, sq_RGB(0, 191, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	case 403:	
		if(CQOWHhNsceR.isMyControlObject())
		{
			CQOWHhNsceR.sq_StartWrite();
			CQOWHhNsceR.sq_WriteDword(SKILL_SWALLOWSKYDRGON);
			CQOWHhNsceR.sq_WriteDword(0);
			CQOWHhNsceR.sq_WriteDword(CQOWHhNsceR.sq_GetBonusRateWithPassive(SKILL_SWALLOWSKYDRGON, STATE_SWALLOWSKYDRGON, 0,1.0));
			CQOWHhNsceR.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	case 407:	
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,520, 40, 0, 191, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 411:
		if(CQOWHhNsceR.isMyControlObject())	sq_SetMyShake(CQOWHhNsceR, 1, 950);
		return true;
	case 419:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 60, 0, 76, sq_RGB(0, 191, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 422:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 60, 0, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 425:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 60, 0, 76, sq_RGB(0, 191, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 428:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 60, 0, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 434:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 40, 0, 89, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	case 435:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,0, 0, 300, 89, sq_RGB(0, 191, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	case 439:
		if(CQOWHhNsceR.isMyControlObject())	sq_flashScreen(CQOWHhNsceR,100, 500, 100, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	case 447:	
		if(CQOWHhNsceR.isMyControlObject())
		{
			CQOWHhNsceR.sq_StartWrite();
			CQOWHhNsceR.sq_WriteDword(SKILL_SWALLOWSKYDRGON);
			CQOWHhNsceR.sq_WriteDword(1);
			CQOWHhNsceR.sq_WriteDword(CQOWHhNsceR.sq_GetBonusRateWithPassive(SKILL_SWALLOWSKYDRGON, STATE_SWALLOWSKYDRGON, 1,1.0));
			CQOWHhNsceR.sq_SendCreatePassiveObjectPacket(24382, 0, 200, 0, 70);
		}
		return true;
	}
	return true;
}


function po_onTimeEvent_SwallowSkyDrgon(CQV3iV4JtQLG, CQYL1RGpZ, CQSZuUunUjM)
{
    switch(CQYL1RGpZ)
    {
    case 0:
		CQV3iV4JtQLG.resetHitObjectList();
		if(CQV3iV4JtQLG.isMyControlObject())
           sq_SetMyShake(CQV3iV4JtQLG, 8, 100);
        break;
    case 1:
        if(CQV3iV4JtQLG.isMyControlObject())
            CQV3iV4JtQLG.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SWALLOWSKYDRGON, po_onTimeEvent_SwallowSkyDrgon);


function po_onEndCurrentAni_SwallowSkyDrgon(CQfPfac1)
{
    local CQuySZXF7G = CQfPfac1.getState();
    switch(CQuySZXF7G)
    {
    case 12:
        if(CQfPfac1.isMyControlObject())
            CQfPfac1.addSetStatePacket(CQuySZXF7G + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    default:
        if(CQfPfac1.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQfPfac1);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SWALLOWSKYDRGON, po_onEndCurrentAni_SwallowSkyDrgon);


function po_onKeyFrameFlag_SwallowSkyDrgon(CQMnY9ayoRs6, CQnjVbUfB)
{
	local CQG5rofBwDF = CQMnY9ayoRs6.getVar("objType").get_vector(0);
	local CQ3X7KCPHd = CQMnY9ayoRs6.getState();
	switch(CQnjVbUfB)
	{
	case 403:
		if(CQG5rofBwDF == 0)
			CQMnY9ayoRs6.setTimeEvent(0, 150, 10, false);
		else
		{
			if(!CQMnY9ayoRs6.isMyControlObject()) return true;
			sq_flashScreen(CQMnY9ayoRs6,0, 100, 20, 89, sq_RGB(0, 191, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQMnY9ayoRs6, 20, 330);
		}
		return true;
	case 400:
		if(!CQMnY9ayoRs6.isMyControlObject()) return true;
		sq_flashScreen(CQMnY9ayoRs6,0, 120, 0, 114, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	case 405:
		if(!CQMnY9ayoRs6.isMyControlObject()) return true;
		sq_flashScreen(CQMnY9ayoRs6,20, 0, 180, 178, sq_RGB(0, 191, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_SWALLOWSKYDRGON,po_onKeyFrameFlag_SwallowSkyDrgon);



