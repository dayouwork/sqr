
function checkExecutableSkill_Punishment(CQAPP7K62b)
{
	if (!CQAPP7K62b) return false;
	local CQle3JFEgWmvO = CQAPP7K62b.sq_IsUseSkill(SKILL_PUNISHMENT);
	
	if (CQle3JFEgWmvO)
	{
		CQAPP7K62b.sq_IntVectClear();
		CQAPP7K62b.sq_IntVectPush(0);
		CQAPP7K62b.sq_AddSetStatePacket(STATE_PUNISHMENT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Punishment(CQJLDW5qajT)
{
	if (!CQJLDW5qajT) return false;
	return true;
}

function onSetState_Punishment(CQkORSH3RoHoX, CQayS1uHWM, CQ5nYkcoLRBc, CQwjVw6hnurRay)
{
	if(!CQkORSH3RoHoX) return;
	local CQZ5WPJMAB5 = CQkORSH3RoHoX.sq_GetVectorData(CQ5nYkcoLRBc, 0);
	CQkORSH3RoHoX.setSkillSubState(CQZ5WPJMAB5);
	local CQzX8NUi6cpXs = sq_GetSkillLevel(CQkORSH3RoHoX, SKILL_PUNISHMENT);
	local CQOAIgfbot = CQkORSH3RoHoX.sq_GetIntData(SKILL_PUNISHMENT, 0);	
	local CQ8u7qVdBCSo = CQkORSH3RoHoX.getObjectManager();
	local CQWUIsISwzxQpY = CQ8u7qVdBCSo.getFieldXPos(400, ENUM_DRAWLAYER_NORMAL);
	local CQVklCqtGeL = CQ8u7qVdBCSo.getFieldYPos(300, 0, ENUM_DRAWLAYER_NORMAL);
	
	CQkORSH3RoHoX.sq_StopMove();
	switch(CQZ5WPJMAB5)
	{
	case 0:
		CQkORSH3RoHoX.sq_PlaySound("SW_PUNISHMENT");
		CQkORSH3RoHoX.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PUNISHMENT_CASTING_BODY1);
		
		CQkORSH3RoHoX.getVar("extraRate").setFloat(0, 0.0);
		changQingSetAnimationATSwordman(CQkORSH3RoHoX, "extraRate");
		
		if(CQkORSH3RoHoX.isMyControlObject())
		{
			local CQY6LfgxdZqvE = CQkORSH3RoHoX.getVar("flashobj");
			local CQSCqnDCsT = sq_flashScreen(CQkORSH3RoHoX,80,10000,240,150, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQY6LfgxdZqvE.setObject(0,CQSCqnDCsT);
			local CQfS3EWO2Ey6 = 0;
			local CQuipZlwvJ8Vuc = CQkORSH3RoHoX.sq_GetSkillLoad(SKILL_EVOLVE);
			local CQMmh836Zjs = CQkORSH3RoHoX.sq_GetLevelData(SKILL_PUNISHMENT, 2, CQzX8NUi6cpXs);
			if(CQuipZlwvJ8Vuc)
			{
				local CQnqovFLjokaU = CQuipZlwvJ8Vuc.getRemainLoadNumber();
				CQuipZlwvJ8Vuc.decreaseLoadCount(CQMmh836Zjs > CQnqovFLjokaU ? CQnqovFLjokaU:CQMmh836Zjs);
				if(CQnqovFLjokaU >= CQMmh836Zjs)
					CQnqovFLjokaU = CQMmh836Zjs;
				CQfS3EWO2Ey6 += (CQnqovFLjokaU*CQkORSH3RoHoX.sq_GetLevelData(SKILL_PUNISHMENT, 3, CQzX8NUi6cpXs)*0.1).tointeger();
			}
			CQkORSH3RoHoX.sq_StartWrite();
			CQkORSH3RoHoX.sq_WriteDword(SKILL_PUNISHMENT);
			CQkORSH3RoHoX.sq_WriteDword(0);
			CQkORSH3RoHoX.sq_WriteDword(CQkORSH3RoHoX.sq_GetBonusRateWithPassive(SKILL_PUNISHMENT, STATE_PUNISHMENT, 0,1.0 + CQfS3EWO2Ey6));	
			CQkORSH3RoHoX.sq_WriteDword(CQkORSH3RoHoX.sq_GetBonusRateWithPassive(SKILL_PUNISHMENT, STATE_PUNISHMENT, 1,1.0 + CQfS3EWO2Ey6));	
			CQkORSH3RoHoX.sq_WriteDword(CQkORSH3RoHoX.sq_GetIntData(SKILL_PUNISHMENT, 0));												
			CQkORSH3RoHoX.sq_WriteFloat(CQkORSH3RoHoX.getVar("aniSpeedRate").getFloat(0));
			CQkORSH3RoHoX.sq_SendCreatePassiveObjectPacket(24381, 0, CQOAIgfbot, 0, 0);
		}
		break;
	case 1:
		CQkORSH3RoHoX.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PUNISHMENT_ATTACK_MOTION1);
		changQingSetAnimationATSwordman(CQkORSH3RoHoX, "extraRate");
		CQkORSH3RoHoX.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_PUNISHMENTSLASH);
		CQkORSH3RoHoX.sq_SetCurrentAttackBonusRate(CQkORSH3RoHoX.sq_GetBonusRateWithPassive(SKILL_PUNISHMENT, STATE_PUNISHMENT, 0,1.0));
		CQkORSH3RoHoX.getVar("pos").clear_vector();
		CQkORSH3RoHoX.getVar("pos").push_vector(CQkORSH3RoHoX.getXPos());
		CQkORSH3RoHoX.getVar("pos").push_vector(sq_GetDistancePos(CQkORSH3RoHoX.getXPos(), CQkORSH3RoHoX.getDirection(), CQOAIgfbot));
		
		if(CQkORSH3RoHoX.isMyControlObject())
		{
			local CQpzgotaSM = sq_CreateDrawOnlyObject(CQkORSH3RoHoX, "character/swordman/effect/animation/atpunishment/punishmentwhite_bg.ani", 2, true);
			changQingSetFloatSizeATSwordman(CQpzgotaSM, CQkORSH3RoHoX.getVar("aniSpeedRate").getFloat(0));
			CQkORSH3RoHoX.getVar("flashobj").setObject(1, CQpzgotaSM);
		}
		
		break;
	case 2:
		CQkORSH3RoHoX.sq_SetCurrentAnimation(ATSWORDMAN_ANI_PUNISHMENT_FINISH_MOTION_BODY1);
		changQingSetAnimationATSwordman(CQkORSH3RoHoX, "extraRate");
		CQkORSH3RoHoX.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_PUNISHMENTFINISH);
		CQkORSH3RoHoX.sq_SetCurrentAttackBonusRate(CQkORSH3RoHoX.sq_GetBonusRateWithPassive(SKILL_PUNISHMENT, STATE_PUNISHMENT, 1,1.0));
		
		destroyObjectByVar(CQkORSH3RoHoX, "effect");
		local CQ39FJ9k7Rvvmi = sq_AddDrawOnlyAniFromParent(CQkORSH3RoHoX, "character/swordman/effect/animation/atpunishment/finish/atpunishment_finish_bottom1.ani", 0, 0, 0);
		changQingSetFloatSizeATSwordman(CQ39FJ9k7Rvvmi, CQkORSH3RoHoX.getVar("aniSpeedRate").getFloat(0));
		CQ39FJ9k7Rvvmi.setCurrentPos(CQWUIsISwzxQpY, CQVklCqtGeL, 0);
		CQkORSH3RoHoX.getVar("effect").push_obj_vector(CQ39FJ9k7Rvvmi);
			


		if(CQkORSH3RoHoX.isMyControlObject())
		{
			local CQOAIgfbot = CQkORSH3RoHoX.sq_GetIntData(SKILL_PUNISHMENT, 0);	
			local CQfS3EWO2Ey6 = 0;
			local CQuipZlwvJ8Vuc = CQkORSH3RoHoX.sq_GetSkillLoad(SKILL_EVOLVE);
			local CQMmh836Zjs = CQkORSH3RoHoX.sq_GetLevelData(SKILL_PUNISHMENT, 2, CQzX8NUi6cpXs);
			if(CQuipZlwvJ8Vuc)
			{
				local CQnqovFLjokaU = CQuipZlwvJ8Vuc.getRemainLoadNumber();
				CQuipZlwvJ8Vuc.decreaseLoadCount(CQMmh836Zjs > CQnqovFLjokaU ? CQnqovFLjokaU:CQMmh836Zjs);
				if(CQnqovFLjokaU >= CQMmh836Zjs)
					CQnqovFLjokaU = CQMmh836Zjs;
				CQfS3EWO2Ey6 += (CQnqovFLjokaU*CQkORSH3RoHoX.sq_GetLevelData(SKILL_PUNISHMENT, 3, CQzX8NUi6cpXs)*0.1).tointeger();
			}
			CQkORSH3RoHoX.sq_StartWrite();
			CQkORSH3RoHoX.sq_WriteDword(SKILL_PUNISHMENT);
			CQkORSH3RoHoX.sq_WriteDword(1);
			CQkORSH3RoHoX.sq_WriteDword(CQkORSH3RoHoX.sq_GetBonusRateWithPassive(SKILL_PUNISHMENT, STATE_PUNISHMENT, 1,1.0 + CQfS3EWO2Ey6));	
			CQkORSH3RoHoX.sq_WriteDword(CQkORSH3RoHoX.sq_GetIntData(SKILL_PUNISHMENT, 0));												
			CQkORSH3RoHoX.sq_WriteFloat(CQkORSH3RoHoX.getVar("aniSpeedRate").getFloat(0));
			CQkORSH3RoHoX.sq_SendCreatePassiveObjectPacket(24381, 0, CQOAIgfbot, 0, 70);
			local CQed9lwurzP = CQkORSH3RoHoX.getVar("flashobj").getObject(1);
			if(CQed9lwurzP) CQed9lwurzP.setValid(false);
		}
		break;
	}
}

