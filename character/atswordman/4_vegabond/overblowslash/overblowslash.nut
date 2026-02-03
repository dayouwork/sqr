
function checkExecutableSkill_OverBlowSlash(CQjuluJYTtLhn)
{
	if (!CQjuluJYTtLhn) return false;
	local CQDfi9DATr4s = CQjuluJYTtLhn.sq_IsUseSkill(SKILL_OVERBLOWSLASH);
	
	if (CQDfi9DATr4s)
	{
		CQjuluJYTtLhn.sq_IntVectClear();
		CQjuluJYTtLhn.sq_IntVectPush(CQjuluJYTtLhn.sq_GetInputDirection(0) == CQjuluJYTtLhn.getDirection() ? 0:1);
		CQjuluJYTtLhn.sq_AddSetStatePacket(STATE_OVERBLOWSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_OverBlowSlash(CQcPcHjWXn)
{
	if (!CQcPcHjWXn) return false;
	return true;
}

function onSetState_OverBlowSlash(CQAyC4GxkioC, CQdnxzy6DNRFJ9, CQyjXtxI8YA, CQN5eD5wQyzeK)
{
	if(!CQAyC4GxkioC) return;
	local CQbX62HkMV = CQAyC4GxkioC.sq_GetVectorData(CQyjXtxI8YA, 0);
	CQAyC4GxkioC.setSkillSubState(CQbX62HkMV);
	local CQFAsTuKxxmh = sq_GetSkillLevel(CQAyC4GxkioC, SKILL_OVERBLOWSLASH);

	CQAyC4GxkioC.sq_StopMove();
	switch(CQbX62HkMV)
	{
	case 0:
		CQAyC4GxkioC.getVar("extraRate").setFloat(0, 0.0);
		CQAyC4GxkioC.sq_PlaySound("OVERBLOW_SLASH_DASH");
		CQAyC4GxkioC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_OVERBLOWSLASHDASH);
		CQAyC4GxkioC.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_OVERBLOWSLASHDASH);
		
		CQAyC4GxkioC.sq_SetStaticMoveInfo(0, 500, 800, false);	
		CQAyC4GxkioC.sq_SetMoveDirection(CQAyC4GxkioC.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 1:
		CQAyC4GxkioC.getVar("extraRate").setFloat(0, 0.0);
		CQAyC4GxkioC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_OVERBLOWSLASHREADY);
		break;
	case 2:
		CQAyC4GxkioC.sq_SetCurrentAnimation(ATSWORDMAN_ANI_OVERBLOWSLASHSTART_BODY);
		CQAyC4GxkioC.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_OVERBLOWSLASHMAKEFLOWER);
		CQAyC4GxkioC.sq_SetCurrentAttackBonusRate(CQAyC4GxkioC.sq_GetBonusRateWithPassive(SKILL_OVERBLOWSLASH, STATE_OVERBLOWSLASH, 1,1.0));
		
		local CQgikedEJIM5F7 = sq_GetLevelData(CQAyC4GxkioC, SKILL_OVERBLOWSLASH, 0, CQFAsTuKxxmh);
		local CQomJACURXt = sq_GetCurrentAnimation(CQAyC4GxkioC).getDelaySum(0, 16);
		CQAyC4GxkioC.setTimeEvent(0, CQomJACURXt/CQgikedEJIM5F7, CQgikedEJIM5F7,true);
		break;
	}
	changQingSetAnimationATSwordman(CQAyC4GxkioC, "extraRate");
}

function onTimeEvent_OverBlowSlash(CQ2TkMs2Wl7FG, CQm7JhmG4a, CQJVmQRun3jI)
{
	if(!CQ2TkMs2Wl7FG) return false;
	CQ2TkMs2Wl7FG.resetHitObjectList();
	return false;
} 

