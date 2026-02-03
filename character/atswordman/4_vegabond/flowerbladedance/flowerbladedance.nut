
ATSWORDMANFLOWERBLADEDANCESTATIC <- 0
function checkExecutableSkill_FlowerBladeDance(CQm1V3oUm34Xb)
{
	if (!CQm1V3oUm34Xb) return false;
	local CQJJcTvgSU = CQm1V3oUm34Xb.sq_IsUseSkill(SKILL_FLOWERBLADEDANCE);
	
	if (CQJJcTvgSU)
	{
		CQm1V3oUm34Xb.sq_IntVectClear();
		CQm1V3oUm34Xb.sq_IntVectPush(CQm1V3oUm34Xb.getState() == 6 ? 2:0);
		CQm1V3oUm34Xb.sq_IntVectPush(CQm1V3oUm34Xb.getState() == 6 ? 1:0);
		CQm1V3oUm34Xb.sq_AddSetStatePacket(STATE_FLOWERBLADEDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_FlowerBladeDance(CQksCrVG7Gfp)
{
	if (!CQksCrVG7Gfp) return false;
	return true;
}

function onSetState_FlowerBladeDance(CQarrSIup1AwxJ, CQ5Y7MqRNbz, CQwgsjgNeSKgc, CQZ3TwBSJd)
{
	if(!CQarrSIup1AwxJ) return;
	local CQzLKOOYRYNX = CQarrSIup1AwxJ.sq_GetVectorData(CQwgsjgNeSKgc, 0);
	CQarrSIup1AwxJ.setSkillSubState(CQzLKOOYRYNX);
	local CQOOqBl9OPtBTp = sq_GetSkillLevel(CQarrSIup1AwxJ, SKILL_FLOWERBLADEDANCE);

	CQarrSIup1AwxJ.sq_StopMove();
	CQarrSIup1AwxJ.sq_ZStop();
	switch(CQzLKOOYRYNX)
	{
	case 0:
		CQarrSIup1AwxJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FLOWERBLADEDANCE_CAST_BODY);
		CQarrSIup1AwxJ.getVar("extraRate").setFloat(0, 0.0);
		CQarrSIup1AwxJ.getVar("pos").clear_vector();
		CQarrSIup1AwxJ.getVar("pos").push_vector(CQarrSIup1AwxJ.getXPos());
		CQarrSIup1AwxJ.getVar("pos").push_vector(sq_GetDistancePos(CQarrSIup1AwxJ.getXPos(), CQarrSIup1AwxJ.getDirection(), CQarrSIup1AwxJ.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 14)));
		break;
	case 1:
		CQarrSIup1AwxJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FLOWERBLADEDANCE_FIRST_BODY);
		CQarrSIup1AwxJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_FLOWERBLADEDANCEGROUNDATTACK);
		CQarrSIup1AwxJ.sq_SetCurrentAttackBonusRate(CQarrSIup1AwxJ.sq_GetBonusRateWithPassive(SKILL_FLOWERBLADEDANCE, STATE_FLOWERBLADEDANCE, 0,1.0));
		sq_AddDrawOnlyAniFromParent(CQarrSIup1AwxJ, "character/swordman/effect/animation/atflowerbladedance/first/flowerbladedance_delay_first002.ani", 0, 0, 0);
		break;
	case 2:
		CQarrSIup1AwxJ.getVar("FlowerBladeDance").setBool(0, false);	
		CQarrSIup1AwxJ.getVar("FlowerBladeDance").setBool(1, CQarrSIup1AwxJ.sq_GetVectorData(CQwgsjgNeSKgc, 1) > 0 ? true:false);	
		CQarrSIup1AwxJ.sq_PlaySound("SW_FLOWER_BLADE_DANCE_02");
		CQarrSIup1AwxJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FLOWERBLADEDANCE_SECOND_STARTJUMP_BODY);
		CQarrSIup1AwxJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_FLOWERBLADEDANCEJUMPATTACK);
		CQarrSIup1AwxJ.sq_SetCurrentAttackBonusRate(CQarrSIup1AwxJ.sq_GetBonusRateWithPassive(SKILL_FLOWERBLADEDANCE, STATE_FLOWERBLADEDANCE, 1,1.0));
		CQarrSIup1AwxJ.getVar("pos").clear_vector();
		CQarrSIup1AwxJ.getVar("pos").push_vector(CQarrSIup1AwxJ.getZPos());
		sq_CreateParticle("character/swordman/particle/atflowerbladedance.ptl",CQarrSIup1AwxJ,0,0,0,false,25,100,10);	
		sq_AddDrawOnlyAniFromParent(CQarrSIup1AwxJ, "character/swordman/effect/animation/atflowerbladedance/first/delay_back_dust01.ani", 0, 0, 0);
		sq_AddDrawOnlyAniFromParent(CQarrSIup1AwxJ, "character/swordman/effect/animation/atflowerbladedance/secondjump/delay_jump_b.ani", 0, 0, 0);
		sq_moveWithParent(CQarrSIup1AwxJ, sq_AddDrawOnlyAniFromParent(CQarrSIup1AwxJ, "character/swordman/effect/animation/atflowerbladedance/secondjump/flowerbladedance_delay_second001.ani", 0, 0, 0));
		
		break;
	case 3:
		CQarrSIup1AwxJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FLOWERBLADEDANCE_THIRD_BODY);
		CQarrSIup1AwxJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_FLOWERBLADEDANCEDOWNATTACK);
		CQarrSIup1AwxJ.sq_SetCurrentAttackBonusRate(CQarrSIup1AwxJ.sq_GetBonusRateWithPassive(SKILL_FLOWERBLADEDANCE, STATE_FLOWERBLADEDANCE, 2,1.0));
		CQarrSIup1AwxJ.getVar("pos").clear_vector();
		CQarrSIup1AwxJ.getVar("pos").push_vector(CQarrSIup1AwxJ.getXPos());
		CQarrSIup1AwxJ.getVar("pos").push_vector(sq_GetDistancePos(CQarrSIup1AwxJ.getXPos(), CQarrSIup1AwxJ.getDirection(), CQarrSIup1AwxJ.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 14)));
		CQarrSIup1AwxJ.getVar("pos").push_vector(CQarrSIup1AwxJ.getZPos());
		sq_moveWithParent(CQarrSIup1AwxJ, sq_AddDrawOnlyAniFromParent(CQarrSIup1AwxJ, "character/swordman/effect/animation/atflowerbladedance/third/flowerbladedance_delay_front_third004.ani", 0, 0, 0));
		break;
	case 4:
		local CQ8tKg3C477 = CQarrSIup1AwxJ.sq_GetBonusRateWithPassive(SKILL_FLOWERBLADEDANCE, STATE_FLOWERBLADEDANCE, CQarrSIup1AwxJ.getVar("FlowerBladeDance").getBool(1) ? 4:3,1.0);
		if(CQarrSIup1AwxJ.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 13) != ATSWORDMANFLOWERBLADEDANCESTATIC)
			CQ8tKg3C477 += CQarrSIup1AwxJ.sq_GetBonusRateWithPassive(SKILL_FLOWERBLADEDANCE, STATE_FLOWERBLADEDANCE, 0,1.0);
		CQarrSIup1AwxJ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FLOWERBLADEDANCE_SPIN2_BODY);
		CQarrSIup1AwxJ.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_FLOWERBLADEDANCEFINISHSPIN);
		CQarrSIup1AwxJ.sq_SetCurrentAttackBonusRate(CQ8tKg3C477);
		
		local CQWbmmGrneaal = CQarrSIup1AwxJ.getVar("FlowerBladeDance").getBool(0) ? CQarrSIup1AwxJ.getXPos():sq_GetDistancePos(CQarrSIup1AwxJ.getXPos(), CQarrSIup1AwxJ.getDirection(), -CQarrSIup1AwxJ.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 14)*2);
		CQarrSIup1AwxJ.getVar("pos").clear_vector();
		CQarrSIup1AwxJ.getVar("pos").push_vector(CQarrSIup1AwxJ.getXPos());
		CQarrSIup1AwxJ.getVar("pos").push_vector(CQWbmmGrneaal);
		sq_AddDrawOnlyAniFromParent(CQarrSIup1AwxJ, "character/swordman/effect/animation/atflowerbladedance/spin/flower_spin.ani", -CQarrSIup1AwxJ.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 14), 0, 0);
		break;
	}
	changQingSetAnimationATSwordman(CQarrSIup1AwxJ, "extraRate");
	local CQVh2syzCI = CQarrSIup1AwxJ.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 20)/100.0;
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQarrSIup1AwxJ), CQVh2syzCI, CQVh2syzCI, CQVh2syzCI);
}