function getScrollBasisPos_Punishment(CQXMPWjvKszbh)
{
	if (!CQXMPWjvKszbh) return;
	local CQxHzSMNbL = CQXMPWjvKszbh.getSkillSubState();

	if (CQXMPWjvKszbh.isMyControlObject())
	{
		local CQPaZ1ASPTUT = sq_GetDistancePos(CQXMPWjvKszbh.getXPos(), CQXMPWjvKszbh.getDirection(), CQXMPWjvKszbh.sq_GetIntData(SKILL_PUNISHMENT, 0));
		local CQ9ewkrWkEN9dv = CQXMPWjvKszbh.getXPos();

		if (CQxHzSMNbL == 0)	
		{
			local CQtc5wT9i2t = sq_GetCurrentAnimation(CQXMPWjvKszbh);
			local CQBfaPJCVh7Jf = CQXMPWjvKszbh.sq_GetStateTimer();
			if(sq_GetCurrentFrameIndex(CQXMPWjvKszbh) >= 4)
			{
				CQ9ewkrWkEN9dv = sq_GetUniformVelocity(CQ9ewkrWkEN9dv, CQPaZ1ASPTUT, CQBfaPJCVh7Jf - CQtc5wT9i2t.getDelaySum(0, 3), CQtc5wT9i2t.getDelaySum(4, 4));
				CQXMPWjvKszbh.sq_SetCameraScrollPosition(CQ9ewkrWkEN9dv, CQXMPWjvKszbh.getYPos(), 0); 
				return true;
			}
		}
		else
		{
			CQXMPWjvKszbh.sq_SetCameraScrollPosition(CQXMPWjvKszbh.getVar("pos").get_vector(1), CQXMPWjvKszbh.getYPos(), 0); 
			return true;
		}
	}

	return false;
}

