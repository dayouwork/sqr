
function checkExecutableSkill_Diffusion(CQI2c4wGD)
{
	if (!CQI2c4wGD) return false;
	local CQjFEGU = CQI2c4wGD.sq_IsUseSkill(SKILL_DIFFUSION);
	
	if (CQjFEGU)
	{
		CQI2c4wGD.sq_IntVectClear();
		CQI2c4wGD.sq_IntVectPush(CQI2c4wGD.getState() == 6 ? 20:0);
		CQI2c4wGD.sq_AddSetStatePacket(STATE_DIFFUSION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Diffusion(CQFfgwIMUL)
{
	if (!CQFfgwIMUL) return false;
	return true;
}

function onEndCurrentAni_Diffusion(CQg1FPq)
{
	if(!CQg1FPq) return;
	if(!CQg1FPq.isMyControlObject()) return;
	if(CQg1FPq.getSkillSubState() == 20)
	{
		CQg1FPq.sq_IntVectClear();
		CQg1FPq.sq_IntVectPush(1);
		CQg1FPq.sq_IntVectPush(0);
		CQg1FPq.sq_IntVectPush(0);
		CQg1FPq.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	else
		CQg1FPq.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProc_Diffusion(CQoJbBgvl)
{
	if(!CQoJbBgvl) return;
	local CQJsBgBd = CQoJbBgvl.getSkillSubState();
	switch(CQJsBgBd)
	{
	case 1:
		local CQkWtqOSdh = sq_GetCurrentFrameIndex(CQoJbBgvl);
		local CQav9sQ = CQoJbBgvl.getVar("pos").get_vector(0);
		local CQ5gPC4xJ = CQoJbBgvl.getVar("pos").get_vector(1);
		local CQw39dGCvRD = sq_GetCurrentAnimation(CQoJbBgvl);
		local CQZLOnyO = CQw39dGCvRD.getDelaySum(false);
		local CQzOzExwhS = CQoJbBgvl.sq_GetStateTimer();
		
		local CQOtZL5 = sq_GetUniformVelocity(CQav9sQ, CQ5gPC4xJ, CQzOzExwhS, CQZLOnyO);
		if(CQoJbBgvl.isMovablePos(CQOtZL5, CQoJbBgvl.getYPos()))
			sq_setCurrentAxisPos(CQoJbBgvl, 0, CQOtZL5);
		local CQ8bw8HLX = (50*sq_SinTable(sq_GetUniformVelocity(0, 90, CQzOzExwhS, CQw39dGCvRD.getDelaySum(0, 2)))).tointeger();
		if(CQkWtqOSdh > 2)
			CQ8bw8HLX = (50*sq_SinTable(sq_GetUniformVelocity(90, 180, CQzOzExwhS - CQw39dGCvRD.getDelaySum(0, 2), CQw39dGCvRD.getDelaySum(3, 5)))).tointeger();
		sq_setCurrentAxisPos(CQoJbBgvl, 2, CQ8bw8HLX);
		break;
	}
}

function onKeyFrameFlag_Diffusion(CQWh5vnEmXu, CQVjEidk)
{
	if (!CQWh5vnEmXu) return false;
	local CQY5jJX38e = sq_GetSkillLevel(CQWh5vnEmXu, SKILL_DIFFUSION);
	local CQSXE6a = CQWh5vnEmXu.getSkillSubState();
	switch(CQVjEidk)
	{
	case 410:	
		if(CQWh5vnEmXu.isMyControlObject())
		{
			CQWh5vnEmXu.sq_StartWrite();
			CQWh5vnEmXu.sq_WriteDword(SKILL_DIFFUSION);
			CQWh5vnEmXu.sq_WriteDword(0);
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetBonusRateWithPassive(SKILL_DIFFUSION, STATE_DIFFUSION, 2,1.0));	
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetBonusRateWithPassive(SKILL_DIFFUSION, STATE_DIFFUSION, 0,1.0));	
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetIntData(SKILL_DIFFUSION, 9));						
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetLevelData(SKILL_DIFFUSION, 1, CQY5jJX38e));		
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetIntData(SKILL_DIFFUSION, 0));						
			CQWh5vnEmXu.sq_WriteFloat(CQSXE6a > 19 ? -45.0:-16.0);		
			CQWh5vnEmXu.sq_SendCreatePassiveObjectPacket(24384, 0, 58, 0, 98);
		}
		break;
	case 403:	
		if(CQWh5vnEmXu.isMyControlObject())
		{
			CQWh5vnEmXu.sq_StartWrite();
			CQWh5vnEmXu.sq_WriteDword(SKILL_DIFFUSION);
			CQWh5vnEmXu.sq_WriteDword(0);
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetBonusRateWithPassive(SKILL_DIFFUSION, STATE_DIFFUSION, 2,1.0));	
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetBonusRateWithPassive(SKILL_DIFFUSION, STATE_DIFFUSION, 0,1.0));	
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetIntData(SKILL_DIFFUSION, 9));						
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetLevelData(SKILL_DIFFUSION, 1, CQY5jJX38e));		
			CQWh5vnEmXu.sq_WriteDword(CQWh5vnEmXu.sq_GetIntData(SKILL_DIFFUSION, 0));						
			CQWh5vnEmXu.sq_WriteFloat(CQSXE6a > 19 ? -45.0:-16.0);		
			CQWh5vnEmXu.sq_SendCreatePassiveObjectPacket(24384, 0, 58, 0, 58);
		}
		break;
	}
	return true;
}


