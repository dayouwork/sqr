
function checkExecutableSkill_HelixSpear(CQpS6eRU)
{
	if (!CQpS6eRU) return false;
	local CQ3isAVgGO = CQpS6eRU.sq_IsUseSkill(SKILL_HELIXSPEAR);
	
	if (CQ3isAVgGO)
	{
		CQpS6eRU.sq_IntVectClear();
		CQpS6eRU.sq_IntVectPush(CQpS6eRU.getState() == 6 ? 20:0);
		CQpS6eRU.sq_AddSetStatePacket(STATE_HELIXSPEAR, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_HelixSpear(CQqm6NI)
{
	if (!CQqm6NI) return false;
	return true;
}

function onSetState_HelixSpear(CQKTshqus, CQT7kq2v2sp, CQsVJIDd, CQXDmVWSZm)
{
	if(!CQKTshqus) return;
	local CQxo2flWj = CQKTshqus.sq_GetVectorData(CQsVJIDd, 0);
	CQKTshqus.setSkillSubState(CQxo2flWj);
	local CQPqiU3xS2L = sq_GetSkillLevel(CQKTshqus, SKILL_HELIXSPEAR);

	CQKTshqus.sq_StopMove();
	switch(CQxo2flWj)
	{
	case 0:
		CQKTshqus.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HELIXSPEAR][0]);
		break;
	case 1:
		CQKTshqus.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HELIXSPEAR][1]);
		CQKTshqus.getVar("pos").clear_vector();
		CQKTshqus.getVar("pos").push_vector(CQKTshqus.getXPos());
		CQKTshqus.getVar("pos").push_vector(sq_GetDistancePos(CQKTshqus.getXPos(), CQKTshqus.getDirection(), CQKTshqus.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQKTshqus.getDirection()) ? -280:-200));
		break;
	case 20:
		CQKTshqus.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_HELIXSPEAR][2]);
		break;
	}
	CQKTshqus.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_HelixSpear(CQ9lRaFC)
{
	if(!CQ9lRaFC) return;
	if(!CQ9lRaFC.isMyControlObject()) return;
	if(CQ9lRaFC.getSkillSubState() == 20)
	{
		CQ9lRaFC.sq_IntVectClear();
		CQ9lRaFC.sq_IntVectPush(1);
		CQ9lRaFC.sq_IntVectPush(0);
		CQ9lRaFC.sq_IntVectPush(0);
		CQ9lRaFC.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else
		CQ9lRaFC.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProc_HelixSpear(CQt8iZbImi)
{
	if(!CQt8iZbImi) return;
	local CQBBR99 = CQt8iZbImi.getSkillSubState();
	switch(CQBBR99)
	{
	case 1:
		local CQvFDvZ6z = sq_GetCurrentFrameIndex(CQt8iZbImi);
		local CQDHYoEKEAs = CQt8iZbImi.getVar("pos").get_vector(0);
		local CQRaVKnQ = CQt8iZbImi.getVar("pos").get_vector(1);
		local CQueW6dkr = sq_GetCurrentAnimation(CQt8iZbImi);
		local CQMc8cP33Ov = CQueW6dkr.getDelaySum(false);
		local CQnfOSwp = CQt8iZbImi.sq_GetStateTimer();
		
		local CQG17MjUPl = sq_GetUniformVelocity(CQDHYoEKEAs, CQRaVKnQ, CQnfOSwp, CQMc8cP33Ov);
		if(CQt8iZbImi.isMovablePos(CQG17MjUPl, CQt8iZbImi.getYPos()))
			sq_setCurrentAxisPos(CQt8iZbImi, 0, CQG17MjUPl);
		local CQhJIjM = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQnfOSwp, CQueW6dkr.getDelaySum(0, 2)))).tointeger();
		if(CQvFDvZ6z > 2)
			CQhJIjM = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQnfOSwp - CQueW6dkr.getDelaySum(0, 2), CQueW6dkr.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQt8iZbImi, 2, CQhJIjM);
		break;
	}
}