function onEndState_Punishment(CQv2jBiIQo, CQSKEgYzGMhy)
{
	if(!CQv2jBiIQo) return;
	if(CQSKEgYzGMhy != STATE_PUNISHMENT)
	{
		if(!CQv2jBiIQo.isMovablePos(CQv2jBiIQo.getXPos(), CQv2jBiIQo.getYPos()))
			sq_SimpleMoveToNearMovablePos(CQv2jBiIQo, 700);
		
		if(!CQv2jBiIQo.isMyControlObject()) return;
		CQv2jBiIQo.getVar("extraRate").setFloat(0, 0.0);
		local CQfIjq769RFU8 = CQv2jBiIQo.getVar("flashobj").getObject(0);
		if(CQfIjq769RFU8)
		{
			local CQuOHsKKay = sq_GetCNRDObjectToFlashScreen(CQfIjq769RFU8);
			if(CQuOHsKKay)
				CQuOHsKKay.fadeOut();
		}
		local CQMtnCoQ1BX9 = CQv2jBiIQo.getVar("flashobj").getObject(1);
		if(CQMtnCoQ1BX9) CQMtnCoQ1BX9.setValid(false);
	}
}

function onEndCurrentAni_Punishment(CQnbMfRkYcQML6)
{
	if(!CQnbMfRkYcQML6) return;
	if(!CQnbMfRkYcQML6.isMyControlObject()) return;
	local CQphunVJLW2JN = CQnbMfRkYcQML6.getSkillSubState();
	switch(CQphunVJLW2JN)
	{
	case 2:
		CQnbMfRkYcQML6.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQnbMfRkYcQML6.sq_IntVectClear();
		CQnbMfRkYcQML6.sq_IntVectPush(CQphunVJLW2JN + 1);
		CQnbMfRkYcQML6.sq_AddSetStatePacket(STATE_PUNISHMENT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_Punishment(CQ34fEOphC, CQqZSLQUAzdy)
{
	if (!CQ34fEOphC) return false;
	local CQKPd8h26sOUXv = sq_GetSkillLevel(CQ34fEOphC, SKILL_PUNISHMENT);
	local CQTyAvNFmLT = CQ34fEOphC.getSkillSubState();
	local CQsncituBTJxA = CQ34fEOphC.sq_GetIntData(SKILL_PUNISHMENT, 0);	
	switch(CQTyAvNFmLT)
	{
	case 1:	
		local CQ6jCJzRzE = sq_GetCurrentFrameIndex(CQ34fEOphC);
		if(CQqZSLQUAzdy == 6)
		{
			destroyObjectByVar(CQ34fEOphC, "effect");
			local CQe5r64BE2B3 = sq_AddDrawOnlyAniFromParent(CQ34fEOphC, "character/swordman/effect/animation/atpunishment/attack/atpunishment_attack_eff2_1.ani", 0, 0, 0);
			changQingSetFloatSizeATSwordman(CQe5r64BE2B3, CQ34fEOphC.getVar("aniSpeedRate").getFloat(0));
			CQ34fEOphC.getVar("effect").push_obj_vector(CQe5r64BE2B3);
		}
		else if(CQqZSLQUAzdy == 5)
		{
			destroyObjectByVar(CQ34fEOphC, "effect");
			local CQe5r64BE2B3 = sq_AddDrawOnlyAniFromParent(CQ34fEOphC, "character/swordman/effect/animation/atpunishment/attack/atpunishment_attack_eff1.ani", 0, 0, 0);
			changQingSetFloatSizeATSwordman(CQe5r64BE2B3, CQ34fEOphC.getVar("aniSpeedRate").getFloat(0));
			CQ34fEOphC.getVar("effect").push_obj_vector(CQe5r64BE2B3);
		}
		if(CQ6jCJzRzE == 3)	
			sq_setCurrentAxisPos(CQ34fEOphC, 0, sq_GetDistancePos(CQ34fEOphC.getXPos(), CQ34fEOphC.getDirection(), CQsncituBTJxA));
		else if(CQ6jCJzRzE == 20)	
			sq_setCurrentAxisPos(CQ34fEOphC, 0, sq_GetDistancePos(CQ34fEOphC.getXPos(), CQ34fEOphC.getDirection(), -CQsncituBTJxA));
		else if(CQ6jCJzRzE == 31)	
			sq_setCurrentAxisPos(CQ34fEOphC, 0, sq_GetDistancePos(CQ34fEOphC.getXPos(), CQ34fEOphC.getDirection(), CQsncituBTJxA*2));
		else if(CQ6jCJzRzE == 49)	
			sq_setCurrentAxisPos(CQ34fEOphC, 0, sq_GetDistancePos(CQ34fEOphC.getXPos(), CQ34fEOphC.getDirection(), -CQsncituBTJxA*2));
		
		local CQxSsyyYeo5 = {[10] = true, [16] = true, [20] = true, [28] = true, [37] = true, [46] = true, [55] = true};
		if(CQ34fEOphC.isMyControlObject() && CQxSsyyYeo5.rawin(CQ6jCJzRzE))
		{
			local CQPiTGc82MEoI = getObjectATSwordmanChangQingEx(CQ34fEOphC, 24381, SKILL_PUNISHMENT, 0);
			CQPiTGc82MEoI = sq_GetCNRDObjectToCollisionObject(CQPiTGc82MEoI);
			if(CQPiTGc82MEoI)
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(0);
				sq_SendChangeSkillEffectPacket(CQPiTGc82MEoI, SKILL_PUNISHMENT);
			}
			sq_SetMyShake(CQ34fEOphC, 12, 240);
		}
		break;
	}
	return true;
}

function onProcCon_Punishment(CQ9ms3XXvv)
{
	if(!CQ9ms3XXvv) return;
	local CQtTTlarOySx = CQ9ms3XXvv.getSkillSubState();
	
	if(CQtTTlarOySx == 1)
	{
		CQ9ms3XXvv.setSkillCommandEnable(SKILL_PUNISHMENT, true);		
		local CQB7JrUljBxRp8 = CQ9ms3XXvv.sq_IsEnterSkill(SKILL_PUNISHMENT);
		sq_SetKeyxEnable(CQ9ms3XXvv, E_ATTACK_COMMAND, true);
		if((CQB7JrUljBxRp8 != -1 || sq_IsEnterCommand(CQ9ms3XXvv, E_ATTACK_COMMAND)) && IsIntervalATSwordman(CQ9ms3XXvv, 50, "PunishmentInter"))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQ9ms3XXvv, SKILL_PUNISHMENT);
		}
	}
}