function po_setCustomData_Diffusion(CQfAjxmUM, CQuuHyRgrqb)
{
	local CQMmnFSG = CQfAjxmUM.getTopCharacter();
	CQMmnFSG = sq_GetCNRDObjectToCharacter(CQMmnFSG);
	if(!CQMmnFSG) 
	{
		if(CQfAjxmUM.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQfAjxmUM);
		return;
	}
	local CQnTM3rugh = CQuuHyRgrqb.readDword();			
	local CQG7ulT = CQuuHyRgrqb.readDword();			
	local CQhVfr2N4 = CQuuHyRgrqb.readDword();			
	local CQqDASDAnRR = sq_GetCustomAttackInfo(CQfAjxmUM, 116);	
	sq_SetCurrentAttackBonusRate(CQqDASDAnRR, CQG7ulT);
	sq_SetCurrentAttackInfo(CQfAjxmUM, CQqDASDAnRR);
	CQqDASDAnRR = sq_GetCustomAttackInfo(CQfAjxmUM, 117);			
	sq_SetCurrentAttackBonusRate(CQqDASDAnRR, CQhVfr2N4);

	CQfAjxmUM.getVar().push_vector(CQuuHyRgrqb.readDword());	
	CQfAjxmUM.getVar().push_vector(CQuuHyRgrqb.readDword());	
	CQfAjxmUM.getVar().push_vector(CQuuHyRgrqb.readDword());	
	CQfAjxmUM.getVar().push_vector(CQhVfr2N4);					
	
	local CQKod1WWCy = sq_GetIntData(CQMmnFSG, SKILL_ENCROACH, 0)*0.001;			
	CQfAjxmUM.getVar("encroach10").setInt(0, (CQG7ulT*CQKod1WWCy).tointeger());		
	CQfAjxmUM.getVar("encroach11").setInt(0, (CQhVfr2N4*CQKod1WWCy).tointeger());		
	CQfAjxmUM.getVar("encroach12").setInt(0, (CQhVfr2N4*CQKod1WWCy).tointeger());		
	
	CQfAjxmUM.getVar("bonus").push_vector(0);
	local CQTqAj7 = CQuuHyRgrqb.readFloat();
	CQfAjxmUM.getVar().setFloat(0, CQTqAj7);
	CQfAjxmUM.setCustomRotate(true, sq_ToRadian(40.0 + CQTqAj7));
		
	if(CQfAjxmUM.isMyControlObject())	
		CQfAjxmUM.addSetStatePacket(CQnTM3rugh == 0 ? 10:20, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DIFFUSION, po_setCustomData_Diffusion);


function po_setState_Diffusion(CQslcwKXo, CQ68CPpI9Wm, CQeBeBbz)
{
	local CQXF6g9617 = CQslcwKXo.getTopCharacter();
	CQXF6g9617 = sq_GetCNRDObjectToCharacter(CQXF6g9617);
	if(!CQXF6g9617) 
	{
		if(CQslcwKXo.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQslcwKXo);
		return;
	}
	local CQxpsmZ = CQslcwKXo.getVar().getFloat(0);
	local CQPQTsQQI = {
		[-16.0] = [ANI_9_DARKLANCERWEAPON_BODY, ANI_9_DARKLANCERWEAPON_BODY1],
		[-45.0] = [ANI_9_DARKLANCERWEAPON45_BODY2, ANI_9_DARKLANCERWEAPON45_BODY1],
		[0.0] = [ANI_9_DARKLANCERWEAPONSTRIGHT_BODY, ANI_9_DARKLANCERWEAPONSTRIGHT_BODY],
		[-10.0] = [ANI_9_DARKLANCERWEAPON45_BODY3, ANI_9_DARKLANCERWEAPON45_BODY3]
	};
    switch(CQ68CPpI9Wm)
    {
    case 10:	
		local CQ9wsChkhkU = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQPQTsQQI.rawin(CQxpsmZ))
			CQ9wsChkhkU = CQPQTsQQI[CQxpsmZ][0];
		local CQtckdNJ = sq_GetCustomAni(CQXF6g9617, CQ9wsChkhkU);
		sq_Rewind(CQtckdNJ);
		sq_ClearAttackBox(CQtckdNJ);		
		sq_AddAttackBox(CQtckdNJ, -165, -24, 72, 120, 48, 55);
		sq_AddAttackBox(CQtckdNJ, -119, -24, 30, 125, 48, 54);
		sq_AddAttackBox(CQtckdNJ, -80, -24, -20, 130, 48, 65);
		sq_AddAttackBox(CQtckdNJ, -210, -24, 117, 105, 48, 52);
		CQslcwKXo.setCurrentAnimation(CQtckdNJ);
		CQslcwKXo.sq_SetMoveParticle("particle/stright.ptl", 0.0, CQslcwKXo.getVar().getFloat(0));
		sq_SetSpeedToMoveParticle(CQslcwKXo, 0, 2500);
		
		destroyObjectByVar(CQslcwKXo, "Pool");
		local CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionline.ani", 0, 0, 0);
		CQVfJnPpZH.setCustomRotate(true, sq_ToRadian(CQxpsmZ));
		CQslcwKXo.getVar("Pool").push_obj_vector(CQVfJnPpZH);
		
        break;
    case 11:
		sq_SetCurrentAttackInfoFromCustomIndex(CQslcwKXo, 117);
		CQslcwKXo.setTimeEvent(0, CQslcwKXo.getVar().get_vector(0), 0, false);
		CQslcwKXo.sq_RemoveMoveParticle();
		CQslcwKXo.getVar("time").push_vector(sq_GetObjectTime(CQslcwKXo));
		
		local CQ9wsChkhkU = ANI_9_DARKLANCERWEAPON_BODY;	
		if(CQPQTsQQI.rawin(CQxpsmZ))
			CQ9wsChkhkU = CQPQTsQQI[CQxpsmZ][1];
		local CQtckdNJ = sq_GetCustomAni(CQXF6g9617, CQ9wsChkhkU);
		sq_ClearAttackBox(CQtckdNJ);		
		sq_AddAttackBox(CQtckdNJ, -108, -40, -40, 145, 80, 80);
		sq_Rewind(CQtckdNJ);
		CQslcwKXo.setCurrentAnimation(CQtckdNJ);
		
		destroyObjectByVar(CQslcwKXo, "Pool");
		local CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "passiveobject/changqing_751675335_new/demoniclancer/animation/diffusion/holdeffectfloor_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQslcwKXo.getVar("Pool").push_obj_vector(CQVfJnPpZH);
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusione_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionlanceaa_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionlanceba_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionlanceca_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/holdeffectback_00.ani", 0, -1, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/holdeffectfront_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQslcwKXo.sq_PlaySound("DIFFUSION_FUZZ");
		
		if(!CQslcwKXo.isMyControlObject()) break;
		sq_flashScreen(CQslcwKXo,0, 60, 180, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQslcwKXo, 3, 180);
        break;
    case 12:
		sq_SetCurrentAttackInfoFromCustomIndex(CQslcwKXo, 117);
		CQslcwKXo.setTimeEvent(0, CQslcwKXo.getVar().get_vector(0), 0, false);
		destroyObjectByVar(CQslcwKXo, "Pool");
		CQslcwKXo.sq_RemoveMoveParticle();
		CQslcwKXo.getVar("time").push_vector(sq_GetObjectTime(CQslcwKXo));
		
		local CQtckdNJ = sq_GetCustomAni(CQXF6g9617, CQxpsmZ == -16.0 ? ANI_9_DARKLANCERWEAPON_BODY1:ANI_9_DARKLANCERWEAPON_BODY);
		sq_ClearAttackBox(CQtckdNJ);		
		sq_AddAttackBox(CQtckdNJ, -108, -40, -40, 200, 100, 100);
		sq_Rewind(CQtckdNJ);
		CQslcwKXo.setCurrentAnimation(CQtckdNJ);
		
		local CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "passiveobject/changqing_751675335_new/demoniclancer/animation/diffusion/diffusionb_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH.setCustomRotate(true, sq_ToRadian(CQxpsmZ));
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionlanceba_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH.setCustomRotate(true, sq_ToRadian(CQxpsmZ));
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionlanceca_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH.setCustomRotate(true, sq_ToRadian(CQxpsmZ));
		CQVfJnPpZH = sq_AddDrawOnlyAniFromParent(CQslcwKXo, "character/demoniclancer/effect/animation/diffusion/diffusionlanceaa_00.ani", 0, 0, 0);
		sq_moveWithParent(CQslcwKXo, CQVfJnPpZH);
		CQVfJnPpZH.setCustomRotate(true, sq_ToRadian(CQxpsmZ));
		
		CQslcwKXo.sq_PlaySound("DIFFUSION_FUZZ");
		if(!CQslcwKXo.isMyControlObject()) break;
		sq_flashScreen(CQslcwKXo,0, 60, 180, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQslcwKXo, 10, 180);
        break;
    case 20:	
		CQslcwKXo.setTimeEvent(1, 100, 1, false);
		
		for(local CQnRRJ6BeVX = 0; CQnRRJ6BeVX < CQslcwKXo.getVar("damager").get_obj_vector_size(); CQnRRJ6BeVX++)
		{
			local CQG2D5JA = CQslcwKXo.getVar("damager").get_obj_vector(CQnRRJ6BeVX);
			CQG2D5JA = sq_GetCNRDObjectToCollisionObject(CQG2D5JA);
			if(!CQG2D5JA) continue;
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQG2D5JA, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
			{
				local CQhKYxiYRr = CNSquirrelAppendage.sq_GetAppendage(CQG2D5JA, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut")
				local CQqIVyf = CQhKYxiYRr.getVar("Diffusion").getInt(0);
				local CQKWWFCX47d = sq_GetCurrentAttackInfo(CQslcwKXo);
				sq_SetCurrentAttackBonusRate(CQKWWFCX47d, CQqIVyf);
				local CQTv83sr = CQG2D5JA.getCurrentAnimation() ? sq_GetHeightObject(CQG2D5JA)/2:20;
				if(CQG2D5JA.isInDamagableState(CQslcwKXo))
					sq_SendHitObjectPacket(CQslcwKXo,CQG2D5JA,0,0, CQTv83sr);
			}
		}
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DIFFUSION, po_setState_Diffusion);


function po_onTimeEvent_Diffusion(CQsgOlqlXL, CQ647rg, CQeZISBsD)
{
    switch(CQ647rg)
    {
    case 0:
		CQsgOlqlXL.resetHitObjectList();
        break;
    case 1:
		if(CQsgOlqlXL.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQsgOlqlXL);
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DIFFUSION, po_onTimeEvent_Diffusion);


function po_onEndCurrentAni_Diffusion(CQXPlMWq8HB)
{
    local CQxALjl4 = CQXPlMWq8HB.getState();
    switch(CQxALjl4)
    {
    case 20:
        if(CQXPlMWq8HB.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQXPlMWq8HB);
        break;
    default:
        if(CQXPlMWq8HB.isMyControlObject())
            CQXPlMWq8HB.addSetStatePacket(CQxALjl4 + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DIFFUSION, po_onEndCurrentAni_Diffusion);


function po_procAppend_Diffusion(CQPuQw3JMi)
{
    local CQ9U3OF = CQPuQw3JMi.getState();
    switch(CQ9U3OF)
    {
    case 10:
        if(CQPuQw3JMi.getZPos() == 0 && CQPuQw3JMi.isMyControlObject())
			CQPuQw3JMi.addSetStatePacket(CQ9U3OF + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
    case 12:
		 if(CQPuQw3JMi.isMyControlObject() && (sq_GetObjectTime(CQPuQw3JMi) - CQPuQw3JMi.getVar("time").get_vector(0)) > CQPuQw3JMi.getVar().get_vector(1))
			CQPuQw3JMi.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DIFFUSION, po_procAppend_Diffusion);


function po_onAttack_Diffusion(CQtkpBths, CQB6hgz1gyS, CQvCpmLF, CQDShsEb59)
{
	local CQRiFXn = CQtkpBths.getState();
	onAttack_AddEncroach_2(CQtkpBths, CQB6hgz1gyS, CQvCpmLF, CQDShsEb59, CQtkpBths.getVar("encroach" + CQRiFXn.tostring()).getInt(0));	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQB6hgz1gyS, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut"))
	{
		local CQimbddBA = CNSquirrelAppendage.sq_GetAppendage(CQB6hgz1gyS, "character/demoniclancer/4_darklancer/encroach/ap_encroath.nut")
		local CQ1TNnXtTlu = CQimbddBA.getTimer();					
		CQ1TNnXtTlu.Reset();
		CQ1TNnXtTlu.Start(10000,0);
		local CQU7ypac = CQimbddBA.getVar("Diffusion").getInt(0);
		CQimbddBA.getVar("Diffusion").setInt(0, CQU7ypac + CQtkpBths.getVar().get_vector(3));
	}
    switch(CQRiFXn)
    {
    case 10:
		if(CQtkpBths.getZPos() != 0 && CQtkpBths.isMyControlObject())
			CQtkpBths.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 11:
    case 12:
		if(!CQB6hgz1gyS.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQtkpBths,CQB6hgz1gyS) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQB6hgz1gyS, "character/demoniclancer/4_darklancer/diffusion/ap_diffusion.nut"))
		{
			local CQHB9LjVBK = CNSquirrelAppendage.sq_AppendAppendage(CQB6hgz1gyS, CQtkpBths, SKILL_DIFFUSION, false, "character/demoniclancer/4_darklancer/diffusion/ap_diffusion.nut", true);				 
			if(CQHB9LjVBK) 
			{
				sq_HoldAndDelayDie(CQB6hgz1gyS, CQtkpBths, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQHB9LjVBK);
				CQtkpBths.getVar("damager").push_obj_vector(CQB6hgz1gyS);
			}
		}
        break;
    }
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DIFFUSION, po_onAttack_Diffusion);
