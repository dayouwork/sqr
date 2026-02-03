
function checkExecutableSkill_BreakSwordDance(CQinvvxC4wF)
{
	if (!CQinvvxC4wF) return false;
	local CQ1jBo5IuKYOu = CQinvvxC4wF.sq_IsUseSkill(SKILL_BREAKSWORDDANCE);
	
	if (CQ1jBo5IuKYOu)
	{
		CQinvvxC4wF.sq_IntVectClear();
		CQinvvxC4wF.sq_IntVectPush(0);
		CQinvvxC4wF.sq_AddSetStatePacket(STATE_BREAKSWORDDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BreakSwordDance(CQU5WJHwCj)
{
	if (!CQU5WJHwCj) return false;
	return true;
}

function onSetState_BreakSwordDance(CQHX86u6TpQm, CQjAWcfKFH3lru, CQEu8yCE9gi, CQ4UOGskEud1W)
{
	if(!CQHX86u6TpQm) return;
	local CQQml3m2MN = CQHX86u6TpQm.sq_GetVectorData(CQEu8yCE9gi, 0);
	CQHX86u6TpQm.setSkillSubState(CQQml3m2MN);
	local CQLTLlRGcfTO = sq_GetSkillLevel(CQHX86u6TpQm, SKILL_BREAKSWORDDANCE);
	local CQl7QWVUKtJuQt = CQHX86u6TpQm.sq_GetIntData(SKILL_BREAKSWORDDANCE, 0);
	local CQIV4SrRgCn = CQl7QWVUKtJuQt*0.01;
	
	CQHX86u6TpQm.sq_StopMove();
	CQHX86u6TpQm.sq_ZStop();
	switch(CQQml3m2MN)
	{
	case 0:
		CQHX86u6TpQm.getVar("BreakSwordDanceSpeed").setFloat(0, 0.0);
		CQHX86u6TpQm.sq_PlaySound("BREAK_SWORDDANCE_CAST");
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_CAST);
		ChangQingMagicSword(CQHX86u6TpQm, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_BREAKSWORDDANCE_CAST]);
		
		if(CQHX86u6TpQm.isMyControlObject())
		{
			CQHX86u6TpQm.sq_StartWrite();
			CQHX86u6TpQm.sq_WriteDword(SKILL_BREAKSWORDDANCE);
			CQHX86u6TpQm.sq_WriteDword(0);
			CQHX86u6TpQm.sq_WriteDword(getIndexChangQingSword(CQHX86u6TpQm));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 0,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 1,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 2,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 3,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetIntData(SKILL_BREAKSWORDDANCE, 0));											
			CQHX86u6TpQm.sq_SendCreatePassiveObjectPacket(24381, 0, (300*CQIV4SrRgCn).tointeger(), 0, 0);
			
			local CQ7Dp1TNtxBlz = CQHX86u6TpQm.getVar();
			local CQ8CGIdhjU6iaB = sq_flashScreen(CQHX86u6TpQm,150, 101500, 300, 250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQ7Dp1TNtxBlz.setObject(0,CQ8CGIdhjU6iaB);
		}
		break;
	case 1:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK1);

		
		CQHX86u6TpQm.getVar("pos").clear_vector();
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getXPos());
		CQHX86u6TpQm.getVar("pos").push_vector(sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), (600*CQIV4SrRgCn).tointeger()));
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getYPos());
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getYPos() + (0*CQIV4SrRgCn).tointeger());
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust.ani", 0, 0, 0);
		break;
	case 2:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK2);
		
		sq_SetCurrentPos(CQHX86u6TpQm, sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), -(400*CQIV4SrRgCn).tointeger()), CQHX86u6TpQm.getYPos() + (50*CQIV4SrRgCn).tointeger(), 0);
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust2.ani", 0, 0, 0);
		break;
	case 3:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK3);
		
		sq_SetCurrentPos(CQHX86u6TpQm, sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), (200*CQIV4SrRgCn).tointeger()), CQHX86u6TpQm.getYPos() - (100*CQIV4SrRgCn).tointeger(), 0);
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust2.ani", 0, 0, 0);
		break;
	case 4:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK4);
		
		sq_SetCurrentPos(CQHX86u6TpQm, sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), 0), CQHX86u6TpQm.getYPos() + (100*CQIV4SrRgCn).tointeger(), 0);
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust2.ani", 0, 0, 0);
		break;
	case 5:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK5);
		
		sq_SetCurrentPos(CQHX86u6TpQm, sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), -(200*CQIV4SrRgCn).tointeger()), CQHX86u6TpQm.getYPos() - (100*CQIV4SrRgCn).tointeger(), 0);
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust2.ani", 0, 0, 0);
		break;
	case 6:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK6);
		
		sq_SetCurrentPos(CQHX86u6TpQm, sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), (400*CQIV4SrRgCn).tointeger()), CQHX86u6TpQm.getYPos() + (50*CQIV4SrRgCn).tointeger(), 0);
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust2.ani", 0, 0, 0);
		break;
	case 7:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_ATTACK7);
		
		sq_SetCurrentPos(CQHX86u6TpQm, sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), -(600*CQIV4SrRgCn).tointeger()), CQHX86u6TpQm.getYPos(), 0);
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust2.ani", 0, 0, 0);
		break;
	case 8:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_FINISHATTACK);
		
		CQHX86u6TpQm.getVar("pos").clear_vector();
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getXPos());
		CQHX86u6TpQm.getVar("pos").push_vector(sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), (200*CQIV4SrRgCn).tointeger()));
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_jump_dust.ani", 0, 0, 0);
		
		if(!CQHX86u6TpQm.isMyControlObject()) break;
		local CQ8CGIdhjU6iaB = CQHX86u6TpQm.getVar().getObject(0);
		if(CQ8CGIdhjU6iaB)
		{
			local CQqi6sUSOYOM = sq_GetCNRDObjectToFlashScreen(CQ8CGIdhjU6iaB);
			if(CQqi6sUSOYOM)
				CQqi6sUSOYOM.fadeOut();
		}
		break;
	case 10:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_IMMEDIATELY_READY);

		
		CQHX86u6TpQm.getVar("pos").clear_vector();
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getXPos());
		CQHX86u6TpQm.getVar("pos").push_vector(sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), (600*CQIV4SrRgCn).tointeger()));
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getYPos());
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getYPos() + (0*CQIV4SrRgCn).tointeger());
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_dash_dust.ani", 0, 0, 0);
		
		if(CQHX86u6TpQm.isMyControlObject())
		{
			CQHX86u6TpQm.sq_StartWrite();
			CQHX86u6TpQm.sq_WriteDword(SKILL_BREAKSWORDDANCE);
			CQHX86u6TpQm.sq_WriteDword(0);
			CQHX86u6TpQm.sq_WriteDword(getIndexChangQingSword(CQHX86u6TpQm));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 0,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 1,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 2,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 3,1.0));	
			CQHX86u6TpQm.sq_WriteDword(CQHX86u6TpQm.sq_GetIntData(SKILL_BREAKSWORDDANCE, 0));											
			CQHX86u6TpQm.sq_SendCreatePassiveObjectPacket(24381, 0, (300*CQIV4SrRgCn).tointeger(), 0, 0);
			
			local CQ7Dp1TNtxBlz = CQHX86u6TpQm.getVar();
			local CQ8CGIdhjU6iaB = sq_flashScreen(CQHX86u6TpQm,150, 101500, 300, 250, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			CQ7Dp1TNtxBlz.setObject(0,CQ8CGIdhjU6iaB);
		}
		break;
	case 11:
		CQHX86u6TpQm.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BREAKSWORDDANCE_IMMEDIATELY_FINISHATTACK);
		CQHX86u6TpQm.setDirection(sq_GetOppositeDirection(CQHX86u6TpQm.getDirection()));
		
		CQHX86u6TpQm.getVar("pos").clear_vector();
		CQHX86u6TpQm.getVar("pos").push_vector(CQHX86u6TpQm.getXPos());
		CQHX86u6TpQm.getVar("pos").push_vector(sq_GetDistancePos(CQHX86u6TpQm.getXPos(), CQHX86u6TpQm.getDirection(), (200*CQIV4SrRgCn).tointeger()));
		sq_AddDrawOnlyAniFromParent(CQHX86u6TpQm, "character/swordman/effect/animation/atbreaksworddance/atbreaksworddance_jump_dust.ani", 0, 0, 0);
		break;
	}
	
	if(CQQml3m2MN < 8)
		changQingSetAnimationATSwordman(CQHX86u6TpQm, "BreakSwordDanceSpeed");
	else
		CQHX86u6TpQm.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_BreakSwordDance(CQsZ6xJxb43, CQ6Psyi7Pmotp)
{
	if(!CQsZ6xJxb43) return;
	local CQeyTGfOkG = CQsZ6xJxb43.getSkillSubState();
	if(CQ6Psyi7Pmotp != STATE_BREAKSWORDDANCE)
	{

		sq_MoveToNearMovablePos(CQsZ6xJxb43, CQsZ6xJxb43.getXPos(), CQsZ6xJxb43.getYPos(), 0, CQsZ6xJxb43.getXPos(), CQsZ6xJxb43.getYPos(), CQsZ6xJxb43.getZPos(), 800, -1, 3);
		
		if(!CQsZ6xJxb43.isMyControlObject()) return;
		local CQXnK3Cei1PT = CQsZ6xJxb43.getVar().getObject(0);
		if(CQXnK3Cei1PT)
		{
			local CQxjmlsTVnl8yI = sq_GetCNRDObjectToFlashScreen(CQXnK3Cei1PT);
			if(CQxjmlsTVnl8yI)
				CQxjmlsTVnl8yI.fadeOut();
		}
		
		if(CQsZ6xJxb43.getZPos() == 0 && CQ6Psyi7Pmotp > 20)	
		{
			local CQP52WmLQDK = getObjectATSwordmanChangQing(CQsZ6xJxb43, 24381, "skill", SKILL_BREAKSWORDDANCE, false);
			if(CQP52WmLQDK)
			{
				for(local CQ9XoSRaGdUJu = 0; CQ9XoSRaGdUJu < CQP52WmLQDK.getVar("swordPool").get_obj_vector_size(); CQ9XoSRaGdUJu++)
				{
					local CQtA21Bm9Y = CQP52WmLQDK.getVar("swordPool").get_obj_vector(CQ9XoSRaGdUJu);
					if(CQtA21Bm9Y)
					{
						sq_BinaryStartWrite();
						sq_BinaryWriteDword(getIndexChangQingSword(CQsZ6xJxb43));
						sq_BinaryWriteDword(sq_SendCreatePassiveObjectPacketPos(CQsZ6xJxb43, 25508, 0, CQtA21Bm9Y.getXPos(), CQtA21Bm9Y.getYPos(), 0));
						sq_BinaryWriteDword(CQsZ6xJxb43.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 1,1.0));
						sq_BinaryWriteDword(CQsZ6xJxb43.sq_GetIntData(SKILL_BREAKSWORDDANCE, 0));
						sq_SendChangeSkillEffectPacket(CQP52WmLQDK, SKILL_BREAKSWORDDANCE);
						
					}
				}
				CQP52WmLQDK.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
				
			}
		}
	}
}