function ChangQingATSwordmanFun1Punishment(CQvVmSfZucZ, CQDB21CsCOqZQ)
{
	local CQRFojsQqX = CQDB21CsCOqZQ.readDword();
	CQvVmSfZucZ.getVar("type").push_vector(CQRFojsQqX);
	switch(CQRFojsQqX)
	{
	case 0:
		local CQipRwk4Fzyo = sq_GetCustomAttackInfo(CQvVmSfZucZ, 120);
		sq_SetCurrentAttackBonusRate(CQipRwk4Fzyo, CQDB21CsCOqZQ.readDword());
		sq_SetCurrentAttackInfo(CQvVmSfZucZ, CQipRwk4Fzyo);
		sq_ChangeDrawLayer(CQvVmSfZucZ, 2);
		
		CQvVmSfZucZ.getVar().push_vector(CQDB21CsCOqZQ.readDword());	
		local CQ1QiP1J9s9Qn7 = CQDB21CsCOqZQ.readDword();
		CQvVmSfZucZ.getVar().push_vector(CQ1QiP1J9s9Qn7);
		local CQjzRBSpaLI = CQ1QiP1J9s9Qn7/300.0;
		local CQE9DgWhMk = CQDB21CsCOqZQ.readFloat();
		local CQ4Nvql1rEGh = CQvVmSfZucZ.getVar().GetAnimationMap("0", "character/swordman/effect/animation/atpunishment/casting/atpunishment_magic_circle4.ani");
		CQvVmSfZucZ.setCurrentAnimation(CQ4Nvql1rEGh);
		changQingATSwordmanMyAnimationS(CQvVmSfZucZ, CQjzRBSpaLI);
		changQingSetFloatSizeATSwordman(CQvVmSfZucZ, CQE9DgWhMk);
		
		CQvVmSfZucZ.setTimeEvent(0, 500, 0, true);	
		break;
	case 1:
		local CQipRwk4Fzyo = sq_GetCustomAttackInfo(CQvVmSfZucZ, 121);
		sq_SetCurrentAttackBonusRate(CQipRwk4Fzyo, CQDB21CsCOqZQ.readDword());
		sq_SetCurrentAttackInfo(CQvVmSfZucZ, CQipRwk4Fzyo);
		
		local CQ1QiP1J9s9Qn7 = CQDB21CsCOqZQ.readDword();
		CQvVmSfZucZ.getVar().push_vector(CQ1QiP1J9s9Qn7);
		local CQE9DgWhMk = CQDB21CsCOqZQ.readFloat();
		local CQjzRBSpaLI = CQ1QiP1J9s9Qn7/300.0;
		local CQ4Nvql1rEGh = CQvVmSfZucZ.getVar().GetAnimationMap("1", "character/swordman/effect/animation/atpunishment/finish/atpunishment_finish_top_eff2_dodge.ani");
		CQvVmSfZucZ.setCurrentAnimation(CQ4Nvql1rEGh);
		changQingATSwordmanMyAnimationS(CQvVmSfZucZ, CQjzRBSpaLI);
		changQingSetFloatSizeATSwordman(CQvVmSfZucZ, CQE9DgWhMk);
		break;
	}
}