function onKeyFrameFlag_HelixSpear(CQpslwSFi, CQ3rLOruVmf)
{
	if (!CQpslwSFi) return false;
	local CQqYQB6v = sq_GetSkillLevel(CQpslwSFi, SKILL_HELIXSPEAR);
	local CQKR3RJBF2 = CQpslwSFi.getSkillSubState();
	
	switch(CQ3rLOruVmf)
	{
	case 406:	
		if(CQpslwSFi.isMyControlObject())
		{
			local CQT2pmi = CQpslwSFi.sq_GetIntData(SKILL_HELIXSPEAR, 14);		
			CQpslwSFi.sq_StartWrite();
			CQpslwSFi.sq_WriteDword(SKILL_HELIXSPEAR);
			CQpslwSFi.sq_WriteDword(0);
			CQpslwSFi.sq_WriteDword(CQpslwSFi.sq_GetBonusRateWithPassive(SKILL_HELIXSPEAR, STATE_HELIXSPEAR, 0,1.0));
			CQpslwSFi.sq_WriteDword(CQT2pmi);
			CQpslwSFi.sq_WriteDword(CQpslwSFi.sq_GetIntData(SKILL_HELIXSPEAR, 0));		
			CQpslwSFi.sq_WriteFloat(0.0);		
			CQpslwSFi.sq_SendCreatePassiveObjectPacket(24384, 0, 80, 1, 78);
		}
		break;
	case 403:
		if(CQpslwSFi.isMyControlObject())
		{
			local CQT2pmi = CQpslwSFi.sq_GetIntData(SKILL_HELIXSPEAR, 14);		
			CQpslwSFi.sq_StartWrite();
			CQpslwSFi.sq_WriteDword(SKILL_HELIXSPEAR);
			CQpslwSFi.sq_WriteDword(1);
			CQpslwSFi.sq_WriteDword(CQpslwSFi.sq_GetBonusRateWithPassive(SKILL_HELIXSPEAR, STATE_HELIXSPEAR, 0,1.0));
			CQpslwSFi.sq_WriteDword(CQT2pmi);
			CQpslwSFi.sq_WriteDword(CQpslwSFi.sq_GetIntData(SKILL_HELIXSPEAR, 0));		
			CQpslwSFi.sq_WriteFloat(CQKR3RJBF2 > 19 ? -45.0:-16.0);		
			CQpslwSFi.sq_SendCreatePassiveObjectPacket(24384, 0, 90, 0, 55);
		}
		break;
	}
	return true;
}


