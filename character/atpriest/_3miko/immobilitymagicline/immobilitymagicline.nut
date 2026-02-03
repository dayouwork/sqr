
function checkExecutableSkill_ImmobilityMagicLine(CQCmLoBWVM)
{
	if (!CQCmLoBWVM) return false;
	local CQQggY6CB = CQCmLoBWVM.sq_IsUseSkill(SKILL_IMMOBILITYMAGICLINE);
	
	if (CQQggY6CB)
	{
		CQCmLoBWVM.sq_IntVectClear();
		CQCmLoBWVM.sq_IntVectPush(0);
		CQCmLoBWVM.sq_AddSetStatePacket(STATE_IMMOBILITYMAGICLINE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ImmobilityMagicLine(CQ2uA3YOUJO8)
{
	if (!CQ2uA3YOUJO8) return false;
	return true;
}

function getScrollBasisPos_ImmobilityMagicLine(CQmUcl7eV)
{
	if (!CQmUcl7eV) return false;
	if (!CQmUcl7eV.isMyControlObject()) return false;
	if(CQmUcl7eV.sq_GetIntData(SKILL_IMMOBILITYMAGICLINE, 17) != 0) return false;
		
	local CQJkCrs7lUJ = CQmUcl7eV.getSkillSubState();
	local CQk6rSqL = CQmUcl7eV.sq_GetCurrentAni();
	local CQaC71ga9R = sq_GetCurrentTime(CQk6rSqL);
	local CQ5DsjBTwbrU = CQk6rSqL.getDelaySum(false);
	local CQwo6wO31 = CQmUcl7eV.getXPos();
	local CQZqsOQHY9E = sq_GetDistancePos(CQwo6wO31, CQmUcl7eV.getDirection(), 350);
	local CQzlTB3m = CQmUcl7eV.getYPos();
	if(CQJkCrs7lUJ == 0)
	{
		local CQO8KgFhhP = sq_GetUniformVelocity(CQwo6wO31, CQZqsOQHY9E, CQaC71ga9R, CQ5DsjBTwbrU > 300 ? 300:CQ5DsjBTwbrU);
		CQmUcl7eV.sq_SetCameraScrollPosition(CQO8KgFhhP, CQzlTB3m, 0);
	}
	else if(CQJkCrs7lUJ == 1)
		CQmUcl7eV.sq_SetCameraScrollPosition(CQZqsOQHY9E, CQzlTB3m, 0);
	else if(CQJkCrs7lUJ == 2)
	{
		CQ5DsjBTwbrU = CQk6rSqL.getDelaySum(false) - CQk6rSqL.getDelaySum(0, 2);
		local CQO8KgFhhP = sq_GetUniformVelocity(CQZqsOQHY9E, CQwo6wO31, CQaC71ga9R - CQk6rSqL.getDelaySum(0, 2), CQ5DsjBTwbrU);
		CQmUcl7eV.sq_SetCameraScrollPosition(CQO8KgFhhP, CQzlTB3m, 0);
	}
	return true;
}

function onSetState_ImmobilityMagicLine(CQWF2sziX, CQSpoC4bmLq, CQfQgdHdD5, CQuzonnSlqyz)
{
	if(!CQWF2sziX) return;
	local CQM9Rpdtp = CQWF2sziX.sq_GetVectorData(CQfQgdHdD5, 0);
	CQWF2sziX.setSkillSubState(CQM9Rpdtp);
	local CQndDLX9NhI = sq_GetSkillLevel(CQWF2sziX, SKILL_IMMOBILITYMAGICLINE);

	switch(CQM9Rpdtp)
	{
	case 0:
		CQWF2sziX.sq_StopMove();
		CQWF2sziX.sq_PlaySound("R_PW_IMMOBILITY_MAGIC_LINE");
		CQWF2sziX.getVar("extraRate").setFloat(0, sq_GetIntData(CQWF2sziX, SKILL_IMMOBILITYMAGICLINE, 1)*0.01 - 1.5);
		CQWF2sziX.sq_SetCurrentAnimation(ANI_6_ATIMMOBILITYMAGICLINE_CASTING_MOTION_BODY);
		if(!CQWF2sziX.isMyControlObject()) break;
		
		local CQGMv8aC = CQWF2sziX.getVar("flashobj");
		local CQhHBYUOJF = sq_flashScreen(CQWF2sziX,80,10000,240,150, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		CQGMv8aC.setObject(0,CQhHBYUOJF);
		
		local CQpaWifzRRbi = CQWF2sziX.getVar("RosaryPassive").get_obj_vector(0);
		CQpaWifzRRbi = sq_GetCNRDObjectToCollisionObject(CQpaWifzRRbi);
		if(CQpaWifzRRbi)
			CQpaWifzRRbi.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		CQWF2sziX.sq_SetCurrentAnimation(ANI_6_ATIMMOBILITYMAGICLINE_ATT_MOTION_BODY);
		break;
	case 2:
		CQWF2sziX.sq_SetCurrentAnimation(ANI_6_ATIMMOBILITYMAGICLINE_FINISH_MOTION_BODY);
		break;
	}
	characterSetStaticSpeed(CQWF2sziX, "extraRate");
}

function onEndState_ImmobilityMagicLine(CQ3r8JA6O, CQmYO5eL4S)
{
	if(!CQ3r8JA6O) return;
	if(CQmYO5eL4S != STATE_IMMOBILITYMAGICLINE && CQ3r8JA6O.isMyControlObject())
	{
		local CQJR8xkwn94f = CQ3r8JA6O.getVar("RosaryPassive").get_obj_vector(0);
		CQJR8xkwn94f = sq_GetCNRDObjectToCollisionObject(CQJR8xkwn94f);
		if(CQJR8xkwn94f)
			CQJR8xkwn94f.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		
		local CQk2Oy2kC = CQ3r8JA6O.getVar("flashobj").getObject(0);
		if(CQk2Oy2kC)
		{
			local CQaKlFD3TPR = sq_GetCNRDObjectToFlashScreen(CQk2Oy2kC);
			if(CQaKlFD3TPR)
				CQaKlFD3TPR.fadeOut();
		}
	}
}

function onKeyFrameFlag_ImmobilityMagicLine(CQ5IL3WE, CQwWQT7U8w)
{
	if (!CQ5IL3WE) return false;
	local CQZv4rKgQLKQ = sq_GetSkillLevel(CQ5IL3WE, SKILL_IMMOBILITYMAGICLINE);
	switch(CQwWQT7U8w)
	{
	case 401: 	
		if(CQ5IL3WE.isMyControlObject())
		{
			local CQzgESoGM = CQ5IL3WE.sq_GetBonusRateWithPassive(SKILL_IMMOBILITYMAGICLINE, STATE_EXORCISMUS, 0,1.0);
			local CQO3hMvucqM = CQ5IL3WE.sq_GetBonusRateWithPassive(SKILL_IMMOBILITYMAGICLINE, STATE_EXORCISMUS, 1,1.0);
			local CQ8Lpj8R = CQ5IL3WE.sq_GetIntData(SKILL_IMMOBILITYMAGICLINE, 0)*8;	
			local CQWOhwLNgh = CQ5IL3WE.sq_GetIntData(SKILL_IMMOBILITYMAGICLINE, 6);	
		
			CQ5IL3WE.sq_StartWrite();
			CQ5IL3WE.sq_WriteDword(SKILL_IMMOBILITYMAGICLINE);
			CQ5IL3WE.sq_WriteDword(CQzgESoGM);
			CQ5IL3WE.sq_WriteDword(CQO3hMvucqM);
			CQ5IL3WE.sq_WriteDword(CQ8Lpj8R);
			CQ5IL3WE.sq_WriteDword(CQWOhwLNgh);
			CQ5IL3WE.sq_WriteDword(CQ5IL3WE.sq_GetIntData(SKILL_IMMOBILITYMAGICLINE, 17));	
			CQ5IL3WE.sq_WriteFloat(CQ5IL3WE.getVar("aniSpeedRate").getFloat(0));
			CQ5IL3WE.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	case 402:	
		if(CQ5IL3WE.isMyControlObject())
			sq_flashScreen(CQ5IL3WE, 0, 80, 10, 255, sq_RGB(255,255,255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		return true;
	}
	return true;
}

function onProcCon_ImmobilityMagicLine(CQStGOqStUsC)
{
	if(!CQStGOqStUsC) return;
	local CQfbnBhY5Fj = CQStGOqStUsC.getSkillSubState();
	sq_SetKeyxEnable(CQStGOqStUsC, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQStGOqStUsC, E_JUMP_COMMAND) && CQfbnBhY5Fj == 1)
	{
		CQStGOqStUsC.sq_IntVectClear();
		CQStGOqStUsC.sq_IntVectPush(2);
		CQStGOqStUsC.sq_AddSetStatePacket(STATE_IMMOBILITYMAGICLINE, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
}



function po_setCustomData_ImmobilityMagicLine(CQuUNRN9, CQMkymPCSy)
{
    CQuUNRN9.getVar().push_vector(CQMkymPCSy.readDword());	
    CQuUNRN9.getVar().push_vector(CQMkymPCSy.readDword());	
    CQuUNRN9.getVar().push_vector(CQMkymPCSy.readDword());	
    CQuUNRN9.getVar().push_vector(CQMkymPCSy.readDword());	
    CQuUNRN9.getVar().push_vector(CQMkymPCSy.readDword());	
	CQuUNRN9.getVar("speedRate").setFloat(0, CQMkymPCSy.readFloat());
	
	sq_SetCurrentAttackInfoFromCustomIndex(CQuUNRN9, 87)	
    if(CQuUNRN9.isMyControlObject())
        CQuUNRN9.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_IMMOBILITYMAGICLINE, po_setCustomData_ImmobilityMagicLine);


function po_setState_ImmobilityMagicLine(CQn6dswrlSXY, CQGCyXjzp, CQhS9dG6Br3)
{
	local CQpiPnys = CQn6dswrlSXY.getVar().get_vector(3)*0.01;
	local CQ3mxpxQH7 = CQn6dswrlSXY.getVar("speedRate").getFloat(0);
    switch(CQGCyXjzp)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQn6dswrlSXY, 113);
		local CQqTXL5kfwPE = "passiveobject/changqing_751675335_new/atpriest/animation/atimmobilitymagicline/circle/atimmobilitymagicline_magic_circle_start_00.ani";
		local CQK7e8HJI = sq_CreateDrawOnlyObject(CQn6dswrlSXY,CQqTXL5kfwPE, ENUM_DRAWLAYER_BOTTOM, true);
		sq_moveWithParent(CQn6dswrlSXY, CQK7e8HJI);
		changeObjectAnimationSize(CQK7e8HJI, CQpiPnys);
		local CQTV5Yip35J = CQn6dswrlSXY.getCurrentAnimation();
		sq_AddAttackBox(CQTV5Yip35J, 70, -80, -27, 620, 160, 300);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQn6dswrlSXY, 116);
		local CQTV5Yip35J = CQn6dswrlSXY.getCurrentAnimation();
		CQ3mxpxQH7 += 100.0;
		sq_Rewind(CQTV5Yip35J);
		local CQ6o5HC2XH = sq_GetCustomAttackInfo(CQn6dswrlSXY, 88);
		sq_SetCurrentAttackBonusRate(CQ6o5HC2XH, CQn6dswrlSXY.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQn6dswrlSXY, CQ6o5HC2XH);
        break;
    case 12:
        setCurrentAnimationFromCutomIndex(CQn6dswrlSXY, 114);
		
		local CQ6o5HC2XH = sq_GetCustomAttackInfo(CQn6dswrlSXY, 89);
		sq_SetCurrentAttackBonusRate(CQ6o5HC2XH, CQn6dswrlSXY.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQn6dswrlSXY, CQ6o5HC2XH);
        break;
    }
	setObjectAnimationSizeSpeed(CQn6dswrlSXY, CQ3mxpxQH7, CQpiPnys);
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_IMMOBILITYMAGICLINE, po_setState_ImmobilityMagicLine);


function po_onEndCurrentAni_ImmobilityMagicLine(CQXlkxmnD)
{
    local CQx9HtRR8FE = CQXlkxmnD.getState();
    switch(CQx9HtRR8FE)
    {
    case 12:
        if(CQXlkxmnD.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQXlkxmnD);
        break;
    case 11:
        if(CQXlkxmnD.isMyControlObject())
            CQXlkxmnD.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 10:
        if(CQXlkxmnD.isMyControlObject())
            CQXlkxmnD.addSetStatePacket(CQx9HtRR8FE + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_IMMOBILITYMAGICLINE, po_onEndCurrentAni_ImmobilityMagicLine);


function po_onAttack_ImmobilityMagicLine(CQPNUFVB, CQ9G13ryNy, CQtEiTTYxScn, CQDaRr28J9Z)
{
	local CQReuSFP = CQPNUFVB.getState();
	onAttack_TalismanChange(CQPNUFVB, CQ9G13ryNy, CQtEiTTYxScn, CQDaRr28J9Z);
	
	local CQicfMtrWX = "character/atpriest/_3miko/immobilitymagicline/ap_immobilitymagicline.nut";
	if(!CQ9G13ryNy.isObjectType(17)) return 0;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQ9G13ryNy, CQicfMtrWX)) return 0;	
	local CQ1fSjzz47uJ = CNSquirrelAppendage.sq_AppendAppendage(CQ9G13ryNy, CQPNUFVB, SKILL_IMMOBILITYMAGICLINE, false, CQicfMtrWX, true);
	local CQU1YQLZn = sq_GetDistancePos(CQPNUFVB.getXPos(), CQPNUFVB.getDirection(), 400);		
	local CQHJCOpsAKI = CQPNUFVB.getYPos();
	local CQjsr9bQ = CQPNUFVB.getVar().get_vector(3)*0.01;
	local CQEr7v94oq = (310*CQjsr9bQ).tointeger();
	
	local CQ4YIoZJBHbz = false;
	if(fabs(CQU1YQLZn - CQ9G13ryNy.getXPos()) < CQEr7v94oq && fabs(CQHJCOpsAKI - CQ9G13ryNy.getYPos()) < CQEr7v94oq && CQReuSFP == 10)		
		CQ4YIoZJBHbz = true;
	CQ1fSjzz47uJ.getVar("info").clear_vector();
	CQ1fSjzz47uJ.getVar("info").push_vector(CQU1YQLZn);
	CQ1fSjzz47uJ.getVar("info").push_vector(CQHJCOpsAKI);
	CQ1fSjzz47uJ.getVar("info").push_vector(CQEr7v94oq);
	CQ1fSjzz47uJ.getVar("in").setBool(0, CQ4YIoZJBHbz);
	CQ1fSjzz47uJ.getVar("lastinfo").setInt(0, CQ9G13ryNy.getXPos());
	CQ1fSjzz47uJ.getVar("lastinfo").setInt(1, CQ9G13ryNy.getYPos());
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_IMMOBILITYMAGICLINE, po_onAttack_ImmobilityMagicLine);