function ChangQingATSwordmanFun2Punishment(CQr1ILpcVyRvhY, CQCJl8bVlVA, CQcsLvBPGcz6j)
{
	switch(CQCJl8bVlVA)
	{
	case 10:
		setCurrentAnimationFromCutomIndex(CQr1ILpcVyRvhY, 8);
		CQr1ILpcVyRvhY.sq_SetMoveParticle( "particle/atspearofvictory.ptl", 0.0, -20.0);
		break;
	case 11:
		setCurrentAnimationFromCutomIndex(CQr1ILpcVyRvhY, 7);
		CQr1ILpcVyRvhY.setTimeEvent(0, CQr1ILpcVyRvhY.getVar().get_vector(3), 1, false);
		break;
	case 12:
		CQr1ILpcVyRvhY.stopTimeEvent(0);
		CQr1ILpcVyRvhY.sq_RemoveMoveParticle();
		local CQArQiPedO = CQr1ILpcVyRvhY.getCustomAnimation(5);
		local CQdY4Jw7wXUF = CQr1ILpcVyRvhY.getVar().get_vector(2) / 100.0;
		CQArQiPedO.setImageRateFromOriginal(CQdY4Jw7wXUF, CQdY4Jw7wXUF);
		CQArQiPedO.setAutoLayerWorkAnimationAddSizeRate(CQdY4Jw7wXUF);
		sq_SetAttackBoundingBoxSizeRate(CQArQiPedO, CQdY4Jw7wXUF, CQdY4Jw7wXUF, CQdY4Jw7wXUF);
		CQr1ILpcVyRvhY.setCurrentAnimation(CQArQiPedO);

		local CQyvp5jZ1zfaf9 = sq_GetCustomAttackInfo(CQr1ILpcVyRvhY, 4);
		sq_SetCurrentAttackPower(CQyvp5jZ1zfaf9, CQr1ILpcVyRvhY.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQr1ILpcVyRvhY, CQyvp5jZ1zfaf9);
		break;
	}
}