function onEndCurrentAni_BreakSwordDance(CQBSokW3aAWt)
{
	if(!CQBSokW3aAWt) return;
	if(!CQBSokW3aAWt.isMyControlObject()) return;
	local CQvoRwlH186UWa = CQBSokW3aAWt.getSkillSubState();
	switch(CQvoRwlH186UWa)
	{
	case 8:
	case 11:
		CQBSokW3aAWt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
		CQBSokW3aAWt.sq_IntVectClear();
		CQBSokW3aAWt.sq_IntVectPush(CQBSokW3aAWt.sq_GetIntData(SKILL_BREAKSWORDDANCE, 7) != 0 ? 8:1);		
		CQBSokW3aAWt.sq_AddSetStatePacket(STATE_BREAKSWORDDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQBSokW3aAWt.sq_IntVectClear();
		CQBSokW3aAWt.sq_IntVectPush(CQvoRwlH186UWa + 1);
		CQBSokW3aAWt.sq_AddSetStatePacket(STATE_BREAKSWORDDANCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_BreakSwordDance(CQDqDP3iWea)
{
	if(!CQDqDP3iWea) return;
	local CQRlv9FgLIh8t = CQDqDP3iWea.getSkillSubState();
	switch(CQRlv9FgLIh8t)
	{
	case 1:
	case 10:
		local CQi8BbtMh6 = CQDqDP3iWea.getVar("pos").get_vector(0);
		local CQ1BtpziAQcJ = CQDqDP3iWea.getVar("pos").get_vector(1);
		local CQUF8KLv6aXIwQ = CQDqDP3iWea.getVar("pos").get_vector(2);
		local CQHpW7pdm3Q = CQDqDP3iWea.getVar("pos").get_vector(3);
		local CQjQ8YbSBm2ix = sq_GetCurrentAnimation(CQDqDP3iWea);
		local CQQzOudWzG = CQjQ8YbSBm2ix.getDelaySum(0, 1);
		local CQL9zHXxG19zcP = CQDqDP3iWea.sq_GetStateTimer();
		sq_setCurrentAxisPos(CQDqDP3iWea, 0, sq_GetUniformVelocity(CQi8BbtMh6, CQ1BtpziAQcJ, CQL9zHXxG19zcP, CQQzOudWzG));
		sq_setCurrentAxisPos(CQDqDP3iWea, 1, sq_GetUniformVelocity(CQUF8KLv6aXIwQ, CQHpW7pdm3Q, CQL9zHXxG19zcP, CQQzOudWzG));
		break;
	case 8:
	case 11:
		local CQi8BbtMh6 = CQDqDP3iWea.getVar("pos").get_vector(0);
		local CQ1BtpziAQcJ = CQDqDP3iWea.getVar("pos").get_vector(1);
		local CQjQ8YbSBm2ix = sq_GetCurrentAnimation(CQDqDP3iWea);
		
		local CQrwQDA6vYbA = sq_GetCurrentFrameIndex(CQDqDP3iWea);
		if(CQrwQDA6vYbA < 1)
			sq_setCurrentAxisPos(CQDqDP3iWea, 2, sq_GetUniformVelocity(0, 130, CQDqDP3iWea.sq_GetStateTimer(), CQjQ8YbSBm2ix.getDelaySum(0, 0)));
		else if(CQrwQDA6vYbA > 2 && CQrwQDA6vYbA < 4)
		{
			sq_setCurrentAxisPos(CQDqDP3iWea, 0, sq_GetUniformVelocity(CQi8BbtMh6, CQ1BtpziAQcJ, CQDqDP3iWea.sq_GetStateTimer() - CQjQ8YbSBm2ix.getDelaySum(0, 2), CQjQ8YbSBm2ix.getDelaySum(3, 3)));
			sq_setCurrentAxisPos(CQDqDP3iWea, 2, sq_GetUniformVelocity(130, 0, CQDqDP3iWea.sq_GetStateTimer() - CQjQ8YbSBm2ix.getDelaySum(0, 2), CQjQ8YbSBm2ix.getDelaySum(3, 3)));
		}
		else if(CQrwQDA6vYbA >= 4){
			if(CQDqDP3iWea.getZPos() > 0)
				sq_setCurrentAxisPos(CQDqDP3iWea, 2, 0);
		}
				
		break;
	}
}

function onChangeSkillEffect_BreakSwordDance(CQCx32eKOABi7O, CQcfpTkEj8r, CQP1he1kue5x)
{
	if(!CQCx32eKOABi7O) return;
	if(CQcfpTkEj8r != CQCx32eKOABi7O.getCurrentSkillIndex()) return;
	CQCx32eKOABi7O.getVar("BreakSwordDanceSpeed").setFloat(0, CQCx32eKOABi7O.getVar("BreakSwordDanceSpeed").getFloat(0) + 0.1);
}

function onKeyFrameFlag_BreakSwordDance(CQ92GAu3CIpf3q, CQtKnMYGq6R)
{
	if (!CQ92GAu3CIpf3q) return false;
	local CQBINh7UFQSZ4 = sq_GetSkillLevel(CQ92GAu3CIpf3q, SKILL_BREAKSWORDDANCE);
	local CQvWyQKgxJ = CQ92GAu3CIpf3q.getSkillSubState();
	switch(CQtKnMYGq6R)
	{
	case 1:
		if(CQ92GAu3CIpf3q.isMyControlObject())
		{
			sq_flashScreen(CQ92GAu3CIpf3q,0, 60, 0, 76, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);	
			sq_SetMyShake(CQ92GAu3CIpf3q, 5, 300);
			
			local CQDvNIoFE3LD = getObjectATSwordmanChangQing(CQ92GAu3CIpf3q, 24381, "skill", SKILL_BREAKSWORDDANCE, false);
			if(CQDvNIoFE3LD)
			{
				CQ92GAu3CIpf3q.sq_StartWrite();
				CQ92GAu3CIpf3q.sq_WriteDword(SKILL_BREAKSWORDDANCE);
				CQ92GAu3CIpf3q.sq_WriteDword(1);
				CQ92GAu3CIpf3q.sq_WriteDword(CQvWyQKgxJ);
				CQ92GAu3CIpf3q.sq_WriteDword(getIndexChangQingSword(CQ92GAu3CIpf3q));	
				CQ92GAu3CIpf3q.sq_WriteDword(CQ92GAu3CIpf3q.sq_GetBonusRateWithPassive(SKILL_BREAKSWORDDANCE, STATE_BREAKSWORDDANCE, 1,1.0));	
				CQ92GAu3CIpf3q.sq_WriteDword(CQ92GAu3CIpf3q.sq_GetIntData(SKILL_BREAKSWORDDANCE, 0));											
				sq_SendCreatePassiveObjectPacketPos(CQ92GAu3CIpf3q, 24381, 0, CQDvNIoFE3LD.getXPos(), CQDvNIoFE3LD.getYPos(), 0);
				if(CQvWyQKgxJ == 8)
					CQDvNIoFE3LD.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
				else if(CQvWyQKgxJ == 11)
					onEndState_BreakSwordDance(CQ92GAu3CIpf3q, 21);
			}
		}
		break;
	}
	return true;
}

function onProcCon_BreakSwordDance(CQRgyVvuMmmEMm)
{
	if(!CQRgyVvuMmmEMm) return;
	useDrawSwordSkillCount(CQRgyVvuMmmEMm, CQRgyVvuMmmEMm.getCurrentSkillIndex());	
	
	sq_SetKeyxEnable(CQRgyVvuMmmEMm, E_ATTACK_COMMAND, true);
	if(sq_IsEnterCommand(CQRgyVvuMmmEMm, E_ATTACK_COMMAND) && IsIntervalATSwordman(CQRgyVvuMmmEMm, 10, "BreakSwordDanceT"))
	{
		sq_BinaryStartWrite();
		sq_SendChangeSkillEffectPacket(CQRgyVvuMmmEMm, SKILL_BREAKSWORDDANCE);
	}
}


function ChangQingATSwordmanFun1BreakSwordDance(CQi3dRVvrG1, CQ1LPUIBKRyYH)
{
	local CQUOxaqAgb = CQ1LPUIBKRyYH.readDword();
	if(CQUOxaqAgb == 0)	
	{
		CQi3dRVvrG1.getVar().push_vector(CQ1LPUIBKRyYH.readDword());	
		CQi3dRVvrG1.getVar().push_vector(CQ1LPUIBKRyYH.readDword());	
		CQi3dRVvrG1.getVar().push_vector(CQ1LPUIBKRyYH.readDword());	
		CQi3dRVvrG1.getVar().push_vector(CQ1LPUIBKRyYH.readDword());	
		CQi3dRVvrG1.getVar().push_vector(CQ1LPUIBKRyYH.readDword());	
		CQi3dRVvrG1.getVar().push_vector(CQ1LPUIBKRyYH.readDword());	
		
		if(CQi3dRVvrG1.isMyControlObject())
			CQi3dRVvrG1.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQUOxaqAgb == 1)
	{
		local CQHtXXgWPDs5 = CQ1LPUIBKRyYH.readDword();
		local CQjbe9B95dkCDh = CQ1LPUIBKRyYH.readDword();			
		local CQQh6bPXUYG = sq_GetCustomAttackInfo(CQi3dRVvrG1, CQHtXXgWPDs5 == 8 ? 81:[78,80,79,76,77][CQjbe9B95dkCDh]);
		sq_SetCurrentAttackBonusRate(CQQh6bPXUYG, CQ1LPUIBKRyYH.readDword());
		sq_SetCurrentAttackInfo(CQi3dRVvrG1, CQQh6bPXUYG);
		
		local CQL5wowIVP = CQ1LPUIBKRyYH.readDword() / 100.0;
		local CQlX5K4zl8Ce = CQi3dRVvrG1.getCustomAnimation(CQHtXXgWPDs5 == 8 ? 134:[129,132,131,130,133][CQjbe9B95dkCDh]);
		CQlX5K4zl8Ce.setImageRateFromOriginal(CQL5wowIVP, CQL5wowIVP);
		CQlX5K4zl8Ce.setAutoLayerWorkAnimationAddSizeRate(CQL5wowIVP);
		sq_SetAttackBoundingBoxSizeRate(CQlX5K4zl8Ce, CQL5wowIVP, CQL5wowIVP, CQL5wowIVP);
		CQi3dRVvrG1.setCurrentAnimation(CQlX5K4zl8Ce);
	}
}


function ChangQingATSwordmanFun2BreakSwordDance(CQIAa7G5GewYGe, CQ7ukcyKdI4, CQrUHuxQw5o5E)
{
	switch(CQ7ukcyKdI4)
	{
	case 10:
		local CQCkUH5j1Q = CQIAa7G5GewYGe.getCustomAnimation(135);
		local CQcT14HJYJPF = CQIAa7G5GewYGe.getVar().get_vector(5) / 100.0;
		CQCkUH5j1Q.setImageRateFromOriginal(CQcT14HJYJPF, CQcT14HJYJPF);
		CQCkUH5j1Q.setAutoLayerWorkAnimationAddSizeRate(CQcT14HJYJPF);
		sq_SetAttackBoundingBoxSizeRate(CQCkUH5j1Q, CQcT14HJYJPF, CQcT14HJYJPF, CQcT14HJYJPF);
		CQIAa7G5GewYGe.setCurrentAnimation(CQCkUH5j1Q);
		
		local CQA7iznpI3zEuQ = [
			"atbreaksworddance_casting_sword1_4.ani",
			"atbreaksworddance_casting_sword2_4.ani",
			"atbreaksworddance_casting_sword3_4.ani",
			"atbreaksworddance_casting_sword4_4.ani",
			"atbreaksworddance_casting_sword5_4.ani",
			"atbreaksworddance_casting_sword6_4.ani",
			"atbreaksworddance_casting_sword7_4.ani",
			"atbreaksworddance_casting_sword8_4.ani"
		];
		local CQdV1tdnhUK = [
			[0, 0, 0],
			[-100, 50, 0],
			[100, -50, 0],
			[100, 50, 0],
			[-100, -50, 0],
			[200, 0, 0],
			[-200, -25, 0],
			[-200, 0, 0]
		];
		destroyObjectByVar(CQIAa7G5GewYGe, "swordPool");
		destroyObjectByVar(CQIAa7G5GewYGe, "swordBottomPool");
		foreach(index, name in CQA7iznpI3zEuQ)
		{
			local CQyDuDC1yGUti = "passiveobject/changqing_751675335_new/atswordman/animation/atbreaksworddance/" + name;
			local CQNof2sF6R = sq_AddDrawOnlyAniFromParent(CQIAa7G5GewYGe, CQyDuDC1yGUti, CQdV1tdnhUK[index][0], CQdV1tdnhUK[index][1], CQdV1tdnhUK[index][2]);
			CQNof2sF6R.getCurrentAnimation().setFrameDelay(1, 999999, true);
			CQIAa7G5GewYGe.getVar("swordPool").push_obj_vector(CQNof2sF6R);
			
			local CQbqSkmumbWk = sq_CreateDrawOnlyObject(CQIAa7G5GewYGe, "passiveobject/changqing_751675335_new/atswordman/animation/atbreaksworddance/atbreaksworddance_bottom_2.ani", 2, false);
			CQbqSkmumbWk.setCurrentPos(CQNof2sF6R.getXPos(), CQNof2sF6R.getYPos(), 0);
			CQIAa7G5GewYGe.getVar("swordBottomPool").push_obj_vector(CQbqSkmumbWk);
		}
		break;
	case 11:
		destroyObjectByVar(CQIAa7G5GewYGe, "swordPool");
		destroyObjectByVar(CQIAa7G5GewYGe, "swordBottomPool");
		local CQCkUH5j1Q = CQIAa7G5GewYGe.getCustomAnimation(136);
		local CQcT14HJYJPF = CQIAa7G5GewYGe.getVar().get_vector(5) / 100.0;
		CQCkUH5j1Q.setImageRateFromOriginal(CQcT14HJYJPF, CQcT14HJYJPF);
		CQCkUH5j1Q.setAutoLayerWorkAnimationAddSizeRate(CQcT14HJYJPF);
		sq_SetAttackBoundingBoxSizeRate(CQCkUH5j1Q, CQcT14HJYJPF, CQcT14HJYJPF, CQcT14HJYJPF);
		CQIAa7G5GewYGe.setCurrentAnimation(CQCkUH5j1Q);
		
		break;
	case 31:
		setCurrentAnimationFromCutomIndex(CQIAa7G5GewYGe, 7);
		CQIAa7G5GewYGe.setTimeEvent(0, CQIAa7G5GewYGe.getVar().get_vector(3), 1, false);
		break;
	case 32:
		CQIAa7G5GewYGe.stopTimeEvent(0);
		CQIAa7G5GewYGe.sq_RemoveMoveParticle();
		local CQCkUH5j1Q = CQIAa7G5GewYGe.getCustomAnimation(5);
		local CQcT14HJYJPF = CQIAa7G5GewYGe.getVar().get_vector(2) / 100.0;
		CQCkUH5j1Q.setImageRateFromOriginal(CQcT14HJYJPF, CQcT14HJYJPF);
		CQCkUH5j1Q.setAutoLayerWorkAnimationAddSizeRate(CQcT14HJYJPF);
		sq_SetAttackBoundingBoxSizeRate(CQCkUH5j1Q, CQcT14HJYJPF, CQcT14HJYJPF, CQcT14HJYJPF);
		CQIAa7G5GewYGe.setCurrentAnimation(CQCkUH5j1Q);

		local CQmErQ28e8Yt = sq_GetCustomAttackInfo(CQIAa7G5GewYGe, 4);
		sq_SetCurrentAttackPower(CQmErQ28e8Yt, CQIAa7G5GewYGe.getVar().get_vector(1));
		sq_SetCurrentAttackInfo(CQIAa7G5GewYGe, CQmErQ28e8Yt);
		break;
	}
}


function ChangQingATSwordmanFun3BreakSwordDance(CQJw7IDXJeXnzj)
{
	local CQkxIVWeRIQ = CQJw7IDXJeXnzj.getState();
	switch(CQkxIVWeRIQ)
	{
	case 10:
		break;
	case 22:
		if(CQJw7IDXJeXnzj.isMyControlObject())
			CQJw7IDXJeXnzj.addSetStatePacket(CQkxIVWeRIQ + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQJw7IDXJeXnzj.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQJw7IDXJeXnzj);
		break;
	}
}


function ChangQingATSwordmanFun7BreakSwordDance(CQwdTR8lO5)
{
	if(!CQwdTR8lO5) return;
	local CQZMKULZ4QiN = CQwdTR8lO5.getState();
	local CQzHqapsuJdJYe = CQwdTR8lO5.getTopCharacter();
	switch(CQZMKULZ4QiN)
	{
	case 10:
		if(CQzHqapsuJdJYe)
		{
			local CQOa3ZbqC3O = CQwdTR8lO5.sq_GetParentSkillSubState();
			local CQ8eo994TUTtR = CQwdTR8lO5.getVar("swordPool").get_obj_vector(CQOa3ZbqC3O - 1);
			if(CQ8eo994TUTtR)
			{
				local CQWr2bZJFG = [
					[0, 0, 0],
					[-100, 50, 0],
					[100, -50, 0],
					[100, 50, 0],
					[-100, -50, 0],
					[200, 0, 0],
					[-200, -25, 0],
					[-200, 0, 0]
				];
				sq_AddDrawOnlyAniFromParent(CQwdTR8lO5, "passiveobject/changqing_751675335_new/atswordman/animation/atbreaksworddance/atbreaksworddance_disappear.ani", CQWr2bZJFG[CQOa3ZbqC3O - 1][0], CQWr2bZJFG[CQOa3ZbqC3O - 1][1], CQWr2bZJFG[CQOa3ZbqC3O - 1][2]);
				CQwdTR8lO5.getVar("swordPool").set_obj_vector(CQOa3ZbqC3O - 1, null);
				CQ8eo994TUTtR.setValid(false);
				
				CQwdTR8lO5.getVar("swordBottomPool").get_obj_vector(CQOa3ZbqC3O - 1).setValid(false);
				CQwdTR8lO5.getVar("swordBottomPool").set_obj_vector(CQOa3ZbqC3O - 1, null);
			}
		}
		if(!CQwdTR8lO5.isMyControlObject()) return;
		if((CQzHqapsuJdJYe && CQzHqapsuJdJYe.getState() != STATE_BREAKSWORDDANCE))
			CQwdTR8lO5.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun5BreakSwordDance(CQVYooQo9Rnq, CQYRgKhhwbBz8w)
{
	if(!CQVYooQo9Rnq || !CQVYooQo9Rnq.isMyControlObject()) return;
	local CQS2F7N1MSr = CQVYooQo9Rnq.getState();
	switch(CQYRgKhhwbBz8w)
	{
	case 400:
		sq_flashScreen(CQVYooQo9Rnq,50, 100, 150, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_DODGE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQVYooQo9Rnq, 50, 400);
		break;
	case 401:
		sq_flashScreen(CQVYooQo9Rnq,0, 200, 100, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	return true;
}
