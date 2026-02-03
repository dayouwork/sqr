
function checkExecutableSkill_DestroyLight(CQ4bvMFI)
{
	if (!CQ4bvMFI) return false;
	local CQQhBjtQWf = CQ4bvMFI.sq_IsUseSkill(SKILL_DESTROYLIGHT);
	
	if (CQQhBjtQWf)
	{
		CQ4bvMFI.sq_IntVectClear();
		CQ4bvMFI.sq_IntVectPush(0);
		CQ4bvMFI.sq_AddSetStatePacket(STATE_DESTROYLIGHT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DestroyLight(CQL4tQz)
{
	if (!CQL4tQz) return false;
	return true;
}

function onSetState_DestroyLight(CQlZ8O4Kg, CQIPOBpqPxC, CQCA8Rbj5r, CQcuOm9)
{
	if(!CQlZ8O4Kg) return;
	local CQAUzsZoV = CQlZ8O4Kg.sq_GetVectorData(CQCA8Rbj5r, 0);
	CQlZ8O4Kg.setSkillSubState(CQAUzsZoV);
	local CQdkLXanlaf = sq_GetSkillLevel(CQlZ8O4Kg, SKILL_DESTROYLIGHT);

	CQlZ8O4Kg.sq_StopMove();
	CQlZ8O4Kg.sq_ZStop();
	switch(CQAUzsZoV)
	{
	case 0:
		CQlZ8O4Kg.sq_PlaySound("R_DL_DESTROY_LIGHT_01");
		CQlZ8O4Kg.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DESTROYLIGHT][0]);
		CQlZ8O4Kg.sq_SetCurrentAttackInfo(ATK_9_DESTROYLIGHTENCROACH);
		CQlZ8O4Kg.sq_SetCurrentAttackBonusRate(CQlZ8O4Kg.sq_GetBonusRateWithPassive(SKILL_DESTROYLIGHT, STATE_DESTROYLIGHT, 0,1.0));
		CQlZ8O4Kg.getVar("DestroyLightDamager").clear_obj_vector();
		break;
	case 1:
		CQlZ8O4Kg.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DESTROYLIGHT][1]);
		CQlZ8O4Kg.getVar("pos").clear_vector();
		CQlZ8O4Kg.getVar("pos").push_vector(CQlZ8O4Kg.getXPos());
		CQlZ8O4Kg.getVar("pos").push_vector(sq_GetDistancePos(CQlZ8O4Kg.getXPos(), CQlZ8O4Kg.getDirection(), -110));
		break;
	}
	CQlZ8O4Kg.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DestroyLight(CQy6QdUR)
{
	if(!CQy6QdUR) return;
	if(!CQy6QdUR.isMyControlObject()) return;
	local CQNC4bMFdj = CQy6QdUR.getSkillSubState();
	switch(CQNC4bMFdj)
	{
	case 1:
		CQy6QdUR.sq_IntVectClear();
		CQy6QdUR.sq_IntVectPush(1);
		CQy6QdUR.sq_IntVectPush(0);
		CQy6QdUR.sq_IntVectPush(0);
		CQy6QdUR.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQy6QdUR.sq_IntVectClear();
		CQy6QdUR.sq_IntVectPush(CQNC4bMFdj + 1);
		CQy6QdUR.sq_AddSetStatePacket(STATE_DESTROYLIGHT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_DestroyLight(CQbSEpA)
{
	if(!CQbSEpA) return;
	local CQFijLeY2 = CQbSEpA.getSkillSubState();
	switch(CQFijLeY2)
	{
	case 1:
		local CQgqp7kBvgN = sq_GetCurrentFrameIndex(CQbSEpA);
		local CQolhY1P = CQbSEpA.getVar("pos").get_vector(0);
		local CQ28GiSrhN = CQbSEpA.getVar("pos").get_vector(1);
		local CQmBnHr = sq_GetCurrentAnimation(CQbSEpA);
		local CQJFM56ZX = CQmBnHr.getDelaySum(0, 4);
		local CQkpyxKemCD = CQbSEpA.sq_GetStateTimer();
		
		local CQaQdtol = sq_GetUniformVelocity(CQolhY1P, CQ28GiSrhN, CQkpyxKemCD, CQJFM56ZX);
		if(CQbSEpA.isMovablePos(CQaQdtol, CQbSEpA.getYPos()))
			sq_setCurrentAxisPos(CQbSEpA, 0, CQaQdtol);
		local CQ5zAFv5zI = (120*sq_SinTable(sq_GetUniformVelocity(0, 90, CQkpyxKemCD, CQJFM56ZX))).tointeger();
		sq_setCurrentAxisPos(CQbSEpA, 2, CQ5zAFv5zI);
		break;
	}
}

function onKeyFrameFlag_DestroyLight(CQw9d28, CQZNPTLqM)
{
	if (!CQw9d28) return false;
	local CQzMxrqjrau = sq_GetSkillLevel(CQw9d28, SKILL_DESTROYLIGHT);
	switch(CQZNPTLqM)
	{
	case 406:	
		if(!CQw9d28.isMyControlObject()) break;
		CQw9d28.sq_StartWrite();
		CQw9d28.sq_WriteDword(SKILL_DESTROYLIGHT);
		CQw9d28.sq_WriteDword(CQw9d28.sq_GetBonusRateWithPassive(SKILL_DESTROYLIGHT, STATE_DESTROYLIGHT, 1,1.0));
		CQw9d28.sq_SendCreatePassiveObjectPacket(24384, 0, 162, 0, -14);
		break;
	case 405:	
		if(!CQw9d28.isMyControlObject()) break;
		sq_flashScreen(CQw9d28,600, 120, 600, 255, sq_RGB(0, 0, 64), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQw9d28, 10, 300);
		break;
	case 429:
		if(!CQw9d28.isMyControlObject()) break;
		sq_flashScreen(CQw9d28,0, 60, 0, 255, sq_RGB(255, 0, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQw9d28, 10, 400);
		break;
	case 430:
		if(!CQw9d28.isMyControlObject()) break;
		sq_flashScreen(CQw9d28,0, 60, 240, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	return true;
}

function onAttack_DestroyLight(CQOHXAgH, CQVaeMB, CQYe6jOnO, CQSYaQwM41H)
{
	if(!CQOHXAgH || CQSYaQwM41H)	return false;
	if(!CQVaeMB.isObjectType(17)) 	return false;
	onAttack_AddEncroach_1(CQOHXAgH, CQVaeMB, CQYe6jOnO, CQSYaQwM41H, 100);
	
	local CQfRkOjD = CNSquirrelAppendage.sq_AppendAppendage(CQVaeMB, CQOHXAgH, SKILL_DESTROYLIGHT, false, "character/demoniclancer/4_darklancer/destroylight/ap_destroylight.nut", true);				 
	if(CQfRkOjD) 
	{
		sq_HoldAndDelayDie(CQVaeMB, CQOHXAgH, true, true, true, 200, 200, ENUM_DIRECTION_NEUTRAL , CQfRkOjD);
		CQOHXAgH.getVar("DestroyLightDamager").push_obj_vector(CQVaeMB);
		destroyObjectByVar(CQfRkOjD, "Pool");
		local CQy2aVGyC = sq_AddDrawOnlyAniFromParent(CQVaeMB, "character/demoniclancer/effect/animation/destroylight/destroylightholdloop_00.ani", 0 ,0 ,0);
		sq_moveWithParent(CQVaeMB, CQy2aVGyC);
		CQfRkOjD.getVar("Pool").push_obj_vector(CQy2aVGyC);
	}
	return true;
}


function po_setState_DestroyLight(CQNKkRydTBr, CQbIJmxV, CQFWUa5P9t)
{
    switch(CQbIJmxV)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQNKkRydTBr, 204);
		CQNKkRydTBr.getCurrentAnimation().setSpeedRate(150.0);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQNKkRydTBr, 203);
		sq_setCurrentAxisPos(CQNKkRydTBr, 0, sq_GetDistancePos(CQNKkRydTBr.getXPos(), CQNKkRydTBr.getDirection(), 200));
		sq_setCurrentAxisPos(CQNKkRydTBr, 2, 0);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESTROYLIGHT, po_setState_DestroyLight);


function po_onEndCurrentAni_DestroyLight(CQgv1XH)
{
    local CQogidu71 = CQgv1XH.getState();
    switch(CQogidu71)
    {
    case 11:
        if(CQgv1XH.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQgv1XH);
        break;
    default:
        if(CQgv1XH.isMyControlObject())
            CQgv1XH.addSetStatePacket(CQogidu71 + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESTROYLIGHT, po_onEndCurrentAni_DestroyLight);


function po_onKeyFrameFlag_DestroyLight(CQ23RbdOYIx, CQmLSpXe)
{
	local CQJOfLsTgT = CQ23RbdOYIx.getState();
	switch(CQmLSpXe)
	{
	case 401:
		if(!CQ23RbdOYIx.isMyControlObject()) break;
		sq_flashScreen(CQ23RbdOYIx,0, 60, 0, 255, sq_RGB(192, 0, 192), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQ23RbdOYIx, 20, 500);
		break;
	case 402:
		local CQktS7m = CQ23RbdOYIx.getTopCharacter();
		CQktS7m = sq_GetCNRDObjectToCharacter(CQktS7m);
		if(CQktS7m)
			removeHold_DestroyLight(CQktS7m);
		if(!CQ23RbdOYIx.isMyControlObject()) break;
		sq_flashScreen(CQ23RbdOYIx,0, 60, 0, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 403:
		if(!CQ23RbdOYIx.isMyControlObject()) break;
		sq_flashScreen(CQ23RbdOYIx,0, 60, 420, 255, sq_RGB(255, 0, 150), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESTROYLIGHT,po_onKeyFrameFlag_DestroyLight);


function po_onAttack_DestroyLight(CQabYYRa5, CQ5nVuVmUj8, CQwkrHr3, CQZ675THlM)
{
	local CQzCIz2 = CQabYYRa5.getState();
	onAttack_AddEncroach_2(CQabYYRa5, CQ5nVuVmUj8, CQwkrHr3, CQZ675THlM, CQabYYRa5.getVar("encroach" + CQzCIz2.tostring()).getInt(0));	
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DESTROYLIGHT, po_onAttack_DestroyLight);