function ChangQingATSwordmanFun8Punishment(CQNghxMaYsP, CQb3pyATI4lv1, CQFLhFx4hk)
{
	if(CQb3pyATI4lv1 != SKILL_PUNISHMENT) return;
	local CQgOF35HyEUT = CQFLhFx4hk.readDword();
	switch(CQgOF35HyEUT)
	{
	case 0:	
		if(CQNghxMaYsP.isMyControlObject())
		{
			for(local CQoyblHmX2N8V8 = 0; CQoyblHmX2N8V8 < CQNghxMaYsP.getVar("damager").get_obj_vector_size(); CQoyblHmX2N8V8++)
			{
				local CQ1nNruhmh = CQNghxMaYsP.getVar("damager").get_obj_vector(CQoyblHmX2N8V8);
				if(!CQ1nNruhmh) continue;
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(2);
				sq_BinaryWriteDword(sq_GetGroup(CQ1nNruhmh));
				sq_BinaryWriteDword(sq_GetUniqueId(CQ1nNruhmh));
				sq_SendChangeSkillEffectPacket(CQNghxMaYsP, SKILL_PUNISHMENT);
			}
		}
		break;
	case 1:	
		changQingSetFloatSizeATSwordman(CQNghxMaYsP, CQFLhFx4hk.readFloat());
		break;
	case 2:	
		local CQ1nNruhmh = sq_GetObject(CQNghxMaYsP, CQFLhFx4hk.readDword(), CQFLhFx4hk.readDword());
		CQ1nNruhmh = sq_GetCNRDObjectToCollisionObject(CQ1nNruhmh);
		if(!CQ1nNruhmh) break;
		if(CQ1nNruhmh.isInDamagableState(CQNghxMaYsP))
			sq_SendHitObjectPacket(CQNghxMaYsP, CQ1nNruhmh, 0, 0, CQ1nNruhmh.getCurrentAnimation() ? sq_GetObjectHeight(CQ1nNruhmh)/2:20);
		break;
	case 3:	
		local CQ1nNruhmh = sq_GetObject(CQNghxMaYsP, CQFLhFx4hk.readDword(), CQFLhFx4hk.readDword());
		CQ1nNruhmh = sq_GetCNRDObjectToCollisionObject(CQ1nNruhmh);
		if(!CQ1nNruhmh) break;
		
		if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQ1nNruhmh, "character/atswordman/2_darktempler/punishment/ap_punishment.nut"))
		{
			local CQ4XPjsbEvhyN = CNSquirrelAppendage.sq_AppendAppendage(CQ1nNruhmh, CQNghxMaYsP, SKILL_PUNISHMENT, false, "character/atswordman/2_darktempler/punishment/ap_punishment.nut", true);
			if(CQ4XPjsbEvhyN)
			{
				CQ4XPjsbEvhyN.sq_AddEffectFront("character/swordman/effect/animation/atpunishment/casting/monhold_01.ani");
				sq_HoldAndDelayDie(CQ1nNruhmh, CQNghxMaYsP, true, true, true, 120, 120, ENUM_DIRECTION_NEUTRAL, CQ4XPjsbEvhyN);
			}
		}
		break;
	}
	
}


