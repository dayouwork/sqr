
function checkExecutableSkill_EarthwormHunt(CQEbJMX)
{
	if (!CQEbJMX) return false;
	local CQRdNA27RA = CQEbJMX.sq_IsUseSkill(SKILL_EARTHWORMHUNT);
	
	if (CQRdNA27RA)
	{
		CQEbJMX.sq_IntVectClear();
		CQEbJMX.sq_IntVectPush(0);
		CQEbJMX.sq_IntVectPush(CQEbJMX.getState());
		CQEbJMX.sq_AddSetStatePacket(STATE_EARTHWORMHUNT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_EarthwormHunt(CQAWOUzZ)
{
	if (!CQAWOUzZ) return false;
	return true;
}

function onSetState_EarthwormHunt(CQdvla4sfH, CQbgLXG, CQF3Q9b43ie, CQgLLb9J)
{
	if(!CQdvla4sfH) return;
	local CQoOQpZmXf = CQdvla4sfH.sq_GetVectorData(CQF3Q9b43ie, 0);
	CQdvla4sfH.setSkillSubState(CQoOQpZmXf);
	local CQ2y3KE = sq_GetSkillLevel(CQdvla4sfH, SKILL_EARTHWORMHUNT);

	CQdvla4sfH.sq_StopMove();
	switch(CQoOQpZmXf)
	{
	case 0:
		CQdvla4sfH.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_EARTHWORMHUNT][0]);
		DemonicLancerSetStaticSpeed(CQdvla4sfH);
		
		local CQmnp7n1u = CQdvla4sfH.getVar("DemonicLancerSpeedRate").getFloat(0);
		
		sq_AddDrawOnlyAniFromParent(CQdvla4sfH, "character/demoniclancer/effect/animation/earthwormhunt/readyeffect_02.ani", 0 ,0 ,0).getCurrentAnimation().setSpeedRate(CQmnp7n1u);
	
		CQdvla4sfH.getVar("pos").clear_vector();
		CQdvla4sfH.getVar("pos").push_vector(CQdvla4sfH.getXPos());
		CQdvla4sfH.getVar("pos").push_vector(sq_GetDistancePos(CQdvla4sfH.getXPos(), CQdvla4sfH.getDirection(), 100));
		CQdvla4sfH.getVar("pos").push_vector(CQdvla4sfH.getZPos());	
		CQdvla4sfH.getVar("pos").push_vector(CQdvla4sfH.getZPos() + 100);	
		if(CQdvla4sfH.sq_GetVectorData(CQF3Q9b43ie, 1) == 6)	
		{
			CQdvla4sfH.getVar("pos").set_vector(3, CQdvla4sfH.getZPos());
			CQdvla4sfH.getVar("EarthwormHuntPos").setBool(0, true);
		}
		else
			CQdvla4sfH.getVar("EarthwormHuntPos").setBool(0, false);
		break;
	case 1:
		CQdvla4sfH.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_EARTHWORMHUNT][1]);
		
		if(CQdvla4sfH.isMyControlObject())
		{
			sq_SetMyShake(CQdvla4sfH, 4, 250);	
			
			CQdvla4sfH.sq_StartWrite();
			CQdvla4sfH.sq_WriteDword(SKILL_EARTHWORMHUNT);
			CQdvla4sfH.sq_WriteDword(CQdvla4sfH.sq_GetBonusRateWithPassive(SKILL_EARTHWORMHUNT, STATE_EARTHWORMHUNT, 1,1.0));
			CQdvla4sfH.sq_WriteDword(CQdvla4sfH.sq_GetIntData(SKILL_EARTHWORMHUNT, 27));	
			CQdvla4sfH.sq_WriteDword(CQdvla4sfH.sq_GetIntData(SKILL_EARTHWORMHUNT, 1));
			CQdvla4sfH.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		}
		break;
	}
	CQdvla4sfH.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_EarthwormHunt(CQJjhYfi79z)
{
	if(!CQJjhYfi79z) return;
	if(!CQJjhYfi79z.isMyControlObject()) return;
	local CQk5GuAb = CQJjhYfi79z.getSkillSubState();
	switch(CQk5GuAb)
	{
	case 1:
		CQJjhYfi79z.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQJjhYfi79z.sq_IntVectClear();
		CQJjhYfi79z.sq_IntVectPush(CQk5GuAb + 1);
		CQJjhYfi79z.sq_AddSetStatePacket(STATE_EARTHWORMHUNT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_EarthwormHunt(CQaXnHefFZ)
{
	if(!CQaXnHefFZ) return;
	local CQ5AN4k = CQaXnHefFZ.getSkillSubState();
	switch(CQ5AN4k)
	{
	case 0:
		local CQwubz1ta = sq_GetCurrentFrameIndex(CQaXnHefFZ);
		local CQZUNtScRK7 = CQaXnHefFZ.getVar("pos").get_vector(0);
		local CQzkyDrV = CQaXnHefFZ.getVar("pos").get_vector(1);
		local CQO6926OLq = sq_GetCurrentAnimation(CQaXnHefFZ);
		
		local CQ8CPTJ = CQO6926OLq.getDelaySum(0,1);
		local CQWVxei7A = CQaXnHefFZ.sq_GetStateTimer();
		
		if(CQwubz1ta > 0 && CQwubz1ta < 3)	
		{
			local CQVDXAvL5uX = sq_GetUniformVelocity(CQZUNtScRK7, CQzkyDrV, CQWVxei7A - CQO6926OLq.getDelaySum(0,0), CQO6926OLq.getDelaySum(1,2));
			if(CQaXnHefFZ.isMovablePos(CQVDXAvL5uX, CQaXnHefFZ.getYPos()))
				sq_setCurrentAxisPos(CQaXnHefFZ, 0, CQVDXAvL5uX);
			
			local CQYoeM8w = (100*sq_SinTable(sq_GetUniformVelocity(0, 90, CQWVxei7A - CQO6926OLq.getDelaySum(0,0), CQO6926OLq.getDelaySum(1,2)))).tointeger();
			sq_setCurrentAxisPos(CQaXnHefFZ, 2, CQYoeM8w);
		}
		else if(CQwubz1ta > 2)	
		{
			local CQSQZhLTVf = CQaXnHefFZ.getVar("EarthwormHuntPos").getBool(0);
			local CQVDXAvL5uX = sq_GetUniformVelocity(CQZUNtScRK7, CQzkyDrV, CQWVxei7A - (CQSQZhLTVf ? 0:CQO6926OLq.getDelaySum(0,2)), CQO6926OLq.getDelaySum(3,4));
			if(CQaXnHefFZ.isMovablePos(CQVDXAvL5uX, CQaXnHefFZ.getYPos()))
				sq_setCurrentAxisPos(CQaXnHefFZ, 0, CQVDXAvL5uX);
			
			local CQYoeM8w = (CQaXnHefFZ.getVar("pos").get_vector(3)*sq_SinTable(sq_GetUniformVelocity(90, 180, CQWVxei7A - CQO6926OLq.getDelaySum(0,2), CQO6926OLq.getDelaySum(3,4)))).tointeger();
			sq_setCurrentAxisPos(CQaXnHefFZ, 2, CQYoeM8w);
		}
		
		break;
	}
}

function onKeyFrameFlag_EarthwormHunt(CQGNaVBm, CQhGkROhsr)
{
	if (!CQGNaVBm) return false;
	local CQpEHUQ = sq_GetSkillLevel(CQGNaVBm, SKILL_EARTHWORMHUNT);
	switch(CQhGkROhsr)
	{
	case 404:
		CQGNaVBm.getVar("pos").clear_vector();
		CQGNaVBm.getVar("pos").push_vector(CQGNaVBm.getXPos());
		CQGNaVBm.getVar("pos").push_vector(sq_GetDistancePos(CQGNaVBm.getXPos(), CQGNaVBm.getDirection(), 100));
		break;
	}
	return true;
}


function po_setCustomData_EarthwormHunt(CQ3wUahiv, CQqxHXFbZwB)
{
	local CQKdU9yN = CQqxHXFbZwB.readDword();
	sq_SetCurrentAttackInfoFromCustomIndex(CQ3wUahiv, 89);
	local CQTM1bxSyj = sq_GetCustomAttackInfo(CQ3wUahiv, 88);
	sq_SetCurrentAttackBonusRate(CQTM1bxSyj, CQKdU9yN);
	
    CQ3wUahiv.getVar().push_vector(CQKdU9yN);						
    CQ3wUahiv.getVar().push_vector(CQqxHXFbZwB.readDword());		
    CQ3wUahiv.getVar().push_vector(CQ3wUahiv.getXPos());				
    CQ3wUahiv.getVar().push_vector(CQqxHXFbZwB.readDword());		
	
    if(CQ3wUahiv.isMyControlObject())
        CQ3wUahiv.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_EARTHWORMHUNT, po_setCustomData_EarthwormHunt);


function po_setState_EarthwormHunt(CQsHuo5, CQ6afKH9m, CQeeS7uCBgS)
{
    switch(CQ6afKH9m)
    {
    case 10:
		local CQXcYcdO = CQsHuo5.getCustomAnimation(142);
        local CQxfCuXzEF = CQsHuo5.getVar().get_vector(1) / 100.0;
        CQXcYcdO.setImageRateFromOriginal(CQxfCuXzEF, CQxfCuXzEF);
        CQXcYcdO.setAutoLayerWorkAnimationAddSizeRate(CQxfCuXzEF);
        sq_SetAttackBoundingBoxSizeRate(CQXcYcdO, CQxfCuXzEF, CQxfCuXzEF, CQxfCuXzEF);
        CQsHuo5.setCurrentAnimation(CQXcYcdO);
		CQsHuo5.sq_SetMoveParticle("particle/front.ptl", 0.0, 0.0);
		sq_SetSpeedToMoveParticle(CQsHuo5, 0, 800);
		sq_AddDrawOnlyAniFromParent(CQsHuo5, "character/demoniclancer/effect/animation/earthwormhunt/crackstart_01.ani", 200, -1,0);
		
		CQsHuo5.setTimeEvent(0, 200, 0, false);
		if(CQsHuo5.isMyControlObject()) sq_SetMyShake(CQsHuo5, 3, 350);
        break;
    case 11:
		CQsHuo5.stopTimeEvent(0);
		if(CQsHuo5.isMyControlObject()) sq_SetMyShake(CQsHuo5, 9, 450);
		sq_SetCurrentAttackInfoFromCustomIndex(CQsHuo5, 88);
		CQsHuo5.sq_RemoveMoveParticle();
		local CQXcYcdO = CQsHuo5.getCustomAnimation(141);
        local CQxfCuXzEF = CQsHuo5.getVar().get_vector(1) / 100.0;
        CQXcYcdO.setImageRateFromOriginal(CQxfCuXzEF, CQxfCuXzEF);
        CQXcYcdO.setAutoLayerWorkAnimationAddSizeRate(CQxfCuXzEF);
        sq_SetAttackBoundingBoxSizeRate(CQXcYcdO, CQxfCuXzEF, CQxfCuXzEF, CQxfCuXzEF);
        CQsHuo5.setCurrentAnimation(CQXcYcdO);
		
		
		local CQWLrzfwKC = sq_CreateDrawOnlyObject(CQsHuo5, "passiveobject/changqing_751675335_new/demoniclancer/animation/earthwormhunt/disappear_00.ani", ENUM_DRAWLAYER_NORMAL, true);
        local CQVO7tV = CQWLrzfwKC.getCurrentAnimation();
		CQVO7tV.setImageRateFromOriginal(CQxfCuXzEF, CQxfCuXzEF);
        CQVO7tV.setAutoLayerWorkAnimationAddSizeRate(CQxfCuXzEF);
		
		break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_EARTHWORMHUNT, po_setState_EarthwormHunt);


function po_onTimeEvent_EarthwormHunt(CQYtsDrKP, CQSbT2TE5Zm, CQMhKk2U)
{
    switch(CQSbT2TE5Zm)
    {
    case 0:
        sq_AddDrawOnlyAniFromParent(CQYtsDrKP, "passiveobject/changqing_751675335_new/demoniclancer/animation/earthwormhunt/explosion_01.ani", 0, 0,0);
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_EARTHWORMHUNT, po_onTimeEvent_EarthwormHunt);


function po_onEndCurrentAni_EarthwormHunt(CQn4qeD)
{
    local CQGZKAWGq = CQn4qeD.getState();
    switch(CQGZKAWGq)
    {
    case 11:
        if(CQn4qeD.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQn4qeD);
        break;
    default:
        if(CQn4qeD.isMyControlObject())
            CQn4qeD.addSetStatePacket(CQGZKAWGq + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_EARTHWORMHUNT, po_onEndCurrentAni_EarthwormHunt);


function po_procAppend_EarthwormHunt(CQhPmNluFjs)
{
    local CQpy2hKR = CQhPmNluFjs.getState();
    switch(CQpy2hKR)
    {
    case 10:
		local CQ3noQoNaH = CQhPmNluFjs.getXPos();
		if(!CQhPmNluFjs.isMyControlObject()) break;
		if(abs(CQhPmNluFjs.getXPos() - CQhPmNluFjs.getVar().get_vector(2)) > CQhPmNluFjs.getVar().get_vector(3))
			CQhPmNluFjs.addSetStatePacket(CQpy2hKR + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_EARTHWORMHUNT, po_procAppend_EarthwormHunt);


function po_onAttack_EarthwormHunt(CQqjgIv, CQK5FV9YY, CQTCvfZ9LBw, CQsSBUEA)
{
	local CQ6ivahrAt = CQqjgIv.getState();
    switch(CQ6ivahrAt)
    {
    case 10:
		if(CQqjgIv.isMyControlObject())
            CQqjgIv.addSetStatePacket(CQ6ivahrAt + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(STATE_EARTHWORMHUNT, po_onAttack_EarthwormHunt);
