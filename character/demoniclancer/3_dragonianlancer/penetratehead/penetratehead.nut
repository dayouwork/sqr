
function checkExecutableSkill_PenetrateHead(CQXFHHolwZ)
{
	if (!CQXFHHolwZ) return false;
	local CQxpU4v = CQXFHHolwZ.sq_IsUseSkill(SKILL_PENETRATEHEAD);
	
	if (CQxpU4v)
	{
		CQXFHHolwZ.sq_IntVectClear();
		CQXFHHolwZ.sq_IntVectPush(0);
		CQXFHHolwZ.sq_AddSetStatePacket(STATE_PENETRATEHEAD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PenetrateHead(CQPQGz8aY)
{
	if (!CQPQGz8aY) return false;
	return true;
}

function onSetState_PenetrateHead(CQ9zntLqIK8, CQt9MDph, CQBNu2nHyq, CQvGfkN)
{
	if(!CQ9zntLqIK8) return;
	local CQDEAePhk = CQ9zntLqIK8.sq_GetVectorData(CQBNu2nHyq, 0);
	CQ9zntLqIK8.setSkillSubState(CQDEAePhk);
	local CQRwcAwMDnC = sq_GetSkillLevel(CQ9zntLqIK8, SKILL_PENETRATEHEAD);

	CQ9zntLqIK8.sq_StopMove();
	CQ9zntLqIK8.sq_ZStop();
	switch(CQDEAePhk)
	{
	case 0:
		CQ9zntLqIK8.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PENETRATEHEAD][0]);
		CQ9zntLqIK8.sq_SetStaticSpeedInfo(0, 0, 0, 1500, 0.0, 0.0);
		onChangePassiveObjectState_DemonicLancer(CQ9zntLqIK8, 24384, SKILL_SERVERNTLANCE, -1, 23);
		sq_AddDrawOnlyAniFromParent(CQ9zntLqIK8, "passiveobject/changqing_751675335_new/demoniclancer/animation/penetratehead/penetrateheadreadyeffect.ani", 0 ,0 ,0);
		break;
	case 1:
		CQ9zntLqIK8.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PENETRATEHEAD][1]);
		
		local CQixCNjD = CQ9zntLqIK8.sq_GetDistancePos(CQ9zntLqIK8.getXPos(), CQ9zntLqIK8.sq_GetDirection(), 100);
		local CQ1dchMbEf = 500;
		local CQUMCQA = 250;
		CQ9zntLqIK8.sq_AddAimPointMark(CQixCNjD, CQ9zntLqIK8.getYPos(), CQ1dchMbEf, CQUMCQA);		
		break;
	case 2:
		CQ9zntLqIK8.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PENETRATEHEAD][2]);
		local CQHJeIxVx = CQ9zntLqIK8.sq_GetAimPosX(CQ9zntLqIK8.getXPos(), CQ9zntLqIK8.getYPos(), false);
		local CQjK6V5tJ9P = CQ9zntLqIK8.sq_GetAimPosY(CQ9zntLqIK8.getXPos(), CQ9zntLqIK8.getYPos(), false);
		CQ9zntLqIK8.setDirection(CQHJeIxVx < CQ9zntLqIK8.getXPos() ? 0:1);
		
		local CQEIsRJx = CQHJeIxVx;	
		local CQ4WTUi7WZ = CQjK6V5tJ9P;	
		local CQlvKaY = 0;							
		local CQIgmZ7wnwN = CQ9zntLqIK8.getXPos();			
		local CQ73J9sT = CQ9zntLqIK8.getYPos();			
		local CQrLmbmLTj = CQ9zntLqIK8.getZPos();			
		local CQCO2oR = (CQ73J9sT - CQrLmbmLTj) - (CQ4WTUi7WZ - CQlvKaY);
		local CQctiKVm9 = sq_Abs(CQIgmZ7wnwN - CQEIsRJx);
		local CQAbR7I3wgF = sq_Atan2( CQCO2oR.tofloat(), CQctiKVm9.tofloat());
		CQ9zntLqIK8.setCustomRotate(true, PI/2+CQAbR7I3wgF);
		
		CQ9zntLqIK8.sq_RemoveAimPointMark();
		CQ9zntLqIK8.getVar("PenetrateHeadPos").clear_vector();
		CQ9zntLqIK8.getVar("PenetrateHeadPos").push_vector(CQ9zntLqIK8.getXPos());
		CQ9zntLqIK8.getVar("PenetrateHeadPos").push_vector(CQHJeIxVx);
		CQ9zntLqIK8.getVar("PenetrateHeadPos").push_vector(CQ9zntLqIK8.getYPos());
		CQ9zntLqIK8.getVar("PenetrateHeadPos").push_vector(CQjK6V5tJ9P);
		CQ9zntLqIK8.getVar("PenetrateHeadAngle").setFloat(0, CQAbR7I3wgF);
		break;
	case 3:
		CQ9zntLqIK8.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PENETRATEHEAD][3]);
		
		if(CQ9zntLqIK8.isMyControlObject())
		{
			sq_flashScreen(CQ9zntLqIK8,0, 60, 180, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
			sq_SetMyShake(CQ9zntLqIK8, 4, 240);
			
			CQ9zntLqIK8.sq_StartWrite();
			CQ9zntLqIK8.sq_WriteDword(SKILL_PENETRATEHEAD);
			CQ9zntLqIK8.sq_WriteDword(0);
			CQ9zntLqIK8.sq_WriteDword(CQ9zntLqIK8.sq_GetBonusRateWithPassive(SKILL_PENETRATEHEAD, STATE_PENETRATEHEAD, 0,1.0));
			CQ9zntLqIK8.sq_WriteDword(CQ9zntLqIK8.sq_GetIntData(SKILL_PENETRATEHEAD, 4));	
			CQ9zntLqIK8.sq_WriteDword(CQ9zntLqIK8.sq_GetIntData(SKILL_PENETRATEHEAD, 2));	
			CQ9zntLqIK8.sq_WriteFloat(CQ9zntLqIK8.getVar("PenetrateHeadAngle").getFloat(0));
			CQ9zntLqIK8.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		}
		break;
	case 10:	
		CQ9zntLqIK8.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PENETRATEHEAD][4]);
		break;
	}
	if(CQDEAePhk > 0)
		CQ9zntLqIK8.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_PenetrateHead(CQdhDcqH)
{
	if(!CQdhDcqH) return;
	if(!CQdhDcqH.isMyControlObject()) return;
	local CQy4vu3UcD = CQdhDcqH.getSkillSubState();
	switch(CQy4vu3UcD)
	{
	case 3:
	case 10:
		CQdhDcqH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		
		break;
	default:
		CQdhDcqH.sq_IntVectClear();
		CQdhDcqH.sq_IntVectPush(CQy4vu3UcD + 1);
		CQdhDcqH.sq_AddSetStatePacket(STATE_PENETRATEHEAD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onEndMap_PenetrateHead(CQNZDHF)
{
	if(!CQNZDHF) return;
		CQNZDHF.setCustomRotate(true, 0.0);
}

function onProc_PenetrateHead(CQbAY4tM2)
{
	if(!CQbAY4tM2) return;
	local CQFuVzzutAi = CQbAY4tM2.getSkillSubState();
	switch(CQFuVzzutAi)
	{
	case 0:
		sq_setCurrentAxisPos(CQbAY4tM2, 2, sq_GetUniformVelocity(CQbAY4tM2.getZPos(), 560, CQbAY4tM2.sq_GetStateTimer(), sq_GetCurrentAnimation(CQbAY4tM2).getDelaySum(0, 1)));
		break;
	case 1:
		if(CQbAY4tM2.isMyControlObject() && CQbAY4tM2.sq_GetStateTimer() > 1500)
		{
			CQbAY4tM2.sq_IntVectClear();
			CQbAY4tM2.sq_IntVectPush(2);
			CQbAY4tM2.sq_AddSetStatePacket(STATE_PENETRATEHEAD, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 2:
		local CQgUWW4v = CQbAY4tM2.getVar("PenetrateHeadPos").get_vector(0);
		local CQok8DGdUr = CQbAY4tM2.getVar("PenetrateHeadPos").get_vector(1);
		local CQ26O2b = CQbAY4tM2.getVar("PenetrateHeadPos").get_vector(2);
		local CQm7lk9W7 = CQbAY4tM2.getVar("PenetrateHeadPos").get_vector(3);
		local CQJVLeZxpQn = sq_GetCurrentAnimation(CQbAY4tM2);
		local CQkDlAEC = CQJVLeZxpQn.getDelaySum(false);
		local CQaoLNUIxj = CQbAY4tM2.sq_GetStateTimer();
		
		local CQ5qQhf = sq_GetUniformVelocity(CQgUWW4v, CQok8DGdUr, CQaoLNUIxj, CQkDlAEC);
		local CQzl3qA6fHE = sq_GetUniformVelocity(CQ26O2b, CQm7lk9W7, CQaoLNUIxj, CQkDlAEC);
		if(CQbAY4tM2.isMovablePos(CQ5qQhf, CQzl3qA6fHE))
		{
			sq_setCurrentAxisPos(CQbAY4tM2, 0, CQ5qQhf);
			sq_setCurrentAxisPos(CQbAY4tM2, 1, CQzl3qA6fHE);
		}
		local CQO8pIeK = sq_GetUniformVelocity(CQbAY4tM2.getZPos(), 0, CQaoLNUIxj, CQkDlAEC);
		sq_setCurrentAxisPos(CQbAY4tM2, 2, CQO8pIeK);
		break;
	}
}

function onProcCon_PenetrateHead(CQ8BhVkQ3u)
{
	if(!CQ8BhVkQ3u) return;
	
	local CQWFGf1 = CQ8BhVkQ3u.getSkillSubState();
	if(CQWFGf1 == 1)
	{
		CQ8BhVkQ3u.setSkillCommandEnable(SKILL_PENETRATEHEAD, true);		
		local CQVpbUS2X = CQ8BhVkQ3u.sq_IsEnterSkill(SKILL_PENETRATEHEAD);
		sq_SetKeyxEnable(CQ8BhVkQ3u, E_SKILL_COMMAND, true);
		if(CQVpbUS2X != -1 || sq_IsEnterCommand(CQ8BhVkQ3u, E_SKILL_COMMAND))
		{
			CQ8BhVkQ3u.sq_IntVectClear();
			CQ8BhVkQ3u.sq_IntVectPush(2);
			CQ8BhVkQ3u.sq_AddSetStatePacket(STATE_PENETRATEHEAD, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
}



function po_setCustomData_PenetrateHead(CQYwFarpktq, CQAxbZT)
{
	local CQddN9Jg8 = CQAxbZT.readDword();
	if(CQddN9Jg8 == 0)
	{
		local CQyMyboFQr8 = sq_GetCustomAttackInfo(CQYwFarpktq, 81);
		sq_SetCurrentAttackBonusRate(CQyMyboFQr8, CQAxbZT.readDword());
		sq_SetCurrentAttackInfo(CQYwFarpktq, CQyMyboFQr8);
		CQYwFarpktq.getVar().push_vector(CQAxbZT.readDword());	
		CQYwFarpktq.getVar().push_vector(CQAxbZT.readDword());	
		CQYwFarpktq.getVar().setFloat(0, CQAxbZT.readFloat());	
		
		if(CQYwFarpktq.isMyControlObject())
			CQYwFarpktq.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQddN9Jg8 == 1)
	{
		CQYwFarpktq.getVar().push_vector(CQAxbZT.readDword());
		if(CQYwFarpktq.isMyControlObject())
			CQYwFarpktq.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PENETRATEHEAD, po_setCustomData_PenetrateHead);


function po_setState_PenetrateHead(CQNH9ovu, CQbaPK8vcT, CQFex6L)
{
    switch(CQbaPK8vcT)
    {
    case 10:	
		CQNH9ovu.sq_PlaySound("PENETRATE_HEAD_EXP");
		local CQgrXcpAR = CQNH9ovu.getCustomAnimation(109);
        local CQoYxugWWjV = CQNH9ovu.getVar().get_vector(1) / 100.0;
        CQgrXcpAR.setImageRateFromOriginal(CQoYxugWWjV, CQoYxugWWjV);
        CQgrXcpAR.setAutoLayerWorkAnimationAddSizeRate(CQoYxugWWjV);
        sq_SetAttackBoundingBoxSizeRate(CQgrXcpAR, CQoYxugWWjV, CQoYxugWWjV, CQoYxugWWjV);
        CQNH9ovu.setCurrentAnimation(CQgrXcpAR);
		
		CQNH9ovu.getVar("damager").clear_obj_vector();
        destroyObjectByVar(CQNH9ovu, "pool");
		local CQ2RZGB8 = sq_CreateDrawOnlyObject(CQNH9ovu, "passiveobject/changqing_751675335_new/demoniclancer/animation/penetratehead/penetrateheadholdfloor_03.ani", 2, true);
		sq_moveWithParent(CQNH9ovu, CQ2RZGB8);
		CQNH9ovu.getVar("pool").push_obj_vector(CQ2RZGB8);
		CQ2RZGB8 = sq_CreateDrawOnlyObject(CQNH9ovu, "passiveobject/changqing_751675335_new/demoniclancer/animation/penetratehead/penetrateheadcrackfloorloop.ani", 2, true);
		sq_moveWithParent(CQNH9ovu, CQ2RZGB8);
		CQNH9ovu.getVar("pool").push_obj_vector(CQ2RZGB8);
		
		CQ2RZGB8 = sq_CreateDrawOnlyObject(CQNH9ovu, "character/demoniclancer/effect/animation/penetratehead/penetrateheadlancexstart.ani", 1, true);
		local CQm2w4OXnG = CQ2RZGB8.getCurrentAnimation();
		CQm2w4OXnG.setImageRateFromOriginal(0.7, 0.7);
		CQ2RZGB8.setCustomRotate(true, PI/2 + CQNH9ovu.getVar().getFloat(0));
		sq_moveWithParent(CQNH9ovu, CQ2RZGB8);
		CQNH9ovu.getVar("pool").push_obj_vector(CQ2RZGB8);
		CQ2RZGB8 = sq_CreateDrawOnlyObject(CQNH9ovu, "character/demoniclancer/effect/animation/penetratehead/penetrateheadcrackeffectloop.ani", 1, true);
		sq_moveWithParent(CQNH9ovu, CQ2RZGB8);
		CQNH9ovu.getVar("pool").push_obj_vector(CQ2RZGB8);
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PENETRATEHEAD, po_setState_PenetrateHead);


function po_onTimeEvent_PenetrateHead(CQJK5zQ, CQkIaWhz6, CQaWkDM5oDA)
{
    switch(CQkIaWhz6)
    {
    case 0:
		sq_CreateDrawOnlyObject(CQJK5zQ, "passiveobject/changqing_751675335_new/demoniclancer/animation/penetratehead/penetrateheadcrackfloorend.ani", 2, true);
		destroyObjectByVar(CQJK5zQ, "pool");
		if(CQJK5zQ.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQJK5zQ);
        break;
    }
    return false;
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PENETRATEHEAD, po_onTimeEvent_PenetrateHead);


function po_onAttack_PenetrateHead(CQZbH1ys, CQzhUkx, CQO4He5jH, CQ8ZUPHJf8M)
{
 local CQWPMNup = CQZbH1ys.getState();
    switch(CQWPMNup)
    {
    case 10:
		if(!CQzhUkx.isObjectType(17)) return 0;
		CQZbH1ys.getVar("damager").push_obj_vector(CQzhUkx);
		if(sq_IsHoldable(CQZbH1ys,CQzhUkx))
		{
			local CQVyuhcn2Z = CNSquirrelAppendage.sq_AppendAppendage(CQzhUkx, CQZbH1ys, SKILL_PENETRATEHEAD, false, "character/demoniclancer/3_dragonianlancer/penetratehead/ap_penetratehead.nut", true);				 
			if(CQVyuhcn2Z) 
			{
				sq_HoldAndDelayDie(CQzhUkx, CQZbH1ys, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQVyuhcn2Z);
				CQzhUkx.setCurrentDirection(sq_GetOppositeDirection(CQZbH1ys.getDirection()));
			}
		}
		if(CQZbH1ys.getVar("damager").get_obj_vector_size() == 1)
			CQZbH1ys.setTimeEvent(0, CQZbH1ys.getVar().get_vector(0), 1, false);
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_PENETRATEHEAD, po_onAttack_PenetrateHead);


