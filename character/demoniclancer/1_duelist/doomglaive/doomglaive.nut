
function checkExecutableSkill_DoomGlaive(CQjYrCF)
{
	if (!CQjYrCF) return false;
	local CQQR7ftnAdx = CQjYrCF.sq_IsUseSkill(SKILL_DOOMGLAIVE);
	
	if (CQQR7ftnAdx)
	{
		CQjYrCF.sq_AddSetStatePacket(STATE_DOOMGLAIVE, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DoomGlaive(CQL3snzR)
{
	if (!CQL3snzR) return false;
	return true;
}

function onSetState_DoomGlaive(CQlLTE4DiP, CQIOsZG, CQ7tT8yYl, CQrbKv9VGI8)
{
	if(!CQlLTE4DiP) return;
	local CQChmoXP = sq_GetSkillLevel(CQlLTE4DiP, SKILL_DOOMGLAIVE);

	CQlLTE4DiP.sq_StopMove();
	CQlLTE4DiP.sq_PlaySound("DL_DOOMGLAIVE_01");
	
	CQlLTE4DiP.sq_SetCurrentAnimation(ANI_9_DOOMGLAIVE_BODY);
	CQlLTE4DiP.sq_SetCurrentAttackInfo(ATK_9_DOOMGLAIVE);
	CQlLTE4DiP.sq_SetCurrentAttackBonusRate(CQlLTE4DiP.sq_GetBonusRateWithPassive(SKILL_DOOMGLAIVE, STATE_DOOMGLAIVE, 0,1.0));
	
	CQlLTE4DiP.getVar("DoomGlaive").clear_vector();
	CQlLTE4DiP.getVar("DoomGlaive").push_vector(CQlLTE4DiP.getXPos());
	CQlLTE4DiP.getVar("DoomGlaive").push_vector(sq_GetDistancePos(CQlLTE4DiP.getXPos(), CQlLTE4DiP.getDirection(), 120));
	CQlLTE4DiP.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DoomGlaive(CQc42JareQ)
{
	if(!CQc42JareQ) return;
	if(!CQc42JareQ.isMyControlObject()) return;
	CQc42JareQ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function getScrollBasisPos_DoomGlaive(CQAZo6U)
{
	if(!CQAZo6U) return;

	if(CQAZo6U.isMyControlObject())
	{
		local CQdPgxfZv = CQAZo6U.sq_GetCurrentAni();
		local CQyyDyCeZUC = CQAZo6U.sq_GetCurrentFrameIndex(CQdPgxfZv);
		if(CQyyDyCeZUC >= 4 && CQyyDyCeZUC < 17)
		{
			local CQNnRGel = sq_GetCurrentTime(CQdPgxfZv);
			local CQbUD3k4uR = CQdPgxfZv.getDelaySum(4, 9);
			local CQFkvl1 = CQAZo6U.getXPos();
			local CQg6BWSqm = sq_GetDistancePos(CQFkvl1, CQAZo6U.getDirection(), 300);
			local CQoVWSWhDdP = sq_GetUniformVelocity(CQFkvl1, CQg6BWSqm, CQNnRGel, CQbUD3k4uR);
			CQAZo6U.sq_SetCameraScrollPosition(CQoVWSWhDdP, CQAZo6U.getYPos(), 0);
			return true;
		}
	}
	return false;
}

function onProc_DoomGlaive(CQ2D81lH)
{
	if(!CQ2D81lH) return;
	local CQUoOjKoE = CQ2D81lH.getVar("DoomGlaive").get_vector(0);
	local CQHqzwobf7U = CQ2D81lH.getVar("DoomGlaive").get_vector(1);
	
	local CQ4lOPvM = sq_GetCurrentAnimation(CQ2D81lH);
	local CQQ8lB8 = CQ2D81lH.sq_GetCurrentFrameIndex(CQ4lOPvM);
	local CQLBLgLyb = CQ4lOPvM.getDelaySum(0,1);
	local CQlFQqpdPqa = CQ2D81lH.sq_GetStateTimer();
	
	if(CQQ8lB8 >= 4 && CQQ8lB8 < 6)
	{
		local CQIp4sgV = sq_GetAccel(0, 80, CQlFQqpdPqa - CQ4lOPvM.getDelaySum(0, 3), CQ4lOPvM.getDelaySum(4, 6), true);
		sq_setCurrentAxisPos(CQ2D81lH, 2, CQIp4sgV);
		if(CQ2D81lH.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQ2D81lH.getDirection()))
			CQ2D81lH.getVar("DoomGlaive").set_vector(1, CQ2D81lH.getXPos());
	}
	else if(CQQ8lB8 >= 6 && CQQ8lB8 < 12)
	{
		local CQ7QpCBPi3 = sq_GetAccel(CQUoOjKoE, CQHqzwobf7U, CQlFQqpdPqa - CQ4lOPvM.getDelaySum(0, 5), CQ4lOPvM.getDelaySum(6, 11), false);
		if(CQ2D81lH.isMovablePos(CQ7QpCBPi3, CQ2D81lH.getYPos()))
			sq_setCurrentAxisPos(CQ2D81lH, 0, CQ7QpCBPi3);
		local CQIp4sgV = sq_GetAccel(80, 0, CQlFQqpdPqa - CQ4lOPvM.getDelaySum(0, 5), CQ4lOPvM.getDelaySum(6, 11), false);
		sq_setCurrentAxisPos(CQ2D81lH, 2, CQIp4sgV);
	}
}

function onKeyFrameFlag_DoomGlaive(CQC9Gnw7T, CQcNhEjOFRQ)
{
	if (!CQC9Gnw7T) return false;
	local CQAGGLMw = sq_GetSkillLevel(CQC9Gnw7T, SKILL_DOOMGLAIVE);
	switch(CQcNhEjOFRQ)
	{
	case 412:
		CQC9Gnw7T.sq_PlaySound("DL_DOOMGLAIVE_02");
		if(!CQC9Gnw7T.isMyControlObject()) break;
		sq_flashScreen(CQC9Gnw7T,0, 0, 400, 204, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, 3);	
		sq_SetMyShake(CQC9Gnw7T, 15, 350);
		
		CQC9Gnw7T.sq_StartWrite();
		CQC9Gnw7T.sq_WriteDword(SKILL_DOOMGLAIVE);
		CQC9Gnw7T.sq_WriteDword(CQC9Gnw7T.sq_GetBonusRateWithPassive(SKILL_DOOMGLAIVE, STATE_DOOMGLAIVE, 1,1.0));
		CQC9Gnw7T.sq_WriteDword(CQC9Gnw7T.sq_GetIntData(SKILL_DOOMGLAIVE, 2));	
		CQC9Gnw7T.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		return true;
	case 404:
		sq_CreateDrawOnlyObject(CQC9Gnw7T, "character/demoniclancer/effect/animation/doomglaive/doomglaive_startdust_02.ani", ENUM_DRAWLAYER_NORMAL, true);
		if(CQC9Gnw7T.isMyControlObject()) sq_SetMyShake(CQC9Gnw7T, 2, 100);
		return true;
	}
	return true;
}

function onProcCon_DoomGlaive(CQdJb8yTaS)
{
	if(!CQdJb8yTaS) return;
	
	ForceUse_ImpactSmash(CQdJb8yTaS, SKILL_DEMONICLANCERSMASH, [10, 12], STATE_DEMONICLANCERSMASH);
	
}


function po_setCustomData_DoomGlaive(CQysNvx, CQNryi5aY)
{
	local CQbYdJHmLPT = sq_GetCustomAttackInfo(CQysNvx, 6);
	sq_SetCurrentAttackBonusRate(CQbYdJHmLPT, CQNryi5aY.readDword());
	sq_SetCurrentAttackInfo(CQysNvx, CQbYdJHmLPT);
	
	local CQFRA6u3 = CQysNvx.getCustomAnimation(8);
	local CQg2xxcHye = CQNryi5aY.readDword() / 100.0;
	CQFRA6u3.setImageRateFromOriginal(CQg2xxcHye, CQg2xxcHye);
	CQFRA6u3.setAutoLayerWorkAnimationAddSizeRate(CQg2xxcHye);
	sq_SetAttackBoundingBoxSizeRate(CQFRA6u3, CQg2xxcHye, CQg2xxcHye, CQg2xxcHye);
	CQysNvx.setCurrentAnimation(CQFRA6u3);
	
	sq_CreateDrawOnlyObject(CQysNvx, "passiveobject/changqing_751675335_new/demoniclancer/animation/doomglaive/endbottom_01.ani", 2, true);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DOOMGLAIVE, po_setCustomData_DoomGlaive);


function po_onEndCurrentAni_DoomGlaive(CQoKPyC)
{
	if(CQoKPyC.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQoKPyC);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DOOMGLAIVE, po_onEndCurrentAni_DoomGlaive);