function onEndState_FlowerBladeDance(CQYjoXx6T5Fb, CQS5gd5sDqYj4i)
{
	if(!CQYjoXx6T5Fb) return;
	
	local CQfXFnEQ8aX = 100.0/CQYjoXx6T5Fb.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 20);
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQYjoXx6T5Fb), CQfXFnEQ8aX, CQfXFnEQ8aX, CQfXFnEQ8aX);
	
}

function onEndCurrentAni_FlowerBladeDance(CQuAvpnkQ3QB5)
{
	if(!CQuAvpnkQ3QB5) return;
	if(!CQuAvpnkQ3QB5.isMyControlObject()) return;
	local CQMuBLdJMU = CQuAvpnkQ3QB5.getSkillSubState();
	switch(CQMuBLdJMU)
	{
	case 4:
		CQuAvpnkQ3QB5.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
		CQuAvpnkQ3QB5.sq_IntVectClear();
		CQuAvpnkQ3QB5.sq_IntVectPush(CQuAvpnkQ3QB5.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 13) != ATSWORDMANFLOWERBLADEDANCESTATIC ? 2:1);	
		CQuAvpnkQ3QB5.sq_AddSetStatePacket(STATE_FLOWERBLADEDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
	
		break;
	default:
		CQuAvpnkQ3QB5.sq_IntVectClear();
		CQuAvpnkQ3QB5.sq_IntVectPush(CQMuBLdJMU + 1);
		CQuAvpnkQ3QB5.sq_AddSetStatePacket(STATE_FLOWERBLADEDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_FlowerBladeDance(CQnUv8XpcFia)
{
	if(!CQnUv8XpcFia) return;
	local CQGkBYaUs1dW1n = CQnUv8XpcFia.getSkillSubState();
	local CQ36WiU2gbO = sq_GetCurrentAnimation(CQnUv8XpcFia);
	local CQqV8J1FtS = CQnUv8XpcFia.sq_GetStateTimer();
	local CQJDO5SnZdJ7 = sq_GetCurrentFrameIndex(CQnUv8XpcFia);
	switch(CQGkBYaUs1dW1n)
	{
	case 0:
		if(CQJDO5SnZdJ7 < 1) return;
		local CQkozxrRUYnBK = sq_GetUniformVelocity(CQnUv8XpcFia.getVar("pos").get_vector(0), CQnUv8XpcFia.getVar("pos").get_vector(1), CQqV8J1FtS - CQ36WiU2gbO.getDelaySum(0, 0), CQ36WiU2gbO.getDelaySum(1, 1));
		if(CQnUv8XpcFia.isMovablePos(CQkozxrRUYnBK, CQnUv8XpcFia.getYPos()))
			sq_setCurrentAxisPos(CQnUv8XpcFia, 0, CQkozxrRUYnBK);
		break;
	case 2:
		if(CQnUv8XpcFia.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 13) != ATSWORDMANFLOWERBLADEDANCESTATIC) break;
		local CQaqZtTBSP = CQnUv8XpcFia.getVar("pos").get_vector(0);
		local CQ5llF2yT7rK = CQaqZtTBSP > 200 ? CQaqZtTBSP:200;
		sq_setCurrentAxisPos(CQnUv8XpcFia, 2, sq_GetUniformVelocity(CQaqZtTBSP, CQ5llF2yT7rK, CQqV8J1FtS, CQ36WiU2gbO.getDelaySum(0, 0)));
		break;
	case 3:
		local CQkozxrRUYnBK = sq_GetUniformVelocity(CQnUv8XpcFia.getVar("pos").get_vector(0), CQnUv8XpcFia.getVar("pos").get_vector(1), CQqV8J1FtS, CQ36WiU2gbO.getDelaySum(0, 0));
		if(CQnUv8XpcFia.isMovablePos(CQkozxrRUYnBK, CQnUv8XpcFia.getYPos()))
			sq_setCurrentAxisPos(CQnUv8XpcFia, 0, CQkozxrRUYnBK);
		sq_setCurrentAxisPos(CQnUv8XpcFia, 2, sq_GetUniformVelocity(CQnUv8XpcFia.getVar("pos").get_vector(2), 0, CQqV8J1FtS, CQ36WiU2gbO.getDelaySum(0, 0)));
		break;
	case 4:
		local CQkozxrRUYnBK = sq_GetUniformVelocity(CQnUv8XpcFia.getVar("pos").get_vector(0), CQnUv8XpcFia.getVar("pos").get_vector(1), CQqV8J1FtS, CQ36WiU2gbO.getDelaySum(0, 4));
		if(CQnUv8XpcFia.isMovablePos(CQkozxrRUYnBK, CQnUv8XpcFia.getYPos()))
			sq_setCurrentAxisPos(CQnUv8XpcFia, 0, CQkozxrRUYnBK);
		break;
	}
	if(CQGkBYaUs1dW1n > 1)
	{
		if(CQnUv8XpcFia.sq_GetInputDirection(0) == CQnUv8XpcFia.getDirection())
			CQnUv8XpcFia.getVar("FlowerBladeDance").setBool(0, true);	
	}
}

function onKeyFrameFlag_FlowerBladeDance(CQzF4r7Pw5gmG, CQOpESKrHq)
{
	if (!CQzF4r7Pw5gmG) return false;
	local CQ8QhMolfJx9 = sq_GetSkillLevel(CQzF4r7Pw5gmG, SKILL_FLOWERBLADEDANCE);
	local CQWwGjbZI3Z1Ab = CQzF4r7Pw5gmG.getSkillSubState();
	switch(CQWwGjbZI3Z1Ab)
	{
	case 0:
		if(!CQzF4r7Pw5gmG.isMyControlObject()) break;
		sq_flashScreen(CQzF4r7Pw5gmG,0, 50, 0, 89, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQzF4r7Pw5gmG, 1, 30);
		break;
	case 1:
		if(CQOpESKrHq == 403)
			CQzF4r7Pw5gmG.resetHitObjectList();
		if(!CQzF4r7Pw5gmG.isMyControlObject() || CQOpESKrHq != 400) break;
		sq_flashScreen(CQzF4r7Pw5gmG,0, 20, 0, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	case 2:
		if(CQOpESKrHq == 404 && (CQzF4r7Pw5gmG.sq_GetIntData(SKILL_FLOWERBLADEDANCE, 13) == ATSWORDMANFLOWERBLADEDANCESTATIC))
		{
			changQingSetFloatSizeATSwordman(sq_AddDrawOnlyAniFromParent(CQzF4r7Pw5gmG, "character/swordman/effect/animation/atflowerbladedance/second/shoot_001.ani", 0, 0, 0), CQzF4r7Pw5gmG.getVar("aniSpeedRate").getFloat(0));
			CQzF4r7Pw5gmG.resetHitObjectList();
		}
		if(!CQzF4r7Pw5gmG.isMyControlObject() || CQOpESKrHq != 400) break;
		sq_SetMyShake(CQzF4r7Pw5gmG, 1, 150);
		break;
	case 3:
		if(CQOpESKrHq == 405)
		{
			sq_AddDrawOnlyAniFromParent(CQzF4r7Pw5gmG, "character/swordman/effect/animation/atflowerbladedance/third/downattack_dust02.ani", 0, 0, 0);
			CQzF4r7Pw5gmG.resetHitObjectList();
		}
		if(!CQzF4r7Pw5gmG.isMyControlObject() || CQOpESKrHq != 400) break;
		sq_flashScreen(CQzF4r7Pw5gmG,0, 20, 0, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQzF4r7Pw5gmG, 3, 160);
		break;
	case 4:
		if(CQOpESKrHq == 405)
		{
			CQzF4r7Pw5gmG.resetHitObjectList();
			sq_AddDrawOnlyAniFromParent(CQzF4r7Pw5gmG, "character/swordman/effect/animation/atflowerbladedance/spin/downattack_dust03.ani", 0, 0, 0);
			
		}
		if(!CQzF4r7Pw5gmG.isMyControlObject()) break;
		if(CQOpESKrHq == 400)
			sq_flashScreen(CQzF4r7Pw5gmG,0, 50, 0, 89, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		else if(CQOpESKrHq == 405)
			sq_SetMyShake(CQzF4r7Pw5gmG, 5, 320);
		else if(CQOpESKrHq == 406)
			sq_SetMyShake(CQzF4r7Pw5gmG, 1, 50);
		break;
	}
	return true;
}

function onProcCon_FlowerBladeDance(CQVxnE9s3Uq)
{
	if(!CQVxnE9s3Uq) return;
	local CQYdGZOQyF1Ou = CQVxnE9s3Uq.getSkillSubState();
	
}