function ChangQingATSwordmanFun4Punishment(CQQA9wmfMy, CQLuPORSeVcT, CQlUxBVtJcZ9P9)
{
	switch(CQLuPORSeVcT)
	{
	case 0:
		if(!CQQA9wmfMy.isMyControlObject()) break;
		local CQIkXgIdROQ = CQQA9wmfMy.getObjectManager();
		local CQ76wmqCOX2JA = CQQA9wmfMy.getVar().get_vector(1);
		CQQA9wmfMy.getVar("damager").clear_obj_vector();
		for(local CQrC5s2O4l = 0; CQrC5s2O4l < CQIkXgIdROQ.getCollisionObjectNumber(); CQrC5s2O4l++)
		{
			local CQCSaCDxus9y = CQIkXgIdROQ.getCollisionObject(CQrC5s2O4l);
			if(!CQCSaCDxus9y.isObjectType(17)) continue;
			local CQcikdW7C4OUIC = sq_GetDistanceObject(CQCSaCDxus9y, CQQA9wmfMy, true);
			if(CQcikdW7C4OUIC > CQ76wmqCOX2JA) continue;	
			if(CQCSaCDxus9y.getTeam() != CQQA9wmfMy.getTeam())	
			{
				CQQA9wmfMy.getVar("damager").push_obj_vector(CQCSaCDxus9y);
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(3);
				sq_BinaryWriteDword(sq_GetGroup(CQCSaCDxus9y));
				sq_BinaryWriteDword(sq_GetUniqueId(CQCSaCDxus9y));
				sq_SendChangeSkillEffectPacket(CQQA9wmfMy, SKILL_PUNISHMENT);
			}
		}
		break;
	}
	return false;
}