function po_setState_HelixSpear(CQXIpX78, CQxWgdKXWv, CQPbFnm)
{
	local CQ9hbpRzh = CQXIpX78.getTopCharacter();
	CQ9hbpRzh = sq_GetCNRDObjectToCharacter(CQ9hbpRzh);
	if(!CQ9hbpRzh) 
	{
		if(CQXIpX78.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQXIpX78);
		return;
	}
	local CQt4NLB5Axh = CQXIpX78.getVar().getFloat(0);
	local CQB5y7Os = {
		[-16.0] = [ANI_9_DARKLANCERWEAPON_BODY, ANI_9_DARKLANCERWEAPON_BODY1],
		[-45.0] = [ANI_9_DARKLANCERWEAPON45_BODY2, ANI_9_DARKLANCERWEAPON45_BODY1],
		[0.0] = [ANI_9_DARKLANCERWEAPONSTRIGHT_BODY, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY]
	};
	switch(CQxWgdKXWv)
	{
	case 20:
		local CQvX9YQQm6 = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQB5y7Os.rawin(CQt4NLB5Axh))
			CQvX9YQQm6 = CQB5y7Os[CQt4NLB5Axh][0];
		local CQDAPih = sq_GetCustomAni(CQ9hbpRzh, CQvX9YQQm6);
		sq_Rewind(CQDAPih);
		sq_ClearAttackBox(CQDAPih);		
		sq_AddAttackBox(CQDAPih, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQDAPih, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQDAPih, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQDAPih, -210, -24, 117, 105, 48, 52);
		CQXIpX78.setCurrentAnimation(CQDAPih);
		CQXIpX78.sq_SetMoveParticle("particle/stright.ptl", 0.0, 0.0);
		sq_SetSpeedToMoveParticle(CQXIpX78, 0, 2500);
		
		sq_moveWithParent(CQXIpX78, sq_AddDrawOnlyAniFromParent(CQXIpX78, "character/demoniclancer/effect/animation/helixspear/twistspearback.ani", 0 , -1,0));
		sq_moveWithParent(CQXIpX78, sq_AddDrawOnlyAniFromParent(CQXIpX78, "character/demoniclancer/effect/animation/helixspear/twistspearfront.ani", 0 , 0,0));
		sq_moveWithParent(CQXIpX78, sq_AddDrawOnlyAniFromParent(CQXIpX78, "character/demoniclancer/effect/animation/helixspear/twistspeartail01.ani", 0 , 0,0));
		sq_moveWithParent(CQXIpX78, sq_AddDrawOnlyAniFromParent(CQXIpX78, "character/demoniclancer/effect/animation/helixspear/twistspeartail02.ani", 0 , 0,0));
		break;
    case 10:
		local CQvX9YQQm6 = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQB5y7Os.rawin(CQt4NLB5Axh))
			CQvX9YQQm6 = CQB5y7Os[CQt4NLB5Axh][1];
		local CQDAPih = sq_GetCustomAni(CQ9hbpRzh, CQvX9YQQm6);
		sq_Rewind(CQDAPih);
		sq_ClearAttackBox(CQDAPih);		
		sq_AddAttackBox(CQDAPih, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQDAPih, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQDAPih, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQDAPih, -210, -24, 117, 105, 48, 52);
		CQXIpX78.setCurrentAnimation(CQDAPih);
		CQXIpX78.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQXIpX78.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQXIpX78, 0, 2500);
		
		local CQ1kxxzn = sq_AddDrawOnlyAniFromParent(CQXIpX78, "character/demoniclancer/effect/animation/helixspear/twistspearback.ani", 0 , -1,0);
		sq_moveWithParent(CQXIpX78, CQ1kxxzn);
		CQ1kxxzn.setCustomRotate(true, sq_ToRadian(CQXIpX78.getVar().getFloat(0)));
		CQXIpX78.getVar("pool").push_obj_vector(CQ1kxxzn);
		local CQU6Zt41ep = [
			"character/demoniclancer/effect/animation/helixspear/twistspearfront.ani",
			"character/demoniclancer/effect/animation/helixspear/twistspeartail01.ani", 
			"character/demoniclancer/effect/animation/helixspear/twistspeartail02.ani"
		];
		foreach(path in CQU6Zt41ep)
		{
			CQ1kxxzn = sq_AddDrawOnlyAniFromParent(CQXIpX78, path, 0 , 0,0);
			sq_moveWithParent(CQXIpX78, CQ1kxxzn);
			CQ1kxxzn.setCustomRotate(true, sq_ToRadian(CQXIpX78.getVar().getFloat(0)));
			CQXIpX78.getVar("pool").push_obj_vector(CQ1kxxzn);
		}
		break;
	case 11:
		destroyObjectByVar(CQXIpX78, "pool");
		CQXIpX78.stopTimeEvent(0);
		CQXIpX78.sq_RemoveMoveParticle();
		CQXIpX78.getVar("time").push_vector(sq_GetObjectTime(CQXIpX78));
		
		local CQDAPih = sq_GetCustomAni(CQ9hbpRzh, ANI_9_RISINGLANCERPICKEDWEAPON);
		sq_Rewind(CQDAPih);
		CQXIpX78.setCurrentAnimation(CQDAPih);
		
		sq_AddDrawOnlyAniFromParent(CQXIpX78, "passiveobject/changqing_751675335_new/demoniclancer/animation/helixspear/helixspearfloorhit_floorlightning01.ani", 0 , 1,0);
		sq_CreateDrawOnlyObject(CQXIpX78, "passiveobject/changqing_751675335_new/demoniclancer/animation/helixspear/helixspearfloorhit_crack_01.ani", 2, true);
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELIXSPEAR, po_setState_HelixSpear);


function po_onTimeEvent_HelixSpear(CQjS53yuv, CQEiaTdfODH, CQ4m5rXB)
{
    switch(CQEiaTdfODH)
    {
    case 0:
		CQjS53yuv.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELIXSPEAR, po_onTimeEvent_HelixSpear);


function po_onEndCurrentAni_HelixSpear(CQQlEAayuv)
{
	if(CQQlEAayuv.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQQlEAayuv);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELIXSPEAR, po_onEndCurrentAni_HelixSpear);


function po_procAppend_HelixSpear(CQL8jMU)
{
    local CQlBHjf8q = CQL8jMU.getState();
    switch(CQlBHjf8q)
    {
    case 10:
         if(CQL8jMU.isMyControlObject() && CQL8jMU.getZPos() == 0)
			CQL8jMU.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
    case 20:
         if(CQL8jMU.isMyControlObject() && (sq_GetObjectTime(CQL8jMU) - CQL8jMU.getVar("time").get_vector(0)) > 500)
			sq_SendDestroyPacketPassiveObject(CQL8jMU);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELIXSPEAR, po_procAppend_HelixSpear);


function po_onAttack_HelixSpear(CQheOr37, CQD6JTMe1, CQcQuBk, CQAwfR1ZM)
{
	local CQdxumSaraL = CQheOr37.getState();
	onAttack_AddEncroach_2(CQheOr37, CQD6JTMe1, CQcQuBk, CQAwfR1ZM, CQheOr37.getVar("encroach" + CQdxumSaraL.tostring()).getInt(0));	
    
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_HELIXSPEAR, po_onAttack_HelixSpear);
