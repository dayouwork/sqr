
function checkExecutableSkill_RollingVulkan(CQZlK7k)
{
	if (!CQZlK7k) return false;
	local CQz8mc1oD = CQZlK7k.sq_IsUseSkill(SKILL_ROLLINGVULKAN);
	
	if (CQz8mc1oD)
	{
		CQZlK7k.sq_IntVectClear();
		CQZlK7k.sq_IntVectPush(CQZlK7k.getState() == 6 ? 3:0);
		CQZlK7k.sq_AddSetStatePacket(STATE_ROLLINGVULKAN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RollingVulkan(CQO92uSn8aZ)
{
	if (!CQO92uSn8aZ) return false;
	return true;
}

function onSetState_RollingVulkan(CQ8NoHrM, CQWG246DMj, CQVEizJ, CQYwRtidK)
{
	if(!CQ8NoHrM) return;
	local CQSxDDYVgbI = CQ8NoHrM.sq_GetVectorData(CQVEizJ, 0);
	CQ8NoHrM.setSkillSubState(CQSxDDYVgbI);
	local CQfdv27t = sq_GetSkillLevel(CQ8NoHrM, SKILL_ROLLINGVULKAN);
	CQ8NoHrM.getVar("MirageSub").setBool(0, true);
	
	CQ8NoHrM.sq_StopMove();
	CQ8NoHrM.sq_ZStop();
	switch(CQSxDDYVgbI)
	{
	case 0:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][0]);	
		break;
	case 1:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][1]);	
		CQ8NoHrM.getVar("RollingVulkanNum").clear_vector();
		CQ8NoHrM.getVar("RollingVulkanNum").push_vector(sq_GetIntData(CQ8NoHrM, SKILL_ROLLINGVULKAN, 11));
		
		local CQuMBTLx4N = CQ8NoHrM.sq_GetInputDirection(0) == CQ8NoHrM.getDirection() ? 250:200;
		CQ8NoHrM.getVar("pos").clear_vector();
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getXPos());	
		CQ8NoHrM.getVar("pos").push_vector(sq_GetDistancePos(CQ8NoHrM.getXPos(), CQ8NoHrM.getDirection(), CQuMBTLx4N));	
		CQ8NoHrM.getVar("pos").push_vector(CQuMBTLx4N);
		
		sq_AddDrawOnlyAniFromParent(CQ8NoHrM, "character/demoniclancer/effect/animation/rollingvulkan/rollingvulkan_jump01_front02.ani", 0 ,0 ,0);
		sq_CreateDrawOnlyObject(CQ8NoHrM, "character/demoniclancer/effect/animation/rollingvulkan/rollingvulkan_jump02_shock.ani", 2, true);
		
		local CQMJWeq = sq_AddDrawOnlyAniFromParent(CQ8NoHrM, "character/demoniclancer/effect/animation/rollingvulkan/rollingvulkan_whirl01_01.ani", 0 ,0 , 50);
		sq_moveWithParent(CQ8NoHrM, CQMJWeq);
		destroyObjectByVar(CQ8NoHrM, "RollingVulkanPool");
		CQ8NoHrM.getVar("RollingVulkanPool").push_obj_vector(CQMJWeq);
		break;
	case 2:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][2]);	
		
		local CQuMBTLx4N = CQ8NoHrM.getVar("pos").get_vector(2);
		CQ8NoHrM.getVar("pos").clear_vector();
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getXPos());	
		CQ8NoHrM.getVar("pos").push_vector(sq_GetDistancePos(CQ8NoHrM.getXPos(), CQ8NoHrM.getDirection(), CQuMBTLx4N));	
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getZPos());	
		break;
	case 3:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][3]);	
		sq_Rewind(CQ8NoHrM.getCurrentAnimation());
		if(CQ8NoHrM.sq_GetVectorData(CQVEizJ, 1) == -1)	
		{
			CQ8NoHrM.getVar("RollingVulkanNum").clear_vector();
			CQ8NoHrM.getVar("RollingVulkanNum").push_vector(sq_GetIntData(CQ8NoHrM, SKILL_ROLLINGVULKAN, 11));
		}
		else
		{
			local CQWhH25I = CQ8NoHrM.getVar("RollingVulkanNum").get_vector(0);
			CQ8NoHrM.getVar("RollingVulkanNum").set_vector(0, CQWhH25I - 1);
		}
		break;
	case 4:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][4]);	
		sq_Rewind(CQ8NoHrM.getCurrentAnimation());
		if(CQ8NoHrM.isMyControlObject()) sq_SetMyShake(CQ8NoHrM, 9, 130);
		
		local CQMJWeq = sq_AddDrawOnlyAniFromParent(CQ8NoHrM, "character/demoniclancer/effect/animation/rollingvulkan/rollingvulkan_shot01_particle03.ani", 30,0 , 30);
		CQMJWeq.setCustomRotate(true, sq_ToRadian(-40.0));
		
		local CQpROQQL9I = [36.0, 38.0, 40.0, 42.0, 45.0];
		local CQ32lIh = [-6, -3, 0, 3, 6];
		local CQqKLVFm1 = CQ8NoHrM.sq_GetLevelData(SKILL_ROLLINGVULKAN, 1, CQfdv27t)
		for(local CQsIQRt3Yaz = 0; CQsIQRt3Yaz < CQqKLVFm1; CQsIQRt3Yaz++)
		{
			if(CQ8NoHrM.isMyControlObject())
			{
				local CQ6W4UzHI3 = CQsIQRt3Yaz%5;
				local CQevQa5 = CQpROQQL9I[CQ6W4UzHI3];
				local CQXb3ZHgt = CQ32lIh[CQ6W4UzHI3]
				CQ8NoHrM.sq_StartWrite();
				CQ8NoHrM.sq_WriteDword(SKILL_ROLLINGVULKAN);
				CQ8NoHrM.sq_WriteDword(1);
				CQ8NoHrM.sq_WriteDword(CQ8NoHrM.sq_GetBonusRateWithPassive(SKILL_ROLLINGVULKAN, STATE_ROLLINGVULKAN, 0,1.0));
				CQ8NoHrM.sq_WriteDword(CQqKLVFm1);
				CQ8NoHrM.sq_WriteFloat(CQevQa5);
				CQ8NoHrM.sq_SendCreatePassiveObjectPacket(24384, 0, 30, CQXb3ZHgt, 30);
			}
		}
		break;
	case 5:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][5]);	
		sq_Rewind(CQ8NoHrM.getCurrentAnimation());
		
		local CQMJWeq = sq_AddDrawOnlyAniFromParent(CQ8NoHrM, "character/demoniclancer/effect/animation/rollingvulkan/rollingvulkan_whirl01_01.ani", 0 ,0 , 50);
		sq_moveWithParent(CQ8NoHrM, CQMJWeq);
		destroyObjectByVar(CQ8NoHrM, "RollingVulkanPool");
		CQ8NoHrM.getVar("RollingVulkanPool").push_obj_vector(CQMJWeq);
		
		local CQuMBTLx4N = -50;
		CQ8NoHrM.getVar("pos").clear_vector();
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getXPos());	
		CQ8NoHrM.getVar("pos").push_vector(sq_GetDistancePos(CQ8NoHrM.getXPos(), CQ8NoHrM.getDirection(), CQuMBTLx4N));	
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getZPos());	
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getZPos() + 30);	
		break;
	case 6:
		CQ8NoHrM.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_ROLLINGVULKAN][6]);	
		sq_Rewind(CQ8NoHrM.getCurrentAnimation());
		
		local CQuMBTLx4N = -100;
		CQ8NoHrM.getVar("pos").clear_vector();
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getXPos());	
		CQ8NoHrM.getVar("pos").push_vector(sq_GetDistancePos(CQ8NoHrM.getXPos(), CQ8NoHrM.getDirection(), CQuMBTLx4N));	
		CQ8NoHrM.getVar("pos").push_vector(CQ8NoHrM.getZPos());	
		break;
	}
	CQ8NoHrM.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_RollingVulkan(CQtAbKa, CQBuN7USp)
{
	if(!CQtAbKa) return;
	if(CQBuN7USp != STATE_ROLLINGVULKAN || CQtAbKa.getSkillSubState() == 1 || CQtAbKa.getSkillSubState() == 5)
		destroyObjectByVar(CQtAbKa, "RollingVulkanPool");
}