function onEndCurrentAni_OverBlowSlash(CQkD1IVRAkFtAX)
{
	if(!CQkD1IVRAkFtAX) return;
	if(!CQkD1IVRAkFtAX.isMyControlObject()) return;
	local CQaoi8rNTpY = CQkD1IVRAkFtAX.getSkillSubState();
	switch(CQaoi8rNTpY)
	{
	case 2:
		CQkD1IVRAkFtAX.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQkD1IVRAkFtAX.sq_IntVectClear();
		CQkD1IVRAkFtAX.sq_IntVectPush(2);
		CQkD1IVRAkFtAX.sq_AddSetStatePacket(STATE_OVERBLOWSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_OverBlowSlash(CQ5qRvTuo1XTu, CQwlDi2Y9n)
{
	if (!CQ5qRvTuo1XTu) return false;
	local CQO8YJD9wi3N = sq_GetSkillLevel(CQ5qRvTuo1XTu, SKILL_OVERBLOWSLASH);
	local CQ8BS6WAHNi = CQ5qRvTuo1XTu.getSkillSubState();
	switch(CQwlDi2Y9n)
	{
	case 401:
		if(!CQ5qRvTuo1XTu.isMyControlObject()) break;
		sq_SetMyShake(CQ5qRvTuo1XTu, 2, 650);
		
		CQ5qRvTuo1XTu.sq_StartWrite();
		CQ5qRvTuo1XTu.sq_WriteDword(SKILL_OVERBLOWSLASH);
		CQ5qRvTuo1XTu.sq_WriteDword(CQ5qRvTuo1XTu.sq_GetBonusRateWithPassive(SKILL_OVERBLOWSLASH, STATE_OVERBLOWSLASH, 4,1.0));	
		CQ5qRvTuo1XTu.sq_WriteDword(CQ5qRvTuo1XTu.sq_GetBonusRateWithPassive(SKILL_OVERBLOWSLASH, STATE_OVERBLOWSLASH, 5,1.0));	
		CQ5qRvTuo1XTu.sq_WriteDword(CQ5qRvTuo1XTu.sq_GetLevelData(SKILL_OVERBLOWSLASH, 3, CQO8YJD9wi3N));						
		CQ5qRvTuo1XTu.sq_WriteDword(CQ5qRvTuo1XTu.sq_GetIntData(SKILL_OVERBLOWSLASH, 4));										
		CQ5qRvTuo1XTu.sq_WriteDword(CQ5qRvTuo1XTu.sq_GetIntData(SKILL_OVERBLOWSLASH, 9));										
		CQ5qRvTuo1XTu.sq_WriteFloat(CQ5qRvTuo1XTu.getVar("aniSpeedRate").getFloat(0));											
		CQ5qRvTuo1XTu.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		break;
	case 420:
		CQ5qRvTuo1XTu.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_OVERBLOWSLASHFINISH);
		CQ5qRvTuo1XTu.sq_SetCurrentAttackBonusRate(CQ5qRvTuo1XTu.sq_GetBonusRateWithPassive(SKILL_OVERBLOWSLASH, STATE_OVERBLOWSLASH, 2,1.0));
		break;
	case 422:
		if(!CQ5qRvTuo1XTu.isMyControlObject()) break;
		sq_SetMyShake(CQ5qRvTuo1XTu, 9, 300);
		sq_flashScreen(CQ5qRvTuo1XTu,200, 50, 0, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	return true;
}

function onProcCon_OverBlowSlash(CQWNYxzrcYdIm)
{
	if(!CQWNYxzrcYdIm) return;
	sq_SetKeyxEnable(CQWNYxzrcYdIm, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQWNYxzrcYdIm, E_JUMP_COMMAND) && sq_GetCurrentFrameIndex(CQWNYxzrcYdIm) < 20)
		CQWNYxzrcYdIm.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}



function ChangQingATSwordmanFun1OverBlowSlash(CQVGVyLzsA, CQYEWFpX2VlU)
{
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQVGVyLzsA, 172), CQYEWFpX2VlU.readDword());
	sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQVGVyLzsA, 173), CQYEWFpX2VlU.readDword());
	sq_SetCurrentAttackInfoFromCustomIndex(CQVGVyLzsA, 172);
	
	CQVGVyLzsA.getVar().push_vector(CQYEWFpX2VlU.readDword());	
	
	setCurrentAnimationFromCutomIndex(CQVGVyLzsA, 340);
	local CQSe73bstxJTvd = CQYEWFpX2VlU.readDword();
	changQingATSwordmanMyAnimationS(CQVGVyLzsA, CQSe73bstxJTvd*0.01);

	CQVGVyLzsA.getVar().push_vector(CQYEWFpX2VlU.readDword());	
	CQVGVyLzsA.getVar().push_vector(CQSe73bstxJTvd);						
	
	changQingSetFloatSizeATSwordman(CQVGVyLzsA, CQYEWFpX2VlU.readFloat());
}


function ChangQingATSwordmanFun6OverBlowSlash(CQfcIl9QZIn, CQyflrZ5jXBM, CQN1LSEKSlWJxZ, CQbJl1hp7a6)
{
	if(!CQfcIl9QZIn || CQbJl1hp7a6)	return false;
	if(!CQyflrZ5jXBM.isObjectType(17)) 	return false;
	if(CQfcIl9QZIn.getVar().get_vector(1) != 0 && !sq_IsFixture(CQyflrZ5jXBM))
	{
		local CQFsKjNjp3EPc = (CQfcIl9QZIn.getVar().get_vector(2)*0.01*170).tointeger();
		local CQgrqwP2Nk = CNSquirrelAppendage.sq_AppendAppendage(CQyflrZ5jXBM, CQfcIl9QZIn, SKILL_OVERBLOWSLASH, false, "character/atswordman/4_vegabond/overblowslash/ap_overblowslash.nut", true);
		sq_MoveToAppendageForce(CQyflrZ5jXBM, CQfcIl9QZIn, CQfcIl9QZIn, CQFsKjNjp3EPc, 0, CQyflrZ5jXBM.getZPos(), 100, true, CQgrqwP2Nk);
		CQgrqwP2Nk.getAppendageInfo().setValidTime(150);
	}
	return 0;
}


function ChangQingATSwordmanFun4OverBlowSlash(CQoY3PeoxpDq, CQ2RpBknJ1czTI, CQm2hg1RfbZ)
{
	switch(CQ2RpBknJ1czTI)
	{
	case 0:
		CQoY3PeoxpDq.resetHitObjectList();
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3OverBlowSlash(CQJKFmuDriq27)
{
	if(CQJKFmuDriq27.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQJKFmuDriq27);
}


function ChangQingATSwordmanFun5OverBlowSlash(CQkIbscy3N, CQaWFC6YbYuA)
{
	switch(CQaWFC6YbYuA)
	{
	case 415:
		CQkIbscy3N.setTimeEvent(0, CQkIbscy3N.getCurrentAnimation().getDelaySum(15, 16)/CQkIbscy3N.getVar().get_vector(0), CQkIbscy3N.getVar().get_vector(0));
		if(!CQkIbscy3N.isMyControlObject()) break;
		sq_SetMyShake(CQkIbscy3N, 1, 1000);
		break;
	case 416:
		CQkIbscy3N.sq_PlaySound("OVERBLOW_SLASH_03");
		break;
	case 417:
		sq_SetCurrentAttackInfoFromCustomIndex(CQkIbscy3N, 173);
		if(!CQkIbscy3N.isMyControlObject()) break;
		sq_flashScreen(CQkIbscy3N,300, 0, 0, 153, sq_RGB(255, 255, 255), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQkIbscy3N, 8, 800);
		break;
	}
	return true;
}