function ChangQingATSwordmanFun3Punishment(CQAoanzLTkT)
{
	if(CQAoanzLTkT.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQAoanzLTkT);
}


function ChangQingATSwordmanFun7Punishment(CQdQjp4wFpH9O)
{
	local CQyzH4GT92 = CQdQjp4wFpH9O.getVar("type").get_vector(0);
	if(CQyzH4GT92 == 0 && CQdQjp4wFpH9O.isMyControlObject())
	{
		local CQN9Uzb3wnV2 = CQdQjp4wFpH9O.getParent();
		if(CQN9Uzb3wnV2 && CQN9Uzb3wnV2.getState() != STATE_PUNISHMENT)
			sq_SendDestroyPacketPassiveObject(CQdQjp4wFpH9O);
	}
	return;
}


function ChangQingATSwordmanFun5Punishment(CQMTDGklfekdX, CQh1xn1ohbZd)
{
	if(CQh1xn1ohbZd == 421 && CQMTDGklfekdX.isMyControlObject())
	{
		local CQeVLFWHEmI = CQMTDGklfekdX.getObjectManager();
		local CQS2PIC1c4Q = CQMTDGklfekdX.getVar().get_vector(0);
		CQMTDGklfekdX.getVar("damager").clear_obj_vector();
		for(local CQxnQbRFNSQ = 0; CQxnQbRFNSQ < CQeVLFWHEmI.getCollisionObjectNumber(); CQxnQbRFNSQ++)
		{
			local CQtj4oVnx93kB = CQeVLFWHEmI.getCollisionObject(CQxnQbRFNSQ);
			if(!CQtj4oVnx93kB.isObjectType(17)) continue;
			local CQB5EKOfari7 = sq_GetDistanceObject(CQtj4oVnx93kB, CQMTDGklfekdX, true);
			if(CQB5EKOfari7 > CQS2PIC1c4Q) continue;	
			if(CQtj4oVnx93kB.getTeam() != CQMTDGklfekdX.getTeam())	
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(2);
				sq_BinaryWriteDword(sq_GetGroup(CQtj4oVnx93kB));
				sq_BinaryWriteDword(sq_GetUniqueId(CQtj4oVnx93kB));
				sq_SendChangeSkillEffectPacket(CQMTDGklfekdX, SKILL_PUNISHMENT);
			}
		}
		if(CQMTDGklfekdX.isMyControlObject())
			sq_SetMyShake(CQMTDGklfekdX, 12, 240);
	}
	return true;
}