function onEndCurrentAni_RollingVulkan(CQvUycfWNPY)
{
	if(!CQvUycfWNPY) return;
	if(!CQvUycfWNPY.isMyControlObject()) return;
	local CQDkNuCx = CQvUycfWNPY.getSkillSubState();
	switch(CQDkNuCx)
	{
	case 2:
	case 6:
		CQvUycfWNPY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQvUycfWNPY.sq_IntVectClear();
		CQvUycfWNPY.sq_IntVectPush(CQDkNuCx + 1);
		CQvUycfWNPY.sq_AddSetStatePacket(STATE_ROLLINGVULKAN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_RollingVulkan(CQR6yHeCJz)
{
	if(!CQR6yHeCJz) return;
	local CQiC94T = CQR6yHeCJz.getSkillSubState();
	
	local CQ1SPz2wO = CQR6yHeCJz.getVar("pos").get_vector(0);
	local CQUixWD64Tf = CQR6yHeCJz.getVar("pos").get_vector(1);
	local CQHmXDWK = sq_GetCurrentAnimation(CQR6yHeCJz);
	local CQjTe2lEX3 = CQHmXDWK.getDelaySum(false) - 50;
	local CQE75kK = CQR6yHeCJz.sq_GetStateTimer();
	switch(CQiC94T)
	{
	case 1:
		local CQ4Vweo2D = sq_GetUniformVelocity(CQ1SPz2wO, CQUixWD64Tf, CQE75kK, CQjTe2lEX3);
		if(CQR6yHeCJz.isMovablePos(CQ4Vweo2D, CQR6yHeCJz.getYPos()))
			sq_setCurrentAxisPos(CQR6yHeCJz, 0, CQ4Vweo2D);
		
		local CQQD5Avp8MN = (200*sq_SinTable(sq_GetUniformVelocity(0, 90, CQE75kK, CQjTe2lEX3))).tointeger();
		sq_setCurrentAxisPos(CQR6yHeCJz, 2, CQQD5Avp8MN);
		break;
	case 5:
		local CQ4Vweo2D = sq_GetUniformVelocity(CQ1SPz2wO, CQUixWD64Tf, CQE75kK, CQjTe2lEX3);
		if(CQR6yHeCJz.isMovablePos(CQ4Vweo2D, CQR6yHeCJz.getYPos()))
			sq_setCurrentAxisPos(CQR6yHeCJz, 0, CQ4Vweo2D);
		
		local CQQD5Avp8MN = sq_GetAccel(CQR6yHeCJz.getVar("pos").get_vector(2), CQR6yHeCJz.getVar("pos").get_vector(3), CQE75kK, CQjTe2lEX3, false);
		sq_setCurrentAxisPos(CQR6yHeCJz, 2, CQQD5Avp8MN);
		break;
	case 2:
	case 6:
		local CQrwHQEFc = CQR6yHeCJz.getVar("pos").get_vector(2).tofloat()/200.0;
		CQjTe2lEX3 = (CQjTe2lEX3*CQrwHQEFc).tointeger();
		
		local CQ4Vweo2D = sq_GetUniformVelocity(CQ1SPz2wO, CQUixWD64Tf, CQE75kK, CQjTe2lEX3);
		if(CQR6yHeCJz.isMovablePos(CQ4Vweo2D, CQR6yHeCJz.getYPos()))
			sq_setCurrentAxisPos(CQR6yHeCJz, 0, CQ4Vweo2D);
		
		local CQQD5Avp8MN = (CQR6yHeCJz.getVar("pos").get_vector(2)*sq_SinTable(sq_GetUniformVelocity(90, 180, CQE75kK, CQjTe2lEX3))).tointeger();
		sq_setCurrentAxisPos(CQR6yHeCJz, 2, CQQD5Avp8MN);
		
		if(CQR6yHeCJz.getZPos() == 0 && CQiC94T == 6 && CQR6yHeCJz.isMyControlObject())
			CQR6yHeCJz.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onKeyFrameFlag_RollingVulkan(CQPMifPBt, CQ9HMUwA4zZ)
{
	if (!CQPMifPBt) return false;
	local CQtauajW = sq_GetSkillLevel(CQPMifPBt, SKILL_ROLLINGVULKAN);
	switch(CQ9HMUwA4zZ)
	{
	case 402:
		if(CQPMifPBt.isMyControlObject())
		{
		}
		return true;
	}
	return true;
}

function onProcCon_RollingVulkan(CQBefZM8A5)
{
	if(!CQBefZM8A5) return;
	local CQvcS9y = CQBefZM8A5.getSkillSubState();
	
	switch(CQvcS9y)
	{
	case 2:
	case 6:
		local CQDfYbxIo = CQBefZM8A5.getVar("RollingVulkanNum").get_vector(0);	
		if(CQDfYbxIo < 1) break;
		CQBefZM8A5.setSkillCommandEnable(SKILL_ROLLINGVULKAN, true);
		local CQR1Co5lB3I = CQBefZM8A5.sq_IsEnterSkill(SKILL_ROLLINGVULKAN);
		sq_SetKeyxEnable(CQBefZM8A5, E_ATTACK_COMMAND, true);
		if(CQR1Co5lB3I != -1 || sq_IsEnterCommand(CQBefZM8A5, E_ATTACK_COMMAND))
		{
			CQBefZM8A5.sq_IntVectClear();
			CQBefZM8A5.sq_IntVectPush(3);
			CQBefZM8A5.sq_IntVectPush(CQDfYbxIo);
			CQBefZM8A5.sq_AddSetStatePacket(STATE_ROLLINGVULKAN, STATE_PRIORITY_IGNORE_FORCE, true);
			break;
		}
		
		break;
	}
}


function po_setCustomData_RollingVulkan(CQiJrKJ5, CQ1s76iKHo)
{
	local CQUrrcY = CQ1s76iKHo.readDword();			
	if(CQUrrcY == 1)
	{
		local CQHY7uCjI = sq_GetCustomAttackInfo(CQiJrKJ5, 15);
		sq_SetCurrentAttackBonusRate(CQHY7uCjI, CQ1s76iKHo.readDword());
		sq_SetCurrentAttackInfo(CQiJrKJ5, CQHY7uCjI);
		
		CQiJrKJ5.getVar().push_vector(CQ1s76iKHo.readDword());	
		CQiJrKJ5.getVar().setFloat(0, CQ1s76iKHo.readFloat());	

		if(CQiJrKJ5.isMyControlObject())
			CQiJrKJ5.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		
	}
	else if(CQUrrcY == 0)
	{
		
	}
	
    
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_ROLLINGVULKAN, po_setCustomData_RollingVulkan);


function po_setState_RollingVulkan(CQjgsGsJ3Sr, CQE3T4mp, CQ44KzRnZc)
{
	local CQlZqWV = CQjgsGsJ3Sr.getVar().get_vector(0);
    switch(CQE3T4mp)
    {
    case 10:
		setCurrentAnimationFromCutomIndex(CQjgsGsJ3Sr, 22);
		CQjgsGsJ3Sr.setCustomRotate(true, sq_ToRadian(CQjgsGsJ3Sr.getVar().getFloat(0)));
		CQjgsGsJ3Sr.sq_SetMoveParticle( "particle/stright.ptl", 0.0, -CQjgsGsJ3Sr.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQjgsGsJ3Sr, 0, 1500);
        break;
    case 11:
		CQjgsGsJ3Sr.sq_RemoveMoveParticle();
		local CQIP2DIFS7S = sq_CreateAnimation("", "passiveobject/changqing_751675335_new/demoniclancer/animation/rollingvulkan/rollingvulkan_projectile03_hit01.ani");
		sq_SetfRotateAngle(CQIP2DIFS7S, sq_ToRadian(-70.0));
		CQjgsGsJ3Sr.setCurrentAnimation(CQIP2DIFS7S);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_ROLLINGVULKAN, po_setState_RollingVulkan);


function po_onEndCurrentAni_RollingVulkan(CQ7yo2Ty)
{
    local CQrn2k3fqs = CQ7yo2Ty.getState();
    switch(CQrn2k3fqs)
    {
    case 11:
        if(CQ7yo2Ty.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQ7yo2Ty);
        break;
    default:
        if(CQ7yo2Ty.isMyControlObject())
            CQ7yo2Ty.addSetStatePacket(CQrn2k3fqs + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_ROLLINGVULKAN, po_onEndCurrentAni_RollingVulkan);


function po_procAppend_RollingVulkan(CQCjoeF)
{
	
    local CQc5gPtAx = CQCjoeF.getState();
    switch(CQc5gPtAx)
    {
    case 10:
        if(CQCjoeF.getZPos() == 0 && CQCjoeF.isMyControlObject())
			CQCjoeF.addSetStatePacket(CQc5gPtAx + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_ROLLINGVULKAN, po_procAppend_RollingVulkan);


